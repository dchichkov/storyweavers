"A rattling strip changes Jemal's plans for Dove."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bench (v.fact "well-steps-joinery-saw-bench")
      joinery (v.fact "well-steps-joinery")
      lane (v.fact "haw-lane")
      jemal (v.fact "jemal-kade")
      dev (v.fact "dev-patel")
      dove (v.fact "gorsewell-dove")
      shade "dove-rattle-shade"
      sun "dove-rattle-sun"
      door "dove-rattle-door"
      tray "dove-rattle-tray"
      crate "dove-rattle-crate"
      strip "dove-rattle-strip"
      wedge "dove-rattle-wedge"
      line "dove-rattle-line")

(assert (and (= (get bench.fields "access") "staff")
             (= (get bench.fields "setting") "inside")
             (= (get bench.fields "use") "sweep")))
(assert (and (= (bench.one "building") joinery.id)
             (in jemal.id (joinery.targets "workers"))
             (joinery.allowed? "manage" dev.id)))
(assert (and (= (lane.attribute "access") "open")
             (in "well-steps" (lane.targets "joins"))))
(assert (and (= (get jemal.fields "pronouns") "he")
             (= (get dev.fields "pronouns") "he")))
(assert (in dove.id (jemal.targets "pets")))

(setv entry-room lane.id
      anchor-facts #("well-steps-joinery-saw-bench"
                     "well-steps-joinery"
                     "haw-lane"
                     "jemal-kade"
                     "dev-patel"
                     "gorsewell-dove"
                     "well-steps"))

(defn strip-place [w] (at-item w strip))
(defn wedge-place [w] (at-item w wedge))
(defn dove-place [w] (at-item w dove.id))

(defn jemal-thought [w]
  (cond
    (in "notice-wedge" w.story)
      "Jemal thought the tray made the rattle. After the wedge was lifted and the strip was tested again, he changed his mind about leaving the tray out."
    (in "lift-wedge" w.story)
      "Jemal heard the strip go quiet after the wedge was lifted, but he has not yet said what he thinks."
    (in "hear-rattle" w.story)
      "Jemal thinks the tray made the rattle. Dev wants to test the strip as well."
    True
      "Jemal thinks the tray made the rattle. The loose wedge has not yet been tested."))

(defn next-try [w]
  (cond
    (in "tray-watch" w.story)
      "The strip and wedge are on the tray. Dove went back to the shade during this try."
    (in "crate-watch" w.story)
      "The strip is on the crate and the wedge is on the sun patch. Dove went toward the doorway during this try."
    (in "tray-wedge" w.story)
      "The strip and wedge are on the tray. The next try has not yet been watched."
    (in "crate-wedge" w.story)
      "The strip is on the crate and the wedge is on the sun patch. The next try has not yet been watched."
    (in "tray-place" w.story)
      "The strip is on the tray. The wedge is still on the crate."
    (in "crate-place" w.story)
      "The strip and wedge are on the crate."
    (in "choose-tray" w.story)
      "Jemal chose the tray for the next try. The strip has not been moved there."
    (in "choose-crate" w.story)
      "Dev chose the crate for the next try. The strip has not been moved there."
    (in "compare" w.story)
      "The tray and the crate are both possible places for the strip. No one has chosen yet."
    True
      "The next try has not been arranged."))

(defn dove-history [w]
  (cond
    (in "tray-watch" w.story)
      "Dove went to the sun patch after the wedge was lifted, then returned to the shade during the tray try."
    (in "crate-watch" w.story)
      "Dove went to the sun patch after the wedge was lifted, then went toward the doorway during the crate try."
    (in "invite-dove" w.story)
      "Dove went to the sun patch after the wedge was lifted. The next try has not yet been watched."
    True
      "Dove chose the shade when the strip rattled. No one knows what Dove will choose next."))

