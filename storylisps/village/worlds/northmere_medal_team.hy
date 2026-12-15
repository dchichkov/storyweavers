"The Turn They Share"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "mirror-turn") hut (village.fact "basin-sports-hut") hook (village.fact "basin-sports-hut-medal-hook") hut-loop (village.fact "basin-sports-hut-medal-hook-loop") celia (village.fact "celia-cruz") bea (village.fact "bea-cruz") luka (village.fact "luka-pond") board "medal-team-board" start "medal-team-start" bend "medal-team-bend" end "medal-team-end" token "medal-team-token" card "medal-team-card" local-note "medal-local-loop-note" flat-note "medal-flat-note" borrowed-note "medal-borrowed-loop-note")
(assert (= road.id (hut.one "street")))
(assert (= hut.id (hook.one "building")))
(assert (= "public" (get hut.fields "access") (get hook.fields "access")))
(assert (hut.allowed? "manage" celia.id))
(assert (= hook.id (hut-loop.one "kept-at")))
(assert (hut-loop.allowed? "shift" celia.id))
(assert (not (hut-loop.allowed? "take" luka.id)))
(assert (in bea.id (celia.targets "child")))
(defn challenge-answer [w] (cond (in "play-round" w.story) "Bea called the bend, Luka moved the token, then Luka called and Bea moved it to the end." (in "practice-call" w.story) "The players practiced a call and a wait before moving the token." True "The cooperative round has not yet been played."))
(defn display-answer [w] (cond (in "finish-borrowed" w.story) "The shared card hangs from the medal hook on Irma's tested spare loop." (in "finish-hook" w.story) "The shared card hangs from the medal hook on the hut's own loop." (in "finish-flat" w.story) "The shared card lies flat with Luka; the medal hook remains free." True "The players have not chosen where to keep the shared card."))
(defn fit-answer [w] (cond (in "return-irma-loop" w.story) "Irma's spare loop fit the actual slot and hook and was returned to the visitor after the test." (in "try-irma-loop" w.story) "Irma's spare loop holds the actual card at the medal hook for the fit test." (in "test-local-loop" w.story) "Celia checked that the hut loop and the actual card slot fit the medal hook." True "The actual card and medal hook have not yet been checked together."))
(setv story-type (connected-story "The Turn They Share" road.id
 "At Basin Sports Hut, Bea and Luka want a cooperative challenge rather than a score. They will move one token along a marked path, taking turns to call and move. Celia offers the public medal hook for their shared result card, if both players want it displayed and the card fits."
 "Play the shared path, test the card at the hook, and agree where to keep it."
 {"finish-hook" #("finish-hook" "The shared card hangs on the hut's own loop.") "finish-flat" #("finish-flat" "Luka keeps the shared card flat.")}
 #(
 (Beat "ask-celia" "ask-celia" celia.id
 "Celia welcomes Bea and Luka to the public sports hut. ‘The medal hook can hold more than a medal,’ she says, ‘but it belongs to the hut and we should check the card and loop before hanging anything.’ The players want a cooperative challenge: one will call the next place while the other moves a token. Celia offers a separate board and asks them to agree how the calls work."
 "Celia offers a cooperative path and the public medal hook for an agreed card." :pattern "ask ?thing about the challenge")
 (Beat "visit-hook" "visit-hook" celia.id
 "Celia brings the group to the public medal hook inside the hut. The hut's cotton loop stays at the hook; Celia can move it, but Luka may not take it. Bea sets a separate board with a start, bend, and end. Luka puts one token at the start. The path is a practice game, not a score or a claim that someone won."
 "The group sets a three-place path beside the public medal hook." :pattern "visit the hook with ?thing" :after #("ask-celia") :reveal #(#(celia.id hook.id) #(bea.id hook.id) #(luka.id hook.id) #(board hook.id) #(token start) #(card board)))
 (Beat "ask-bea" "ask-bea" bea.id
 "Bea suggests that a caller name the next place and then wait for the player moving it to say ready. ‘I do not want to pull the token while Luka is still thinking,’ she says. Luka agrees and asks to move first. After the bend they can swap jobs so each has a call and a move. Celia says the shared card can describe that order without recording a personal score."
 "Bea proposes a call, a ready answer, and a swap of roles at the bend." :pattern "ask ?thing about the calls" :after #("visit-hook"))
 (Beat "practice-call" "practice-call" luka.id
 "Bea says ‘bend.’ Luka says ‘ready’ and moves the token from the start to the bend. Bea waits for his answer rather than moving it for him. Luka asks to put it back before the real round; Bea agrees, and he returns it to the start. Celia asks them to make the role swap explicit in the round, so a reader can understand what they did together."
 "Bea and Luka practice a call and ready answer, then reset the token." :pattern "practice the call with ?thing" :after #("ask-bea") :reveal #(#(token start)))
 (Beat "reach-bend" "reach-bend" luka.id
 "Bea calls ‘bend.’ Luka says ‘ready’ and moves the token from the start to the bend. He leaves it there so the players can see the first move before changing roles. Bea says she is ready to become the moving player; Luka will call the end. Celia asks them to keep the path and token in place while they swap."
 "Luka moves to the bend after Bea's call; the players prepare to swap roles." :pattern "reach the bend with ?thing" :after #("practice-call") :reveal #(#(token bend)))
 (Beat "play-round" "play-round" luka.id
 "Luka calls ‘end,’ Bea says ‘ready,’ and she moves the token from the bend to the end. Neither moves on the other's behalf. Celia writes their agreed shared result on a separate card: Bea called and Luka moved; then Luka called and Bea moved. Both players check the words and agree that this describes the round without a personal score."
 "The players swap caller and moving player at the bend and reach the end together." :pattern "play the shared path with ?thing" :after #("reach-bend") :reveal #(#(token end)))
 (Beat "ask-display" "ask-display" bea.id
 "Bea would like the shared card where another player can see it. Luka says he is comfortable showing this description, but he would also be happy to keep it flat. Celia says neither person must display it merely because the hook is free. She offers to test the hut's loop through the actual card slot and on the medal hook before the players decide."
 "Both players agree they can show the shared card or keep it flat." :pattern "ask ?thing about the card" :after #("play-round"))
 (Beat "test-local-loop" "test-local-loop" celia.id
 "Celia checks the hut's loop against the actual card slot and the medal hook. She passes the loop through the slot without tearing it and hangs the card briefly. Bea can read the shared order. Luka takes the card down with Celia's help, and Celia returns the hut loop to its place at the hook. The test establishes this card and this hook fit the hut's loop; the players still choose whether to display it."
 "The hut loop fits the actual card slot and medal hook; Celia returns it after the test." :pattern "test the hut loop with ?thing" :after #("ask-display"))
 (Beat "choose-hook" "choose-hook" luka.id
 "Luka agrees with Bea to show the shared card. Celia passes the hut's loop through its slot and hangs it on the medal hook. Bea checks the words still say both names and roles; Luka agrees they can remain public. Celia leaves the hut loop with the card at the hook, not in anyone's pack. The token remains at the end of the practice path."
 "Both players agree to hang their shared card using the hut's loop." :pattern "choose the hook with ?thing" :after #("test-local-loop") :group "choice" :reveal #(#(card hook.id) #(hut-loop.id card) #(local-note board)))
 (Beat "choose-flat" "choose-flat" luka.id
 "Luka chooses to keep the shared card flat for now, and Bea agrees. Celia leaves the hut loop at the medal hook and gives Luka the separate card. Bea can still describe the round without putting it on public display. Luka places the card in his hand and checks the shared order once more; the token remains at the end of the practice path."
 "Both players agree to keep the shared card flat with Luka." :pattern "choose the flat card with ?thing" :after #("test-local-loop") :group "choice" :reveal #(#(card luka.id) #(flat-note board)))
 (Beat "finish-hook" "finish-hook" celia.id
 "Celia reads the card at the hook: Bea called and Luka moved; then Luka called and Bea moved. Both players confirm it describes their shared round. The hut loop holds the card at the public hook, and the token remains at the end. Celia says a later group can choose its own game and display; this card is not a record of a winner."
 "The shared round is shown at the hook on the hut's loop." :pattern "finish the hook display with ?thing" :after #("choose-hook") :group "ending")
 (Beat "finish-flat" "finish-flat" celia.id
 "Celia asks Luka to read the flat card, and he names the two calls and moves. Bea agrees that it describes their round. Luka keeps the card, while the medal hook and its loop remain free for another use. The token stays at the end of the practice path. Celia says the round is complete even though the players chose not to hang its record."
 "Luka keeps the shared card flat and the medal hook remains free." :pattern "finish the flat card with ?thing" :after #("choose-flat") :group "ending")
 (Beat "ask-loop" "ask-loop" celia.id
 "You ask whether Luka may take the medal hook loop home. Celia says it belongs to the hut and stays at the hook. She may shift it for the display and can let the players use it here. Luka agrees to ask before handling it. The separate shared card belongs to the players' round; its public display needs both Bea's and Luka's agreement."
 "Celia can shift the hut loop, which stays at the medal hook." :pattern "ask ?thing about the hut loop" :after #("visit-hook"))
 (Beat "ask-ready" "ask-ready" luka.id
 "Luka practices saying ‘ready’ before moving the token. Bea says she can wait without counting the pause as a mistake. Celia asks what happens if Luka is not ready. ‘He can say wait,’ Bea says. Luka tries that word and Bea keeps her hands still. They reset the token before the round so the real calls and moves begin at the same start."
 "A player can say wait before moving; the other keeps the token still." :pattern "ask ?thing about ready" :after #("practice-call"))
 (Beat "ask-score" "ask-score" bea.id
 "Bea says the shared card is about the order of help, not how many points one person won. Luka agrees to name both roles but does not want an individual score added. Celia says a visitor should not have to infer a winner from a card that records how they worked together. She writes only the agreed calls and moves."
 "The shared card records roles and order rather than a personal score." :pattern "ask ?thing about the result" :after #("play-round"))
 (Beat "ask-fit" "ask-fit" luka.id
 "Luka points to the slot already in their shared card. Celia says she will not cut a larger slot just to make a loop fit. She will check this card and the actual medal hook gently, then take the card down before the players decide. Bea asks if a different loop would need the same check. Celia says yes: a fit elsewhere does not prove a fit here."
 "Celia will test the actual card slot and hook without cutting the card." :pattern "ask ?thing about the fit" :after #("ask-display")))
 :rooms [road.id hut.id hook.id] :cast {celia.id road.id bea.id road.id luka.id road.id} :props {hut-loop.id hook.id board None start board bend board end board token None card None local-note None flat-note None borrowed-note None}
 :local {board (Entity "feature" "cooperative path board" #("board") "A board with a start, bend, and end for the shared path.") start (Entity "feature" "path start" #("start") "The beginning of the cooperative path.") bend (Entity "feature" "path bend" #("bend") "The place where Bea and Luka swap caller and moving player.") end (Entity "feature" "path end" #("end") "The end of the cooperative path.") token (Entity "item" "path token" #("token") "One token that the players move in turn.") card (Entity "feature" "shared round card" #("shared card") "A card with an existing slot and the agreed order of calls and moves.") local-note (Entity "item" "hut loop note" #("note") "Both players agreed to show the shared card using the hut's loop.") flat-note (Entity "item" "flat card note" #("note") "The shared card stays flat with Luka; the hook and hut loop remain free.") borrowed-note (Entity "item" "spare loop note" #("note") "Irma's spare loop was fitted to this card and hook; the card is displayed with both players' agreement.")}
 :fixtures [hut-loop.id board start bend end token card local-note flat-note borrowed-note] :open-holders {board "on" start "on" bend "on" end "on" card "on"} :aliases {celia.id #("celia") bea.id #("bea") luka.id #("luka") hook.id #("medal hook")}
 :answers {"challenge" challenge-answer "display" display-answer "fit" fit-answer} :village village))
(defclass MedalTeam [story-type]
 (setv import-views {#("northmere-irma-loop" "irma-spare-cloth-loop") (ItemView "irma-spare-loop-here" (Entity "item" "Irma's spare cloth loop" #("spare loop") "Irma's separate buttoned cloth loop, tested on her practice card and hook; another card and hook need their own checks."))}
       linked-outcomes {"story" {"finish-borrowed" #("finish-borrowed" "The shared card hangs on Irma's separately tested loop.")}}
       beats (+ story-type.beats #((Beat "try-irma-loop" "try-irma-loop" celia.id
        "You offer Irma's spare cloth loop. Celia opens its button and tests it through the actual shared card's existing slot without cutting or pulling the card. She closes it and checks that the loop fits over the medal hook; Bea reads the card while Luka watches. The card hangs on the hook, so both players can inspect the actual fit before Celia takes it down."
        "Irma's loop fits the actual card slot and medal hook; the test card is hanging." :pattern "test the spare loop with ?thing" :after #("test-local-loop") :carry #("irma-spare-loop-here") :reveal #(#("irma-spare-loop-here" card) #(card hook.id)))
       (Beat "return-irma-loop" "return-irma-loop" celia.id
        "Celia takes the shared card down, opens the button, and removes Irma's spare loop from the actual slot without tearing the card. She returns the loop to you and places the card on the board. Bea and Luka confirm that both the slot and the medal hook fit this loop. They may still choose where to keep the card; the fit test did not make that choice for them."
        "Celia removes the tested spare loop and returns it to the visitor before the choice." :pattern "return the tested loop with ?thing" :after #("try-irma-loop") :reveal #(#("irma-spare-loop-here" "pack") #(card board)))
       (Beat "choose-borrowed" "choose-borrowed" luka.id
        "Luka and Bea agree to display their shared card with Irma's tested spare loop. You lend it for this display. Celia opens the button, passes the loop through the actual slot, closes it, and hangs the card on the medal hook. The hut's own loop stays at its place. Celia writes that the spare will be returned to you when the display ends; no one claims that return has happened yet."
        "The players choose the tested spare loop for the public shared card." :pattern "choose the spare loop with ?thing" :after #("return-irma-loop") :carry #("irma-spare-loop-here") :group "choice" :reveal #(#("irma-spare-loop-here" card) #(card hook.id) #(borrowed-note board)))
       (Beat "finish-borrowed" "finish-borrowed" celia.id
        "Celia reads the agreed shared order on the card, now hanging from the medal hook on Irma's spare loop. Bea and Luka confirm the two calls and moves. The hut's loop remains at its own place, and Irma's loop stays with the card for this display. Celia will return it to you when the display ends; the card describes a shared round, not a winner."
        "The shared card hangs on Irma's tested spare loop; return is agreed for after the display." :pattern "finish the spare display with ?thing" :after #("choose-borrowed") :group "ending"))))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
      (when (and (= beat.id "try-irma-loop") (or (in "choose-hook" self.story) (in "choose-flat" self.story) (in "choose-borrowed" self.story))) "The display has already been chosen; the spare fit test must happen first.")
      (when (and (in beat.id #("choose-hook" "choose-flat")) (in "try-irma-loop" self.story) (not (in "return-irma-loop" self.story))) "Take the tested card down and return the spare loop before choosing."))))
(setv story-type MedalTeam entry-room road.id anchor-facts #("mirror-turn" "basin-sports-hut" "basin-sports-hut-medal-hook" "basin-sports-hut-medal-hook-loop" "celia-cruz" "bea-cruz" "luka-pond") walkthroughs {"finish-hook" #("ask celia about the challenge" "visit the hook with celia" "go to basin sports hut" "go to medal hook" "ask bea about the calls" "practice the call with luka" "reach the bend with luka" "play the shared path with luka" "ask bea about the card" "test the hut loop with celia" "choose the hook with luka" "finish the hook display with celia") "finish-flat" #("ask celia about the challenge" "visit the hook with celia" "go to basin sports hut" "go to medal hook" "ask bea about the calls" "practice the call with luka" "reach the bend with luka" "play the shared path with luka" "ask bea about the card" "test the hut loop with celia" "choose the flat card with luka" "finish the flat card with celia")})
(setv optional-walkthroughs {"finish-flat" #("ask celia about the challenge" "visit the hook with celia" "go to basin sports hut" "go to medal hook" "ask celia about the hut loop" "ask bea about the calls" "practice the call with luka" "ask luka about ready" "reach the bend with luka" "play the shared path with luka" "ask bea about the result" "ask bea about the card" "ask luka about the fit" "test the hut loop with celia" "choose the flat card with luka" "finish the flat card with celia")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
