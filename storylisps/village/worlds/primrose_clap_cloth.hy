"The Cloth Beside Clap"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) clap (v.fact "primrose-clap") sacha (v.one clap.id "owner") home (v.one clap.id "home") street (v.one home.id "street") arno (v.fact "arno-noel") scoop (v.fact "primrose-clap-feed-scoop") pen "clap-visit-pen" near "clap-cloth-side" rest "clap-rest-side" cloth "clap-arno-cloth" note "clap-return-note" outside "clap-outside-place")
(assert (= "hen" (get clap.fields "species")))
(assert (= sacha.id (arno.one "parent")))
(assert (= home.id (arno.one "home")))
(assert (= "family" (get home.fields "access")))
(assert (= sacha.id (scoop.one "owner")))
(assert (= clap.id (scoop.one "used-with")))
(assert (= home.id (get (v.initial-placement scoop.id) 0)))
(defn result-answer [w] (cond (in "finish-lift" w.story) "Clap walked to the rest side; Sacha picked up Arno's cloth after the space cleared and returned it to him." (in "finish-wait" w.story) "Clap stayed by the cloth; Arno left it in the pen and kept a note to check later with Sacha." True "Arno has not yet decided what to do about the cloth."))
(defn animal-answer [w] (cond (in "call-clap" w.story) "Clap walked to the rest side after Sacha's familiar call; Sacha did not pick the hen up or follow it." (in "finish-wait" w.story) "Clap remained by the cloth during this visit; no one moved the hen." True "Clap is by the cloth at the side of the pen."))
(defn scoop-answer [w] "Clap's feed scoop belongs to Sacha and remains at the family home. The group does not use food to move Clap in this scene.")
(setv story-type (connected-story "The Cloth Beside Clap" street.id
 "Arno's small cloth has fallen beside Clap, Sacha's hen, in a low pen outside their family home. Arno wants the cloth back, but Sacha asks him not to reach across the hen. They can wait for Clap to walk to a separate rest place and recover the cloth, or leave it until another visit."
 "Give Clap room, then choose whether to recover the cloth now or leave it for later."
 {"finish-lift" #("finish-lift" "Sacha returns the cloth after Clap walks away from it.") "finish-wait" #("finish-wait" "The cloth stays in the pen for a later check.")}
 #((Beat "ask-arno" "ask-arno" arno.id
   "Arno points to his small cloth just inside the low pen. He dropped it there while watching Clap, Sacha's hen, and Clap is now beside it. ‘I can see it, but I don't want to put my hand over Clap,’ he says. He asks Sacha to help decide whether to wait for space or leave the cloth until later."
   "Arno wants his cloth without reaching across Clap." :pattern "ask ?thing about the cloth" :reveal #(#(pen street.id) #(near pen) #(rest pen) #(cloth near) #(clap.id near) #(note arno.id) #(outside street.id)))
   (Beat "ask-sacha" "ask-sacha" sacha.id
   "Sacha owns Clap and has set a low pen at the edge of the public street, clear of the walking path. The hen can move between two places in it. Sacha asks everyone to stay outside the pen and not reach across Clap. The family home remains private, and Clap's feed scoop stays there."
   "Sacha kept the path clear and asked the group to stay outside Clap's pen." :pattern "ask ?thing about clap" :after #("ask-arno"))
   (Beat "check-cloth" "check-cloth" arno.id
   "Arno looks at the cloth from outside. It is loose on the near side of the pen, not caught under a door or tied to Clap. Clap stands close enough that reaching for it now would bring a hand over the hen. Arno agrees the cloth can stay there while they make a plan."
   "Arno saw a loose cloth near Clap and agreed not to reach over the hen." :pattern "check the cloth with ?thing" :after #("ask-sacha"))
   (Beat "check-rest" "check-rest" sacha.id
   "Sacha points to the other side of the low pen, where Clap has a familiar rest place. It is clear of the cloth and does not block the public path. Sacha says the hen can walk there without being picked up. The group must still see where Clap actually goes before anyone reaches for the cloth."
   "Sacha identified a separate clear rest side for Clap." :pattern "check the rest place with ?thing" :after #("check-cloth"))
   (Beat "agree-space" "agree-space" arno.id
   "Arno repeats the plan: no one will move a hand into the near side while Clap is there. If the hen walks to the rest side, Sacha will check that the space around the cloth is clear before lifting it. If Clap stays, they can leave the cloth and check another time. Sacha agrees."
   "Arno agreed to wait for a clear space or leave the cloth for later." :pattern "agree the space with ?thing" :after #("check-rest"))
   (Beat "compare-plans" "compare-plans" sacha.id
   "Sacha compares the options. They can use a familiar quiet call and wait to see whether Clap walks to the rest side; this does not promise that the hen will move. Or they can leave the cloth untouched now and make a note to check later. Neither plan needs the feed scoop or a hand reaching across Clap."
   "Sacha compared waiting after a call with leaving the cloth for later." :pattern "compare the two plans with ?thing" :after #("agree-space"))
   (Beat "choose-call" "choose-call" arno.id
   "Arno chooses to wait for the familiar call. He steps back to the outside place with the visitor, leaving Sacha room to watch both sides of the pen. Sacha says that if Clap does not move they will stop and leave the cloth. The cloth is still beside the hen."
   "Arno chose to wait for Clap's response without reaching into the pen." :pattern "choose to wait for the call with ?thing" :after #("compare-plans") :group "plan")
   (Beat "call-clap" "call-clap" sacha.id
   "Sacha gives Clap the familiar quiet call from beside the rest side, then waits without reaching in. Clap looks up and walks across to the rest place. Sacha does not pick the hen up or follow it. Arno watches from outside and points out that the cloth is now on the other side of the pen."
   "Clap walked to the rest side after Sacha's quiet call." :pattern "call clap with ?thing" :after #("choose-call") :reveal #(#(clap.id rest)))
   (Beat "check-clear" "check-clear" sacha.id
   "Sacha checks the near side before lifting anything. Clap is at the rest place, the loose cloth is on the near side, and the way to the cloth does not cross over the hen. Arno waits outside. Sacha says this check describes where Clap is now, not a promise that the hen will stay there."
   "Sacha checked the cloth side was clear of Clap before reaching." :pattern "check the clear cloth side with ?thing" :after #("call-clap"))
   (Beat "lift-cloth" "lift-cloth" sacha.id
   "Sacha reaches into the clear near side and picks up Arno's cloth without reaching over Clap. The hen stays at the rest place during this lift. Sacha gives the cloth directly to Arno, who thanks them and folds it in his hand. The pen remains clear of the public walking path."
   "Sacha recovered the cloth from the clear side and returned it to Arno." :pattern "lift the cloth with ?thing" :after #("check-clear") :reveal #(#(cloth arno.id)))
   (Beat "finish-lift" "finish-lift" arno.id
   "Arno keeps his cloth and stays outside the pen. Clap remains at the rest side, and Sacha watches the hen without asking it for another movement. The feed scoop has stayed at the family home. The group has recovered the cloth without treating the call as an order Clap had to follow."
   "Arno has his cloth and Clap remains at the rest side." :pattern "finish the cloth return with ?thing" :after #("lift-cloth") :group "ending")
   (Beat "choose-wait" "choose-wait" arno.id
   "Arno chooses to leave the cloth for a later check. He says he can do without it for now and does not want Sacha to call Clap away just for the cloth. Sacha agrees to keep the hen's pen in view and check again with Arno later. The cloth stays near Clap."
   "Arno chose to leave the cloth near Clap for a later check." :pattern "choose the later check with ?thing" :after #("compare-plans") :group "plan")
   (Beat "mark-wait" "mark-wait" arno.id
   "Arno writes on his own note: ‘Cloth by Clap; ask Sacha before reaching.’ He keeps the note instead of putting it inside the pen. Sacha reads it and agrees that it records a later check, not a claim the cloth has already been recovered or that Clap has moved away."
   "Arno recorded a later check and kept the note outside the pen." :pattern "mark the later check with ?thing" :after #("choose-wait") :reveal #(#(note arno.id)))
   (Beat "check-wait" "check-wait" sacha.id
   "Sacha looks at the pen once more from outside. Clap is still near the loose cloth; neither has been moved. The other side remains clear, and the public path stays open. Sacha tells Arno they can ask together later rather than make a promise about when the hen will walk away."
   "Sacha confirmed Clap and the cloth remain at the near side." :pattern "check the waiting place with ?thing" :after #("mark-wait"))
   (Beat "finish-wait" "finish-wait" arno.id
   "Arno keeps his note and leaves the cloth in the pen for now. Clap remains beside it, with room to move to the other side. Sacha stays responsible for the hen and agrees to check with Arno later. No one has reached over Clap or claimed the cloth is already back."
   "The cloth remains near Clap and Arno keeps the later-check note." :pattern "finish the later cloth plan with ?thing" :after #("check-wait") :group "ending")
   (Beat "ask-home" "ask-home" sacha.id
   "Sacha and Arno live at the nearby family home, but the visitor is welcome only on the public street for this scene. Clap's low pen is outside and set away from the walking path. Sacha can bring or return things to the home; the visitor does not need to enter it."
   "Sacha kept the visit outside the family home." :pattern "ask ?thing about the home" :after #("ask-sacha"))
   (Beat "ask-scoop" "ask-scoop" sacha.id
   "Clap's feed scoop belongs to Sacha and stays at the family home. Sacha does not need to bring food out or use the scoop to make the hen move for the cloth. A quiet call and a wait are one option; leaving the cloth for later is another."
   "Sacha kept Clap's feed scoop at home and offered two plans without food." :pattern "ask ?thing about the scoop" :after #("ask-sacha"))
   (Beat "ask-owner" "ask-owner" arno.id
   "Arno says the cloth is his, and Sacha owns and looks after Clap. Having the cloth does not mean he should reach across the hen to get it immediately. Sacha can help when there is room; Arno can also decide he does not need the cloth right now."
   "Arno kept ownership of the cloth while accepting Sacha's care of Clap." :pattern "ask ?thing about the cloth owner" :after #("check-cloth"))
   (Beat "ask-rest" "ask-rest" sacha.id
   "Sacha says the rest side is a familiar place for Clap, not a box that closes around the hen. Clap can move away from it again. The group will watch the actual movement and check the cloth side before any lift; pointing to a rest place does not itself move the animal."
   "Sacha distinguished a possible rest place from Clap's actual location." :pattern "ask ?thing about the rest side" :after #("check-rest"))
   (Beat "ask-call" "ask-call" sacha.id
   "Sacha says the quiet call is familiar to Clap, but the hen may ignore it. If Clap stays close to the cloth, the group will leave the cloth and make a later plan. No one will treat the call as permission to lift the hen or reach across it."
   "Sacha set a fallback if Clap does not walk away from the cloth." :pattern "ask ?thing about the call" :after #("compare-plans"))
   (Beat "ask-later" "ask-later" arno.id
   "Arno says he can leave the cloth for now; it is not needed for the next activity. He wants the later note to say where it is and whom to ask. Sacha agrees that a note is useful even though it cannot say when Clap will next move."
   "Arno can wait and wants a clear later-check note." :pattern "ask ?thing about waiting" :after #("compare-plans"))
   (Beat "ask-path" "ask-path" sacha.id
   "Sacha checks that the low pen and the outside waiting place leave the public walking path open. The visitor and Arno can stand beside the pen without blocking someone passing. If anyone needs the way, the group can step aside without moving Clap."
   "Sacha checked that the pen and waiting place leave the street path open." :pattern "ask ?thing about the path" :after #("check-rest"))
   (Beat "ask-note" "ask-note" arno.id
   "Arno has a separate note in his hand. If he leaves the cloth, he can write where it is and ask Sacha to check with him later. He will not put the note inside the pen or write that the cloth has already been picked up."
   "Arno prepared a separate note without claiming the cloth had been recovered." :pattern "ask ?thing about the note" :after #("compare-plans")))
 :rooms [street.id home.id] :cast {sacha.id street.id arno.id street.id clap.id street.id}
 :props {scoop.id None pen None near None rest None cloth None note None outside None}
 :local {pen (Entity "feature" "Clap's low outside pen" #("pen") "A low pen with separate near and rest sides, clear of the public path.") near (Entity "feature" "the cloth side" #("cloth side" "near side") "The side where Arno's cloth fell.") rest (Entity "feature" "the rest side" #("rest side" "rest place") "A separate familiar rest place for Clap.") cloth (Entity "feature" "Arno's small cloth" #("cloth") "Arno's loose cloth, first beside Clap.") note (Entity "feature" "Arno's later-check note" #("note") "A note for checking the cloth with Sacha later.") outside (Entity "feature" "the outside waiting place" #("waiting place") "A place outside the pen, clear of the public path.")}
 :fixtures [scoop.id pen near rest cloth note outside] :closed [home.id] :open-holders {pen "in" near "on" rest "on"} :aliases {sacha.id #("sacha") arno.id #("arno") clap.id #("clap")}
 :answers {"what happened to arno's cloth" result-answer "where did clap go" animal-answer "where is clap's feed scoop" scoop-answer} :village v))
(setv entry-room street.id anchor-facts #("primrose-clap" "primrose-clap-feed-scoop" "sacha-noel" "arno-noel" "primrose-21-primrose-road" "primrose-road")
 walkthroughs {"finish-lift" #("ask arno about the cloth" "ask sacha about clap" "check the cloth with arno" "check the rest place with sacha" "agree the space with arno" "compare the two plans with sacha" "choose to wait for the call with arno" "call clap with sacha" "check the clear cloth side with sacha" "lift the cloth with sacha" "finish the cloth return with arno") "finish-wait" #("ask arno about the cloth" "ask sacha about clap" "check the cloth with arno" "check the rest place with sacha" "agree the space with arno" "compare the two plans with sacha" "choose the later check with arno" "mark the later check with arno" "check the waiting place with sacha" "finish the later cloth plan with arno")})
(setv optional-walkthroughs {"finish-lift" #("ask arno about the cloth" "ask sacha about clap" "ask sacha about the home" "ask sacha about the scoop" "check the cloth with arno" "ask arno about the cloth owner" "check the rest place with sacha" "ask sacha about the rest side" "ask sacha about the path" "agree the space with arno" "compare the two plans with sacha" "ask sacha about the call" "ask arno about waiting" "ask arno about the note" "choose to wait for the call with arno" "call clap with sacha" "check the clear cloth side with sacha" "lift the cloth with sacha" "finish the cloth return with arno")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
