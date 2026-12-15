"A choice of signals at the cafe window chair."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) cafe (village.fact "cross-piece-cafe") chair (village.fact "cross-piece-cafe-window-chair")
      bell (village.fact "cross-piece-cafe-window-chair-desk-bell") deniz (village.fact "deniz-lowe")
      oded (village.fact "oded-lowe") hana (village.fact "hana-kish") street (village.one cafe.id "street")
      card "chair-signal-card" table "chair-signal-table" note "chair-signal-note")
(assert (= (get cafe.fields "access") "public"))
(assert (= (get chair.fields "access") "public"))
(assert (= (chair.one "building") cafe.id))
(assert (= (bell.one "owner") cafe.id))
(assert (bell.allowed? "shift" deniz.id))
(assert (cafe.allowed? "manage" deniz.id))
(assert (in deniz.id (oded.targets "parent")))
(setv entry-room street.id anchor-facts #("cross-piece-cafe-window-chair" "cross-piece-cafe-window-chair-desk-bell" "cross-piece-cafe" "deniz-lowe" "oded-lowe" "hana-kish" "cross-piece"))
(defn outcome [w]
 (cond (in "bell-finished" w.story) "Oded chose the bell. Deniz moved it within reach and will listen for one ring; Hana will keep her quiet reading farther from the chair."
       (in "card-finished" w.story) "Oded chose the card. Deniz will look toward the chair, and Hana can read quietly nearby."
       True "Oded has not yet chosen and tested a signal."))
(defn agreement [w]
 (cond (in "bell-choice" w.story) "Oded chose one bell ring, and Deniz agreed to listen for it."
       (in "card-choice" w.story) "Oded chose a raised card, and Deniz agreed to look toward the chair."
       True "The group is still comparing ways for Oded to get Deniz's attention."))
(setv story-type
 (connected-story "A Signal by the Window" street.id
  "Oded wants to sit at the window chair in Cross Piece Cafe while Deniz works nearby. He wants a way to ask for help without calling across the room. Hana is reading and would like a quiet place. Deniz says the public chair has a cafe bell, and offers a card as another signal. Each needs a different kind of attention."
  "Try a signal Oded chooses and make sure Deniz and Hana know what it means."
  {"bell-finished" #("one-ring" "Oded can ring once and Deniz will listen.") "card-finished" #("raised-card" "Oded can raise a card and Deniz will look.")}
  #((Beat "heard" "ask-chair" oded.id
      "Oded points through the cafe window. ‘I like that chair because I can see the street. If I need Deniz, I don't want to shout.’ Hana says she is reading and would appreciate a quiet corner. Deniz invites everyone into the public cafe to see whether the bell or a card would work, and asks Oded to choose the first test."
      "Oded wants the window chair and a way to ask Deniz for help." :pattern "ask ?thing about the chair")
    (Beat "enter" "accept-invitation" deniz.id
      "Deniz leads you into the public cafe and over to the Window Chair. The desk bell belongs to the cafe; Deniz can shift it, and leaves it where it is until Oded chooses. Hana puts her book on a nearby table. Deniz sets a blank card on the table and asks Oded which signal he wants to try first."
      "The group reached the public chair; Deniz retained control of the cafe bell." :after #("heard") :reveal #(#(deniz.id chair.id) #(oded.id chair.id) #(hana.id chair.id) #(table chair.id) #(card table)) :pattern "accept the invitation from ?thing")
    (Beat "ask-bell" "ask-bell" deniz.id
      "Deniz explains that the bell belongs to the cafe and is kept at the Window Chair. They can shift it within the cafe; Oded should ask before moving it himself. Hana asks if it must be used whenever someone sits there. “No,” Deniz says. “It is one possible way to ask for attention, and we can agree on another.”"
      "Deniz controls the cafe bell and offers it as one possible signal." :after #("enter") :pattern "ask ?thing about the cafe bell")
    (Beat "ask-reading" "ask-reading" hana.id
      "Hana is at a part of her book where two people are trying to find the same house. She can pause for a needed signal, but would rather not sit next to an unexpected loud sound. Oded asks if the card would make her reading easier. Hana says yes, though the bell could work if she moved farther away."
      "Hana can read nearby with a card or farther away with the bell." :after #("enter") :pattern "ask ?thing about reading")
    (Beat "ask-window" "ask-window" oded.id
      "Oded likes watching people pass without needing to stand in the doorway. The chair lets him sit and look through the glass while Deniz works. He asks whether a signal means he has to stay silent the whole time. “No,” Deniz says. “It gives you a way to ask when speaking across the room is awkward.”"
      "Oded wants to watch the street from the chair without shouting." :after #("enter") :pattern "ask ?thing why the window matters")
    (Beat "ask-meaning" "ask-meaning" deniz.id
      "Deniz says either signal means “please come and ask what I need,” not “bring the same thing every time.” Oded likes being asked rather than guessed at. Hana suggests practicing the reply as well as the signal. Deniz agrees to come over and ask a question when the signal is noticed."
      "Deniz will ask Oded what he needs rather than guess." :after #("enter") :pattern "ask ?thing what the signal means")
    (Beat "ask-answer" "ask-answer" oded.id
      "Oded asks what happens if Deniz cannot do the requested thing immediately. Deniz says they will answer and explain when they can help, rather than leave him wondering whether the signal was seen or heard. Oded agrees that an answer can be “in a moment,” as long as Deniz actually comes back. Hana offers to remind them if needed."
      "Deniz will acknowledge the signal even if help must wait." :after #("enter") :pattern "ask ?thing about an answer")
    (Beat "ask-noise" "ask-noise" hana.id
      "Hana asks to hear a single ring before deciding where to read. Deniz says they can do that after Oded chooses the bell, not while he is still deciding. Hana agrees that she can move farther away for this visit if the bell is his choice. The group does not claim a bell is silent; it makes an audible interruption."
      "Hana accepts an occasional bell if she can read farther away." :after #("enter") :pattern "ask ?thing about one ring")
    (Beat "ask-sight" "ask-sight" deniz.id
      "Deniz stands where they expect to work and looks toward the window chair. A person crossing the room could briefly block the view. They promise to check between tasks rather than say the card is visible every second. Oded can tell them if a signal goes unnoticed, and the group can choose a different method."
      "Deniz recognizes that the card requires repeated looks and may be briefly hidden." :after #("enter") :pattern "ask ?thing about seeing the card")
    (Beat "ask-reach" "ask-reach" oded.id
      "Oded sits and rests his hand on the table. He can reach the near edge without leaning but cannot reach the far corner. Deniz marks the comfortable area with a piece of paper for the test. Neither the bell nor the card needs to be placed at the edge where it could fall."
      "Oded showed the area he can reach comfortably from the chair." :after #("enter") :pattern "ask ?thing about reaching")
    (Beat "ask-choice" "ask-choice" oded.id
      "Oded asks whether picking one signal means he can never use the other. Deniz says this is a plan for today; they can change it together if it does not work. Hana says she will explain if the sound makes reading difficult, and Oded can explain if looking takes too long. The choice belongs to the people using the room."
      "The group can revise today’s signal if it does not work." :after #("enter") :pattern "ask ?thing what choosing means")
    (Beat "ask-privacy" "ask-privacy" deniz.id
      "Deniz says a visitor only needs to know that the table by the chair has an agreed use. They need not announce why Oded wants a signal. Hana offers to move her book if someone needs the path. Oded agrees to tell Deniz himself when he wants a different arrangement, rather than having the others decide for him."
      "Deniz will explain the table’s use without sharing Oded’s private request." :after #("enter") :pattern "ask ?thing what to tell others")
    (Beat "ask-path" "ask-path" hana.id
      "Hana walks from her table to the entrance carrying her book. She can pass while leaving room around the chair. Deniz shifts a loose table slightly and checks that the bell shelf stays accessible. Oded watches from his seat and can still see the door. They agree that a signal should not require anyone to block the path."
      "Hana and Deniz checked a clear path through the cafe." :after #("enter") :pattern "ask ?thing about the cafe path")
    (Beat "ask-missed" "ask-missed" deniz.id
      "Deniz asks Oded what he would like if they miss the raised card. He says he can call once, but does not want that to become the whole plan. Deniz agrees to come over, acknowledge the missed look, and review whether the bell would be better. Hana says the same review should happen if the bell interrupts more often than expected."
      "A missed card or disruptive bell prompts a shared review of the plan." :after #("enter") :pattern "ask ?thing about a missed signal")
    (Beat "bell-choice" "choose-bell" oded.id
      "Oded chooses the bell for this visit. Deniz moves the cafe bell from its shelf to a place Oded can reach without leaning out of the chair. Hana moves her reading to a table farther away. ‘A ring will interrupt me, but I can still hear it if you need help,’ she says. Oded agrees to ring once and wait for Deniz to answer."
      "Oded chose the bell; Hana moved her reading farther away." :after #("enter") :group "signal" :reveal #(#(bell.id table) #(hana.id cafe.id)) :pattern "choose the bell with ?thing")
    (Beat "bell-reach" "test-reach" bell.id
      "Oded sits in the chair and reaches for the bell. It is just too far back. Deniz shifts it a little closer, then asks him to try again without stretching. He can touch the top with his hand resting on the table. Deniz keeps the bell away from the edge and asks him to try a single ring when Hana is ready."
      "Deniz adjusted the bell so Oded can reach without stretching." :after #("bell-choice") :pattern "test the reach of ?thing")
    (Beat "bell-test" "test-ring" bell.id
      "Hana says she is ready. Oded presses the bell once. Deniz hears it from the work area and comes to the chair. ‘What would you like?’ they ask, instead of assuming. Oded says he was only trying the signal. Hana heard it too, but says the new table is quiet enough for her to return to her book after an occasional ring."
      "One ring reached Deniz; Hana accepted the interruption from farther away." :after #("bell-reach") :pattern "test one ring on ?thing")
    (Beat "bell-finished" "begin-bell" oded.id
      "Oded sits at the window with the bell within reach. Deniz returns to work and agrees to answer a single ring. Hana settles at the farther table, giving up the seat closest to the window for a quieter reading place. Oded knows the bell is for asking, not a promise about what the answer will be."
      "The bell arrangement is in use, with Hana reading farther from the chair." :after #("bell-test") :reveal #(#(bell.id chair.id) #(note deniz.id)) :pattern "begin the bell plan with ?thing")
    (Beat "card-choice" "choose-card" oded.id
      "Oded chooses the card for this visit. Hana can stay at the nearby table, but Deniz must remember to look toward the window chair. Oded draws a large hand on the card so its raised side is easy to notice. Deniz agrees to check the chair regularly while working, and offers to change the plan if the signal is missed."
      "Oded chose a visual card; Hana stays nearby and Deniz will look up." :after #("enter") :group "signal" :reveal #(#(card oded.id)) :pattern "choose the card with ?thing")
    (Beat "card-view" "test-card" oded.id
      "Oded raises the card from his seat. Deniz looks up from the work area and sees the hand, but not when Hana stands in front of the window. Hana moves her chair slightly, leaving the entrance clear. Oded tries again; Deniz sees the card. He lowers it after Deniz answers so it is ready for the next request."
      "The group adjusted the view so Deniz can see Oded's raised card." :after #("card-choice") :pattern "test the card with ?thing")
    (Beat "card-test" "test-look" deniz.id
      "Deniz practices a short task and looks toward the chair before starting the next one. Oded raises the card during the pause. Deniz comes over and asks what he needs. ‘Only a test,’ he says. Hana continues reading at the nearby table. Deniz promises to use the bell plan instead if looking up proves unreliable, rather than leaving Oded to keep the card raised indefinitely."
      "Deniz practiced looking up and agreed to revisit the plan if it fails." :after #("card-view") :pattern "practice looking with ?thing")
    (Beat "card-finished" "begin-card" oded.id
      "Oded puts the card within reach at the window chair. Deniz begins work with a clear promise to look up; Hana reads nearby without a bell interrupting her. The plan asks more attention from Deniz than the bell would. Oded can tell them if a look is missed, and the group can change the signal together."
      "The card arrangement is in use, with Deniz checking the chair." :after #("card-test") :reveal #(#(card chair.id) #(note deniz.id)) :pattern "begin the card plan with ?thing"))
  :rooms [street.id cafe.id chair.id] :cast {deniz.id street.id oded.id street.id hana.id street.id}
  :props {bell.id None table None card None note None}
  :local {table (Entity "feature" "the signal table" #("table") "A table within reach of the window chair.") card (Entity "item" "the signal card" #("card") "A card with a large hand on one side.") note (Entity "item" "the signal reminder" #("note") "Deniz's reminder of the agreed signal.")}
  :fixtures [bell.id table card note] :open-holders {table "on"} :aliases {deniz.id #("deniz") oded.id #("oded") hana.id #("hana") bell.id #("bell")}
  :answers {"which signal is in use" outcome "what signal was chosen" agreement "where is the bell" (fn [w] (at-item w bell.id)) "where is the signal card" (fn [w] (at-item w card))} :village village))
(setv walkthroughs {"bell-finished" #("ask oded about the chair" "accept the invitation from deniz" "go to cross piece cafe" "go to window chair" "choose the bell with oded" "test the reach of bell" "test one ring on bell" "begin the bell plan with oded")
 "card-finished" #("ask oded about the chair" "accept the invitation from deniz" "go to cross piece cafe" "go to window chair" "choose the card with oded" "test the card with oded" "practice looking with deniz" "begin the card plan with oded")})
(setv optional-walkthroughs {"card-finished" #("ask oded about the chair" "accept the invitation from deniz" "go to cross piece cafe" "go to window chair" "ask deniz about the cafe bell" "ask hana about reading" "ask oded why the window matters" "ask deniz what the signal means" "ask oded about an answer" "ask hana about one ring" "ask deniz about seeing the card" "ask oded about reaching" "ask oded what choosing means" "ask deniz what to tell others" "ask hana about the cafe path" "ask deniz about a missed signal" "choose the card with oded" "test the card with oded" "practice looking with deniz" "begin the card plan with oded")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
