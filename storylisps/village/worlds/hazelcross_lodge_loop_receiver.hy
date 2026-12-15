"Who Receives the Booklet"
(import sys)
(import storylisps.adventures.network [ItemView])
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) loop (v.fact "paddock-lodge-lead-hook-loop") hook (v.one loop.id "kept-at") lodge (v.one loop.id "owner") road (v.one hook.id "street") pio (v.one lodge.id "stewards") aki (v.fact "aki-kish") huw (v.fact "huw-lang") table "lodge-receiver-table" tray "lodge-receiver-tray" card "lodge-receiver-card" book "lodge-receiver-booklet")
(assert (= "public" (get lodge.fields "access"))) (assert (= "public" (get hook.fields "access"))) (assert (= lodge.id (hook.one "building"))) (assert (lodge.allowed? "manage" pio.id)) (assert (loop.allowed? "shift" pio.id)) (assert (not (loop.allowed? "take" aki.id))) (assert (= #(hook.id "shelf") (v.initial-placement loop.id))) (assert (in aki.id (pio.targets "child")))
(setv wrapped-detail "Huw's wrapped practice booklet. Aki passed it on for Pio at Cross Piece under the agreement at the lodge."
      reply-here "lodge-receiver-pio-reply"
      reply-detail "PIO RECEIVED THE WRAPPED BOOKLET AT CROSS PIECE. FOR AKI AT THE LODGE.")
(defn card-answer [w] (cond (in "read-reply" w.story) "The hanging card says PIO RECEIVED AT CROSS PIECE. His reply is beside it." (in "send-booklet" w.story) "The hanging card says BOOKLET TAKEN TO CROSS PIECE; REPLY DUE." (in "give-aki" w.story) "The hanging card says AKI HAS THE BOOKLET FOR PIO." (in "give-pio" w.story) "The hanging card says PIO HAS THE BOOKLET." (in "hang-aki" w.story) "The hanging card says AKI WILL RECEIVE FOR PIO; the handoff has not happened." (in "hang-pio" w.story) "The hanging card says PIO WILL RECEIVE; the handoff has not happened." (in "visit" w.story) "The plan card is blank on the table." True "The plan card has not been set out."))
(defn holder-answer [w] (cond (= (.get w.positions book) aki.id) "Aki holds Huw's wrapped booklet for Pio at the lodge." (= (.get w.positions book) pio.id) "Pio holds Huw's wrapped booklet at the lodge." (= (.get w.positions book) huw.id) "Huw holds his wrapped booklet; it has not been handed over." (= (.get w.positions book) "pack") "You are carrying Huw's wrapped booklet for Pio." (in "read-reply" w.story) "Pio's reply says that he received the wrapped booklet at Cross Piece." (in "send-booklet" w.story) "Aki sent the booklet to Cross Piece." True "Huw has not yet set out his booklet."))
(defn loop-answer [w] "The lodge loop remains at the public Lead Hook and belongs to the lodge.")
(defn pio-news [w] (cond (in "read-reply" w.story) "Pio's reply confirms that he received the wrapped booklet at Cross Piece." (in "send-booklet" w.story) "Aki sent the booklet to Pio at Cross Piece and is waiting for his reply." (and (in "give-aki" w.story) (= (.get w.positions pio.id) road.id)) "Pio is outside and has not heard of the handoff." (in "give-pio" w.story) "Pio received the booklet directly at the lodge." True "Pio has not heard of a handoff."))
(setv base (connected-story "Who Receives the Booklet" road.id
 "Pio wants to leave the public lodge before Huw brings a wrapped booklet. Aki may agree to receive it for him or say no, in which case Pio will stay and put his errand off. A card on the lodge loop records the agreed receiver, and the actual handoff is separate."
 "Ask Aki, record the agreed receiver on the loop, and carry out the physical handoff."
 {"finish-aki" #("finish-aki" "Aki agrees, Pio goes out, and Aki receives Huw's booklet.") "finish-pio" #("finish-pio" "Aki says no, Pio stays, and he receives Huw's booklet.")}
 #(
 (Beat "ask-pio" "ask-pio" pio.id
  "Pio manages public Paddock Lodge. Its Lead Hook loop belongs to the lodge; he can shift or lend it, but visitors cannot take it. Huw plans to bring a wrapped practice booklet to the lodge. Pio also wants to go out for an errand and asks Aki whether they can receive the booklet instead."
  "Pio manages public Paddock Lodge." :pattern "ask ?thing about the lodge loop")
 (Beat "ask-aki" "ask-aki" aki.id
  "Aki says they can decide whether to take responsibility for Huw’s booklet. If they agree, Pio may leave before Huw comes, but Aki wants a clear record of who will receive it. They may say no. Pio says he would then stay to receive it himself and put his errand off."
  "Aki says they can decide whether to take responsibility for Huw’s booklet." :pattern "ask ?thing about receiving the booklet" :after #("ask-pio"))
 (Beat "ask-huw" "ask-huw" huw.id
  "Huw holds his own wrapped practice booklet. He agrees to bring it to the public Lead Hook and hand it directly to whichever person has agreed to receive it. He will wait on Long Paddock until Pio and Aki settle their plan. A hanging card can name the agreed receiver, but it cannot accept the booklet by itself."
  "Huw holds his own wrapped practice booklet." :pattern "ask ?thing about the booklet" :after #("ask-aki") :reveal #(#(book huw.id)))
 (Beat "visit" "visit" pio.id
  "Pio and Aki enter the public Lead Hook inside Paddock Lodge. Huw waits on Long Paddock with his wrapped booklet. Pio leaves the actual lodge loop at its hook and sets a blank plan card and a small table beside it. Aki has not agreed to receive anything yet."
  "Pio and Aki enter the public Lead Hook inside Paddock Lodge." :pattern "visit the lead hook with ?thing" :after #("ask-huw") :reveal #(#(pio.id hook.id) #(aki.id hook.id) #(table hook.id) #(card table) #(tray table)))
 (Beat "check-loop" "check-loop" pio.id
  "Pio points to the actual lodge loop at the Lead Hook. He may use it to hang the separate plan card where Huw can read it, but the loop still belongs to the lodge. Aki says a card is useful only if the named person has actually agreed. The card is still blank."
  "Pio points to the actual lodge loop at the Lead Hook." :pattern "check the lodge loop with ?thing" :after #("visit"))
 (Beat "ask-errand" "ask-errand" pio.id
  "Pio says his errand is ready, and he would like to go before Huw arrives. He can leave only if Aki is willing to receive the booklet. Otherwise he will stay at the lodge and put the errand off; he will not call Aki responsible without their agreement. Huw has not yet come inside."
  "Pio says his errand is ready, and he would like to go before Huw arrives." :pattern "ask ?thing about leaving" :after #("check-loop"))
 (Beat "ask-choice" "ask-choice" aki.id
  "Aki asks what receiving means. Pio says Huw would give them the wrapped booklet directly and they would hold it at the lodge for him. Aki would not have to open it or take the lodge loop away. Aki says they can agree or say no; Pio accepts both answers."
  "Aki asks what receiving means." :pattern "ask ?thing about the favor" :after #("ask-errand"))
 (Beat "discuss" "discuss" pio.id
  "Pio repeats the two plans. If Aki agrees, he will hang a card naming Aki, go out for his errand, and Aki will receive the actual booklet from Huw. If Aki says no, Pio will hang a card naming himself, stay, and receive it. The booklet remains with Huw on Long Paddock until he arrives."
  "Pio repeats the two plans." :pattern "discuss the receiving plan with ?thing" :after #("ask-choice"))
 (Beat "choose-aki" "choose-aki" aki.id
  "Aki agrees to receive Huw’s wrapped booklet and hold it at the lodge for Pio. Pio agrees to leave only after the plan card is set. Huw is still outside holding the booklet; no handoff has happened. Aki can tell Huw directly when he comes in."
  "Aki agrees to receive Huw’s wrapped booklet and hold it at the lodge for Pio." :pattern "agree to receive the booklet with ?thing" :after #("discuss") :group "choice")
 (Beat "hang-aki" "hang-aki" pio.id
  "Pio writes AKI WILL RECEIVE FOR PIO on the actual plan card and hangs it on the lodge loop. Aki reads and confirms the words. The card records their agreement; Huw still holds the booklet outside. Pio has not yet left."
  "Pio writes AKI WILL RECEIVE FOR PIO on the actual plan card and hangs it on the lodge loop." :pattern "hang akis receiver card with ?thing" :after #("choose-aki") :reveal #(#(card loop.id)))
 (Beat "agree-to-send" "agree-to-send" pio.id
  "Pio says his errand takes him to Cross Piece. ‘If Aki and Huw agree after the handoff, you may bring the wrapped booklet to me there,’ he says. ‘Ask them first. I'll send my own reply when I have it.’ Aki reads the plan again before Pio goes."
  "Pio agreed to receive the booklet at Cross Piece if Aki and Huw both agreed." :pattern "ask ?thing about sending the booklet" :after #("hang-aki"))
 (Beat "leave" "leave" pio.id
  "Pio walks from the public Lead Hook out to Long Paddock for his errand. Aki stays at the hook beside the card. Huw is still outside holding his booklet and has not handed it over. Pio cannot see a later indoor handoff unless someone tells him."
  "Pio walks from the public Lead Hook out to Long Paddock for his errand." :pattern "leave for the errand with ?thing" :after #("hang-aki") :reveal #(#(pio.id road.id)))
 (Beat "welcome-aki" "welcome-aki" aki.id
  "Aki calls to Huw from the public lodge. Huw enters the actual Lead Hook carrying his wrapped booklet, reads the hanging card and asks Aki whether they agreed. Aki says yes. Huw still holds the booklet until he gives it to them; Pio remains outside."
  "Aki calls to Huw from the public lodge." :pattern "welcome huw to the hook with ?thing" :after #("leave") :reveal #(#(huw.id hook.id)))
 (Beat "give-aki" "give-aki" huw.id
  "Huw gives the actual wrapped booklet to Aki and they accept it for Pio at the lodge. Aki changes the hanging card to AKI HAS THE BOOKLET FOR PIO. The booklet stays closed in Aki’s hands. Pio is still outside and has not yet heard of this handoff."
  "Huw gives the actual wrapped booklet to Aki and they accept it for Pio at the lodge." :pattern "give the booklet to aki with ?thing" :after #("welcome-aki") :reveal #(#(book aki.id)))
 (Beat "check-aki" "check-aki" aki.id
  "Aki points to the wrapped booklet they hold and reads the updated card to Huw. Huw confirms he handed it to Aki, not to Pio. Pio remains on Long Paddock, so they do not claim he has seen the handoff or collected the booklet."
  "Aki points to the wrapped booklet they hold and reads the updated card to Huw." :pattern "check the received booklet with ?thing" :after #("give-aki"))
 (Beat "send-booklet" "send-booklet" aki.id
  "Aki asks Huw whether the visitor can take the booklet to Pio as agreed. Huw says yes. Aki gives you the same wrapped booklet and changes the hanging card to BOOKLET TAKEN TO CROSS PIECE; REPLY DUE. They ask you to bring back Pio's reply."
  "Aki and Huw agreed to send the actual booklet, and Aki put it in the visitor's hands." :pattern "ask ?thing to send the booklet" :after #("check-aki" "agree-to-send") :reveal #(#(book "pack")))
 (Beat "finish-aki" "finish-aki" huw.id
  "Aki holds Huw’s wrapped booklet at the lodge for Pio. The card on the lodge loop records that Aki has it; Huw saw the handoff. Pio is outside on Long Paddock and has not yet received the booklet or a report."
  "Aki holds Huw’s wrapped booklet at the lodge for Pio." :pattern "finish akis receiving plan with ?thing" :after #("check-aki") :group "ending")
 (Beat "choose-pio" "choose-pio" aki.id
  "Aki says no to receiving the booklet for Pio. Pio accepts their answer and chooses to stay at the lodge, putting his errand off. He will be the receiver, but Huw still holds the booklet outside and the plan card remains blank until Pio writes it."
  "Aki says no to receiving the booklet for Pio." :pattern "say no to receiving with ?thing" :after #("discuss") :group "choice")
 (Beat "hang-pio" "hang-pio" pio.id
  "Pio writes PIO WILL RECEIVE on the actual plan card and hangs it on the lodge loop. Aki reads and confirms that they did not accept the favor. Huw still holds the booklet outside; the card records a plan, not a handoff."
  "Pio writes PIO WILL RECEIVE on the actual plan card and hangs it on the lodge loop." :pattern "hang pios receiver card with ?thing" :after #("choose-pio") :reveal #(#(card loop.id)))
 (Beat "welcome-pio" "welcome-pio" pio.id
  "Pio calls to Huw from the public lodge. Huw enters the actual Lead Hook carrying the wrapped booklet, reads the card and checks that Pio is staying. Aki is present but has not agreed to receive the booklet. Huw still holds it until he hands it over."
  "Pio calls to Huw from the public lodge." :pattern "welcome huw for pio with ?thing" :after #("hang-pio") :reveal #(#(huw.id hook.id)))
 (Beat "give-pio" "give-pio" huw.id
  "Huw gives the actual wrapped booklet directly to Pio and he accepts it. Pio changes the hanging card to PIO HAS THE BOOKLET. The booklet stays closed in Pio’s hands, and Aki has not taken responsibility for it."
  "Huw gives the actual wrapped booklet directly to Pio and he accepts it." :pattern "give the booklet to pio with ?thing" :after #("welcome-pio") :reveal #(#(book pio.id)))
 (Beat "check-pio" "check-pio" aki.id
  "Aki points to the actual booklet in Pio’s hands and reads the updated card with Huw. Pio confirms he stayed and received it himself. Aki did not accept the favor, and Pio has not yet gone on the postponed errand."
  "Aki points to the actual booklet in Pio’s hands and reads the updated card with Huw." :pattern "check pios received booklet with ?thing" :after #("give-pio"))
 (Beat "finish-pio" "finish-pio" huw.id
  "Pio holds Huw’s wrapped booklet at the lodge and has put his errand off. The card on the lodge loop records that Pio has it. Aki did not accept the favor, and Huw saw the direct handoff."
  "Pio holds Huw’s wrapped booklet at the lodge and has put his errand off." :pattern "finish pios receiving plan with ?thing" :after #("check-pio") :group "ending")
 (Beat "ask-loop" "ask-loop" pio.id
  "Pio says the loop is at the Lead Hook."
  "Pio says the loop is at the Lead Hook.." :pattern "ask ?thing where the lodge loop is" :after #("visit"))
 (Beat "ask-card" "ask-card" aki.id
  "Aki says the card is blank."
  "Aki says the card is blank.." :pattern "ask ?thing what the plan card says" :after #("visit"))
 (Beat "ask-holder" "ask-holder" huw.id
  "Huw says he holds his booklet."
  "Huw says he holds his booklet.." :pattern "ask ?thing who holds the booklet" :after #("ask-huw"))
 (Beat "ask-pio-news" "ask-pio-news" pio.id
  "Pio has not heard of a handoff."
  "Pio has not heard of a handoff.." :pattern "ask ?thing whether he has heard" :after #("discuss"))
 ) :rooms [road.id lodge.id hook.id] :cast {pio.id road.id aki.id road.id huw.id road.id} :props {loop.id hook.id table None tray None card None book None}
 :local {table (Entity "feature" "the receiver plan table" #("plan table" "table") "A table at the public Lead Hook.") tray (Entity "feature" "the receiver tray" #("receiver tray" "tray") "A separate clear tray at the hook.") card (Entity "feature" "the receiver plan card" #("plan card") "A card for the agreed receiver.") book (Entity "item" "Huw's wrapped booklet" #("wrapped booklet" "booklet") "Huw's own closed practice booklet.")}
 :fixtures [loop.id table tray card book] :open-holders {table "on" tray "on" loop.id "on"} :aliases {pio.id #("pio") aki.id #("aki") huw.id #("huw") loop.id #("lodge loop" "loop")} :answers {"what does the receiver card say" card-answer "who holds the booklet" holder-answer "where is the lodge loop" loop-answer "what has pio heard" pio-news} :village v))
(defclass LodgeReceiver [base]
 (setv linked-epilogues #{"read-reply"}
       import-views {#("hazelcross-cross-piece" "cross-pio-booklet-reply")
                     (ItemView reply-here (Entity "item" "Pio's booklet reply" #("booklet reply") reply-detail))}
       beats (+ base.beats #(
        (Beat "read-reply" "read-reply" aki.id
         "Aki reads Pio's reply and puts it beside the hanging card. They change the card to PIO RECEIVED AT CROSS PIECE. Huw reads it with them."
         "Aki read Pio's reply about the Cross Piece handoff." :pattern "give the booklet reply to ?thing"
         :after #("finish-aki" "send-booklet") :carry #(reply-here) :reveal #(#(reply-here table))))))
 (defn beat-blocker [self beat] (or (when (and (= beat.id "give-aki") (not (in "welcome-aki" self.story))) "Aki has not agreed and welcomed Huw to make the handoff.") (.beat-blocker (super) beat)))
 (defn take [self item]
  (when (and (= item reply-here) (in "read-reply" self.story))
   (raise (RuleError "Aki keeps Pio's reply beside the hanging card.")))
  (.take (super) item))
 (defn play-beat [self beat] (cond (= beat.id "ask-loop") (.play-beat (super) (beat._replace :reply (loop-answer self))) (= beat.id "ask-card") (.play-beat (super) (beat._replace :reply (card-answer self))) (= beat.id "ask-holder") (.play-beat (super) (beat._replace :reply (holder-answer self))) (= beat.id "ask-pio-news") (.play-beat (super) (beat._replace :reply (pio-news self)))
  (and (= beat.id "finish-aki") (in "send-booklet" self.story)) (.play-beat (super) (beat._replace :reply "Aki waits by the hanging card for Pio's reply. You have the original wrapped booklet for the trip to Cross Piece." :reason "Aki received the booklet from Huw and sent it to Pio at Cross Piece."))
  True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item loop.id) (loop-answer self) (= item card) (card-answer self) (= item book) (holder-answer self) True (.description (super) item))))
(setv story-type LodgeReceiver entry-room road.id anchor-facts #("paddock-lodge-lead-hook-loop" "paddock-lodge-lead-hook" "paddock-lodge" "long-paddock" "pio-kish" "aki-kish" "huw-lang") walkthroughs {"finish-aki" #("ask pio about the lodge loop" "ask aki about receiving the booklet" "ask huw about the booklet" "visit the lead hook with pio" "go to paddock lodge" "go to lead hook" "check the lodge loop with pio" "ask pio about leaving" "ask aki about the favor" "discuss the receiving plan with pio" "agree to receive the booklet with aki" "hang akis receiver card with pio" "leave for the errand with pio" "welcome huw to the hook with aki" "give the booklet to aki with huw" "check the received booklet with aki" "finish akis receiving plan with huw") "finish-pio" #("ask pio about the lodge loop" "ask aki about receiving the booklet" "ask huw about the booklet" "visit the lead hook with pio" "go to paddock lodge" "go to lead hook" "check the lodge loop with pio" "ask pio about leaving" "ask aki about the favor" "discuss the receiving plan with pio" "say no to receiving with aki" "hang pios receiver card with pio" "welcome huw for pio with pio" "give the booklet to pio with huw" "check pios received booklet with aki" "finish pios receiving plan with huw")})
(setv optional-walkthroughs {"finish-pio" #("ask pio about the lodge loop" "ask aki about receiving the booklet" "ask huw about the booklet" "visit the lead hook with pio" "go to paddock lodge" "go to lead hook" "ask pio where the lodge loop is" "ask aki what the plan card says" "check the lodge loop with pio" "ask pio about leaving" "ask aki about the favor" "discuss the receiving plan with pio" "ask pio whether he has heard" "say no to receiving with aki" "hang pios receiver card with pio" "welcome huw for pio with pio" "give the booklet to pio with huw" "check pios received booklet with aki" "finish pios receiving plan with huw")})
(setv aki-walkthrough (get walkthroughs "finish-aki")
      (get optional-walkthroughs "finish-aki") (+ (cut aki-walkthrough None 12) #("ask pio about sending the booklet")
                                                   (cut aki-walkthrough 12 -1) #("ask aki to send the booklet" (get aki-walkthrough -1))))
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
