"A Page for Seed"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      seed (village.fact "dovecote-seed") cup (village.fact "dovecote-seed-seed-cup") tari (village.one seed.id "owner")
      home (village.one seed.id "home") ivo (village.fact "ivo-daw") dove (village.one home.id "street")
      spinney (village.fact "church-spinney"))
(assert (= "canary" (get seed.fields "species")))
(assert (= tari.id (cup.one "owner")))
(assert (= seed.id (cup.one "used-with")))
(assert (= (village.initial-placement cup.id) #(home.id "feeding-mat")))
(assert (cup.allowed? "shift" tari.id))
(assert (not (cup.allowed? "take" ivo.id)))
(assert (in spinney.id (dove.targets "joins")))
(defn page-answer [w]
  (cond (in "finish-sound" w.story) "Ivo kept a tap-and-pause page for the neighbor’s book." (in "finish-shape" w.story) "Ivo kept a looking page showing Seed’s outline beside the cup." (in "choose-sound" w.story) "Tari chose a listening page with one tap and a pause." (in "choose-shape" w.story) "Tari chose a looking page with the outline beside the cup." True "Tari has not chosen a page."))
(defn seed-answer [w]
  (cond (in "ask-visit" w.story) "Seed remains inside Tari’s private home; Ivo waits on the public path." True "Seed is at home."))
(defn cup-answer [w]
  (cond (in "ask-cup-owner" w.story) "Tari returned Seed’s cup to its feeding mat." True "Seed’s cup remains at home."))
(defn sound-answer [w]
  (cond (in "ask-sound" w.story) "Tari heard one short note and did not claim to know its meaning." True "The group has not discussed the note."))

(setv story-type
 (connected-story "A Page for Seed" dove.id
 "On Dove Street, Tari wants to make one page for a neighbor's picture book about Seed's ordinary morning. Ivo can help from the public path. Seed remains in Tari's private home; Tari will make any observation and handle Seed's own cup herself."
 "Choose a listening page or a looking page without asking Seed to perform."
 {"finish-sound" #("finish-sound" "Ivo keeps a tap-and-pause page.") "finish-shape" #("finish-shape" "Ivo keeps a looking page with Seed’s outline.")}
 #(
  (Beat "ask-tari" "ask-tari" tari.id
   "Tari is outside her home on Dove Street with a page for a neighbor's picture book. ‘I want to show Seed's ordinary morning without asking the bird to perform,’ she says. ‘Seed stays in the familiar place indoors. I can listen for a short sound, or look at the shape of the bird beside the seed cup. We have time to prepare one page today.’ Ivo can wait on the public path and help choose what a future reader will understand."
   "Tari offers a listening page or a looking page based on Seed’s ordinary morning." :pattern "ask ?thing about seed")
  (Beat "ask-ivo" "ask-ivo" ivo.id
   "Ivo asks whether a quiet bird means the sound page has failed. Tari says no: a pause is something they can record, and Seed should not be made to sing on request. Ivo suggests drawing a blank line after the sound so a reader knows the listening ended. Tari likes that. For the looking page, Ivo wants a clear shape that a reader can find without needing to hear. The two pages would invite different kinds of attention."
   "Ivo accepts a quiet pause as part of listening and offers a separate visual idea." :pattern "ask ?thing about the page" :after #("ask-tari"))
  (Beat "check-cup" "check-cup" tari.id
   "Tari brings the seed cup to the threshold herself, then returns it to the feeding mat where it belongs. The cup belongs to her and is used for Seed; Ivo does not take it. ‘This is part of the morning, not a tool for making a sound,’ she says. You ask whether the drawing must show food inside. Tari says she can show the cup beside the familiar place without asking the bird to eat for a picture. The player remains on the public path."
   "Tari showed and returned Seed’s cup without making feeding into a performance." :pattern "ask ?thing about the seed cup" :after #("ask-ivo"))
  (Beat "test-choice" "test-choice" tari.id
   "Tari pauses at her doorway. From there she can hear a short note from Seed and also see the outline beside the cup. She reports both to Ivo without bringing him into the private home. ‘We have one page to prepare,’ she says. ‘The sound can become a tap-and-pause game; the shape can become a picture with a space for the reader to point.’ Ivo wants either page to say what Tari actually noticed, not what Seed must do next time."
   "Tari noticed a short note and an outline; either can become one page." :pattern "compare the two page ideas with ?thing" :after #("check-cup"))
  (Beat "ask-view" "ask-view" tari.id
   "You ask whether the outline changes if Tari stands on the other side of the doorway. She takes one step inside and looks without moving the cup. From there the tail is partly hidden behind the body. She comes back and says which view she used for the proposed page. Ivo writes FROM THE DOOR beside his practice sketch. A drawing can be useful while still being a view from one place rather than a complete picture of the bird."
   "Tari identified the doorway view used for the proposed outline." :pattern "ask ?thing about the doorway view" :after #("test-choice"))
  (Beat "ask-reader" "ask-reader" ivo.id
   "Ivo asks you to try the page without telling you what you must notice. You point at the practice mark, then wait. He asks what you heard instead of saying you waited too long. You heard a person walking past. ‘That is an answer,’ he says. Tari suggests leaving room for a reader who hears nothing they can name too. Ivo adds a blank rather than a fixed word. The exercise helps him make the listening page without asking Seed to repeat anything."
   "Ivo practiced accepting a reader’s own sound or an unnamed quiet moment." :pattern "ask ?thing to practice with a reader" :after #("test-choice"))
  (Beat "ask-cup-shape" "ask-cup-shape" tari.id
   "Tari draws a simple outline of the cup from memory on a spare corner. Ivo points to the round edge and asks whether it is the bird's body. Tari moves her finger between the two shapes. ‘The cup is beside Seed. Leave a gap so they do not become one shape on the page,’ she says. Ivo adds a space. They do not bring the cup out again, and the gap gives the future reader a fair chance to tell the two things apart."
   "Tari and Ivo left a visible gap between the cup and bird in the practice drawing." :pattern "ask ?thing about the cup shape" :after #("test-choice"))
  (Beat "choose-sound" "choose-sound" tari.id
   "Tari chooses the listening page. She marks one short note and leaves a blank space for the pause after it. Ivo will tap once, stop, and invite a reader to notice what follows. The early choice uses the page for sound and silence; the bird's outline will not be the main task on this page. Tari does not ask Seed to repeat the note."
   "Tari chose a listening page with one tap and a pause." :pattern "choose the listening page with ?thing" :after #("test-choice") :group "page")
  (Beat "choose-shape" "choose-shape" tari.id
   "Tari chooses the looking page. She draws Seed's outline beside the cup and leaves an open space for a reader to point to the longer tail. Ivo will ask where the tail is without naming it first. The early choice uses the page for a visible shape; it does not claim that a sound must occur while a reader looks. Seed remains indoors and the cup stays on its mat."
   "Tari chose a looking page with Seed’s outline beside the cup." :pattern "choose the looking page with ?thing" :after #("test-choice") :group "page")
  (Beat "try-sound" "try-sound" ivo.id
   "Ivo taps once and stops. You hear the tap, then a cart farther along Dove Street. ‘Can the pause include another sound?’ he asks. Tari says yes: the page invites a person to notice what comes after the tap, not to repeat the note Seed made. Ivo leaves the blank after his mark and waits for you to say what you heard. The game works even when the answer differs from Tari's first observation."
   "Ivo tested a tap-and-pause page that accepts a listener’s own next sound." :pattern "try the listening page with ?thing" :after #("choose-sound"))
  (Beat "try-shape" "try-shape" ivo.id
   "Ivo looks at the outline and points to the long shape behind the body. ‘Tail,’ he says. Tari asks what helped. ‘It is longer than the short line at the front,’ he replies. They check the drawing rather than bringing Seed out. Ivo then points to the cup and says it is beside the bird, not part of the bird. The page gives a reader a visible choice without needing the bird to move."
   "Ivo identified the tail and distinguished the cup from Seed’s outline." :pattern "try the looking page with ?thing" :after #("choose-shape"))
  (Beat "finish-sound" "finish-sound" tari.id
   "Tari gives Ivo the listening page for the neighbor's book. It has one tap mark and a blank for the pause, with a note that the listener may hear something different. Seed remains at home and the cup remains on the feeding mat. The page can be used without a live bird or a promised song; the reader supplies the next sound or silence. Tari keeps the unmade shape idea for another day."
   "Ivo kept a tap-and-pause page; Seed and the cup remained at home." :pattern "finish the listening page with ?thing" :after #("try-sound") :group "ending")
  (Beat "finish-shape" "finish-shape" tari.id
   "Tari gives Ivo the looking page for the neighbor's book. It shows the outline beside the cup and leaves the reader to find the tail. Seed remains at home and the cup remains on the feeding mat. The page can be used without asking the bird to move or sing. Tari keeps the unmade listening idea for another day and asks Ivo to label the drawing as a picture, not a promise of what Seed will be doing."
   "Ivo kept a looking page; Seed and the cup remained at home." :pattern "finish the looking page with ?thing" :after #("try-shape") :group "ending")
  (Beat "ask-visit" "ask-visit" tari.id
   "You ask if Ivo may go in to see Seed. Tari says she will make the observation herself today. Her home is private, and she has not offered a visit. ‘I can tell Ivo what I see from the doorway. If we arrange a visit another time, we can decide together how to make it calm,’ she says. Ivo agrees to stay on Dove Street. The invitation to make a page is not an invitation to enter the home."
   "Tari kept the observation inside her private home and Ivo waited outside." :pattern "ask ?thing about visiting seed" :after #("ask-tari"))
  (Beat "ask-silence" "ask-silence" ivo.id
   "You ask Ivo what he would draw for a pause. He holds his finger above the paper, then leaves a space after a small mark. ‘This is where I wait, not where I make another tap,’ he says. Tari asks whether the space has to mean complete silence. Ivo shakes his head: a person might hear the street, a cup, or nothing they can name. They will not label every quiet moment as the same sound."
   "Ivo left a space to invite listening rather than promising complete silence." :pattern "ask ?thing about a pause" :after #("ask-ivo"))
  (Beat "ask-cup-owner" "ask-cup-owner" tari.id
   "You ask whether you may hold the seed cup for the drawing. Tari says she will handle it herself. It belongs to her, is used with Seed, and normally rests on the feeding mat. She can show its outside at the threshold and return it without lending it. Ivo sketches a small round shape from where he stands. Tari checks that the cup is back on the mat before the group considers a page."
   "Tari kept control of Seed’s cup and returned it to the feeding mat." :pattern "ask ?thing who handles the cup" :after #("check-cup"))
  (Beat "ask-sound" "ask-sound" tari.id
   "Tari describes the note she heard as short, then stops. You ask whether it was a greeting. ‘I heard a note. I don't know what it meant,’ she says. Ivo agrees to use a simple mark rather than write a meaning for the bird. They can still make a listening game from the timing: one short sound followed by time to notice what comes next."
   "Tari described the sound’s length without claiming to know what it meant." :pattern "ask ?thing about the note" :after #("test-choice"))
  (Beat "ask-outline" "ask-outline" ivo.id
   "Ivo compares a long mark and a short mark on the practice page. He points to the long one for the tail and leaves the short one at the front. Tari says a drawing can show the difference without claiming every part is visible from the doorway. Ivo asks whether to label the cup too. Tari suggests leaving the reader a chance to distinguish it first, then adding the word below the fold."
   "Ivo made the tail visibly longer and kept the cup separate from the bird." :pattern "ask ?thing about the outline" :after #("test-choice"))
  (Beat "ask-again" "ask-again" tari.id
   "You ask whether Tari should wait until Seed makes the same note again. ‘No. I heard it once and I can say that. The page does not need Seed to repeat it,’ she says. If the group chooses the visual page, she will use the outline she saw without moving the cup again. Ivo likes that either page can be made after the observation has ended. They will not turn the bird's usual day into a deadline for the game."
   "Tari will not ask Seed to repeat a note or move for the page." :pattern "ask ?thing about waiting for another note" :after #("test-choice"))
  (Beat "ask-next" "ask-next" ivo.id
   "Ivo asks how the neighbor will know whose observation is on the page. Tari offers the words ‘Tari heard one short note’ or ‘Tari saw this outline beside the cup,’ depending on the choice. Ivo writes neither until the group decides. He says the reader can add what they hear or see in their own place. A single observation can start a game without becoming a rule that every bird sounds or looks the same."
   "Ivo will credit Tari’s single observation and invite the reader’s own response." :pattern "ask ?thing what the next reader will know" :after #("test-choice"))
  (Beat "ask-home" "ask-home" tari.id
   "Tari checks that the door is closed before joining you on the path. Seed remains in the familiar place and the cup is back on its mat. You ask if the page needs the address of the house. ‘No. The reader needs the game, not a way into my house,’ she says. Ivo agrees to leave private directions off the sheet. Tari can make another observation later without having offered access to the home."
   "Tari kept her home private and left its address off the page." :pattern "ask ?thing about the page and home" :after #("test-choice")))
 :rooms [dove.id spinney.id home.id]
 :cast {tari.id dove.id ivo.id dove.id seed.id home.id}
 :props {cup.id None}
 :local {}
 :fixtures [cup.id] :closed [home.id]
 :aliases {tari.id #("tari") ivo.id #("ivo")}
 :answers {"page" page-answer "seed" seed-answer "cup" cup-answer "sound" sound-answer}
 :village village))
(setv entry-room dove.id anchor-facts #("dovecote-seed" "dovecote-seed-seed-cup" "tari-okoro" "dovecote-29-dove-street" "ivo-daw" "dove-street")
 walkthroughs {"finish-sound" #("ask tari about seed" "ask ivo about the page" "ask tari about the seed cup" "compare the two page ideas with tari" "choose the listening page with tari" "try the listening page with ivo" "finish the listening page with tari") "finish-shape" #("ask tari about seed" "ask ivo about the page" "ask tari about the seed cup" "compare the two page ideas with tari" "choose the looking page with tari" "try the looking page with ivo" "finish the looking page with tari")})
(setv optional-walkthroughs {"finish-shape" #("ask tari about seed" "ask tari about visiting seed" "ask ivo about the page" "ask ivo about a pause" "ask tari about the seed cup" "ask tari who handles the cup" "compare the two page ideas with tari" "ask tari about the note" "ask ivo about the outline" "ask tari about waiting for another note" "ask ivo what the next reader will know" "ask tari about the page and home" "ask tari about the doorway view" "ask ivo to practice with a reader" "ask tari about the cup shape" "choose the looking page with tari" "try the looking page with ivo" "finish the looking page with tari")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
