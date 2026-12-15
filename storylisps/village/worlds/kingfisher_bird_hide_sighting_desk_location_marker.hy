"A rehearsal makes room for a small, persistent sound."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "kingfisher-bird-hide-sighting-desk-location-marker")
      hide (v.fact "kingfisher-bird-hide")
      desk (v.fact "kingfisher-bird-hide-sighting-desk")
      road (v.fact "leat-road")
      salma (v.fact "salma-saab")
      fia (v.fact "fia-saab")
      beni (v.fact "beni-saab")
      bag "rehearsal-sound-bag"
      patch "rehearsal-sound-patch"
      tin "rehearsal-sound-tin"
      shelf "rehearsal-sound-shelf"
      counter "rehearsal-sound-counter"
      mat "rehearsal-sound-mat"
      floor "rehearsal-sound-floor"
      sheet "rehearsal-sound-sheet")

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.one "owner") hide.id)
             (= (marker.one "kept-at") desk.id)))
(assert (and (marker.allowed? "shift" salma.id)
             (not (marker.allowed? "take" salma.id))))
(assert (and (= (get desk.fields "access") "public")
             (= (get (get desk.slots "shelf") "access") "keeper")
             (= (desk.one "building") hide.id)))
(assert (and (= (get salma.fields "pronouns") "she")
             (= (get fia.fields "pronouns") "she")
             (= (get beni.fields "pronouns") "he")))
(assert (and (= (road.attribute "access") "open")
             (= (hide.one "street") road.id)
             (= (get hide.fields "access") "public")))

(setv entry-room road.id
      anchor-facts #("kingfisher-bird-hide-sighting-desk-location-marker"
                     "kingfisher-bird-hide"
                     "kingfisher-bird-hide-sighting-desk"
                     "leat-road"
                     "salma-saab"
                     "fia-saab"
                     "beni-saab"))

(defn marker-place [w] (at-item w marker.id))
(defn tin-place [w] (at-item w tin))
(defn sheet-place [w] (at-item w sheet))
(defn salma-place [w] (at-item w salma.id))

(defn sound-state [w]
  (cond
    (in "test-tin" w.story)
      "The visitor moved the tin back and forth after it fell. It made the same dry rattle Fia had heard."
    (in "miss-tin" w.story)
      "Beni missed the tin, and it rattled across the patch. Fia heard a sound like wings."
    True
      "A small rattle has interrupted Fia's lines. Its source has not been tested."))

(defn rehearsal-state [w]
  (cond
    (in "marker-end" w.story)
      "Fia has tried her lines with a pause for the tin. The desk marker is on the counter."
    (in "paper-end" w.story)
      "Fia has tried her lines with the sheet on the counter and a pause for the tin."
    (in "marker-reading" w.story)
      "Fia has tried a pause while the marker is on the counter."
    (in "paper-reading" w.story)
      "Fia has tried a pause while her sheet is on the counter."
    (in "choose-marker" w.story)
      "Fia chose to use the desk marker, but the choice did not move it."
    (in "choose-paper" w.story)
      "Fia chose to use her sheet, but the choice did not move it."
    (in "try-pause" w.story)
      "Fia has tried a silent cue for a pause. She has not chosen how to set up the reading."
    True
      "Fia wants to practise a short reading and be heard without shouting."))

(defn choice-state [w]
  (cond
    (in "set-marker" w.story)
      "Salma moved the wooden marker from the high shelf to the counter."
    (in "set-paper" w.story)
      "The visitor moved Fia's sheet to the counter. The marker remains on its high shelf."
    (in "choose-marker" w.story)
      "Fia chose the marker. Salma has not moved it yet."
    (in "choose-paper" w.story)
      "Fia chose the sheet. The visitor has not moved it yet."
    True
      "There is no choice yet about the counter."))

