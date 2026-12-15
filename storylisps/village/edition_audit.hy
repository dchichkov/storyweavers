"Replay and sample the published village stories, and check the shared vocabulary."

(import argparse csv json re)
(import collections [Counter])
(import pathlib [Path])
(import unittest.mock [patch])
(import storylisps.adventures.runtime [compiled-baseline normalize-adventure noun])
(import storylisps.adventures.sampling [playthroughs])
(import .catalog [Village])
(import .edition [entries load-story public-roads village-journey road-world story-module world-types])
(import .sampling [registry world-type])
(import .worlds.index [StoryEntry])
(import .worlds.links [arrival-routes routes :as portable-routes])

(setv word (re.compile "[^\\W\\d_]+(?:'[^\\W\\d_]+)*")
      frozen-file (/ (. (Path __file__) parent parent) "vocabulary" "v1.tsv")
      vocabulary-limit 7000)

(defn collect-words [words text]
  (.update words (.findall word (.replace (.lower text) "’" "'"))))

(defn check [condition message]
  (when (not condition) (raise (ValueError message))))

(defn checked-turn [game command]
  (setv before (game.world) reply (game.turn command))
  (check (is-not before (game.world)) (+ command "\n" reply))
  reply)

(defn walkthrough-turn [game command]
  "An authored question is an observation. All other walkthrough moves must advance."
  (setv before (game.world) question (normalize-adventure command)
        answer (.get before.answers question))
  (when (is answer None) (return (checked-turn game command)))
  ;; A carried object can have a more specific location in the shared pack.
  ;; Match AdventureSession.turn's precedence, still requiring a declared question.
  (setv local (answer before)
        expected (or (when (.startswith question "where is ")
                       (game.whereabouts (cut question 9 None))) local)
        reply (game.turn command))
  (check (and (is before (game.world)) expected (= reply expected))
    (+ "Walkthrough question failed: " command "\n" reply))
  reply)

(defn navigate [game slug words]
  (for [_ (range 100)]
    (when (= game.active slug) (return))
    (setv step (game.toward-world slug))
    (check step (+ "No route to " slug " from " game.active "."))
    (collect-words words (checked-turn game step)))
  (raise (ValueError (+ "The route to " slug " exceeded the move budget."))))

(defn add-authored-words [words world-type]
  (for [item (.values world-type.entities) text [item.name item.detail]] (collect-words words text))
  (for [view (.values world-type.import-views) text [view.entity.name view.entity.detail]] (collect-words words text))
  (for [beat world-type.beats text [beat.reply beat.reason]] (collect-words words text))
  (for [episode (.values world-type.episodes)]
    (for [text [episode.opening episode.goal]] (collect-words words text))
    (for [[_ text] (.values episode.outcomes)] (collect-words words text)))
  (for [outcomes (.values world-type.linked-outcomes) [_ text] (.values outcomes)]
    (collect-words words text)))

