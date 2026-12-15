"Eli decides whether to ask to see a missed practice mark or record the gap."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) step (v.fact "leat-road-lifeguard-shed-practice-step") shed (v.one step.id "building") road (v.one shed.id "street") mat (v.fact "leat-road-lifeguard-shed-practice-step-grip-mat") zora (v.one shed.id "stewards") eli (v.fact "eli-fay") vik (v.fact "vik-crow") board "step-missed-board" screen "step-missed-screen" front "step-missed-front" back "step-missed-back" tray "step-missed-tray" card-one "step-missed-first-card" card-two "step-missed-second-card" circle "step-missed-circle" triangle "step-missed-triangle" first-note "step-missed-first-note" complete "step-missed-complete-note" partial "step-missed-partial-note")
(assert (= "public" (get step.fields "access")))
(assert (= "staff" (get shed.fields "access")))
(assert (shed.allowed? "manage" zora.id))
(assert (= shed.id (mat.one "owner")))
(assert (= step.id (mat.one "kept-at")))
(assert (mat.allowed? "shift" zora.id))
(assert (not (mat.allowed? "take" eli.id)))
(assert (in eli.id (zora.targets "child")))
(assert (in vik.id (zora.targets "neighbor")))
(defn memory-answer [w] (cond (in "show-again" w.story) "Eli saw the circle in the first show and the triangle when Zora showed the second card again." (in "show-hidden" w.story) "Eli saw the first circle. The second mark was shown behind the screen, so he does not know what it was." (in "show-first" w.story) "Eli saw the circle on the first card; the second card has not yet been shown." True "Zora has not yet shown the first practice card."))
(defn view-answer [w] (cond (= (.get w.positions card-two) front) "The second card is face up at the front place; its mark can be seen." (= (.get w.positions card-two) back) "The second card is behind the screen, out of Eli's view." (= (.get w.positions card-two) tray) "The second card is face down on the tray; its mark is not visible." True "The second card has not yet been set out."))
(defn plan-answer [w] (cond (in "finish-repeat" w.story) "Eli asked to see the second card again and recorded both observed marks." (in "finish-gap" w.story) "Eli recorded the first circle and explicitly left the second mark unknown." (in "show-again" w.story) "Eli saw the second mark when Zora showed it at the front; the complete note remains." (in "choose-repeat" w.story) "Eli asked to see the missed second mark again; it is still face down until Zora shows it." (in "choose-gap" w.story) "Eli chose to leave the second mark unknown; his partial note is not yet written." True "Eli has not yet chosen how to handle the missed mark."))
(setv base (connected-story "The Mark Eli Missed" road.id
 "At the public Practice Step, Zora and Eli play a short look-and-memory game. Eli sees the first mark, but a separate screen hides the second when Zora shows it. A guess cannot fill that gap. Eli can ask to see the actual second card again and record both marks, or leave the card face down and record only the part he saw."
 "Watch the actual shows from Eli's place, then repeat the missed mark or record the honest gap."
 {"finish-repeat" #("finish-repeat" "Eli sees the missed card again and records both observed marks.") "finish-gap" #("finish-gap" "Eli records the first mark and leaves the second unknown.")}
 #(
 (Beat "ask-zora" "ask-zora" zora.id
 "Zora manages the staff Leat Road Lifeguard Shed at 48 Kingfisher Way. Its Practice Step is public outside, though the shed itself is for staff. She proposes a small dry-land look-and-memory game with her child Eli: she will show two separate paper marks in order, and he can describe what he actually sees. This is a game on the step, not a water or rescue exercise."
 "Zora proposes a two-card memory game at the public Practice Step." :pattern "ask ?thing about the practice game")
 (Beat "ask-eli" "ask-eli" eli.id
 "Eli says he likes to name a mark after he sees it, but does not want to guess if something blocks his view. He asks Zora to leave a clear choice about repeating a missed show. ‘If I do not know, I can say that,’ he says. Zora agrees that seeing the cards and deciding what to record are separate parts of the game."
 "Eli wants to say when he missed a mark rather than guess." :after #("ask-zora") :pattern "ask ?thing about remembering")
 (Beat "ask-vik" "ask-vik" vik.id
 "Zora's neighbor Vik offers to watch which card position Eli can see. He notices a separate screen at one side of the Practice Step and asks Zora not to block the public path. Zora agrees to use a front display place and a place behind the screen, and to leave the shed closed. Vik will not name a hidden mark for Eli."
 "Vik will check the view and keep the public path clear." :after #("ask-eli") :pattern "ask ?thing about watching")
 (Beat "ask-mat" "ask-mat" zora.id
 "Zora identifies the Practice Step grip mat as belonging to the shed and kept at the public step. She may shift or lend it, while Eli may not take it. It stays at its own place during the card game. The paper cards, screen and notes are separate pieces; the game does not give anyone permission to enter the staff shed."
 "The shed grip mat stays at the public Practice Step." :after #("ask-vik") :pattern "ask ?thing about the step mat")
 (Beat "set-game" "set-game" zora.id
 "Zora sets a small board, a tray, a front card place, and a separate screen with a back place at the public step. The screen leaves the public path clear. Two practice cards start face down on the tray, and Eli waits where he can see the front place but not the back. The shed's grip mat remains at the step. Neither mark has been shown yet."
 "Two face-down cards are ready; the back place is hidden from Eli." :after #("ask-mat") :pattern "set the memory game with ?thing" :reveal #(#(zora.id step.id) #(eli.id step.id) #(vik.id step.id) #(board step.id) #(screen step.id) #(front board) #(back board) #(tray board) #(card-one tray) #(card-two tray)))
 (Beat "check-view" "check-view" eli.id
 "Eli points to the empty front place and says he can see it from his waiting position. Vik stands beside him and confirms that the separate screen blocks the back place. Zora says the two cards are still face down. They agree that the view check is not a card show and does not tell Eli what either mark is."
 "Eli can see the front place but not the back place." :after #("set-game") :pattern "check the show places with ?thing")
 (Beat "show-first" "show-first" zora.id
 "Zora turns the first actual card face up at the front place. Eli sees a circle and names it. Vik sees that Eli is looking at the shown face; Zora leaves the circle visible for inspection and writes FIRST: CIRCLE on a separate note. The second card remains face down on the tray and has not yet been shown."
 "Eli saw the circle on the first card." :after #("check-view") :pattern "show the first card with ?thing" :reveal #(#(card-one front) #(circle card-one) #(first-note board)))
 (Beat "show-hidden" "show-hidden" zora.id
 "Zora moves the actual second card behind the separate screen and turns it face up there. From Eli's waiting place the screen hides the card and its mark. Vik can tell that a card has been moved behind the screen but does not call out its mark. Eli says, ‘I missed that one.’ The first circle remains visible, and the group has not guessed the second mark."
 "The second card is shown behind the screen and Eli cannot see its mark." :after #("show-first") :pattern "show the second card behind the screen with ?thing" :reveal #(#(card-two back) #(triangle card-two)))
 (Beat "put-away" "put-away" zora.id
 "Zora turns the actual second card face down again and returns it to the tray. The mark is hidden. Eli can still see the first circle at the front place, and the first note still says CIRCLE. Vik asks what Eli knows about the second show. ‘Only that I did not see it,’ Eli replies. No one has decided whether to repeat or write a partial note."
 "The missed card is face down again and the first circle stays visible." :after #("show-hidden") :pattern "put the missed card face down with ?thing" :reveal #(#(card-two tray) #(triangle None)))
 (Beat "compare" "compare" eli.id
 "Eli compares the first note with his own observations. He saw and named the first circle; the screen blocked the second face. Zora knows her own card, but agrees not to give Eli its answer as a guess. Vik says an honest partial record can be useful, and a repeated show can give Eli another chance to look. Neither changes what he first missed."
 "Eli knows the first mark and knows he missed the second." :after #("put-away") :pattern "compare what eli saw with ?thing")
 (Beat "discuss" "discuss" zora.id
 "Zora offers Eli two ways to finish. He can ask her to turn the same second card face up at the front place and record what he then actually sees. Or he can keep it face down and write CIRCLE, SECOND NOT SEEN, leaving the missing mark unknown. The first uses another show; the second preserves the limits of the first round. Eli chooses, and Vik will read the result."
 "Eli can request another show or explicitly record the gap." :after #("compare") :pattern "discuss the missed mark with ?thing")
 (Beat "choose-repeat" "choose-repeat" eli.id
 "Eli asks Zora to show the second actual card again at the front place. Zora agrees, but leaves it face down on the tray until she turns it. Vik says permission to repeat is not the same as the result; Eli should wait to look before naming a mark. The first circle remains at the front."
 "Eli asked to see the second card again; it is still face down." :after #("discuss") :group "choice" :pattern "ask to see the missed card with ?thing")
 (Beat "show-again" "show-again" zora.id
 "Zora turns the actual second card face up at the front place beside the first. Eli now sees its triangle and names it. Vik confirms that both cards are in the clear view, and Zora leaves them there for inspection. Eli says he missed the triangle in the original show and saw it only in this repeat. The final note has not yet been written."
 "Eli saw the triangle in the repeated front show." :after #("choose-repeat") :pattern "show the missed card again with ?thing" :reveal #(#(card-two front) #(triangle card-two)))
 (Beat "finish-repeat" "finish-repeat" eli.id
 "Eli writes FIRST: CIRCLE; REPEAT: TRIANGLE on a separate result note and places it on the board beside the two visible cards. Vik reads the note back. The words distinguish the original first show from the later repeat; they do not claim Eli saw the hidden second show. Zora keeps the grip mat at the step and thanks Eli for asking."
 "Both cards and the note recording first and repeat remain at the board." :after #("show-again") :group "ending" :pattern "finish the repeated show with ?thing" :reveal #(#(complete board)))
 (Beat "choose-gap" "choose-gap" eli.id
 "Eli chooses not to repeat the second show. He wants to record the first round as he saw it, with the second mark unknown. The actual second card remains face down on the tray. Zora agrees not to turn it over, and Vik says a blank in a note can be a true result rather than a mistake. The partial note has not yet been written."
 "Eli chose to leave the missed second mark unknown." :after #("discuss") :group "choice" :pattern "choose the missing mark note with ?thing")
 (Beat "finish-gap" "finish-gap" eli.id
 "Eli writes FIRST: CIRCLE; SECOND: NOT SEEN on a separate result note and sets it beside the face-down second card on the tray. Vik reads the note back without turning that card. The first circle remains at the front; the second mark stays hidden and unknown to Eli. Zora keeps the grip mat at the step. The record describes the first round without inventing the missed detail."
 "The partial note sits beside the still face-down second card." :after #("choose-gap") :group "ending" :pattern "finish the missing mark note with ?thing" :reveal #(#(partial tray)))
 (Beat "ask-first" "ask-first" vik.id
 "Vik remembers that Zora showed the first card at the clear front place and Eli named its circle. That observation remains true whether the second show is repeated or left unseen. The first note records that particular show, not a guess about the second card."
 "The first note records Eli's actual circle observation." :after #("show-first") :pattern "ask ?thing about the first show")
 (Beat "ask-gap" "ask-gap" zora.id
 "Zora remembers that the separate screen blocked Eli's view when the second actual card was first shown. The missed show did happen, but Eli could not see its mark from his place. A later repeat would be a new observation; leaving a gap would not make the earlier mark known."
 "The original hidden show and any later repeat are distinct." :after #("put-away") :pattern "ask ?thing about the missed show")
 ) :rooms [road.id shed.id step.id] :closed [shed.id] :cast {zora.id road.id eli.id road.id vik.id road.id} :props {mat.id step.id board None screen None front None back None tray None card-one None card-two None circle None triangle None first-note None complete None partial None}
 :local {board (Entity "feature" "practice memory board" #("memory board" "board") "The separate board for the two practice shows and notes.") screen (Entity "feature" "practice view screen" #("view screen" "screen") "The separate screen hides the back place from Eli.") front (Entity "feature" "front show place" #("front place") "The place Eli can see from his waiting position.") back (Entity "feature" "back show place" #("back place") "The place behind the screen, out of Eli's view.") tray (Entity "feature" "face down card tray" #("card tray" "tray") "The tray for practice cards waiting face down.") card-one (Entity "feature" "first practice card" #("first card") "The first separate card for the memory game.") card-two (Entity "feature" "second practice card" #("second card") "The second separate card for the memory game.") circle (Entity "item" "first circle mark" #("circle mark") "The circle on the first shown card.") triangle (Entity "item" "second picture mark" #("second mark") "The triangle on the second card, visible during its front show.") first-note (Entity "item" "first show note" #("first note") "FIRST: CIRCLE.") complete (Entity "item" "repeated show note" #("result note") "FIRST: CIRCLE; REPEAT: TRIANGLE.") partial (Entity "item" "missing mark note" #("result note") "FIRST: CIRCLE; SECOND: NOT SEEN.")}
 :fixtures [mat.id board screen front back tray card-one card-two circle triangle first-note complete partial] :open-holders {board "on" front "on" back "on" tray "on" card-one "on" card-two "on"} :aliases {zora.id #("zora") eli.id #("eli") vik.id #("vik") mat.id #("grip mat")} :answers {"memory" memory-answer "view" view-answer "plan" plan-answer "where is second card" (fn [w] (at-item w card-two))} :village v))
(defclass StepMissed [base]
 (defn here? [self id]
  (if (and (in id #(card-two triangle)) (= (.get self.positions card-two) back)) False (.here? (super) id))))
(setv story-type StepMissed entry-room road.id anchor-facts #("leat-road-lifeguard-shed-practice-step" "leat-road-lifeguard-shed-practice-step-grip-mat" "leat-road-lifeguard-shed" "kingfisher-way" "zora-fay" "eli-fay" "vik-crow"))
(setv common #("ask zora about the practice game" "ask eli about remembering" "ask vik about watching" "ask zora about the step mat" "set the memory game with zora" "go to practice step" "check the show places with eli" "show the first card with zora" "show the second card behind the screen with zora" "put the missed card face down with zora" "compare what eli saw with eli" "discuss the missed mark with zora"))
(setv walkthroughs {"finish-repeat" (+ common #("ask to see the missed card with eli" "show the missed card again with zora" "finish the repeated show with eli")) "finish-gap" (+ common #("choose the missing mark note with eli" "finish the missing mark note with eli"))})
(setv optional-walkthroughs {"finish-gap" (+ common #("ask vik about the first show" "ask zora about the missed show" "choose the missing mark note with eli" "finish the missing mark note with eli"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