(setv story-type
  (connected-story
    "Dove and the Rattling Strip"
    lane.id
    "Dove turns away from a wooden strip and goes straight into the shade. The strip rattles on the paving, and Jemal nearly drops the tray beside it. ‘That's the tray,’ he says. Dev looks down at a small wedge under the strip. Outside Well Steps Joinery, they had been getting ready to see where Dove would choose to stand. Now Jemal wants to take the tray away. Dev isn't so sure the tray made the sound."
    "Find the source of the rattle, then help Jemal and Dev arrange another try outside."
    {"tray-end" #("tray-try" "The strip remains on the tray, with the wedge beside it.")
     "crate-end" #("crate-try" "The strip remains on the crate, and the wedge is on the sun patch.")}

    #((Beat "hear-rattle" "catch-rattle" jemal.id
       "Jemal holds up a hand. ‘There! I heard it just as Dove turned.’ He taps the side of the tray, which gives a dull little sound. Dev points to the strip on the sun patch. ‘That was a sharper rattle. Could we try the other bit before you carry the tray away?’ Jemal smiles, though he still looks doubtful. ‘All right. You listen too.’"
       "Jemal named the tray as the source; Dev wanted another test."
       :pattern "catch the sound with ?thing")

      (Beat "lift-wedge" "lift-wedge" dev.id
       "You lift the little wedge from under the end of the strip and set it on the crate. The strip settles against the paving. Dev taps it with one finger: this time there is only a soft knock, not the sharp rattle. ‘I thought that bit was fixed under there,’ he says. ‘I was wrong.’ Jemal puts his hand back on the tray and listens."
       "The wedge was lifted to the crate; the strip made a softer sound."
       :after #("hear-rattle")
       :reveal #(#(wedge crate))
       :pattern "lift the wedge with ?thing")

      (Beat "notice-wedge" "notice-wedge" jemal.id
       "‘I was ready to blame the tray,’ Jemal says. He taps it once more, then looks at the wedge on the crate. ‘I didn't see that small end move.’ He changes his mind about taking the tray away. ‘Let's leave it here as one choice. I want to see what Dove does, not just what I guessed Dove wanted.’ Dev gives him a quick nod."
       "Jemal changed his mind about removing the tray."
       :after #("lift-wedge")
       :pattern "tell ?thing about the quiet strip")

      (Beat "invite-dove" "invite-dove" jemal.id
       "Jemal steps back and opens his hand toward the clear paving. He doesn't call Dove across the strip. After a moment Dove leaves the shade and walks onto the sun patch, stopping beside the strip without touching it. ‘Well, that's a different choice,’ Jemal says softly. Dev stays still. The wedge remains on the crate, and the strip remains on the paving."
       "Dove moved from the shade to the sun patch."
       :after #("notice-wedge")
       :reveal #(#(dove.id sun))
       :pattern "give ?thing room for dove")

      (Beat "compare" "compare-places" dev.id
       "Dev points first to the low tray, then to the wooden crate. ‘We can set the strip flat on the tray, or lay it on the crate. Either way, we'll move the loose wedge too, so we know where it is.’ Jemal wants Dove to have room to choose rather than be led to either place. He asks you which arrangement to make for the next try."
       "Dev offered two places for the next try."
       :after #("invite-dove")
       :pattern "compare the two places with ?thing")

      (Beat "choose-tray" "choose-tray" jemal.id
       "‘The tray, then,’ Jemal says when you point to it. ‘It's low, and there's room to see the whole strip.’ He asks you to slide the strip over when you're ready; Dev can deal with the wedge afterward. Dove is free to move away. For now the strip is still on the sun patch, and the wedge is still on the crate."
       "Jemal chose the tray; neither piece moved yet."
       :after #("compare") :group "strip-place-choice"
       :pattern "choose the tray with ?thing")

      (Beat "tray-place" "slide-tray" jemal.id
       "You slide the strip onto the low tray, with Jemal holding the far edge steady. It lies flat, its chipped end easy to see. The tray gives its dull sound when Jemal lets go, but the strip doesn't make the sharp rattle. ‘That's the sound I heard from the tray before,’ he says. The wedge is still on the crate, away from the strip."
       "The visitor moved the strip from the sun patch onto the tray."
       :after #("choose-tray")
       :reveal #(#(strip tray))
       :pattern "slide the strip to the tray with ?thing")

      (Beat "tray-wedge" "set-tray-wedge" dev.id
       "Dev asks you to bring the wedge alongside the strip, not underneath it. You pick it up from the crate and set it on the tray. A small gap remains between the pieces. ‘Now I can see both ends,’ he says. Jemal looks at the arrangement from Dove's side of the paving. Nothing is balanced on the wedge, and the strip stays flat."
       "The visitor moved the wedge from the crate onto the tray."
       :after #("tray-place")
       :reveal #(#(wedge tray))
       :pattern "set the wedge by the tray strip with ?thing")

      (Beat "tray-watch" "watch-tray" jemal.id
       "Jemal waits without pointing Dove toward the tray. Dove looks at the strip, turns, and goes back to the shade patch instead. The strip stays on the tray beside the wedge. ‘You don't have to choose my nice flat tray,’ Jemal says, with a laugh. Dev watches Dove settle and leaves the tray where it is for the moment."
       "Dove returned to the shade during the tray try."
       :after #("tray-wedge")
       :reveal #(#(dove.id shade))
       :pattern "watch the tray try with ?thing")

      (Beat "tray-end" "finish-tray" dev.id
       "Dev taps the clear edge of the tray, away from both pieces. ‘I can hear that dull sound again,’ he says. Jemal answers, ‘And I won't call it the other sound this time.’ Dove remains in the shade while they leave the strip flat and the wedge beside it. Jemal thanks you for finding the little piece he had missed."
       "The tray arrangement remains in place."
       :after #("tray-watch")
       :pattern "finish the tray try with ?thing")

      (Beat "choose-crate" "choose-crate" dev.id
       "You point to the crate. Dev nods. ‘Let's use its top. We can see the strip from the path, and we won't need to balance it on anything.’ Jemal agrees to watch Dove while you move it. The choice hasn't moved either piece: the strip is still on the sun patch, and the little wedge is still on the crate."
       "Dev chose the crate; neither piece moved yet."
       :after #("compare") :group "strip-place-choice"
       :pattern "choose the crate with ?thing")

      (Beat "crate-place" "slide-crate" dev.id
       "You lift the strip from the paving and lay it flat on the crate. Dev catches one end before it can slide over the edge. The wedge is already there, close to the other end. Jemal looks over from beside Dove. ‘That gives us a good view,’ he says. ‘But I'd like the loose bit somewhere it can't get under the strip again.’"
       "The visitor moved the strip from the sun patch onto the crate."
       :after #("choose-crate")
       :reveal #(#(strip crate))
       :pattern "slide the strip to the crate with ?thing")

      (Beat "crate-wedge" "set-ground-wedge" jemal.id
       "You lift the wedge off the crate and set it on the sun patch, where its small end is easy to see. The strip remains flat on the crate. Jemal bends to look at the gap between them. ‘Much better. I can tell which bit makes a sound now.’ Dev gives the crate a light tap; the wedge stays where you placed it."
       "The visitor moved the wedge from the crate to the sun patch."
       :after #("crate-place")
       :reveal #(#(wedge sun))
       :pattern "set the wedge on the paving with ?thing")

      (Beat "crate-watch" "watch-crate" dev.id
       "Dev steps back from the crate. Dove looks toward it, then walks past the sun patch to the patch by the joinery doorway. Jemal lets the choice stand. ‘Not the crate either,’ he says with a smile. The strip stays on the crate, and the wedge stays on the paving. Dev looks at both before turning his attention back to Dove."
       "Dove moved to the doorway patch during the crate try."
       :after #("crate-wedge")
       :reveal #(#(dove.id door))
       :pattern "watch the crate try with ?thing")

      (Beat "crate-end" "finish-crate" jemal.id
       "Jemal stands beside the doorway patch and looks back at the crate. ‘I wanted Dove to have a choice, and Dove had one I didn't point out.’ Dev grins and touches the bare top of the crate beside the strip. The wedge is still separate on the paving. Jemal thanks you for moving the pieces where everyone could see them."
       "The crate arrangement remains in place."
       :after #("crate-watch")
       :pattern "finish the crate try with ?thing")

      (Beat "bench-talk" "hear-bench" jemal.id
       "Jemal glances toward the joinery. ‘The saw bench is inside. I sweep there as part of the work, but this little try is out here.’ He rubs his fingertips together as if brushing off dust. ‘A strip and a wedge are enough for us today. I don't need a saw to find out which bit was making that noise.’"
       "Jemal described the inside saw bench and the outside try."
       :after #("hear-rattle")
       :pattern "ask ?thing about the saw bench")

      (Beat "sound-talk" "recall-sound" dev.id
       "Dev holds two fingers apart. ‘The first sound was sharp and quick. The tray gave a dull knock when Jemal tapped it.’ He pauses, then adds, ‘That's what I heard at the start. It tells us what to test, but it doesn't tell us by itself which piece was moving.’ He is glad you listened rather than guessing from the name of a thing."
       "Dev distinguished the sounds he heard at the start."
       :after #("hear-rattle")
       :pattern "ask ?thing about the first sound")

      (Beat "dove-talk" "hear-dove" jemal.id
       "‘Dove has ways of telling me where Dove wants to be,’ Jemal says. ‘I can make room and watch. I can't choose for Dove and call it the same thing.’ His voice stays bright, but he lowers it a little at the end. He looks toward his pet, then back at you. ‘Today I nearly let my guess get ahead of my eyes.’"
       "Jemal explained why he wants to watch Dove choose."
       :after #("hear-rattle")
       :pattern "ask ?thing about dove")

      (Beat "mistake-talk" "recall-mistake" jemal.id
       "Jemal holds his thumb and finger close together. ‘The bit I missed was about that small. I heard a rattle and saw the tray, so I gave the tray the blame.’ He laughs at himself. ‘Then you lifted the wedge, and Dev tapped the strip again. I had a better reason to leave the tray in the choice after that.’"
       "Jemal described the test that changed his mind."
       :after #("notice-wedge")
       :pattern "ask ?thing about his mistake")

      (Beat "surface-talk" "compare-surfaces" dev.id
       "Dev runs a finger along the air above the tray, then points to the crate. ‘The tray has a low, flat top. The crate has a top we can see from a little farther back. Both have room for the strip, but the wedge needs its own place too.’ He adds that Dove can choose a place of Dove's own instead of either one."
       "Dev described the two supports."
       :after #("compare")
       :pattern "ask ?thing about the surfaces")

      (Beat "draw-line" "draw-line" dev.id
       "You draw a short chalk line on the paving at the edge of the sun patch. Dev watches you leave a gap between the line and the place where the strip first lay. ‘That helps me remember where we heard it,’ he says. The line isn't a direction for Dove to follow. It stays visible as a small mark of the first test."
       "The visitor marked the place of the first test."
       :after #("compare")
       :reveal #(#(line sun))
       :pattern "draw a short line with ?thing"))

    :rooms [lane.id "well-steps" joinery.id bench.id]
    :closed [joinery.id bench.id]
    :cast {jemal.id lane.id dev.id lane.id dove.id shade}
    :props {shade lane.id
            sun lane.id
            door lane.id
            tray lane.id
            crate lane.id
            strip sun
            wedge sun
            line None}
    :local {shade (Entity "feature" "shade patch" #("shade")
                    "A patch of shade on the public paving.")
            sun (Entity "feature" "sun patch" #("sun")
                  "A bright patch of public paving near the joinery.")
            door (Entity "feature" "doorway patch" #("doorway")
                   "A patch of paving outside the joinery doorway.")
            tray (Entity "feature" "low tray" #("tray")
                   "A low tray with room for the strip and wedge.")
            crate (Entity "feature" "wooden crate" #("crate")
                    "A wooden crate with a flat top.")
            strip (Entity "feature" "wooden strip" #("strip")
                    "A short wooden strip with a chipped end.")
            wedge (Entity "feature" "small wedge" #("wedge")
                    "A small wooden wedge with a narrow end.")
            line (Entity "feature" "chalk line" #("line")
                   "A short chalk line at the edge of the sun patch.")}
    :details {dove.id "Dove is Jemal's pet."
              lane.id "Haw Lane is paved. The joinery stands beside the public street."}
    :aliases {jemal.id #("jemal")
              dev.id #("dev")
              dove.id #("dove")}
    :fixtures [dove.id shade sun door tray crate strip wedge line]
    :open-holders {shade "on" sun "on" door "on" tray "on" crate "on"}
    :answers {"where is the strip" strip-place
              "where is the wedge" wedge-place
              "where is dove" dove-place
              "what does jemal think" jemal-thought
              "what is the next try" next-try
              "what did dove do" dove-history}
    :village v))