(defn check-boat-handoff [words]
  (setv game (village-journey "puddles")
        first-story "alderbank-boat"
        second-story "alderbank-turns")
  (collect-words words (checked-turn game "Fold the scrap paper."))
  (navigate game road-world words)
  (setv boat-hint (game.turn "Where can I use what I'm carrying?"))
  (check (in (. (get entries first-story) title) boat-hint) "The roads did not suggest the boat story.")
  (collect-words words boat-hint)
  (navigate game first-story words)
  (for [command ["Go to Boat Porch." "Ask Jules about the boat." "Ask Kit what he expects."
                 "Test the end on the boat board." "Test the middle on the boat board."
                 "Compare the paper boat with Kit."]]
    (collect-words words (checked-turn game command)))
  (check ((. (game.world) carried?) "boat-bow-sketch") "Kit did not give the player the sketch.")
  (navigate game road-world words)
  (setv sketch-hint (game.turn "Where can I use what I'm carrying?"))
  (check (in (. (get entries second-story) title) sketch-hint) "The roads did not suggest the chalk game.")
  (collect-words words sketch-hint)
  (navigate game second-story words)
  (setv cargo (. (get game.passages -1) cargo)
        answer (game.turn "Where did I get Kit's boat sketch?"))
  (check (and (in #("puddles" "boat") cargo) (in #("alderbank-boat" "boat-bow-sketch") cargo)
              (in "Boat Porch" answer)) "The boat, sketch or provenance was lost at the next story.")
  (collect-words words answer)
  (for [command (get (. (load-story second-story) walkthroughs) "solo-finished")]
    (collect-words words (checked-turn game (if (= command "inspect the spacing of marks")
      "Show the boat sketch to Kit." command))))
  (setv result (game.turn "Where does the next player wait?")
        world (game.world))
  (check (and (= world.ending "quiet-round") (not (in "checked-marks" world.story))
              (in "traced-return" world.story)
              (= (.get world.positions "chalk-return-arrow") world.location)
              (in "chalk arrow" result)) "The sketch did not unlock the marked return for Kit's round.")
  (collect-words words result)
  {"worlds" game.visited "cargo" cargo "provenance" answer "road_hints" [boat-hint sketch-hint] "sketch_ending" world.ending
   "sketch_result" result})

(defn check-portable-handoff [route words]
  (setv game (village-journey "street")
        source (load-story route.source)
        source-ending (get (. (get source.story-type.episodes "story") outcomes) route.source-goal 0)
        key #(route.source route.item))
  (navigate game route.source words)
  (for [command (get source.optional-walkthroughs route.source-goal)]
    (collect-words words (walkthrough-turn game command)))
  (check (and (= (. (game.world) ending) source-ending) ((. (game.world) carried?) route.item))
    (+ route.source " did not finish with " route.item "."))
  (setv label ((. (game.world) name) route.item))
  (navigate game road-world words)
  (setv hint (game.turn "Where can I use what I'm carrying?"))
  (check (and (in label hint) (in (. (get entries route.target) title) hint))
    (+ "The roads did not suggest " route.target " while carrying " route.item "."))
  (collect-words words hint)
  (navigate game route.target words)
  (setv world (game.world) cargo (. (get game.passages -1) cargo)
        view (get world.import-views key)
        takes-item (get route.effects 0)
        effect (next (gfor beat world.beats :if (= beat.id takes-item) beat))
        provenance (game.turn (+ "Where did I get " label "?")))
  (check (and (in key cargo) (in view.id (world.cargo)) (in view.id effect.carry)
              (in source.story-type.title provenance))
    (+ route.target " did not receive " route.item " with its origin or require it for " takes-item "."))
  (collect-words words provenance)
  (check-questions game route.target words)
  (for [command route.moves]
    (collect-words words (checked-turn game command))
    (check-questions game route.target words))
  (setv world (game.world) result (game.turn route.question))
  (check (and (= world.ending route.ending) (<= (set route.effects) (set world.story)) (in route.answer result)
              (all (gfor [item place] (.items (or route.positions {})) (= (.get world.positions item) place))))
    (+ route.target " did not reach the linked outcome " route.ending "."))
  (collect-words words result)
  {"source" route.source "target" route.target "item" key "effects" route.effects
   "ending" world.ending "road_hint" hint "provenance" provenance "answer" result "positions" (or route.positions {})})

(defn check-portable-arrivals [route words]
  (setv [primary #* alternatives] (arrival-routes route)
        report (check-portable-handoff primary words))
  (when alternatives
    (check (= (+ 1 (len alternatives)) (len (set (gfor arrival (+ [primary] alternatives) arrival.ending))))
      (+ route.target " declares the same ending twice for " route.item "."))
    (setv (get report "alternate_endings")
      (dfor arrival alternatives arrival.ending (check-portable-handoff arrival words))))
  report)

(defn collect-inspections [world words]
  (for [item world.entities :if (world.accessible? item)]
    (collect-words words (world.description item))))

(defn check-questions [game slug words]
  (setv world (game.world))
  (for [question world.answers]
    (setv reply (game.turn question))
    (check (and (is world (game.world)) reply (not (.startswith reply "I don't know that command")))
      (+ slug " cannot answer " question " at " world.location "."))
    (collect-words words reply))
  (collect-inspections world words)
  (len world.answers))

(defn check-beat-commands [slug scene-type]
  (setv world (scene-type) rules (compiled-baseline scene-type True))
  (for [beat world.beats]
    (setv command (normalize-adventure (world.beat-command beat))
          match (next (gfor rule rules :setv bindings (rule.match command)
                        :if (is-not bindings None) #(rule bindings)) None))
    (check match (+ slug " advertises an unrecognized command: " command))
    (setv [rule bindings] match)
    (check (any (gfor [verb subject #* _] rule.steps :if (= verb beat.verb)
                  :setv phrase (.get bindings subject)
                  (and phrase (in beat.item (world.named-items (noun phrase))))))
      (+ slug " advertises " command " for " beat.id ", but it is matched by " rule.source)))
  (len world.beats))

(defn active-marks [world]
  (dfor [item labels] (.items world.marks) :if labels item (frozenset labels)))

(defn audit-story [slug words]
  (setv module (load-story slug)
        episode (get module.story-type.episodes "story")
        routes [module.walkthroughs (getattr module "optional_walkthroughs" {})]
        size (. (.stat (Path module.__file__)) st_size)
        commands 0 questions 0)
  (check (and (>= (len episode.outcomes) 2) (= (set module.walkthroughs) (set episode.outcomes)))
    (+ slug " needs an explicit walkthrough for each of its endings."))
  (check (>= (len (set module.anchor-facts)) 4) (+ slug " needs a grounded setting and cast."))
  (check (<= (set module.anchor-facts) module.story-type.backstory-ids)
    (+ slug " declares backstory it did not load."))
  (check (>= (len module.story-type.answers) 3) (+ slug " needs three story-specific questions."))
  (setv beat-commands (check-beat-commands slug module.story-type))
  (add-authored-words words module.story-type)
  (for [group routes [goal moves] (.items group)]
    (setv game (village-journey "street")
          expected (get episode.outcomes goal 0))
    (check (not (in slug game.sessions)) (+ slug " loaded before anyone entered."))
    (navigate game slug words)
    (check (= (& (set game.sessions) (set entries)) #{slug}) (+ slug " loaded another story along the way."))
    (+= questions (check-questions game slug words))
    (for [command moves]
      (collect-words words (walkthrough-turn game command))
      (+= questions (check-questions game slug words)))
    (+= commands (len moves))
    (check (= (. (game.world) ending) expected) (+ slug " failed to reach " expected "."))
    (setv finished (.copy (. (game.world) story)) kept (.copy (. (game.world) positions))
          marks (active-marks (game.world))
          solved ((. (game.world) problem-answer)))
    (navigate game road-world words)
    (setv memory (game.turn (+ "What solved the problem in " module.story-type.title "?")))
    (check (= memory solved) (+ slug " lost its ending when asked from the roads."))
    (collect-words words memory)
    (navigate game slug words)
    (check (and (= (. (game.world) ending) expected) (= (. (game.world) story) finished)
                 (= (. (game.world) positions) kept) (= (active-marks (game.world)) marks))
      (+ slug " lost its progress on leaving and returning.")))
  {"title" module.story-type.title "entry_room" module.entry-room "source_bytes" size
   "focus" (. (get entries slug) focus) "route_commands" commands "beat_commands" beat-commands
   "manual_routes" (sum (map len routes)) "state_questions" questions
   "endings" (lfor [ending _] (.values episode.outcomes) ending)})

(defn audit [count seed [word-list None] [slugs None] [prior-words None]]
  (setv selected (or slugs (list entries))
        world-map (dfor slug selected slug (. (load-story slug) story-type))
        facts (. (Village) paths)
        base (with [source (.open frozen-file :encoding "utf-8")]
               (set (gfor row (csv.DictReader source :delimiter "\t") (get row "word"))))
        words (set) worlds {} seen {} story-words {}
        per-district (Counter (gfor entry (.values entries) (. (get facts entry.focus) parent name))))
  (setv reference (set base))
  (if prior-words
    (.update reference (.splitlines (.read-text prior-words :encoding "utf-8")))
    (do
      (for [story (.values world-types)] (add-authored-words reference story))
      (for [name registry] (add-authored-words reference (world-type name)))))
  (for [record (.values (get (public-roads) 0))] (collect-words words record.detail))
  (check (= (len entries) (len (set (gfor entry (.values entries) entry.focus)))) "Two stories use the same primary record.")
  (check (= (len entries) (len (set (gfor entry (.values entries) (noun (normalize-adventure entry.title))))))
    "Two stories resolve to the same title.")
  (for [slug selected]
    (setv (get story-words slug) (set)
          (get worlds slug) (audit-story slug (get story-words slug))
          (get seen slug) #{}))
  (for [row (playthroughs world-map count seed :premise "story" :max-actions 60 :explore-episodes True)]
    (setv slug (get row "world") ending (get row "ending"))
    (check ending (+ slug " did not finish sample " (str (get row "sample")) "."))
    (.add (get seen slug) ending)
    (collect-words (get story-words slug) (get row "opening"))
    (for [turn (get row "turns")] (collect-words (get story-words slug) (get turn "reply"))))
  (for [[slug review] (.items worlds)]
    (check (= (get seen slug) (set (get review "endings"))) (+ slug " did not sample all endings."))
    (.update words (get story-words slug))
    (setv (get review "forms_outside_reference") (sorted (- (get story-words slug) reference))))
  (setv handoff (check-boat-handoff words)
        links (dfor [name route] (.items portable-routes)
                :if (or (not slugs) (in route.source selected) (in route.target selected))
                name (check-portable-arrivals route words))
        dictionary (| reference words))
  (when (> (len dictionary) vocabulary-limit)
    (setv by-story (sorted (lfor [slug review] (.items worlds) #(slug (get review "forms_outside_reference")))
                     :key (fn [row] (- (len (get row 1)))))
          examples (dfor [slug forms] (cut by-story 0 4) slug (cut forms 0 16)))
    (raise (ValueError (+ "Vocabulary ceiling exceeded by " (str (- (len dictionary) vocabulary-limit))
                         " words. Example forms to review: " (json.dumps examples :ensure-ascii False)))))
  (when word-list (.write-text word-list (+ (.join "\n" (sorted dictionary)) "\n") :encoding "utf-8"))
  {"stories" (len worlds) "planned_stories" (len facts) "stories_by_district" (dict (sorted (.items per-district)))
   "samples" (* count (len worlds)) "seed" seed "baseline_words" (len base)
   (if prior-words "reference_word_forms" "legacy_word_forms") (len reference)
   "dictionary_words" (len dictionary) "vocabulary_limit" vocabulary-limit
   "added_words" (sorted (- words reference)) "handoff" handoff "portable_handoffs" links "worlds" worlds})

(defn draft-entries [drafts]
  (setv result {})
  (for [[slug focus] drafts]
    (check (and (re.fullmatch "[a-z0-9]+(?:-[a-z0-9]+)*" slug)
                (not (in slug entries)) (not (in slug result)))
      (+ "Invalid or already registered draft " slug "."))
    (setv module (story-module slug)
          (get result slug) (StoryEntry module.story-type.title module.entry-room focus)))
  result)

(defn main []
  (setv parser (argparse.ArgumentParser :description __doc__))
  (.add-argument parser "--sample" :type int :default 24)
  (.add-argument parser "--seed" :type int :default 27)
  (.add-argument parser "--word-list" :type Path :help "Save the audited vocabulary as one word per line.")
  (.add-argument parser "--draft" :action "append" :nargs 2 :metavar #( "SLUG" "PRIMARY")
    :help "Temporarily mount a draft at its real entrance to test it before registration.")
  (.add-argument parser "--against" :type Path
    :help "Check drafts against the saved word list from the last full audit.")
  (setv args (.parse-args parser))
  (when (< args.sample 1) (.error parser "--sample requires a positive count"))
  (when (and args.against (not args.draft)) (.error parser "--against requires --draft"))
  (setv drafts (draft-entries (or args.draft [])))
  (with [_ (patch.dict entries drafts)]
    (setv report (audit args.sample args.seed args.word-list :slugs (when args.against (list drafts)) :prior-words args.against))
    (when drafts (setv report (| report {"drafts" (list drafts) "registry_with_drafts" (len entries)})))
    (print (json.dumps report :indent 2 :ensure-ascii False))))

(when (= __name__ "__main__") (main))
