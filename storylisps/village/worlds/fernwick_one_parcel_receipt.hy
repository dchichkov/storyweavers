"The Name on the Receipt"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) road (v.fact "fern-road") cress (v.fact "cress-lane") joan (v.fact "joan-fox") ava (v.fact "ava-watt") mara (v.fact "mara-gill") parcel "fern-one-parcel" receipt "fern-receipt" table "fern-receipt-board")
(assert (in cress.id (road.targets "joins")))
(assert (in joan.id (ava.targets "neighbor")))
(assert (= "courier" (get ava.fields "role")))
(defn holder-answer [w] (cond (in "finish-joan" w.story) "Joan received the parcel herself and has it with her on Cress Lane." (in "finish-mara" w.story) "Mara received the parcel for Joan and holds it on Fern Road; Joan has not received it yet." (in "hand-joan" w.story) "Joan has the parcel." (in "hand-mara" w.story) "Mara has the parcel for Joan; Joan has not received it yet." True "Ava still holds the parcel."))
(defn record-answer [w] (cond (in "sign-joan" w.story) "Joan signed her own name after receiving this parcel. Ava's receipt records that Joan received it." (in "sign-mara" w.story) "Mara signed her own name for Joan after receiving this parcel, with Joan's agreement. The receipt records Mara's receipt, not Joan's." True "Neither person has signed the receipt yet."))
(defn scope-answer [w] "Joan's offer concerns this one parcel and Mara only. It does not tell Ava what to do with a later parcel or say that Joan has already received it from Mara.")
(setv story-type (connected-story "The Name on the Receipt" road.id
 "On Fern Road, Ava has a parcel for her neighbour Joan. Joan is about to go along the joined Cress Lane and asks Mara whether she could hold it for her. Ava needs an honest record of who receives this particular parcel. Joan can take it herself, or agree that Mara receives it and signs her own name for Joan."
 "Ask all three people, compare the words on the receipt, and carry out one agreed handoff."
 {"finish-joan" #("finish-joan" "Joan receives and signs for the parcel herself before taking it to Cress Lane.") "finish-mara" #("finish-mara" "With Joan's agreement Mara receives the parcel and signs her own name for Joan.")}
 #((Beat "ask-ava" "ask-ava" ava.id
   "Ava holds a small parcel on Fern Road. ‘This one is for Joan,’ she says. ‘I brought a receipt because I want to remember who actually took it from me. It is not a note about what is inside. Joan is here, so she can tell us what she wants before anything changes hands.’ Ava sets a small writing board beside them, with a blank receipt on it."
   "Ava brought Joan's parcel and a blank receipt to Fern Road." :pattern "ask ?thing about the parcel" :reveal #(#(parcel ava.id) #(table road.id) #(receipt table)))
  (Beat "ask-joan" "ask-joan" joan.id
   "Joan sees her own name on the parcel. ‘I am going to Cress Lane, just along the joined road,’ she says. ‘I could carry it myself. Or, Mara, would you be willing to hold this one for me until I ask for it? I do not mean every parcel that may arrive later.’ She waits for Mara's answer before treating the second plan as an agreement."
   "Joan offered two ways to receive this parcel and limited her request to this one." :pattern "ask ?thing about the choice" :after #("ask-ava"))
  (Beat "ask-mara" "ask-mara" mara.id
   "Mara says she is willing to hold this one parcel if Joan chooses that plan. ‘I will sign my own name, not yours,’ she tells Joan. ‘That will show I took it for you. It cannot show I have already handed it over to you.’ Joan says that is exactly the offer she had in mind. Ava listens, but keeps the parcel while they decide."
   "Mara agreed to hold this parcel and sign her own name if Joan chooses it." :pattern "ask ?thing about holding it" :after #("ask-joan"))
  (Beat "check-parcel" "check-parcel" joan.id
   "Joan points to her name on the outside of the parcel. Ava checks the same name and keeps her hand on it while Mara looks at the blank receipt. They agree the parcel need not be opened to settle the handoff. A name on the outside tells Ava whom it is for; it does not yet tell her who has received it."
   "Joan and Ava checked the named parcel without opening it." :pattern "check the parcel with ?thing" :after #("ask-mara"))
  (Beat "read-receipt" "read-receipt" ava.id
   "Ava reads the blank receipt aloud: ‘This parcel was received by ___.’ There is room for the name of the person who received it and a short explanation. ‘If Joan takes it, she can sign Joan. If Mara takes it with Joan's agreement, Mara can write Mara, for Joan. I should not write that Joan received it when she has not.’ The board stays here on Fern Road."
   "Ava read the blank receipt and compared the two right names." :pattern "read the receipt with ?thing" :after #("check-parcel"))
  (Beat "check-words" "check-words" mara.id
   "Mara points to the blank. ‘The first name needs to be the person who actually takes it from Ava. The words for Joan can explain why I am holding it; they do not make Joan the receiver.’ Joan repeats the difference. Ava agrees to fill the line after the chosen handoff, rather than guessing in advance."
   "Mara and Joan checked that the receipt names the actual receiver." :pattern "check the names with ?thing" :after #("read-receipt"))
  (Beat "check-road" "check-road" joan.id
   "Joan points along Fern Road to its connection with Cress Lane. ‘That is where I am going next. If I carry the parcel, I will take it with me. If Mara holds it, I will leave it here in her care and ask her for it later.’ Nobody suggests that either plan moves the parcel by itself."
   "Joan named her actual next street and the two possible parcel positions." :pattern "check the road with ?thing" :after #("check-words"))
  (Beat "choose-joan" "choose-joan" joan.id
   "Joan decides to take this parcel herself. She thanks Mara for offering, and tells Ava she will carry it to Cress Lane. Ava keeps hold of it for a moment longer so that they can make the handoff before writing the receipt. Mara's help remains an offer, not a claim that she has received anything."
   "Joan chose to receive her own parcel." :pattern "choose joan to receive it with ?thing" :after #("check-road") :group "choice")
  (Beat "hand-joan" "hand-joan" ava.id
   "Ava hands this parcel to Joan. Joan takes it in her own hands and checks the name once more. Mara sees the handoff, but does not take the parcel. Ava points to the blank receipt: Joan is the person who can now honestly sign as its receiver."
   "Ava handed the parcel to Joan." :pattern "hand the parcel to joan with ?thing" :after #("choose-joan") :reveal #(#(parcel joan.id)))
  (Beat "sign-joan" "sign-joan" joan.id
   "Joan writes her own name on the receipt after receiving the parcel. Ava adds ‘Joan received this parcel’ and reads it back to her. The receipt stays on Ava's board on Fern Road; the parcel remains with Joan. The line records this handoff, not any later use of what is inside."
   "Joan signed her own name for the parcel she received." :pattern "sign the receipt with ?thing" :after #("hand-joan"))
  (Beat "walk-joan" "walk-joan" joan.id
   "Joan says good day to Mara and takes the parcel along the real joined road to Cress Lane. Ava stays on Fern Road beside her board and the signed receipt. Joan asks the visitor to come along if they want to check where the parcel actually went."
   "Joan carried her parcel to Cress Lane; Ava kept the receipt on Fern Road." :pattern "walk to cress lane with ?thing" :after #("sign-joan") :reveal #(#(joan.id cress.id)))
  (Beat "finish-joan" "finish-joan" joan.id
   "On Cress Lane Joan still has the parcel she received from Ava. She thanks the visitor for checking the words before anyone signed. Mara did not need to hold it; the receipt on Ava's Fern Road board names Joan as the person who received it. Joan has not opened the parcel here."
   "Joan reached Cress Lane carrying the parcel she signed for herself." :pattern "finish joans handoff with ?thing" :after #("walk-joan") :group "ending")
  (Beat "choose-mara" "choose-mara" joan.id
   "Joan chooses Mara's offer for this particular parcel. ‘Mara may receive it from Ava for me and sign her own name for me,’ Joan says clearly. Mara agrees again. Joan does not ask Mara to sign Joan's name or to accept any future parcel. Ava still holds this one until the next handoff."
   "Joan gave permission for Mara to receive this one parcel and sign Mara's own name for her." :pattern "choose mara to receive it with ?thing" :after #("check-road") :group "choice")
  (Beat "hand-mara" "hand-mara" ava.id
   "With Joan beside them, Ava hands the parcel to Mara. Mara takes it and says she will keep it for Joan. Joan can see that Mara has it, but has not herself received it. Ava now has the fact she needs for the receipt: Mara, not Joan, took the parcel from her."
   "Ava handed the parcel to Mara for Joan with Joan's agreement." :pattern "hand the parcel to mara with ?thing" :after #("choose-mara") :reveal #(#(parcel mara.id)))
  (Beat "sign-mara" "sign-mara" mara.id
   "Mara signs Mara on the receipt, then writes ‘received for Joan’ beside her own name. Ava reads the line aloud: ‘Mara received this parcel for Joan.’ Joan agrees that is what happened. The receipt stays on Ava's Fern Road board, and the parcel stays with Mara. The line does not say Joan has received it from Mara."
   "Mara signed her own name for the parcel she received for Joan." :pattern "sign for joan with ?thing" :after #("hand-mara"))
  (Beat "walk-away" "walk-away" joan.id
   "Joan says she will ask Mara for the parcel later, then walks from Fern Road to the joined Cress Lane. Mara remains on Fern Road holding it; Ava remains beside the receipt. Joan's departure does not transfer the parcel, and nobody writes a second handoff that has not happened."
   "Joan went to Cress Lane while Mara held her parcel on Fern Road." :pattern "send joan on her way with ?thing" :after #("sign-mara") :reveal #(#(joan.id cress.id)))
  (Beat "finish-mara" "finish-mara" mara.id
   "Mara holds Joan's parcel on Fern Road, ready for Joan to ask for it later. Ava's receipt says Mara received it for Joan, and has Mara's own name. Joan has gone to Cress Lane. The group has made one limited agreement and one actual handoff; a later handoff remains to be made."
   "Mara kept the parcel for Joan and signed her own name as receiver." :pattern "finish maras handoff with ?thing" :after #("walk-away") :group "ending")
  (Beat "ask-future" "ask-future" joan.id
   "Joan says an offer for one parcel is not an offer for the next. She would want Ava to ask her again if another parcel arrived. Mara agrees; she can be willing today without promising to hold every parcel later. Ava leaves the future line blank because there is no future parcel here."
   "Joan limited her permission to the one parcel present." :pattern "ask ?thing about another parcel" :after #("ask-mara"))
  (Beat "ask-board" "ask-board" ava.id
   "Ava shows the visitor the small board. The receipt can lie flat on it, so everyone present can read the same words. The board belongs to Ava and is for writing, not a parcel shelf; she will keep it here while the handoff is made. A signature cannot move the parcel from one person's hands to another."
   "Ava explained the writing board and the need for a real handoff." :pattern "ask ?thing about the board" :after #("read-receipt"))
  (Beat "ask-sign" "ask-sign" mara.id
   "Mara says she would never sign Joan's name as though she were Joan. If Joan chooses her help, Mara will write her own name and add that she received the parcel for Joan. That tells Ava who actually took it and lets Joan know exactly what Mara agreed to hold."
   "Mara distinguished writing her own name for Joan from writing Joan's name." :pattern "ask ?thing about the signature" :after #("check-words"))
  (Beat "ask-later" "ask-later" joan.id
   "Joan says that, if Mara holds the parcel, Joan will ask her for it later. She does not name a time and does not pretend that a later meeting has already taken place. Ava can record today's handoff with the right words without needing to invent that second meeting."
   "Joan described a possible later request without claiming it had happened." :pattern "ask ?thing about later" :after #("check-road"))
  (Beat "ask-inside" "ask-inside" joan.id
   "Joan turns the parcel so the name is visible again. She says the group can decide who receives it without opening it or discussing its contents. Ava agrees; the receipt is a record of who takes the parcel from her, not a list of what is inside."
   "Joan kept the parcel closed while the group discussed its handoff." :pattern "ask ?thing about the contents" :after #("check-parcel")))
 :rooms [road.id cress.id] :cast {ava.id road.id joan.id road.id mara.id road.id}
 :props {parcel None receipt None table None}
 :local {parcel (Entity "feature" "Joan's parcel" #("parcel") "A small closed parcel with Joan’s name on it.") receipt (Entity "feature" "Ava's receipt" #("receipt") "A receipt with room for the name of the person who received it.") table (Entity "feature" "Ava's writing board" #("board") "A small board with a receipt on it.")}
 :fixtures [parcel receipt table] :open-holders {table "on"} :aliases {ava.id #("ava") joan.id #("joan") mara.id #("mara")}
 :answers {"who holds the parcel" holder-answer "what does the receipt say" record-answer "what does joans agreement cover" scope-answer} :village v))
(defclass ParcelReceipt [story-type]
 (defn description [self item]
  (if (= item receipt)
      (cond (in "sign-joan" self.story) "Ava's receipt says Joan received this parcel and has Joan's own name."
            (in "sign-mara" self.story) "Ava's receipt says Mara received this parcel for Joan and has Mara's own name."
            True "Ava's receipt is blank, with room for the name of the person who received it.")
      (.description (super) item))))
(setv story-type ParcelReceipt entry-room road.id anchor-facts #("fern-road" "cress-lane" "ava-watt" "joan-fox" "mara-gill")
 walkthroughs {"finish-joan" #("ask ava about the parcel" "ask joan about the choice" "ask mara about holding it" "check the parcel with joan" "read the receipt with ava" "check the names with mara" "check the road with joan" "choose joan to receive it with joan" "hand the parcel to joan with ava" "sign the receipt with joan" "walk to cress lane with joan" "go to cress lane" "finish joans handoff with joan")
 "finish-mara" #("ask ava about the parcel" "ask joan about the choice" "ask mara about holding it" "check the parcel with joan" "read the receipt with ava" "check the names with mara" "check the road with joan" "choose mara to receive it with joan" "hand the parcel to mara with ava" "sign for joan with mara" "send joan on her way with joan" "finish maras handoff with mara")})
(setv optional-walkthroughs {"finish-mara" #("ask ava about the parcel" "ask joan about the choice" "ask mara about holding it" "ask joan about another parcel" "check the parcel with joan" "ask joan about the contents" "read the receipt with ava" "ask ava about the board" "check the names with mara" "ask mara about the signature" "check the road with joan" "ask joan about later" "choose mara to receive it with joan" "hand the parcel to mara with ava" "sign for joan with mara" "send joan on her way with joan" "finish maras handoff with mara")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