(setv common
  #("catch the sound with jemal"
    "where is the wedge"
    "lift the wedge with dev"
    "where is the wedge"
    "tell jemal about the quiet strip"
    "where is dove"
    "give jemal room for dove"
    "where is dove"
    "compare the two places with dev"))

(setv tray-route
  #("what is the next try"
    "choose the tray with jemal"
    "where is the strip"
    "slide the strip to the tray with jemal"
    "where is the strip"
    "where is the wedge"
    "set the wedge by the tray strip with dev"
    "where is the wedge"
    "where is dove"
    "watch the tray try with jemal"
    "where is dove"
    "finish the tray try with dev"))

(setv crate-route
  #("what is the next try"
    "choose the crate with dev"
    "where is the strip"
    "slide the strip to the crate with dev"
    "where is the strip"
    "where is the wedge"
    "set the wedge on the paving with jemal"
    "where is the wedge"
    "where is dove"
    "watch the crate try with dev"
    "where is dove"
    "finish the crate try with jemal"))

(setv walkthroughs
  {"tray-end" (+ common tray-route)
   "crate-end" (+ common crate-route)})

(setv optional-walkthroughs
  {"tray-end"
   (+ common
      #("ask jemal about the saw bench"
        "ask dev about the first sound"
        "ask jemal about dove"
        "ask jemal about his mistake"
        "ask dev about the surfaces"
        "draw a short line with dev")
      tray-route)
   "crate-end"
   (+ common
      #("ask jemal about the saw bench"
        "ask dev about the first sound"
        "ask jemal about dove"
        "ask jemal about his mistake"
        "ask dev about the surfaces"
        "draw a short line with dev")
      crate-route)})