(setv story-type
  (connected-story
    "Fia and the Tin's Small Voice"
    road.id
    "A dry rattle cuts across Fia's first line on Leat Road. A small tin is rocking on Beni's bag, and he is reaching for it a little too late. Fia has a folded sheet in her hand. Salma looks from the tin to Fia, waiting to hear whether she will start again."
    "Help Fia make the interruption part of her rehearsal, then try one of two ways to set up her reading."
    {"marker-end" #("marker-reading" "The reading is ready for an audience.")
     "paper-end" #("paper-reading" "The reading is ready for an audience.")}
    #(
      (Beat "fia-hope" "hear-hope" fia.id
        "Fia holds her folded sheet against her coat. ‘I want to read at the hide, but I don't want to shout,’ she says. She tries her first line again, softly, and the tin gives another little rattle. Beni makes a face at it. ‘I only meant to keep your sheet from blowing away,’ he says, reaching down."
        "Fia wants a reading that can be heard without shouting."
        :pattern "ask ?thing about her lines")

      (Beat "miss-tin" "miss-catch" beni.id
        "You point to the rocking tin. Beni tries to catch it before it falls, but his fingers close on the edge of his bag instead. The tin rolls onto a clear patch of paving with a dry, quick rattle. Fia stops halfway through a word. ‘Was that wings?’ she asks. Beni looks at his empty hand."
        "Beni missed the tin, which rolled onto the paving."
        :after #("fia-hope")
        :reveal #(#(tin patch))
        :pattern "try the catch with ?thing")

      (Beat "first-hearing" "hear-first" fia.id
        "Fia turns toward the reeds beyond the road. ‘For a moment I thought something small had taken flight,’ she says. Salma heard a rattle too, though she did not see a bird. Beni points at the tin on the paving. Fia is not sure it could make quite that sound, and asks if they can hear it again."
        "Fia describes what she heard without claiming to have seen a bird."
        :after #("miss-tin")
        :pattern "ask ?thing what she heard")

      (Beat "test-tin" "rock-tin" tin
        "You move the tin gently back and forth against the paving. Its loose lid skips against the rim: a dry rattle, then a short click. Fia's eyes grow wide. ‘That was it! I gave a tin wings.’ Beni laughs, then lowers his voice as she repeats the sound with her mouth. Salma asks her to save that surprise for the reading."
        "The visitor tested the tin, and Fia recognized the rattle."
        :after #("first-hearing")
        :pattern "rock ?thing for a sound")

      (Beat "to-hide" "escort-hide" salma.id
        "Salma opens the hide and asks the others to bring the rehearsal inside. Beni picks up the tin and sets it on a little mat by the Sighting Desk. Fia follows with her sheet. ‘We can use the sound instead of racing it,’ Salma says. She holds the door for you; the road is still bright behind her."
        "Salma opened the hide; the group and tin moved inside."
        :after #("test-tin")
        :reveal #(#(salma.id hide.id) #(fia.id hide.id) #(beni.id hide.id) #(tin mat))
        :pattern "follow the rehearsal with ?thing")

      (Beat "desk-plan" "hear-desk" salma.id
        "At the Sighting Desk, Salma points out a plain wooden marker on the high keeper shelf. It belongs to the hide, and she can shift it. The counter below is public. ‘I could set the marker there for the reading, or Fia could use her sheet there instead,’ she says. She leaves the marker on the shelf while Fia thinks."
        "Salma offered two ways to use the desk without moving the marker yet."
        :after #("to-hide")
        :pattern "ask ?thing about the desk")

      (Beat "open-sheet" "spread-lines" fia.id
        "Fia unfolds her sheet beside the tin and lays it on the mat. The folds rise a little in the still air. ‘My first line is about listening,’ she says, pressing one corner flat. ‘I was going to say it all at once.’ Beni leans closer to read, then waits for her to begin rather than reading over her shoulder."
        "Fia placed her unfolded sheet on the mat."
        :after #("desk-plan")
        :reveal #(#(sheet mat))
        :pattern "spread the lines with ?thing")

      (Beat "try-pause" "signal-pause" fia.id
        "You lift one hand as Fia begins. Beni gives the tin a small rattle, and she stops when she sees your hand. After the click ends, you lower it. Fia finishes the line without raising her voice. ‘I thought stopping would make me forget,’ she says. ‘It gave me time to hear the end of it instead.’"
        "The visitor gave Fia a visible cue to pause and continue."
        :after #("open-sheet")
        :pattern "signal a pause to ?thing")

      (Beat "compare-plans" "weigh-plans" fia.id
        "Fia looks from the mat to the counter. With the marker there, Salma could show the audience where the desk is while Fia speaks from the mat. With the sheet there, Fia could stand at the desk and read from it. ‘I like both,’ she says. ‘Will you help me choose which one to try today?’"
        "Fia compared two different positions for her reading."
        :after #("try-pause")
        :pattern "weigh the reading places with ?thing")

      (Beat "choose-marker" "choose-marker" fia.id
        "You suggest using the wooden marker. Fia nods. ‘Then the desk can have its own quiet part,’ she says. She plans to read beside the mat while Salma points out the marker on the counter. Salma reaches toward the high shelf, but waits for a word from you before moving anything. The sheet stays where Fia laid it."
        "Fia chose the marker plan; nothing moved with the choice."
        :after #("compare-plans") :group "reading-choice"
        :pattern "choose the marker plan with ?thing")

      (Beat "set-marker" "set-marker" salma.id
        "At your request, Salma takes the oval wooden marker from its high shelf and sets it on the public counter. Its plain brown face catches the soft light without a shine. She turns it so everyone at the desk can see it. Fia stands by her sheet and tries pointing to the counter without covering the marker."
        "Salma moved the actual marker from the shelf to the counter."
        :after #("choose-marker")
        :reveal #(#(marker.id counter))
        :pattern "ask ?thing to set the marker")

      (Beat "marker-cue" "cue-marker" beni.id
        "You ask Beni for the little sound while Salma points to the marker. He touches the tin's lid, making one brief rattle. You give Fia the raised-hand cue; she waits and looks toward the counter. When you lower your hand, she points too. ‘Now I know where to look,’ she says, and lets her arm fall comfortably."
        "The visitor signaled Fia while Beni made a brief rattle."
        :after #("set-marker")
        :pattern "cue the marker reading with ?thing")

      (Beat "marker-reading" "read-marker" fia.id
        "Fia reads from beside the mat. When the tin rattles, she stops at your raised hand and looks toward Salma's marker on the counter. The click ends; she takes a breath and finishes the line. Beni, her audience for this try, points to the desk when she does. ‘I heard the little sound as well as you,’ he says."
        "Fia tried the marker reading with Beni listening."
        :after #("marker-cue")
        :pattern "invite the marker reading from ?thing")

      (Beat "marker-end" "finish-marker" salma.id
        "Salma leaves the marker visible on the counter while Fia considers her next line. Beni rests his hands beside the tin instead of touching its lid. Fia asks him whether he wants the sound again; he gives her a quick nod. Salma smiles at the tin. ‘It has a very small voice for a tin so sure of itself,’ she says."
        "The marker remains on the counter for Fia's reading."
        :after #("marker-reading")
        :pattern "finish the marker rehearsal with ?thing")

      (Beat "choose-paper" "choose-paper" fia.id
        "You suggest using the sheet at the counter. Fia smiles. ‘Then I can see my words and the audience at the same time.’ Salma agrees to leave the marker on its high shelf. Fia points to an open place on the counter, but the sheet is still on the mat. She asks you to carry it there for her."
        "Fia chose the sheet plan; nothing moved with the choice."
        :after #("compare-plans") :group "reading-choice"
        :pattern "choose the sheet plan with ?thing")

      (Beat "set-paper" "set-paper" sheet
        "You lift Fia's sheet from the mat and place it on the counter where she pointed. The folds spring up, and she smooths them with her palm. From here she can look over the top at Beni. Salma leaves the plain wooden marker on the high shelf; she has not brought it down for this try."
        "The visitor moved Fia's actual sheet from the mat to the counter."
        :after #("choose-paper")
        :reveal #(#(sheet counter))
        :pattern "place ?thing for the reading")

      (Beat "shift-tin" "shift-tin" beni.id
        "Beni picks up the tin from the mat and sets it on a clear patch of floor a little way from the desk. ‘If I sit here, I can hear you without looking down at your sheet,’ he says. He taps the lid once. Fia can see him from the counter, and the small rattle reaches her there."
        "Beni moved the tin from the mat to the floor."
        :after #("set-paper")
        :reveal #(#(tin floor))
        :pattern "arrange the tin with ?thing")

      (Beat "paper-reading" "read-paper" fia.id
        "Fia reads from the counter, looking up at Beni between her lines. He gives the tin a quick rattle. You raise your hand, and she waits until the sound ends before going on. This time Beni keeps his eyes on her face. ‘I heard that last word,’ he says. Fia grins and lets the corner of the sheet curl up."
        "Fia tried the counter reading with Beni listening."
        :after #("shift-tin")
        :pattern "invite the sheet reading from ?thing")

      (Beat "paper-end" "finish-paper" salma.id
        "Fia leaves her sheet on the counter and asks Beni to listen once more. He settles beside the tin on the floor, ready to give it a little rattle. Salma looks at Fia, then at the tin, and puts a finger against her own lips. ‘I think the tin wants the last word,’ she says quietly."
        "The sheet remains on the counter for Fia's reading."
        :after #("paper-reading")
        :pattern "finish the sheet rehearsal with ?thing")

      (Beat "catch-memory" "recall-catch" beni.id
        "Beni holds up the hand that missed the tin earlier. ‘I was so sure I could catch it that I caught the bag instead.’ He closes his fingers slowly to show you. ‘A very fine catch, if the bag had been falling.’ Fia laughs. Beni says he had not expected the tin to sound so much like wings."
        "Beni remembers his missed catch and the sound that followed."
        :after #("miss-tin")
        :pattern "ask ?thing about his catch")

      (Beat "marker-detail" "hear-marker" salma.id
        "Salma describes the marker as a light, oval piece of wood with a plain face and rounded edge. ‘It marks the Sighting Desk's place,’ she says. ‘There isn't a bird picture on it.’ Fia says that makes it a good thing to point out aloud. Salma agrees that a listener might need words as well as a view."
        "Salma described the plain wooden desk marker."
        :after #("desk-plan")
        :pattern "ask ?thing about the wooden marker")

      (Beat "fia-listener" "hear-listener" fia.id
        "Fia says she likes watching a listener's face while she reads. ‘If someone looks away, I used to think I'd lost them,’ she says. ‘But Beni looked down when he heard the tin. He was still listening.’ Beni says he also likes seeing where a sound comes from. Fia tries turning her head while keeping her place in the line."
        "Fia described what she notices about a listener."
        :after #("try-pause")
        :pattern "ask ?thing about her listener")
    )
    :rooms [road.id hide.id]
    :cast {salma.id road.id fia.id road.id beni.id road.id}
    :props {marker.id shelf
            bag road.id patch road.id tin bag
            shelf hide.id counter hide.id mat hide.id floor hide.id
            sheet fia.id}
    :local {
      bag (Entity "feature" "Beni's bag" #("bag")
            "Beni's bag rests beside the public path.")
      patch (Entity "feature" "the paving patch" #("patch")
              "A clear patch of paving beside the path.")
      tin (Entity "feature" "the small tin" #("tin")
            "A small tin with a loose lid.")
      shelf (Entity "feature" "the high shelf" #("shelf")
              "The high keeper shelf at the Sighting Desk.")
      counter (Entity "feature" "the desk counter" #("counter")
                "The public counter at the Sighting Desk.")
      mat (Entity "feature" "the rehearsal mat" #("mat")
            "A small mat beside the Sighting Desk.")
      floor (Entity "feature" "the clear floor" #("floor")
              "A clear patch of tile a little way from the desk.")
      sheet (Entity "feature" "Fia's sheet" #("sheet" "lines")
              "Fia's sheet has a short reading on it.")}
    :fixtures [marker.id bag patch tin shelf counter mat floor sheet]
    :open-holders {bag "on" patch "on" counter "on" mat "on" floor "on"}
    :aliases {salma.id #("salma") fia.id #("fia") beni.id #("beni")
              hide.id #("hide") marker.id #("marker" "desk marker")}
    :answers {"where is the marker" marker-place
              "where is the tin" tin-place
              "where is the sheet" sheet-place
              "where is salma" salma-place
              "what made the sound" sound-state
              "how is the rehearsal going" rehearsal-state
              "what happened to the choice" choice-state}
    :village v))

(setv common
  #("ask fia about her lines"
    "where is the tin"
    "try the catch with beni"
    "where is the tin"
    "ask fia what she heard"
    "rock tin for a sound"
    "where is salma"
    "where is the tin"
    "follow the rehearsal with salma"
    "where is salma"
    "where is the tin"
    "go to kingfisher bird hide"
    "ask salma about the desk"
    "where is the sheet"
    "spread the lines with fia"
    "where is the sheet"
    "signal a pause to fia"
    "weigh the reading places with fia"))

