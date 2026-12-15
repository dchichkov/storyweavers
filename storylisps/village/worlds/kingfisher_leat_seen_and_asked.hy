"What We See, What We Ask"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) road (v.fact "leat-road") way (v.fact "kingfisher-way") willow (v.fact "willow-run") niall (v.fact "niall-price") liv (v.fact "liv-aster") mo (v.fact "mo-aster") board "leat-question-board" seen "leat-seen-place" asked "leat-asked-place" tray "leat-question-tray" picture "leat-liv-imagined-bird" seen-card "leat-seen-card" question-card "leat-question-card" note "leat-question-note")
(assert (in way.id (road.targets "joins")))
(assert (in willow.id (road.targets "joins")))
(assert (= liv.id (mo.one "parent")))
(defn content-answer [w]
 (cond (and (in "place-seen" w.story) (in "read-copy" w.story)) "The seen card reports two sighting moments with a dark bird and two white side bars; individual count and species remain unknown."
       (and (in "place-question" w.story) (in "read-copy" w.story)) "The question card asks whether the watchers saw one bird or two across both moments; the signed record does not answer that."
       (in "place-seen" w.story) "The seen card describes white bars in Liv's imagined bird picture. It does not claim a bird outside was seen."
       (in "place-question" w.story) "The question card asks what kind of bird Liv imagined. Her picture alone does not establish a species."
       True "Neither display card has been placed on the board yet."))
