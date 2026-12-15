"The Wave and the Turn"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      table (village.fact "birchfield-reading-room-quiet-table") library (village.one table.id "building")
      marker (village.fact "birchfield-reading-room-quiet-table-place-marker") steps (village.fact "birchfield-reading-room-reading-steps")
      iona (village.one library.id "stewards") lee (village.fact "lee-bell") oona (village.fact "oona-bell")
      walk (village.one library.id "street") rise (village.fact "kite-rise"))
(assert (= "public" (get table.fields "access") (get steps.fields "access")))
(assert (= "outside" (get steps.fields "setting")))
(assert (= library.id (steps.one "building") (marker.one "owner")))
(assert (= (get (village.initial-placement marker.id) 0) table.id))
(assert (library.allowed? "manage" iona.id))
(assert (marker.allowed? "shift" iona.id))
(assert (in oona.id (lee.targets "sibling")))
(assert (in iona.id (oona.targets "parent")))
(assert (in rise.id (walk.targets "joins")))
(defn story-answer [w]
  (cond (in "finish-silent" w.story) "The children kept a silent wave-pause-turn sequence for another viewer." (in "finish-voice" w.story) "The children kept a spoken two-line version for the outdoor steps." (in "choose-silent" w.story) "The children chose a silent performance at the Quiet Table." (in "choose-voice" w.story) "The children chose a speaking performance on the Reading Steps." True "The children have not chosen a performance."))
(defn turn-answer [w]
  (cond (in "test-turn" w.story) "Iona saw the wave, then the boat turn toward the shore." True "The turning signal has not been tested."))
(defn marker-answer [w]
  (cond (in "ask-marker" w.story) "Iona kept the table’s place marker separate from the drawing." True "The table marker remains at its usual place."))
(defn cue-answer [w]
  (cond (in "ask-cue" w.story) "Lee will leave Oona’s spoken turn back cue as her own line." True "Oona’s spoken cue has not been practiced."))

