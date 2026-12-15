"Fia chooses how to put her picture through a small practice stage."
(import sys)
(import storylisps.adventures.network [ItemView])
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(import storylisps.village.worlds.kingfisher-rail-clip-middle [spare-detail])
(setv v (Village) fia (v.fact "fia-saab") rami (v.fact "rami-saab") salma (v.fact "salma-saab") home (v.one fia.id "home") road (v.one home.id "street") table "fia-stage-table" stage "fia-stage-stage" opening "fia-stage-slot" top "fia-stage-top" top-open "fia-stage-top-open" card "fia-stage-card" picture "fia-stage-picture" upright "fia-stage-upright" sideways "fia-stage-sideways" slot "fia-stage-slot-place" top-place "fia-stage-top-place" front "fia-stage-front" back "fia-stage-back" blank "fia-stage-blank" blank-slot "fia-stage-blank-slot" inside "fia-stage-inside" inside-upright "fia-stage-inside-upright" fit-note "fia-stage-fit-note" turn-note "fia-stage-turn-note" slot-result "fia-stage-slot-result" top-result "fia-stage-top-result")
(assert (= "family" (get home.fields "access")))
(assert (in rami.id (fia.targets "sibling")))
(assert (in salma.id (fia.targets "parent")))
(defn fit-answer [w] (cond (in "check-top" w.story) "The six-by-four practice card was too wide upright for the five-wide slot, fit sideways through it, and had room to turn inside. The separate top opening also fit it." (in "check-turn" w.story) "The six-by-four blank fit the five-wide slot sideways and had room to turn inside. The top opening has not yet been checked." (in "try-side" w.story) "The blank fit through the slot sideways. The space to turn it inside has not yet been checked." (in "try-wide" w.story) "The blank was too wide for the slot in its upright position; the sideways test remains." True "Fia has not yet compared a practice card with the slot."))
(defn picture-answer [w] (cond (= (.get w.positions card) front) "Fia's actual picture card is upright at the front stage place." (= (.get w.positions card) back) "Fia's actual picture card is upright at the back stage place." (= (.get w.positions card) slot) "Fia's actual picture card is partway through the narrow slot; the picture is hidden by the frame." (= (.get w.positions card) top-place) "Fia's actual picture card is being lowered through the open top; the picture is hidden inside the frame." (= (.get w.positions card) sideways) "Fia's actual picture card is sideways at the outside work place." (= (.get w.positions card) upright) "Fia's actual picture card is upright at the outside work place." True "Fia has not yet set out her actual picture card."))
(defn plan-answer [w] (cond (in "finish-slot" w.story) "Fia turned her card sideways through the slot, turned it upright inside and left it at the front stage place. The top stays closed." (in "finish-top" w.story) "Fia opened the top and lowered her card upright to the back stage place. The top remains open for another change." (in "insert-slot" w.story) "The actual sideways card is in the slot; turning it upright inside remains." (in "turn-slot" w.story) "The actual card is sideways outside; it has not yet passed through the slot." (in "lower-top" w.story) "The actual upright card is partway through the open top; placing it inside remains." (in "open-top" w.story) "The top is open; the actual card is still outside." (in "choose-slot" w.story) "Fia chose the slot; the actual card is still upright outside." (in "choose-top" w.story) "Fia chose the top; it remains closed until she opens it." True "Fia has not yet chosen an entry for her picture."))
(setv base (connected-story "Fia's Picture Finds a Way In" road.id
 "Fia makes a small paper stage outside her family home and wants to put her picture inside without cutting or folding it. A narrow side slot and a separate top flap offer possible ways in. Fia and her family can test a matching blank before she chooses how to move her own card."
 "Check a separate matching blank, then let Fia move her actual picture into the stage by her chosen entry."
 {"finish-slot" #("finish-slot" "Fia uses the side slot and leaves her picture at the front stage place.") "finish-top" #("finish-top" "Fia uses the top opening and leaves her picture at the back stage place.")}
 #(
 (Beat "ask-fia" "ask-fia" fia.id
 "Outside 21 Kingfisher Way, Fia points to her paper stage's side slot and top flap. ‘I would rather find a way in than cut my card smaller,’ she says. The family home stays closed and the game is outside."
 "Fia wants her picture upright inside without folding or cutting it." :pattern "ask ?thing about the stage")
 (Beat "ask-rami" "ask-rami" rami.id
 "Fia's sibling Rami says the slot looks narrow when the card is held upright. He offers a blank card cut to the same size for a dry practice, so Fia does not have to force or mark her own picture. ‘It might pass if we turn it,’ he says. Fia agrees to test that idea and to keep her actual picture separate until she chooses."
 "Rami offers a same-size blank for the entry checks." :after #("ask-fia") :pattern "ask ?thing about the slot")
 (Beat "ask-salma" "ask-salma" salma.id
 "Salma, Fia and Rami's mother, asks them to check that there is room to turn a card inside the stage after it passes the slot. She also points to the separate top flap. If the top opens wide enough, the picture might be lowered upright to the back place. Neither route needs the card cut. Fia says she will choose after the actual-size checks."
 "Salma asks about inside turning space and the top opening." :after #("ask-rami") :pattern "ask ?thing about the inside")
 (Beat "set-stage" "set-stage" fia.id
 "Fia sets the paper stage, her star card and Rami's matching blank on the outside table. The top starts closed. A front and a back place can hold the card upright. Fia leaves her star upright outside the stage while Rami tests the blank."
 "The actual star card waits outside while a same-size blank is ready." :after #("ask-salma") :pattern "set the paper stage with ?thing" :reveal #(#(table road.id) #(stage table) #(opening stage) #(top stage) #(upright table) #(sideways table) #(slot opening) #(top-place stage) #(front stage) #(back stage) #(inside stage) #(inside-upright stage) #(blank-slot opening) #(card upright) #(picture card) #(blank table)))
 (Beat "check-sizes" "check-sizes" salma.id
 "Salma checks the actual picture and blank against the same simple unit marks. Both cards are six units across in their upright position and four across when turned sideways; the slot is five units wide. The numbers describe the paper pieces on this table. Fia says the upright width is the one that must pass the slot; she has not tried pushing either card through yet."
 "Both cards match in size and the slot is five units wide." :after #("set-stage") :pattern "check the card sizes with ?thing")
 (Beat "try-wide" "try-wide" rami.id
 "Rami holds the actual blank upright at the slot entrance without forcing it. Its six-wide edge cannot pass the five-wide opening. He returns the blank to the table and writes UPRIGHT: TOO WIDE on a separate note. Fia's star card remains upright outside the stage. Salma says this is a width check, not a reason to bend or tear the picture."
 "The upright blank is too wide for the slot." :after #("check-sizes") :pattern "try the upright blank with ?thing" :reveal #(#(fit-note table)))
 (Beat "turn-blank" "turn-blank" rami.id
 "Rami turns the same blank so its four-wide side leads and places it at the slot entrance. He leaves the actual blank there for inspection before passing it through. Fia's own star card remains upright at the separate outside place, untouched. Salma checks that the group is using the same slot and has not widened it."
 "The blank is sideways at the slot before the fit test." :after #("try-wide") :pattern "turn the blank sideways with ?thing" :reveal #(#(blank blank-slot)))
 (Beat "try-side" "try-side" rami.id
 "Rami moves the actual sideways blank through the five-wide slot into the practice stage. It passes without bending. He leaves it sideways in a separate inside place for inspection. The real star card remains outside, and the group has not yet checked whether there is room to turn the blank upright once it is inside."
 "The sideways blank passes the slot and waits inside." :after #("turn-blank") :pattern "pass the sideways blank with ?thing" :reveal #(#(blank inside)))
 (Beat "check-turn" "check-turn" salma.id
 "Salma gently turns the same blank upright inside the stage. Its corners clear the stage sides, and the front place can hold it without folding. Rami writes SIDEWAYS THROUGH; TURNS INSIDE on a second note. She leaves the blank upright inside for inspection. The stage top remains closed, and Fia's actual picture has not moved."
 "The matching blank had room to turn upright inside." :after #("try-side") :pattern "check the inside turn with ?thing" :reveal #(#(blank inside-upright) #(turn-note table)))
 (Beat "clear-inside" "clear-inside" salma.id
 "Salma returns the actual blank from the inside test place to the outside table. The note stays where everyone can read the checked result. The real picture has not yet entered the stage, and the top remains closed before its own separate check."
 "The tested blank is outside again; the real picture remains outside." :after #("check-turn") :pattern "clear the inside blank with ?thing" :reveal #(#(blank table)))
 (Beat "check-top" "check-top" rami.id
 "Rami opens the separate top flap and lowers the actual matching blank partway into its opening. The full six-wide edge fits through the top without turning. He leaves the blank partway in the opening for inspection; it is not Fia's picture and has not been placed at the back. Fia says the two openings can lead to different places in her stage."
 "The top opening fits the upright matching blank." :after #("clear-inside") :pattern "check the top opening with ?thing" :reveal #(#(top-open top) #(blank top-place)))
 (Beat "clear-top" "clear-top" rami.id
 "Rami returns the blank to the table and closes the top flap. Both entry tests are complete. Fia's star card is still upright at its outside work place, and the stage has neither the star nor blank inside. Salma keeps the two notes separate: the slot needs a sideways entry and inside turn; the top accepts the upright width."
 "The top is closed after the check; Fia's actual picture is still outside." :after #("check-top") :pattern "close the tested top with ?thing" :reveal #(#(blank table) #(top-open None)))
 (Beat "discuss" "discuss" fia.id
 "Fia compares the two ways. She can turn her actual card sideways, pass it through the slot and turn it upright at the front place, keeping the top closed. Or she can open the top and lower the card upright to the back place, leaving the flap open for another picture change. Both need her to move the actual card, not just the blank. Rami agrees to watch without deciding for her."
 "Fia can use the slot and front place or the open top and back place." :after #("clear-top") :pattern "discuss the picture entry with ?thing")
 (Beat "choose-slot" "choose-slot" fia.id
 "Fia chooses the side slot. Her star card remains upright outside, and the top flap stays closed. She asks Rami to watch as she turns the actual card to the tested four-wide orientation; he agrees not to push it for her. The card has not yet been turned or placed in the slot."
 "Fia chose the slot; her actual picture remains upright outside." :after #("discuss") :group "choice" :pattern "choose the side slot with ?thing")
 (Beat "turn-slot" "turn-slot" fia.id
 "Fia turns her own actual picture card sideways at the outside work place. The same star is on it, but its four-wide edge now leads toward the slot. Rami checks that the top is still closed. The card remains outside so the visitor can inspect its new orientation before it moves into the frame."
 "Fia's actual card is sideways outside the slot." :after #("choose-slot") :pattern "turn fias card sideways with ?thing" :reveal #(#(card sideways)))
 (Beat "insert-slot" "insert-slot" fia.id
 "Fia slides the actual sideways card partway through the checked slot. The frame hides the star from the audience side while the card is in the slot. She pauses with the card in that position; it has not yet been turned upright inside. Salma says to keep the same card and allow its corners the clearance they checked with the blank."
 "The actual sideways card is in the slot; the star is hidden by the frame." :after #("turn-slot") :pattern "slide fias card into the slot with ?thing" :reveal #(#(card slot)))
 (Beat "finish-slot" "finish-slot" fia.id
 "Fia moves the same card through the slot, turns it upright in the checked inside space, and sets it at the front stage place. The star is visible to the audience again. The top remains closed. Rami writes STAR UPRIGHT AT FRONT; SLOT USED on a separate note. Fia did not cut or fold her card; she changed its orientation only while passing the slot."
 "The star card is upright at the front and the stage top stays closed." :after #("insert-slot") :group "ending" :pattern "finish the slot picture with ?thing" :reveal #(#(card front) #(slot-result table)))
 (Beat "choose-top" "choose-top" fia.id
 "Fia chooses the top opening because she wants her picture upright as it enters and at the back stage place. The top is still closed, and the actual star card remains upright outside. Rami agrees to watch while she opens the flap, then leaves her to move her own card. The blank and the earlier fit notes remain on the table."
 "Fia chose the top; it has not yet been opened." :after #("discuss") :group "choice" :pattern "choose the top opening with ?thing")
 (Beat "open-top" "open-top" fia.id
 "Fia opens the actual top flap and leaves it upright. Her own star card remains upright at the outside work place. Salma checks that the top opening matches the one tested with the blank. The card has not yet entered, and the audience can still see its star at the outside place."
 "The top is open and Fia's card is still outside." :after #("choose-top") :pattern "open the stage top with ?thing" :reveal #(#(top-open top)))
 (Beat "lower-top" "lower-top" fia.id
 "Fia lowers her actual upright card partway through the open top. The stage frame hides the star from the audience side during this movement. She pauses with the card inside the top opening for inspection; it has not yet reached the back place. Rami says the card is still upright and has not been folded."
 "The upright card is partway through the top; the star is hidden by the frame." :after #("open-top") :pattern "lower fias card through the top with ?thing" :reveal #(#(card top-place)))
 (Beat "finish-top" "finish-top" fia.id
 "Fia lowers the same upright card to the back stage place, where the star is visible to the audience again. The top flap remains open for another picture change. Rami writes STAR UPRIGHT AT BACK; TOP OPEN on a separate note. Fia did not cut, fold or turn her picture; the actual card and open flap remain where she left them."
 "The star card is upright at the back and the stage top remains open." :after #("lower-top") :group "ending" :pattern "finish the top picture with ?thing" :reveal #(#(card back) #(top-result table)))
 (Beat "ask-first" "ask-first" rami.id
 "Rami recalls that the matching blank was six units wide upright and did not pass the five-wide slot in that orientation. Turning it gave a four-wide leading side. The first check remains true if Fia chooses either the slot or the top, and the blank is not her star card."
 "The first width check used the separate matching blank." :after #("try-wide") :pattern "ask ?thing about the first width")
 (Beat "ask-inside" "ask-inside" salma.id
 "Salma recalls turning the matching blank upright inside after it passed sideways through the slot. Its corners cleared the sides in that test. This showed room for the matching blank in this stage; it did not put Fia's actual star card inside. Any entry of Fia's card is a separate action by Fia."
 "The inside turn check used the matching blank." :after #("check-turn") :pattern "ask ?thing about the inside check")
 ) :rooms [road.id home.id] :closed [home.id] :cast {fia.id road.id rami.id road.id salma.id road.id} :props {table None stage None opening None top None top-open None card None picture None upright None sideways None slot None top-place None front None back None blank None blank-slot None inside None inside-upright None fit-note None turn-note None slot-result None top-result None}
 :local {table (Entity "feature" "outside stage table" #("stage table") "The outside table for Fia's small paper stage.") stage (Entity "feature" "small paper stage" #("paper stage" "stage") "Fia's separate paper stage with a side slot and a top flap.") opening (Entity "feature" "narrow stage slot" #("stage slot") "The narrow side slot in Fia's paper stage.") top (Entity "feature" "stage top flap" #("top flap") "The separate top flap of Fia's stage.") top-open (Entity "item" "open stage top" #("open top") "The stage top flap is open.") card (Entity "feature" "Fia's picture card" #("picture card") "Fia's actual picture card for the stage.") picture (Entity "item" "Fia's star picture" #("star picture" "star") "The star on Fia's actual picture card.") upright (Entity "feature" "upright outside place" #("upright place") "The outside place for Fia's card held upright.") sideways (Entity "feature" "sideways outside place" #("sideways place") "The outside place for Fia's card turned sideways.") slot (Entity "feature" "side slot entry place" #("slot entry") "The position of Fia's card partway through the narrow slot.") top-place (Entity "feature" "top entry place" #("top entry") "The position partway through the open top.") front (Entity "feature" "front stage place" #("front place") "The inside place for the upright picture from the slot.") back (Entity "feature" "back stage place" #("back place") "The inside place for the upright picture from the top.") blank (Entity "item" "matching blank card" #("blank card") "Rami's separate matching blank for the size checks.") blank-slot (Entity "feature" "blank slot entrance" #("blank entrance") "The slot entrance for the sideways blank test.") inside (Entity "feature" "inside blank test place" #("inside place") "The inside place where the sideways blank is checked before turning.") inside-upright (Entity "feature" "upright inside test place" #("upright test place") "The place for the matching blank after it is turned upright inside.") fit-note (Entity "item" "upright width note" #("width note") "UPRIGHT: TOO WIDE FOR SLOT.") turn-note (Entity "item" "inside turn note" #("turn note") "SIDEWAYS THROUGH; TURNS INSIDE.") slot-result (Entity "item" "slot picture note" #("result note") "STAR UPRIGHT AT FRONT; SLOT USED.") top-result (Entity "item" "top picture note" #("result note") "STAR UPRIGHT AT BACK; TOP OPEN.")}
 :fixtures [table stage opening top top-open card picture upright sideways slot top-place front back blank blank-slot inside inside-upright fit-note turn-note slot-result top-result] :open-holders {table "on" stage "on" opening "on" top "on" card "on" upright "on" sideways "on" slot "on" top-place "on" front "on" back "on" blank-slot "on" inside "on" inside-upright "on"} :aliases {fia.id #("fia") rami.id #("rami") salma.id #("salma")} :answers {"fit" fit-answer "picture" picture-answer "plan" plan-answer "where is picture card" (fn [w] (at-item w card))} :village v))
(defclass FiaStage [base]
 (defn here? [self id]
  (if (and (= id picture) (in (.get self.positions card) #(slot top-place))) False (.here? (super) id))))
(setv loop-here "fia-stage-borrowed-loop")
(defn loop-answer [world]
 (cond (in "leave-star" world.story) "The spare loop helped Rami lift the blank. Fia left the star in view and returned the loop."
       (in "lift-star" world.story) "The spare loop helped Rami lift the blank. He used it again to lift the star at Fia's word, and Fia returned it."
       (in "show-star" world.story) "The star is at the back with the loop on its card. The group can leave it there or lift it out."
       (in "lift-blank" world.story) "Rami lifted the blank out. The loop is still on that blank, and the star has not moved."
       (in "choose-loop" world.story) "The blank is at the back with the loop on it. Rami has yet to try the lift."
       True "Fia has not tried a spare loop at the stage."))
(defclass LoopStage [FiaStage]
 (setv import-views {#("kingfisher-rail-clip-middle" "fia-spare-stage-loop")
                     (ItemView loop-here (Entity "item" "Fia's spare stage loop" #("stage loop" "spare loop") spare-detail))}
       open-holders (| FiaStage.open-holders {blank "on"})
       answers (| FiaStage.answers {"what did the stage loop do" loop-answer})
       linked-outcomes {"story" {"leave-star" #("star-stays-on-stage" "Fia keeps the star in view after Rami's lift test.")
                                 "lift-star" #("star-lifted-at-the-word" "Rami lifts the star at Fia's word.")}}
       beats (+ FiaStage.beats #(
        (Beat "choose-loop" "choose-loop" fia.id
         "Fia borrows the spare loop and slips it round Rami's blank card. She opens the top and sets the blank at the back with the loop in reach. ‘Test the way out first,’ she says. Her star is still outside."
         "The stage is open with the loop on the blank." :pattern "choose the stage loop with ?thing"
         :after #("discuss") :carry #(loop-here) :group "choice"
         :reveal #(#(top-open top) #(blank back) #(loop-here blank)))
        (Beat "lift-blank" "lift-blank" rami.id
         "Rami holds the loop and lifts the blank through the open top. It clears the flap. He sets it back on the table with the loop still on it. Fia checks the star has stayed where she left it."
         "Rami lifted the blank and left the loop on it." :pattern "lift the blank with the loop with ?thing"
         :after #("choose-loop") :reveal #(#(blank table)))
        (Beat "show-star" "show-star" fia.id
         "Fia moves the loop from the blank to her star card and lowers it upright through the open top. Rami sees the star from the front. ‘Leave it up a little, or lift it when I give the word?’ Fia asks."
         "Fia put the star at the back with the loop on it." :pattern "show the star with the loop with ?thing"
         :after #("lift-blank") :reveal #(#(card back) #(loop-here card)))
        (Beat "leave-star" "leave-star" fia.id
         "‘Let's leave it up,’ says Fia. She slips the loop off and puts it back in your hand. Rami can still see the star at the back, and the top stays open."
         "Fia left the star in view and returned the loop." :pattern "leave the star in view with ?thing"
         :after #("show-star") :group "loop-ending" :reveal #(#(loop-here "pack")))
        (Beat "lift-star" "lift-star" rami.id
         "Fia says, ‘Now.’ Rami lifts her star card by the loop and puts it upright on the outside table. The stage is empty again. Fia slips the loop off and gives it back to you."
         "Rami lifted the star at Fia's word and Fia returned the loop." :pattern "lift the star at fias word with ?thing"
         :after #("show-star") :group "loop-ending" :reveal #(#(card upright) #(loop-here "pack"))))))
 (defn take [self item]
  (when (and (= item loop-here) (in (.get self.positions item) #(blank card)))
   (raise (RuleError "Fia will give back the loop when the test is over.")))
  (.take (super) item)))
(setv story-type LoopStage entry-room road.id anchor-facts #("fia-saab" "rami-saab" "salma-saab" "kingfisher-21-kingfisher-way" "kingfisher-way"))
(setv common #("ask fia about the stage" "ask rami about the slot" "ask salma about the inside" "set the paper stage with fia" "check the card sizes with salma" "try the upright blank with rami" "turn the blank sideways with rami" "pass the sideways blank with rami" "check the inside turn with salma" "clear the inside blank with salma" "check the top opening with rami" "close the tested top with rami" "discuss the picture entry with fia"))
(setv walkthroughs {"finish-slot" (+ common #("choose the side slot with fia" "turn fias card sideways with fia" "slide fias card into the slot with fia" "finish the slot picture with fia")) "finish-top" (+ common #("choose the top opening with fia" "open the stage top with fia" "lower fias card through the top with fia" "finish the top picture with fia"))})
(setv optional-walkthroughs {"finish-slot" (+ common #("ask rami about the first width" "ask salma about the inside check" "choose the side slot with fia" "turn fias card sideways with fia" "slide fias card into the slot with fia" "finish the slot picture with fia"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
