"A Box Left Blank"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      white (village.fact "whitepath") haw (village.fact "haw-lane") gorse (village.fact "gorse-way")
      steps (village.fact "well-steps") osman (village.fact "osman-yildiz") sena (village.fact "sena-yildiz")
      pad (village.fact "osman-yildiz-route-pad") home (village.one osman.id "home") usha (village.fact "usha-patel")
      room (village.fact "haw-lane-lunch-room"))
(assert (in haw.id (white.targets "joins")))
(assert (in gorse.id (white.targets "joins")))
(assert (in steps.id (haw.targets "joins")))
(assert (in steps.id (gorse.targets "joins")))
(assert (= "paved" (get white.fields "surface")))
(assert (= osman.id (pad.one "owner")))
(assert (= (get (village.initial-placement pad.id) 0) home.id))
(assert (pad.allowed? "shift" osman.id))
(assert (not (pad.allowed? "take" sena.id)))
(assert (= osman.id (sena.one "parent")))
(assert (= "public" (get room.fields "access")))
(defn route-answer [w]
  (cond (in "finish-haw" w.story) "Osman checked the Haw Lane route and left the Gorse Way box blank." (in "finish-gorse" w.story) "Osman checked the Gorse Way route and left the Haw Lane box blank." (in "choose-haw" w.story) "The group chose the Haw Lane way; its box is empty until they walk it." (in "choose-gorse" w.story) "The group chose the Gorse Way way; its box is empty until they walk it." True "The group has not chosen a route to check."))
(defn pad-answer [w]
  (cond (in "test-haw" w.story) "Osman marked the Haw Lane box after walking the leg." (in "test-gorse" w.story) "Osman marked the Gorse Way box after walking the leg." (in "ask-blank" w.story) "Osman uses an empty box for a route selected but not yet checked." True "Osman has his route pad."))
(defn meeting-answer [w]
  (cond (in "finish-haw" w.story) "Usha knows Osman plans to approach via Haw Lane." (in "finish-gorse" w.story) "Usha knows Osman plans to approach via Gorse Way." (in "ask-usha" w.story) "Usha will meet outside the lunch room and wants the approach named." True "Usha has not discussed the meeting."))
(defn turn-answer [w]
  (cond (in "ask-clear" w.story) "Sena showed why the group should stop beyond the corner rather than in it." True "Sena has not demonstrated where to stop."))