(setv story-type
 (connected-story "The Wave and the Turn" table.id
 "At the Quiet Table in Birchfield Reading Room, Lee and Oona want to perform a story about a boat turning back at a wave. Iona is watching while other people read. The children can make the turn visible without speaking here, or use voices on the public Reading Steps outside."
 "Test the turning signal and choose a performance."
 {"finish-silent" #("finish-silent" "A silent wave-pause-turn performance remains at the table.") "finish-voice" #("finish-voice" "A spoken two-line performance is practiced on the steps.")}
 #(
  (Beat "ask-iona" "ask-iona" iona.id
   "Iona is helping Lee and Oona prepare a small story at the Quiet Table. ‘Other people are reading here,’ she says. ‘You may try a silent version at this table or take the speaking version to the Reading Steps outside. We can't rehearse loud voices beside the readers.’ Lee asks whether a silent story still counts as a performance. Iona says the audience gets to answer that after seeing it, and offers to watch one trial."
   "Iona offered a silent table version or a speaking version on the public Reading Steps." :pattern "ask ?thing about the story")
  (Beat "ask-lee" "ask-lee" lee.id
   "Lee shows a drawing of a boat, a wave and a shore. ‘I want the audience to know when the boat turns back,’ they say. ‘If I speak, I can say it. If I don't, I need another way to show the turn.’ Oona points at the wave and turns the page around. Lee says that could work, but wants to test it before choosing. The problem is not simply where to sit: the two versions must tell the same change in different ways."
   "Lee needs the audience to recognize the boat’s turn in either version." :pattern "ask ?thing about the turn" :after #("ask-iona"))
  (Beat "ask-oona" "ask-oona" oona.id
   "Oona holds the drawing at the edge of the table. ‘I can move the wave, or I can say “turn back,”’ she says. ‘Please tell me which job I have before we begin.’ Lee asks if she wants to speak first. Oona says she wants to see whether the movement can be understood. They agree to let Iona watch the silent signal without explaining it in advance, then choose a version with Oona's role clear."
   "Oona offers to move the wave or say the turn and wants her job named beforehand." :pattern "ask ?thing about her part" :after #("ask-lee"))
  (Beat "test-turn" "test-turn" iona.id
   "Oona moves the wave across the drawing and turns the boat to face the shore. Iona watches without being told what it means. ‘The boat went back after the wave,’ she says. Lee asks which part told her. ‘The boat faced the other way. The wave told me when it happened.’ Oona asks if she can pause before moving it, so the audience has time to see. Iona agrees that the pause is part of the story, not a mistake."
   "Iona understood the silent turn from the wave and the boat’s new direction." :pattern "test the silent turn with ?thing" :after #("ask-oona"))
  (Beat "choose-silent" "choose-silent" iona.id
   "The children choose the silent version at the Quiet Table. Iona checks that the book readers still have room, and Oona takes the wave while Lee holds the boat. Lee will turn it toward the shore after Oona moves the wave. No one has to supply a spoken line, but both must leave enough time for the audience to see the change. Iona will watch from a chair without moving the table's place marker."
   "Lee and Oona chose a silent performance at the Quiet Table." :pattern "choose the silent version with ?thing" :after #("test-turn") :group "version")
  (Beat "choose-voice" "choose-voice" iona.id
   "The children choose the speaking version on the Reading Steps. Iona walks outside with Lee and Oona, leaving the quiet table and its marker for the readers. Oona will say ‘turn back’ after Lee describes the wave; Lee will then point the boat toward the shore. The early choice gives Oona a spoken part and gives the children room to use their voices, but they must move the drawing to the steps."
   "Lee and Oona chose the speaking version on the Reading Steps." :pattern "choose the speaking version with ?thing" :after #("test-turn") :group "version" :reveal #(#(iona.id steps.id) #(lee.id steps.id) #(oona.id steps.id)))
  (Beat "try-silent" "try-silent" oona.id
   "Lee holds the boat still. Oona moves the wave, waits, and touches the edge of the shore. Lee turns the boat toward it. Iona points to the shore only after the movement is complete. A reader nearby looks up but can continue reading while the children perform without voices. Oona leaves the wave in its final place so the audience can see where the change happened. Lee says the quiet version gave the turn a little more time."
   "Oona moved the wave and Lee turned the boat silently toward shore." :pattern "perform the silent turn with ?thing" :after #("choose-silent"))
  (Beat "try-voice" "try-voice" oona.id
   "On the Reading Steps, Lee describes the boat reaching the wave. Oona waits for the last word and says, ‘Turn back!’ Lee points the boat toward the shore. Iona repeats what happened: the boat reached the wave, then returned. A passer on the path can hear Oona without the children speaking into the reading room. Oona says she liked knowing exactly when her line began."
   "Oona spoke the turn on the steps after Lee described the wave." :pattern "perform the spoken turn with ?thing" :after #("choose-voice"))
  (Beat "finish-silent" "finish-silent" lee.id
   "Lee leaves the drawing closed at the side of the table and gives the wave piece back to Oona. Iona says the readers can keep their quiet space, and the children can offer the silent version to another viewer. The performance needs an audience that can see the page and a pause long enough to follow the movement. Lee writes a small reminder on their own scrap: wave, pause, turn."
   "The children kept a silent wave-pause-turn sequence for another viewer." :pattern "finish the silent story with ?thing" :after #("try-silent") :group "ending")
  (Beat "finish-voice" "finish-voice" lee.id
   "Lee closes the drawing and Oona keeps her spoken cue: ‘turn back.’ Iona leads them back toward the entrance after the passer has moved on. The quiet table remains available for reading. The speaking version can be heard without watching every movement, but it needs an outside place where the children's voices do not disturb the room. Lee writes the order of the two lines on their own scrap."
   "The children kept a spoken two-line version for the outdoor steps." :pattern "finish the spoken story with ?thing" :after #("try-voice") :group "ending")
  (Beat "ask-marker" "ask-marker" iona.id
   "You ask whether the children can use the Quiet Table place marker to hold the drawing. Iona says the marker belongs to the reading room and tells people which place is which. She can shift it if necessary, but it should remain where a reader expects it. Lee offers to hold the page instead. Oona practices moving the wave without touching the marker. They return the table to its normal use while they decide."
   "Iona kept the table’s place marker separate from the children’s drawing." :pattern "ask ?thing about the marker" :after #("ask-iona"))
  (Beat "ask-pause" "ask-pause" oona.id
   "Oona moves the wave too quickly for you to see the boat turn. You tell her what you saw instead of guessing what she meant. She repeats the movement and pauses at the far edge. Now you can point to the wave before Lee turns the boat. ‘That pause is my part too,’ Oona says. Lee agrees not to turn the boat until she has stopped moving the wave. They return the pieces to the start without choosing the final version."
   "Oona and Lee practiced a pause between the wave and the boat’s turn." :pattern "ask ?thing to practice the pause" :after #("ask-oona"))
  (Beat "ask-reader" "ask-reader" iona.id
   "Iona asks a reader at the next table whether the quiet trial has left enough space. The reader says the movement is fine as long as the children keep the papers on their own table. Iona repeats that to Lee and Oona. Lee moves their elbow inward and checks that the page still opens. The reader has not agreed to listen to a spoken rehearsal; the answer concerns only the quiet movement at this place."
   "Iona checked that the quiet page movement leaves the nearby reader enough room." :pattern "ask ?thing about the reader" :after #("test-turn"))
  (Beat "ask-cue" "ask-cue" lee.id
   "Lee tries describing the wave and stops before the words ‘turn back.’ Oona says them once, then asks Lee not to say them with her. ‘I want a line that is mine,’ she explains. Lee agrees to leave a space after the wave and wait for her voice before turning the boat. Iona says the handoff will be easier for an audience to follow if the children do not speak over one another."
   "Lee agreed to leave Oona’s spoken cue as her own line." :pattern "ask ?thing about the spoken cue" :after #("test-turn"))
  (Beat "ask-view" "ask-view" oona.id
   "You sit where Iona watched and ask Oona to hold the wave at the edge of the page. From there your view of the boat is blocked by her hand. She moves her fingers to the lower corner and the whole boat appears. ‘I can still move it from here,’ she says. Lee turns the boat without pulling the page away. They have improved the silent signal without deciding whether the final story will be silent."
   "Oona found a grip that leaves the boat visible during the wave movement." :pattern "ask ?thing about the audience view" :after #("test-turn"))
  (Beat "ask-stairs" "ask-stairs" iona.id
   "Iona describes the Reading Steps outside. They are public and open to the street, so the children can speak there while leaving room for people to enter the library. She asks Lee to keep the drawing in hand rather than attach it to a fixture. Oona practices saying her cue once at a level Iona can hear without shouting. The group will check the entrance again if they choose the steps and a passer arrives."
   "Iona offered the public Reading Steps for speech while keeping the entrance clear." :pattern "ask ?thing about the reading steps" :after #("test-turn"))
  (Beat "ask-return" "ask-return" lee.id
   "You ask what happens to the little wave after the story. Lee says it belongs to Oona, who cut it from her own scrap. Oona asks for it back whether she moves it silently or says the line outside. Lee agrees and practices passing it by the plain edge. Iona says a return can be part of a performance's ending: the audience sees that the players are finished, and Oona keeps control of her own piece."
   "Lee will return Oona’s wave piece after either version." :pattern "ask ?thing about the wave afterward" :after #("test-turn"))
  (Beat "ask-another" "ask-another" oona.id
   "Oona asks if a person who misses the movement may ask to see it again. Lee says yes, if the readers still have their quiet place. For the spoken version, Oona can repeat her line outside. Iona suggests asking what the visitor missed rather than starting the whole story again without warning. Oona likes that she can repeat the wave alone. The group keeps both options open until they choose the version to rehearse."
   "Oona can repeat her own part when a visitor asks, without restarting the whole story." :pattern "ask ?thing about another viewer" :after #("test-turn")))
 :rooms [table.id library.id steps.id walk.id rise.id]
 :cast {iona.id table.id lee.id table.id oona.id table.id}
 :props {marker.id None}
 :local {}
 :fixtures [marker.id]
 :aliases {iona.id #("iona") lee.id #("lee") oona.id #("oona") steps.id #("reading steps" "steps")}
 :answers {"story" story-answer "turn" turn-answer "marker" marker-answer "cue" cue-answer}
 :village village))
(setv entry-room table.id anchor-facts #("birchfield-reading-room-quiet-table" "birchfield-reading-room" "birchfield-reading-room-quiet-table-place-marker" "birchfield-reading-room-reading-steps" "iona-bell" "lee-bell" "oona-bell" "birch-walk")
 walkthroughs {"finish-silent" #("ask iona about the story" "ask lee about the turn" "ask oona about her part" "test the silent turn with iona" "choose the silent version with iona" "perform the silent turn with oona" "finish the silent story with lee") "finish-voice" #("ask iona about the story" "ask lee about the turn" "ask oona about her part" "test the silent turn with iona" "choose the speaking version with iona" "go to birchfield reading room" "go to birch walk" "go to reading steps" "perform the spoken turn with oona" "finish the spoken story with lee")})
(setv optional-walkthroughs {"finish-voice" #("ask iona about the story" "ask iona about the marker" "ask lee about the turn" "ask oona about her part" "ask oona to practice the pause" "test the silent turn with iona" "ask iona about the reader" "ask lee about the spoken cue" "ask oona about the audience view" "ask iona about the reading steps" "ask lee about the wave afterward" "ask oona about another viewer" "choose the speaking version with iona" "go to birchfield reading room" "go to birch walk" "go to reading steps" "perform the spoken turn with oona" "finish the spoken story with lee")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
