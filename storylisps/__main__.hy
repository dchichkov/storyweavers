(import argparse json os pathlib sys)
(import contextlib [nullcontext])
(import .blocks [Session])
(import .historical.session [HistoricalSession])
(import .proposer [instructions luna-proposer])
(import .rule-log [RuleLog])
(import .rules [RuleError])

(setv directory (. (pathlib.Path __file__) parent))

(defn report-luna [usage]
  (print "Luna" (json.dumps usage) :file sys.stderr :flush True))

(defn play [session historical]
  (print (if historical "SHRDLU is ready. End commands with punctuation. Type /look to see the scene." (session.look)))
  (while True
    (try
      (if (.isatty sys.stdin)
        (setv line (input "> "))
        (do
          (setv line (.readline sys.stdin))
          (when (not line) (break))
          (setv line (.rstrip line "\n"))
          (print (+ "> " line))))
      (except [EOFError KeyboardInterrupt]
        (print)
        (break)))
    (when (= (.strip line) "/quit") (break))
    (when (or historical (.strip line))
      (setv answer (session.turn line))
      (when answer (print answer)))))

(defn main []
  (setv parser (argparse.ArgumentParser :description "Interactive worlds that learn commands."))
  (setv mode (.add-mutually-exclusive-group parser))
  (.add-argument mode "--offline" :action "store_true" :help "Teach missing rules by hand.")
  (.add-argument mode "--api-key-file" :type pathlib.Path :help "Read the OpenAI API key from this file.")
  (setv baseline (.add-mutually-exclusive-group parser))
  (.add-argument baseline "--archive" :type pathlib.Path :help "Load the historical SHRDLU restoration checkout.")
  (.add-argument baseline "--compact" :action "store_true" :help "Use the compact Hy baseline.")
  (.add-argument baseline "--world" :choices #("puddles" "street" "pirates" "library" "alderbank" "village-roads") :help "Choose the starting world.")
  (.add-argument parser "--linked" :action "store_true" :help "Travel between playable worlds in one journey.")
  (.add-argument parser "--premise" :help "Choose a starting problem in the selected world.")
  (.add-argument parser "--samples" :type int :help "Print this many playthroughs per selected story, offline by default.")
  (.add-argument parser "--sample-luna" :action "store_true" :help "Use Luna for unfamiliar commands in sampled playthroughs.")
  (.add-argument parser "--seed" :type int :default 0 :help "Seed the sampler's choices during play.")
  (.add-argument parser "--jsonl" :action "store_true" :help "Print one JSON record per sampled playthrough.")
  (setv sample-output (.add-mutually-exclusive-group parser))
  (.add-argument sample-output "--summary" :action "store_true" :help "Print completed and distinct story counts as JSON.")
  (.add-argument sample-output "--unique" :action "store_true" :help "Print only complete playthroughs with new story outcomes.")
  (.add-argument sample-output "--unique-plot" :action "store_true" :help "Print one playthrough per starting problem and main resolution.")
  (.add-argument parser "--luna-stats" :action "store_true" :help "Report Luna's elapsed time, served tier, and cache token counts.")
  (setv persistence (.add-mutually-exclusive-group parser))
  (.add-argument persistence "--rule-log" :type pathlib.Path
    :default (/ directory ".learned-rules.sqlite3") :help "Load and save accepted rules in this SQLite file.")
  (.add-argument persistence "--session-only" :action "store_true" :help "Start with an empty extension set and keep it in memory.")
  (setv args (.parse-args parser)
        story None
        linked (or args.linked (in args.world #("street" "alderbank" "village-roads")))
        start (or args.world "puddles"))
  (when (and (or args.jsonl args.summary args.unique args.unique-plot) (is args.samples None))
    (.error parser "Sampling output flags require --samples."))
  (when (and args.premise (not args.world)) (.error parser "--premise requires --world."))
  (when (and linked (or args.archive args.compact))
    (.error parser "--linked uses the adventure worlds."))
  (when (and linked args.premise (is-not args.samples None))
    (.error parser "Linked samples use the journey's starting premises. Use --premise in interactive play."))
  (when (and args.sample-luna (or (is args.samples None) args.offline))
    (.error parser "--sample-luna requires --samples and a live Luna connection."))
  (when (and (is-not args.samples None) (or (<= args.samples 0) args.archive args.compact))
    (.error parser "--samples needs a positive count and uses the adventure worlds."))
  (when (and (is-not args.samples None) (= start "village-roads"))
    (.error parser "Use hy -m storylisps.village.edition --sample COUNT to sample the published village stories."))
  (when linked
    (import .adventures.linked-story [emit-linked world-types])
    (setv story (if (= start "village-roads")
      (do (import .village.edition [VillageRoads]) VillageRoads)
      (get world-types start))))
  (when (and (not linked) (or args.world (is-not args.samples None)))
    (import .adventures.puddles [Puddles])
    (import .adventures.pirates [Pirates])
    (setv worlds {"puddles" Puddles "pirates" Pirates})
    (when (= args.world "library")
      (import .adventures.library [Library])
      (setv (get worlds "library") Library))
    (when args.world (setv story (get worlds args.world) worlds {args.world story})))
  (when (and args.premise (!= args.premise "classic") (not (in args.premise story.episodes)))
    (.error parser (+ "Available premises for " args.world ": "
      (.join ", " (+ ["classic"] (list story.episodes))) ".")))
  (setv key (os.environ.get "OPENAI_API_KEY"))
  (when (and args.api-key-file (or (is args.samples None) args.sample-luna))
    (try
      (setv key (.strip (.read-text args.api-key-file :encoding "utf-8")))
      (except [OSError]
        (.error parser "Could not read the API key file.")))
    (when (not key) (.error parser "The API key file is empty.")))
  (defn proposer-for [world-type]
    (when (not args.offline)
      (import .adventures.runtime [authoring-prefix])
      (luna-proposer key (cond
          (not world-type) instructions
          (= world-type.title "Village roads") world-type.instructions
          True (authoring-prefix world-type linked))
        (when args.luna-stats report-luna))))
  (when (and args.sample-luna (not key)) (.error parser "Set OPENAI_API_KEY or use --api-key-file to sample Luna."))
  (when (and story (not linked) (is args.samples None))
    (import .adventures.runtime [AdventureSession])
    (setv world (story))
    (world.start-episode (or args.premise "classic")))
  (setv local (/ directory ".shrdlu-reference")
        archive (when (not (or story args.compact (is-not args.samples None)))
                  (or args.archive (os.environ.get "SHRDLU_ARCHIVE")
                      (when (.is-file (/ local "carga.txt")) local))))
  (defn log-for [name]
    (when (not args.session-only) (RuleLog args.rule-log name)))
  (try
    (when (is-not args.samples None)
      (setv sample-proposer (when args.sample-luna proposer-for))
      (if linked
        (emit-linked args.samples args.seed args.jsonl start :proposer-for sample-proposer
          :summary args.summary :unique (or args.unique args.unique-plot))
        (do
          (import .adventures.sampling [emit-samples])
          (emit-samples worlds args.samples args.seed args.jsonl :proposer-for sample-proposer
            :summary args.summary :unique args.unique :unique-plot args.unique-plot :premise args.premise)))
      (return))
    (when (and (not (or story args.compact)) (not archive))
      (.error parser "Set --archive to a SHRDLU restoration checkout, or use --compact."))
    (with [session (cond
                      linked (do
                        (import .village.edition [village-journey])
                        (nullcontext (village-journey start :premise args.premise :proposer-for proposer-for :log-for log-for)))
                      story (nullcontext (AdventureSession world :propose (proposer-for story) :rule-log (log-for args.world)))
                      archive (HistoricalSession archive :propose (proposer-for None) :rule-log (log-for None))
                      True (nullcontext (Session :propose (proposer-for None) :rule-log (log-for None))))]
      (play session (bool archive)))
    (except [error [OSError ValueError RuleError RuntimeError]]
      (.exit parser 1 (+ "Storylisps: " (str error) "\n")))))

(when (= __name__ "__main__") (main))