(setv story-type
 (connected-story "A Box Left Blank" white.id
 "On Whitepath, Osman is planning a meeting with Usha on Well Steps. His route pad shows two real ways there, one through Haw Lane and one through Gorse Way. Sena wants to check a safe place to stop beyond the turn. The group has time to walk one route today and will leave the other unmarked."
 "Choose and walk one approach, then agree where Usha will meet Osman."
 {"finish-haw" #("finish-haw" "Osman checks the Haw Lane way and tells Usha where he will approach.") "finish-gorse" #("finish-gorse" "Osman checks the Gorse Way way and tells Usha where he will approach.")}
 #(
  (Beat "ask-osman" "ask-osman" osman.id
   "Osman has his route pad open on Whitepath. ‘I need to meet Usha on Well Steps, then return here for a collection,’ he says. ‘The two ways both reach her: through Haw Lane or through Gorse Way. I can check one on foot before I go, but I won't promise that a turn is clear just because it looks neat on my pad.’ Sena is waiting beside him and offers to compare a route from the person's height, not only from a driver's seat."
   "Osman wants to check one of two real routes from Whitepath to Well Steps." :pattern "ask ?thing about the route")
  (Beat "ask-sena" "ask-sena" sena.id
   "Sena traces both choices without touching Osman's pad. ‘Whitepath joins Haw Lane and Gorse Way. Each of those joins Well Steps. If we walk only one, we should say which one we checked.’ Osman agrees. Sena wants to look for a place where a person can stop and talk without standing in a turn. She asks you to choose the first leg before she and Osman set out; their notes will reflect that choice."
   "Sena wants to check a stopping place and label the route actually walked." :pattern "ask ?thing about the two ways" :after #("ask-osman"))
  (Beat "ask-usha" "ask-usha" usha.id
   "Usha meets you at the edge of Whitepath before returning to the lunch room. ‘I can meet Osman on Well Steps outside the door,’ she says. ‘I don't need him to come into the road while I finish a sentence.’ She asks him to tell her which way he plans to come, so she knows where to look. Osman promises not to treat an unchecked route as clear simply because the other one worked. You return to the place where the group will choose."
   "Usha will meet outside the lunch room and wants to know the checked approach." :pattern "ask ?thing about the meeting" :after #("ask-sena"))
  (Beat "check-pad" "check-pad" osman.id
   "Osman holds his own route pad so you can see. It has two lines from Whitepath to Well Steps: one through Haw Lane and one through Gorse Way. You ask to turn the page; he turns it himself. ‘You can point, but please ask before writing on it. I use it for my work,’ he says. Sena finds the destination at the end of both lines. Neither line yet says that it has been walked today."
   "Osman showed his own route pad and kept control of what is written in it." :pattern "check the pad with ?thing" :after #("ask-usha"))
  (Beat "ask-start" "ask-start" sena.id
   "Sena asks you to stand where a person would begin on Whitepath and point toward Well Steps without moving. You cannot see the whole route from there. ‘That is why a line on the pad isn't a view of the whole walk,’ she says. You point to the Haw Lane turn and then the Gorse Way turn. Both are real choices, but neither has been checked by the group today. Osman leaves both boxes empty while you decide which one to walk."
   "Sena showed that the whole route cannot be checked from the starting point alone." :pattern "ask ?thing to show the start" :after #("check-pad"))
  (Beat "ask-return" "ask-return" usha.id
   "You ask Usha whether Osman must return by the same route. She says she only needs to know which way he is coming to the meeting. Osman adds that his collection is back on Whitepath, but he can choose the return after they have spoken. Sena asks him not to mark a return as checked when they have only walked outward. He agrees to leave room on the pad for a separate return note rather than drawing an arrow in both directions."
   "Usha needs the outward approach; Osman will decide the return separately." :pattern "ask ?thing about the return" :after #("ask-usha"))
  (Beat "ask-mark" "ask-mark" osman.id
   "You ask what the mark in the box will mean. Osman draws a small mark in the air, not on either route. ‘It means we walked this leg and found a place to stop at that time. It does not mean the same place will always be free.’ Sena suggests noting the date beside the mark. He agrees and turns his pad back to the blank lines. No mark goes on either route until the group has walked the chosen one."
   "Osman will date the checked leg and avoid treating the stopping place as permanently clear." :pattern "ask ?thing what the mark means" :after #("check-pad"))
  (Beat "choose-haw" "choose-haw" sena.id
   "You choose the Haw Lane route. Osman draws a small empty box beside that line in his own pad, then walks with Sena toward the Haw Lane turn. ‘Empty until we have actually been there,’ he says. Sena says she will look for a place to stop beyond the turn, not in the middle of it. The early choice commits the group to checking the Haw leg today; the Gorse line stays unmarked."
   "The group chose Whitepath to Haw Lane, leaving its check box empty until walked." :pattern "choose the haw way with ?thing" :after #("check-pad") :group "route" :reveal #(#(osman.id haw.id) #(sena.id haw.id)))
  (Beat "choose-gorse" "choose-gorse" sena.id
   "You choose the Gorse Way route. Osman draws a small empty box beside that line in his own pad and walks with Sena toward Gorse Way. Sena says she will look for a place to stop after the turn, leaving the corner clear for others. The early choice commits the group to checking the Gorse leg today; the Haw line stays unmarked. Osman keeps the pad in his own hand as he walks."
   "The group chose Whitepath to Gorse Way, leaving its check box empty until walked." :pattern "choose the gorse way with ?thing" :after #("check-pad") :group "route" :reveal #(#(osman.id gorse.id) #(sena.id gorse.id)))
  (Beat "test-haw" "test-haw" sena.id
   "At Haw Lane you turn to face back toward Whitepath. Sena points beyond the corner, where the group can stop beside the path without asking someone to walk around them in the turn. Osman checks the street name before making a small mark in the box on his pad. ‘This is the Haw leg we walked, not proof about Gorse Way,’ he says. The group continues toward Well Steps to tell Usha where to look."
   "Sena found a stopping place beyond the Haw Lane turn; Osman marked only that leg." :pattern "test the haw turn with ?thing" :after #("choose-haw") :reveal #(#(osman.id steps.id) #(sena.id steps.id) #(usha.id steps.id)))
  (Beat "test-gorse" "test-gorse" sena.id
   "At Gorse Way you turn to face back toward Whitepath. Sena points beyond the corner, where the group can stop beside the path without standing in the turn. Osman checks the street name and marks only the Gorse box in his pad. ‘I won't fill the Haw box because it happens to lead to the same place,’ he says. The group continues toward Well Steps to tell Usha which way he plans to come."
   "Sena found a stopping place beyond the Gorse Way turn; Osman marked only that leg." :pattern "test the gorse turn with ?thing" :after #("choose-gorse") :reveal #(#(osman.id steps.id) #(sena.id steps.id) #(usha.id steps.id)))
  (Beat "finish-haw" "finish-haw" osman.id
   "On Well Steps, Osman tells Usha that he checked the Haw Lane way and will come from that direction. Sena explains the stopping place beyond the turn. Usha points to the clear place outside the lunch room where she can wait. Osman leaves the Gorse box blank and keeps his route pad. The meeting has a named approach and a place to stop; the other way remains available but untested today."
   "Osman and Usha agreed on the checked Haw Lane approach and a clear meeting place." :pattern "agree the haw meeting with ?thing" :after #("test-haw") :group "ending")
  (Beat "finish-gorse" "finish-gorse" osman.id
   "On Well Steps, Osman tells Usha that he checked the Gorse Way approach and will come from that direction. Sena explains that the group stopped beyond the turn, not in it. Usha chooses a clear place outside the lunch room where she can look toward that approach. Osman leaves the Haw box blank and keeps his route pad. The meeting has a named approach and a stopping place, while the other route is not claimed as checked."
   "Osman and Usha agreed on the checked Gorse Way approach and a clear meeting place." :pattern "agree the gorse meeting with ?thing" :after #("test-gorse") :group "ending")
  (Beat "ask-blank" "ask-blank" osman.id
   "You ask why Osman uses an empty box instead of marking the route as soon as he chooses it. ‘Choosing is not checking,’ he says. ‘The box reminds me to look, and the mark says I did.’ He shows you a different page where a turn is still blank. Sena asks if that means it is bad. ‘No. It means I have not checked it today.’ You agree not to describe a blank as a warning or as an approval."
   "Osman distinguishes a selected route from one he has actually checked." :pattern "ask ?thing about an empty box" :after #("check-pad"))
  (Beat "ask-turn" "ask-turn" sena.id
   "Sena stands at one side of Whitepath and asks you to point toward each first turn. You point to Haw Lane, then Gorse Way. ‘If I say only “take the first turn,” that depends on where you started,’ she says. You try again using the street names. Osman says he can write those names in his pad without borrowing a direction that only works when facing one way. Sena leaves both choices open until you decide which to walk."
   "Sena practiced naming each first street rather than saying first turn." :pattern "ask ?thing to name the turns" :after #("ask-sena"))
  (Beat "ask-meet" "ask-meet" usha.id
   "You ask Usha how long she can stay outside the lunch room. She can meet Osman briefly, then needs to return to her work. ‘If he is late, he can come to the public door and ask for me rather than wait in the road,’ she says. Osman repeats the plan so she can correct it. She confirms that the meeting is outside, and that a delay does not make the road a waiting room."
   "Usha offered the public door as a place to ask for her if the meeting is delayed." :pattern "ask ?thing about a delay" :after #("ask-usha"))
  (Beat "ask-pad" "ask-pad" osman.id
   "You ask what he will put on the pad after the walk. ‘The street, the place to stop, and when I checked it,’ Osman says. ‘Not a claim that it will always be clear.’ Sena asks if he can add which way he faced. He turns the pad toward her and writes a small arrow beside the destination, then waits to fill the route until the group has chosen. You leave the pencil with its owner."
   "Osman will note the checked street and stopping place without promising it will always be clear." :pattern "ask ?thing what he will write" :after #("check-pad"))
  (Beat "ask-clear" "ask-clear" sena.id
   "Sena asks you to stand where you would wait if someone called your name at the turn. You stand in the corner, and she walks toward you until it is difficult to pass. You move beyond the corner. ‘Now I can turn first and decide whether to stop,’ she says. Osman agrees that the stopping place should be found on the selected leg, not assumed from a drawing of the junction."
   "Sena demonstrated why the group should stop beyond, rather than in, a turn." :pattern "ask ?thing about stopping" :after #("check-pad"))
  (Beat "ask-other" "ask-other" osman.id
   "Osman shows you both boxes once more. You ask if the unchosen route should be crossed out. ‘No. It still joins Well Steps. I just won't say I checked it,’ he says. Usha can still change the meeting plan later if she hears which way he is coming. Sena asks to leave space for another day's walk. Osman does, and puts the pad back in his own hand while the group decides."
   "Osman will leave the unchosen real route available but unmarked." :pattern "ask ?thing about the other route" :after #("check-pad"))
  (Beat "ask-listen" "ask-listen" usha.id
   "Usha practices confirming the approach with Osman. He says ‘through Haw Lane’ as an example; she repeats it before pointing to where she will wait. Then he says ‘through Gorse Way’ and she changes the direction she is looking. ‘I don't need to guess from where you stood yesterday,’ she says. They have not chosen either way yet. The practice shows why the final handoff needs the street name spoken aloud."
   "Usha practiced repeating the approach name before choosing where to look." :pattern "ask ?thing to practice the meeting" :after #("ask-usha")))
 :rooms [white.id haw.id gorse.id steps.id room.id]
 :cast {osman.id white.id sena.id white.id usha.id white.id}
 :props {pad.id osman.id}
 :local {}
 :fixtures [pad.id]
 :aliases {osman.id #("osman") sena.id #("sena") usha.id #("usha")}
 :answers {"route" route-answer "pad" pad-answer "meeting" meeting-answer "turn" turn-answer}
 :village village))
(setv entry-room white.id anchor-facts #("whitepath" "haw-lane" "gorse-way" "well-steps" "osman-yildiz-route-pad" "osman-yildiz" "sena-yildiz" "usha-patel" "haw-lane-lunch-room")
 walkthroughs {"finish-haw" #("ask osman about the route" "ask sena about the two ways" "ask usha about the meeting" "check the pad with osman" "choose the haw way with sena" "go to haw lane" "test the haw turn with sena" "go to well steps" "agree the haw meeting with osman") "finish-gorse" #("ask osman about the route" "ask sena about the two ways" "ask usha about the meeting" "check the pad with osman" "choose the gorse way with sena" "go to gorse way" "test the gorse turn with sena" "go to well steps" "agree the gorse meeting with osman")})
(setv optional-walkthroughs {"finish-haw" #("ask osman about the route" "ask sena about the two ways" "ask sena to name the turns" "ask usha about the meeting" "ask usha about a delay" "ask usha to practice the meeting" "ask usha about the return" "check the pad with osman" "ask osman about an empty box" "ask osman what he will write" "ask sena about stopping" "ask osman about the other route" "ask sena to show the start" "ask osman what the mark means" "choose the haw way with sena" "go to haw lane" "test the haw turn with sena" "go to well steps" "agree the haw meeting with osman")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
