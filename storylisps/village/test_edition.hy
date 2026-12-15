(import json random unittest)
(import contextlib [redirect-stdout])
(import io [StringIO])
(import storylisps.adventures.network [object-key])
(import storylisps.adventures.sampling [playthroughs])
(import .edition [emit-tours entries load-story road-world sample-tour tour-goal village-journey])
(import .edition-audit [checked-turn navigate walkthrough-turn])
(import .worlds.links [routes])

(defclass VillageEditionTests [unittest.TestCase]
  (defn test_loan_in_the_shared_pack_is_a_valid_observation [self]
    (setv route (get routes "adas-box-to-the-dry-rack")
          game (village-journey route.source)
          story (load-story route.source))
    (for [command (get story.optional-walkthroughs route.source-goal)]
      (checked-turn game command))
    (setv w (game.world) question "where is the upper practice box")
    (.assertIn self "lent" ((get w.answers question) w))
    (.assertIn self "You have" (walkthrough-turn game question))
    (.assertIs self w (game.world))
    (.assertEqual self (get w.positions route.item) "pack"))

  (defn test_walkthrough_accepts_only_declared_observations [self]
    (setv game (village-journey "birchfield-edna-tin-story")
          before (game.world) question (next (iter before.answers)))
    (.assertEqual self (walkthrough-turn game (+ question "?")) ((get before.answers question) before))
    (.assertIs self before (game.world))
    (with [_ (self.assertRaises ValueError)] (walkthrough-turn game "where is the missing question"))
    (with [_ (self.assertRaises ValueError)] (walkthrough-turn game "take the impossible object"))
    (.assertIs self before (game.world)))

  (defn test_a_lid_hides_nested_contents_until_it_moves [self]
    (setv slug "birchfield-edna-tin-story" story (load-story slug)
          game (village-journey slug) moves (get story.walkthroughs "read-end")
          reopened (.index moves "open the tin for reading with edna"))
    (for [command (cut moves 0 reopened)]
      (checked-turn game command))
    (setv world (game.world) room-look (game.turn "Look."))
    (.assertIs self world (game.world))
    (.assertIn self "tin lid" room-look)
    (.assertNotIn self "tin inside" room-look)
    (.assertNotIn self "Edna's folded note" room-look)
    (.assertIn self "out of reach" (game.turn "Look at the folded note."))
    (.assertIn self "in the tin inside" (game.turn "Where is Ednas note?"))
    (.assertEqual self (get world.positions story.note) story.inside)
    (checked-turn game (get moves reopened))
    (.assertIn self "Edna's folded note" (game.turn "Look."))
    (.assertIn self "has not shared its words" (game.turn "Look at the folded note."))
    (.assertEqual self (get (. (game.world) positions) story.note) story.inside))

  (defn test_sweeping_removes_the_pattern_but_keeps_the_dust_and_drawing [self]
    (setv slug "maplefold-bench-mark" story (load-story slug)
          mark "bench-dust-mark" dust "bench-loose-dust" drawing "bench-mark-paper")
    (for [[goal moves] (.items story.walkthroughs)]
      (with [_ (self.subTest :ending goal)]
        (setv game (village-journey slug))
        (for [move (cut moves 0 6)] (game.turn move))
        (.assertEqual self (get (. (game.world) positions) mark) dust)
        (.assertIn self "Two short lines" (game.turn "Look at the dust mark."))
        (for [move (cut moves 6 None)] (game.turn move))
        (setv w (game.world))
        (.assertEqual self w.ending (get (. (get story.story-type.episodes "story") outcomes) goal 0))
        (.assertTrue self (w.accessible? drawing))
        (if (= goal "sweep-end")
          (do
            (.assertIsNone self (get w.positions mark))
            (.assertEqual self (get w.positions dust) "bench-dust-tray")
            (.assertIn self "The original mark is gone" (game.turn "Where is the dust mark?")))
          (do
            (.assertEqual self (get w.positions mark) dust)
            (.assertEqual self (get w.positions dust) "bench-mark-cover")
            (.assertIn self "Two short lines" (game.turn "Look at the dust mark.")))))))

  (defn test_road_lookup_keeps_imported_objects_reachable [self]
    (setv game (village-journey "puddles"))
    (game.turn "Fold the scrap paper.")
    (for [_ (range 30)]
      (when (= game.active road-world) (break))
      (game.turn (game.toward-world road-world)))
    (.assertEqual self game.active road-world)
    (.assertEqual self ((. (game.session) select-items) "rose bend") ["rose-bend"])
    (setv [boat] ((. (game.session) select-items) "paper boat"))
    (.assertEqual self (object-key road-world (game.world) boat) #("puddles" "boat"))
    (setv question "Where can I use what I'm carrying?")
    (.assertIn self "The Weight in the Boat" (game.turn question))
    (game.turn "Drop the paper boat.")
    (.assertEqual self (.get (. (game.world) positions) boat) (. (game.world) location))
    (.assertNotIn self "The Weight in the Boat" (game.turn question))
    (game.turn "Take the paper boat.")
    (.assertTrue self ((. (game.world) carried?) boat))
    (.assertIn self "The Weight in the Boat" (game.turn question)))

  (defn test_exact_local_name_wins_over_an_imported_alias [self]
    (setv source "hazelcross-cloth-choices" target "maplefold-fit"
          key #(source "lena-spare-card-strip") game (village-journey source) words (set))
    (for [command (get (. (load-story source) optional-walkthroughs) "finish-blue")]
      (checked-turn game command))
    (navigate game target words)
    (setv moves (get (. (load-story target) walkthroughs) "turn-finished")
          probe (.index moves "test the edge of strip"))
    (for [command (cut moves 0 probe)]
      (checked-turn game command))
    (.assertIn self "Ray passes the spare strip" (game.turn "Test the edge of the spare strip."))
    (.assertIn self "A small paper strip for testing ideas" (game.turn "Look at the spare strip."))
    (setv carried (next (gfor id ((. (game.world) cargo))
                          :if (= (object-key target (game.world) id) key) id)))
    (.assertIn self "Lena's spare card strip" ((. (game.world) name) carried))
    (for [command (cut moves (+ probe 1) None)]
      (checked-turn game command))
    (.assertEqual self (. (game.world) ending) "turned-through"))

  (defn test_scene_location_answer_handles_a_gift_left_in_another_world [self]
    (setv slug "primrose-rain-difference"
          key #(slug "will-spare-dry-mat")
          game (village-journey slug)
          words (set))
    (for [command (get (. (load-story slug) optional-walkthroughs) "finish-report")]
      (checked-turn game command))
    (navigate game road-world words)
    (setv id (next (gfor item ((. (game.world) cargo))
                    :if (= (object-key road-world (game.world) item) key) item)))
    (checked-turn game (+ "Drop " ((. (game.world) name) id) "."))
    (navigate game slug words)
    (.assertEqual self (get (. (game.world) positions) (get key 1)) "away")
    (.assertIn self "no longer here" ((. (game.world) query) "where is the spare mat"))
    (.assertIn self "village roads" (game.turn "Where is the spare mat?")))

  (defn test_linked_sampler_uses_the_same_story_history_at_each_stop [self]
    (setv selection ["alderbank-boat" "alderbank-turns" "birchfield-boat"]
          trip (sample-tour selection 3 (random.Random 27) 27 1)
          expected (lfor [slug _] (get trip "stops") slug)
          arrived (lfor turn (get trip "turns")
            :if (in (.get turn "entered") selection) (get turn "entered"))
          solutions {})
    (.assertCountEqual self expected selection)
    (.assertEqual self arrived expected)
    (for [turn (get trip "turns")]
      (when (= (get turn "command") "What solved the problem?")
        (setv (get solutions (get turn "world")) (get turn "reply"))))
    (for [index (range 1 (len expected))]
      (setv slug (get expected (- index 1)) next-world (get expected index)
            question (+ "What solved the problem in " (. (get entries slug) title) "?")
            retelling (next (gfor turn (get trip "turns")
              :if (and (= (get turn "world") next-world) (= (get turn "command") question))
              (get turn "reply"))))
      (.assertEqual self retelling (get solutions slug))))

  (defn test_linked_sampler_can_seek_a_useful_item [self]
    (setv source "dovecote-billy-frame" target "dovecote-pantry-boxes"
          rng (random.Random 71)
          trips (lfor index (range 1 7) (sample-tour [source target] 2 rng 71 index))
          endings (lfor trip trips (dict (get trip "stops"))))
    (.assertTrue self (any (gfor stops endings
      (and (in "made-width-sketch" (get stops source 1))
           (in "used-width-sketch" (get stops target 1))))))
    (.assertEqual self (set (gfor stops endings (get stops source 0))) #{"finish-width" "finish-height"})
    (.assertEqual self (set (gfor stops endings (get stops target 0))) #{"finish-row" "finish-stack"}))

  (defn test_booklet_reply_brings_the_delivery_report_back_to_the_lodge [self]
    (setv route (get routes "aki-booklet-to-cross-piece")
          game (village-journey route.source) words (set)
          reply-key #(route.target "cross-pio-booklet-reply")
          report "give the booklet reply to aki")
    (for [move (get (. (load-story route.source) optional-walkthroughs) route.source-goal)]
      (checked-turn game move))
    (navigate game route.target words)
    (for [move route.moves] (checked-turn game move))
    (.assertEqual self (. (game.world) ending) route.ending)
    (navigate game route.source words)
    (.assertIn self reply-key (. (get game.passages -1) cargo))
    (checked-turn game "go to paddock lodge")
    (checked-turn game "go to lead hook")
    (.assertIn self "waiting for his reply" (game.turn "What has Pio heard?"))
    (checked-turn game report)
    (.assertIn self "reply confirms" (game.turn "What has Pio heard?"))
    (.assertEqual self (get (. (game.world) positions) "lodge-receiver-pio-reply") "lodge-receiver-table")
    (.assertEqual self (. (game.world) ending) "finish-aki"))

  (defn test_samplers_explore_both_legal_looks [self]
    (setv slug "maplefold-tao-rule"
          solo (lfor row (playthroughs {slug (. (load-story slug) story-type)} 20 191
                            :premise "story" :max-actions 60 :explore-episodes True)
                 (get row "story_events"))
          rng (random.Random 193)
          linked (lfor index (range 1 21)
                   (get (dict (get (sample-tour [slug "maplefold-sami-missed"] 2 rng 193 index) "stops")) slug 1))
          looks #{"peek-test" "peek-right"})
    (for [samples [solo linked]]
      (setv used (lfor events samples (& looks (set events))))
      (.assertTrue self (all (gfor choices used (<= (len choices) 1))))
      (.assertEqual self (set.union (set) #* used) looks)))

  (defn test_dispatch_sampler_requires_the_receipt_offer_for_the_later_meeting [self]
    (setv name "bina-receipt-to-reem" route (get routes name)
          world (. (village-journey route.target) (world)) rng (random.Random 307))
    (.assertIn self "finish-offer" world.episode.outcomes)
    (.assertEqual self (set (gfor _ (range 30) (get (tour-goal route.target world #() rng) 0)))
                       #{"finish-lia" "finish-own"})
    (setv trip (sample-tour [route.source route.target] 2 rng 307 1 name)
          [ending events] (get (dict (get trip "stops")) route.target))
    (.assertEqual self ending "finish-offer")
    (.assertTrue self (<= (set route.effects) (set events))))

  (defn test_drawing_plan_returns_the_practice_loan [self]
    (setv slug "alderbank-elin-turn" module (load-story slug))
    (for [[goal moves] (.items module.walkthroughs)]
      (with [_ (self.subTest :ending goal)]
        (setv game (village-journey slug))
        (for [command (cut moves 0 3)] (game.turn command))
        (game.turn "Practice lending the pencil with Elin Venn.")
        (.assertEqual self (.get (. (game.world) positions) "elin-venn-pencil") "mina-dari")
        (.assertIn self "Return Elin's practice pencil" (game.turn (get moves 3)))
        (setv next-command ((. (game.world) toward-beat) goal))
        (.assertEqual self next-command "Return the practice pencil with Mina Dari.")
        (game.turn next-command)
        (.assertEqual self (.get (. (game.world) positions) "elin-venn-pencil") "elin-venn")
        (for [command (cut moves 3 None)] (game.turn command))
        (.assertEqual self (. (game.world) resolution) goal))))

  (defn test_broad_tours_rotate_through_available_handoffs [self]
    (setv names ["tim-width-sketch-to-cora" "jemal-corner-guide-to-inez"]
          selection (+ ["birchfield-boat"]
            (lfor name names :setv route (get routes name) slug #(route.source route.target) slug))
          output (StringIO))
    (with [_ (redirect-stdout output)] (emit-tours selection 3 8 71 True False))
    (setv rows (lfor line (.splitlines (.getvalue output)) (json.loads line))
          planned (lfor row rows :if (in "planned_handoff" row) row))
    (.assertEqual self (lfor row planned (get row "sample")) [4 8])
    (.assertCountEqual self (lfor row planned (get row "planned_handoff")) names)
    (for [row planned]
      (setv route (get routes (get row "planned_handoff"))
            stops (get row "stops")
            order (lfor [slug _] stops slug)
            outcomes (dict stops))
      (.assertEqual self (len (set order)) 3)
      (.assertEqual self (+ 1 (.index order route.source)) (.index order route.target))
      (.assertTrue self (<= (set route.effects) (set (get outcomes route.target 1))))))

  (defn test_wood_loan_can_reach_both_displays_on_ordinary_tours [self]
    (setv name "mina-wood-to-height-rail" route (get routes name)
          selected [route.source route.target] rng (random.Random 393)
          loaned-endings #{} output (StringIO) loans 0)
    (for [index (range 1 65)]
      (setv row (sample-tour selected 2 rng 393 index)
            [ending events] (get (dict (get row "stops")) route.target))
      (when (in "used-wood" events)
        (.assertTrue self (any (gfor passage (get row "passages")
          (and (= route.target (get passage "destination"))
               (in #(route.source route.item) (get passage "cargo"))))))
        (.add loaned-endings ending)
        (+= loans 1)))
    (.assertEqual self loaned-endings #{"low-card-read" "high-card-read"})
    (with [_ (redirect-stdout output)] (emit-tours selected 2 64 393 False True))
    (.assertEqual self (get (json.loads (.getvalue output)) "portable_handoffs" name) loans)
    (setv planned (sample-tour selected 2 rng 393 65 name))
    (.assertEqual self (get (dict (get planned "stops")) route.target 0) route.ending))

  (defn test_scheduled_tours_rotate_between_declared_arrivals [self]
    (setv name "mina-wood-to-height-rail" route (get routes name)
          selected [route.source route.target "maplefold-gallery-credit" "maplefold-fit"] output (StringIO))
    (with [_ (redirect-stdout output)] (emit-tours selected 3 8 393 True False))
    (setv planned (lfor line (.splitlines (.getvalue output))
      :setv row (json.loads line) :if (= (.get row "planned_handoff") name) row))
    (.assertEqual self (lfor row planned (get row "planned_ending")) ["low-card-read" "high-card-read"])
    (for [row planned]
      (setv [ending events] (get (dict (get row "stops")) route.target))
      (.assertEqual self ending (get row "planned_ending"))
      (.assertIn self "used-wood" events)))

  (defn test_material_endings_can_be_examined [self]
    (setv examples [
      #("northmere-dibber" "finish-one" "the practice tray" "smooth surface")
      #("northmere-dibber" "finish-three" "the practice tray" "Three practice holes")
      #("dovecote-billy-frame" "finish-width" "the guide" "WIDTH 4 centimeters")
      #("dovecote-billy-frame" "finish-height" "the guide" "HEIGHT 6 centimeters")
      #("hazelcross-pages" "six-pages" "the fox book" "All six pictures are in the book")
      #("hazelcross-pages" "four-pages" "the last two squares" "Santi drew a gate")
      #("maplefold-woodshop-order" "finish-edge" "the wood sample" "smooth long edge")
      #("maplefold-woodshop-order" "finish-end" "the wood sample" "stands on its flat end")])
    (for [[slug goal subject reading] examples]
      (with [_ (self.subTest :world slug :ending goal)]
        (setv game (village-journey slug) module (load-story slug))
        (for [command (get module.walkthroughs goal)] (game.turn command))
        (.assertEqual self goal (. (game.world) resolution))
        (.assertIn self reading (game.turn (+ "Examine " subject ".")))))))