(setv walkthroughs
  {"marker-end"
    (+ common
      #("choose the marker plan with fia"
        "what happened to the choice"
        "where is the marker"
        "ask salma to set the marker"
        "where is the marker"
        "cue the marker reading with beni"
        "invite the marker reading from fia"
        "finish the marker rehearsal with salma"))
   "paper-end"
    (+ common
      #("choose the sheet plan with fia"
        "what happened to the choice"
        "where is the sheet"
        "place sheet for the reading"
        "where is the sheet"
        "where is the tin"
        "arrange the tin with beni"
        "where is the tin"
        "invite the sheet reading from fia"
        "finish the sheet rehearsal with salma"))})

(setv optional-walkthroughs
  {"marker-end"
    (+ common
      #("ask beni about his catch"
        "ask salma about the wooden marker"
        "ask fia about her listener"
        "choose the marker plan with fia"
        "where is the marker"
        "ask salma to set the marker"
        "where is the marker"
        "cue the marker reading with beni"
        "invite the marker reading from fia"
        "finish the marker rehearsal with salma"))
   "paper-end"
    (+ common
      #("choose the sheet plan with fia"
        "where is the sheet"
        "place sheet for the reading"
        "where is the sheet"
        "where is the tin"
        "arrange the tin with beni"
        "where is the tin"
        "ask beni about his catch"
        "ask salma about the wooden marker"
        "ask fia about her listener"
        "invite the sheet reading from fia"
        "finish the sheet rehearsal with salma"))})