(defn picture-answer [w] "Liv made the local picture as an imagined bird. Its marks can be described as marks in a picture, not as proof of a live sighting.")
(defn limit-answer [w] "A description of visible marks is different from an answer about a hidden individual or species. An open question should remain a question until evidence answers it.")
(setv story-type (connected-story "What We See, What We Ask" road.id
 "On public Leat Road, Niall and Liv are helping Mo make a small board with two places: one for something visible and one for a question. Liv has drawn an imagined dark bird with two white side bars. Mo wants to write what kind of bird it is, but Liv says she made it up. They can display a checked description or an open question without turning a picture into a sighting."
 "Compare what the picture shows with what it cannot prove, then put one honest card on the board."
 {"finish-seen" #("finish-seen" "The board displays a checked visible description.") "finish-question" #("finish-question" "The board displays an open question rather than an unsupported answer.")}
 #((Beat "ask-niall" "ask-niall" niall.id
  "Niall, a librarian, offers a small public-side board on Leat Road. ‘One place can hold words about what we can see. The other can hold a question we have not answered,’ he says. ‘A picture can be described, but it does not prove a bird outside was seen here.’ He points to the clear public passing space."
  "Niall offered separate places for an observation and a question." :pattern "ask ?thing about the board")
 (Beat "ask-liv" "ask-liv" liv.id
  "Liv shows her own drawing of a dark imagined bird with two white bars on its side. ‘I made up the bird for this example,’ she says. ‘Please don't tell people I saw it outdoors.’ She agrees that Mo may display the drawing during this short activity, and asks for it back afterward."
  "Liv offered an imagined drawing for the activity without claiming a sighting." :pattern "ask ?thing about the picture" :after #("ask-niall") :reveal #(#(picture liv.id)))
 (Beat "ask-mo" "ask-mo" mo.id
  "Mo says the bars make the picture look like a bird in a book. ‘Can I write its name?’ Mo asks. Liv says she did not choose a real species when she drew it. Niall offers two honest things to write: a description of the visible marks in the picture, or a question about what kind of bird Liv imagined."
  "Mo wants a name but agrees the drawing alone does not give one." :pattern "ask ?thing about the bird" :after #("ask-liv"))
 (Beat "prepare" "prepare" niall.id
  "Niall sets a small board beside the public way, leaving the Leat Road path clear. One place is headed SEEN and the other ASK. Liv places her imagined picture on a separate tray; the two blank cards and a note lie beside it. The board is for this local activity, not a sign claiming a bird was observed."
  "Niall prepared separate seen and question places beside the public road." :pattern "prepare the two places with ?thing" :after #("ask-mo") :reveal #(#(board road.id) #(seen board) #(asked board) #(tray road.id) #(picture tray) #(seen-card tray) #(question-card tray) #(note road.id)))
 (Beat "check-picture" "check-picture" mo.id
  "Mo points to the dark body and two white side bars on Liv's picture. Liv confirms those are the marks she drew. Niall asks whether pointing to the picture proves that a bird with those marks was seen outdoors. Mo says no: the group can see the picture, and Liv says she imagined it."
  "Mo checked the visible picture marks without claiming an outdoor sighting." :pattern "check the picture marks with ?thing" :after #("prepare"))
 (Beat "check-question" "check-question" liv.id
  "Liv points to the ASK place. ‘What kind of bird did I imagine?’ is a question someone can ask, but she did not choose a species when drawing. Niall says the question can remain open; putting a question on a card is not the same as writing an answer. Mo agrees to keep the question mark."
  "Liv identified a question the picture does not answer." :pattern "check the open question with ?thing" :after #("check-picture"))
 (Beat "check-board" "check-board" niall.id
  "Niall checks that the SEEN and ASK places are separate and that the public way stays clear. The blank cards can each fit in one place. He asks Mo to name the source before choosing words: the local source is Liv's imagined picture, not an outdoor observation. Liv retains ownership of the drawing."
  "Niall checked the two board places and the local source of the picture." :pattern "check the board places with ?thing" :after #("check-question"))
 (Beat "compare" "compare" mo.id
  "Mo compares two displays. The SEEN card can say the imagined picture has two white side bars, or the ASK card can ask what kind of bird Liv imagined without supplying an answer. Niall says either is useful if it tells the reader what is known. The other place remains empty for this short activity."
  "Mo compared a visible description with an unanswered question." :pattern "compare the two cards with ?thing" :after #("check-board"))
 (Beat "choose-seen" "choose-seen" mo.id
  "Mo chooses to display a description at SEEN. Liv agrees to the words: her imagined dark bird has two white side bars. She asks Niall to write ‘in Liv's picture’ so a reader does not mistake the drawing for an outdoor sighting. The card is still on the tray until the group places it."
  "Mo chose a description of the marks in Liv's imagined picture." :pattern "choose the seen card with ?thing" :after #("compare") :group "choice")
 (Beat "place-seen" "place-seen" niall.id
  "Niall writes ‘Liv's imagined bird picture has two white side bars’ on the seen card and places it at SEEN. Mo points to the same marks on the picture. The ASK place stays empty; no species or outdoor sighting is claimed. Niall records the picture as the source on his note. Liv's drawing remains on the tray until she takes it back."
  "Niall placed the checked picture description at SEEN." :pattern "place the seen card with ?thing" :after #("choose-seen") :reveal #(#(seen-card seen)))
 (Beat "finish-seen" "finish-seen" liv.id
  "Liv reads the seen card, confirms that it names her imagined picture, and takes her drawing back from the tray. The card remains on the board; the other card stays on the tray. Niall's note says the group described visible picture marks rather than claiming a sighting."
  "Liv recovered her picture after the checked description was displayed." :pattern "finish the seen display with ?thing" :after #("place-seen") :group "ending" :reveal #(#(picture liv.id)))
 (Beat "choose-question" "choose-question" mo.id
  "Mo chooses to display the question at ASK. Liv agrees to ‘What kind of bird did Liv imagine?’ with a question mark. Niall says the card will not contain a species name because Liv did not pick one. The card is still on the tray until the group places it."
  "Mo chose to leave the species of the picture as an open question." :pattern "choose the question card with ?thing" :after #("compare") :group "choice")
 (Beat "place-question" "place-question" niall.id
  "Niall writes ‘What kind of bird did Liv imagine?’ on the question card and places it at ASK. Mo points to the question mark. The SEEN place stays empty; the group has not turned the question into a species name or claimed a bird outside was seen. Niall records the picture as the source on his note. Liv's drawing remains on the tray until she takes it back."
  "Niall placed the unanswered picture question at ASK." :pattern "place the question card with ?thing" :after #("choose-question") :reveal #(#(question-card asked)))
 (Beat "finish-question" "finish-question" liv.id
  "Liv reads the question card, confirms that she did not choose a species, and takes her drawing back from the tray. The card remains on the board; the other card stays on the tray. Niall's note says the group left the question open rather than putting a guess forward as fact."
  "Liv recovered her picture after the open question was displayed." :pattern "finish the question display with ?thing" :after #("place-question") :group "ending" :reveal #(#(picture liv.id)))
 (Beat "ask-roads" "ask-roads" niall.id
  "Niall points out that Leat Road joins Kingfisher Way and Willow Run. The small board is at the side and does not block either public route. The group need not claim that the imagined bird was seen at either join; the road is where this description activity takes place."
  "Niall checked the real public joins and kept the board to the side." :pattern "ask ?thing about the road" :after #("prepare"))
 (Beat "ask-ownership" "ask-ownership" liv.id
  "Liv says the drawing is hers and the group may use it for this short board activity. She will take it back at the end. Niall may write a separate description or question, but Liv has not offered the original picture as a gift or as evidence of a bird outside."
  "Liv retained ownership of her imagined picture." :pattern "ask ?thing about keeping the picture" :after #("check-picture"))
 (Beat "ask-seen" "ask-seen" mo.id
  "Mo says the words on the local SEEN card need to say ‘in Liv's picture’. Without that source, a reader might think someone saw a bird outside. Niall agrees that the marks are visible in the picture, while the picture itself does not tell them a species."
  "Mo distinguished visible picture marks from an outdoor sighting." :pattern "ask ?thing about the seen place" :after #("check-board"))
 (Beat "ask-ask" "ask-ask" liv.id
  "Liv says the ASK place is for a question, not a hidden answer. She can leave the species of her imagined bird undecided. Someone may ask her later, but the board should not say she chose a species when she did not."
  "Liv kept the imagined bird's species as an unanswered question." :pattern "ask ?thing about the ask place" :after #("check-question"))
 (Beat "ask-note" "ask-note" niall.id
  "Niall says his note will name the selected card and its source after it is placed. If the group uses Liv's picture, it must say the picture is imagined. He will not record a live sighting merely because the drawing has clear marks."
  "Niall will record the chosen card and its actual source." :pattern "ask ?thing about the note" :after #("compare")))
 :rooms [road.id way.id willow.id] :cast {niall.id road.id liv.id road.id mo.id road.id}
 :props {board None seen None asked None tray None picture None seen-card None question-card None note None}
 :local {board (Entity "feature" "the small question board" #("board") "A board with separate places for a description and a question.") seen (Entity "feature" "the seen place" #("seen place") "The board place for a source-based description.") asked (Entity "feature" "the ask place" #("ask place") "The board place for an unanswered question.") tray (Entity "feature" "the picture tray" #("tray") "A separate tray for the picture and blank cards.") picture (Entity "feature" "Liv's imagined bird picture" #("picture" "drawing") "Liv's own imagined dark bird with two white side bars.") seen-card (Entity "feature" "the seen card" #("seen card") "A card for a checked visible description.") question-card (Entity "feature" "the question card" #("question card") "A card for a question left open.") note (Entity "feature" "Niall's source note" #("note") "A note for the chosen card and its source.")}
 :fixtures [board seen asked tray picture seen-card question-card note] :open-holders {board "on" seen "on" asked "on" tray "on"} :aliases {niall.id #("niall") liv.id #("liv") mo.id #("mo")}
 :answers {"what does the board say" content-answer "what is livs picture" picture-answer "what remains a question" limit-answer} :village v))
(defclass LeatQuestions [story-type]
 (setv import-views {#("kingfisher-desk-two-sightings" "salma-two-bars-record") (ItemView "salma-sighting-copy" (Entity "item" "Salma's signed sighting copy" #("sighting copy" "signed sighting") "Salma's signed copy records one dark bird with two white side bars at each of two moments; individual count and species remain unknown."))}
  beats (+ story-type.beats #((Beat "read-copy" "read-copy" mo.id
   "You show Salma's signed sighting copy to Mo, Liv and Niall. They read that a dark bird with two white side bars was seen at each of two moments; the individual count and species are unknown. Liv distinguishes this actual record from her imagined picture. Mo may use the signed record as the source for either card, without claiming the two moments were the same bird. You keep the copy."
   "Mo read Salma's separate signed record and its limits." :pattern "read the sighting copy with ?thing" :after #("compare") :carry #("salma-sighting-copy"))))
  answers (| story-type.answers {"what did salmas copy add" (fn [w] (if (in "read-copy" w.story) "Salma's signed copy supplies two real sighting moments with matching visible side bars, while leaving species and individual count unknown." "Salma's signed copy has not been used for this board."))}))
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "place-question") (not (in "choose-question" self.story))) "First compare the two cards and let Mo choose the question card.")
      (when (and (= beat.id "place-seen") (not (in "choose-seen" self.story))) "First compare the two cards and let Mo choose the seen card.")
      (.beat-blocker (super) beat)
      (when (and (= beat.id "read-copy") (or (in "choose-seen" self.story) (in "choose-question" self.story))) "Choose the source before Mo chooses a card for the board.")))
 (defn play-beat [self beat]
  (if (and (= beat.id "ask-note") (or (in "place-seen" self.story) (in "place-question" self.story)))
   (.play-beat (super) (beat._replace :reply (if (in "read-copy" self.story) "Niall says the note now names Salma's signed sighting copy as the source. It keeps the individual count and species open." "Niall says the note now names Liv's imagined picture as the source. It does not claim an outdoor sighting.") :reason "Niall identified the source recorded after the card was placed."))
   (if (in "read-copy" self.story)
   (cond (= beat.id "ask-seen") (.play-beat (super) (beat._replace :reply "Mo says the signed copy can support a card describing what Salma and Fia saw in two moments. It must name the copy as the source and leave the individual count open; Liv's drawing is a separate imagined example." :reason "Mo distinguished the signed sighting record from the imagined picture."))
         (= beat.id "ask-ask") (.play-beat (super) (beat._replace :reply "Liv says the signed record leaves open whether the watchers saw one bird or two across both moments. The ASK place can hold that question without giving an answer; her own drawing is separate." :reason "Liv identified the open question in the signed record."))
         (= beat.id "choose-seen") (.play-beat (super) (beat._replace :reply "Mo chooses SEEN using Salma's signed record. Liv agrees to distinguish the two actual sighting moments from her imagined picture. Niall will retain the unknown individual count and species when he writes the card." :reason "Mo chose a description sourced to Salma's two sightings."))
         (= beat.id "place-seen") (.play-beat (super) (beat._replace :reply "Niall writes ‘Salma's record: a dark bird with two white side bars was seen at each of two moments; one or two individuals unknown’ and places the card at SEEN. Mo checks the signed copy. Niall writes its source on the note. The ASK place stays empty; no species is named. The visitor keeps the copy and Liv's imagined drawing stays on the tray." :reason "The seen card displays the limited details from Salma's signed record."))
         (= beat.id "finish-seen") (.play-beat (super) (beat._replace :reply "Liv reads the seen card and checks that it names Salma's two sighting moments without choosing an individual count. She takes her imagined picture back. Niall's note records the signed sighting copy as the source; the visitor keeps that copy." :reason "The seen card displays the real record with its uncertainty."))
         (= beat.id "choose-question") (.play-beat (super) (beat._replace :reply "Mo chooses ASK using Salma's signed record: ‘Were the two sightings one bird or two?’ Liv agrees it is a question because the hidden interval was not observed. Niall will keep the question mark and will not supply an answer." :reason "Mo chose an identity question grounded in Salma's record."))
         (= beat.id "place-question") (.play-beat (super) (beat._replace :reply "Niall writes ‘Salma's two sighting moments: one bird or two?’ on the question card and places it at ASK. Mo checks that the signed record leaves this unanswered. Niall writes its source on the note. The SEEN place stays empty; the visitor keeps the copy and Liv's imagined picture stays on the tray." :reason "The question card asks about the unresolved individual count in Salma's record."))
         (= beat.id "finish-question") (.play-beat (super) (beat._replace :reply "Liv reads the question card and confirms that Salma's record does not settle the individual count. She takes her imagined picture back. Niall's note records the signed sighting copy as the source; the visitor keeps that copy." :reason "The question card preserves the open identity question from the real record."))
         (= beat.id "ask-note") (.play-beat (super) (beat._replace :reply "Niall says the note will name Salma's signed sighting copy as the source for the chosen card. Liv's imagined picture remains a separate example; neither source proves the individual count." :reason "Niall distinguished the signed sighting source from the imagined picture."))
         True (.play-beat (super) beat))
   (.play-beat (super) beat))))
 (defn description [self item]
  (cond (= item seen) (if (in "place-seen" self.story) "The SEEN place holds the checked description card." "The SEEN place is empty.")
        (= item asked) (if (in "place-question" self.story) "The ASK place holds the open question card." "The ASK place is empty.")
        (= item seen-card) (cond (and (in "place-seen" self.story) (in "read-copy" self.story)) "The card reports Salma's two sighting moments: a dark bird with two white side bars at each; individual count unknown."
                                  (in "place-seen" self.story) "The card says Liv's imagined bird picture has two white side bars."
                                  True "The seen card is blank on the tray.")
        (= item question-card) (cond (and (in "place-question" self.story) (in "read-copy" self.story)) "The card asks whether Salma's two sighting moments were one bird or two."
                                      (in "place-question" self.story) "The card asks what kind of bird Liv imagined."
                                      True "The question card is blank on the tray.")
        (= item note) (cond (and (or (in "place-seen" self.story) (in "place-question" self.story)) (in "read-copy" self.story)) "Niall's note names Salma's signed sighting copy as the source and leaves individual count and species unknown."
                            (in "place-seen" self.story) "Niall's note says the visible marks are in Liv's imagined picture."
                            (in "place-question" self.story) "Niall's note says the question concerns Liv's imagined picture, not an outdoor sighting."
                            True "Niall's note is ready for the chosen card and source.")
        True (.description (super) item))))
(setv story-type LeatQuestions entry-room road.id anchor-facts #("leat-road" "kingfisher-way" "willow-run" "niall-price" "liv-aster" "mo-aster")
 walkthroughs {"finish-seen" #("ask niall about the board" "ask liv about the picture" "ask mo about the bird" "prepare the two places with niall" "check the picture marks with mo" "check the open question with liv" "check the board places with niall" "compare the two cards with mo" "choose the seen card with mo" "place the seen card with niall" "finish the seen display with liv")
 "finish-question" #("ask niall about the board" "ask liv about the picture" "ask mo about the bird" "prepare the two places with niall" "check the picture marks with mo" "check the open question with liv" "check the board places with niall" "compare the two cards with mo" "choose the question card with mo" "place the question card with niall" "finish the question display with liv")})
(setv optional-walkthroughs {"finish-seen" #("ask niall about the board" "ask liv about the picture" "ask mo about the bird" "prepare the two places with niall" "ask niall about the road" "check the picture marks with mo" "ask liv about keeping the picture" "check the open question with liv" "ask liv about the ask place" "check the board places with niall" "ask mo about the seen place" "compare the two cards with mo" "ask niall about the note" "choose the seen card with mo" "place the seen card with niall" "finish the seen display with liv")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
