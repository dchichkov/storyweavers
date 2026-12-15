"Suri Decides What to Show"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) suri (v.fact "suri-noel") arno (v.fact "arno-noel") sacha (v.fact "sacha-noel") home (v.one suri.id "home") road (v.one home.id "street") bag (v.fact "suri-noel-cloth-bag") board "suri-choice-board" picture "suri-choice-picture" reply "suri-choice-reply")
(assert (= "family" (get home.fields "access"))) (assert (= sacha.id (suri.one "parent"))) (assert (= arno.id (suri.one "sibling"))) (assert (= suri.id (bag.one "owner"))) (assert (bag.allowed? "shift" suri.id))
(setv guide "suri-ida-guide" guide-rest "suri-guide-rest"
      word-note "suri-allowed-word-note" reply-mark "suri-word-bird-mark"
      seen-mark "suri-seen-bird-mark" wait-mark "suri-wait-mark")
(defn inside [w]
 (cond
  (in "choose-word" w.story) "Arno heard Suri say bird. She allowed that word on the outside line and kept her picture folded in her bag."
  (in "see-bird" w.story) "Suri opened her picture and Arno actually saw her bird."
  (in "choose-show" w.story) "Suri opened her picture for Arno; he has not yet looked at it."
  (in "hear-suri" w.story) "Suri said there is a bird inside, but Arno has not seen her drawing."
  True "Suri has not yet said what is inside her folded picture."))
(defn response [w]
 (cond
  (in "finish-word" w.story) "Arno made his own bird from Suri's word and gave her the reply."
  (in "draw-from-word" w.story) "Arno drew a bird of his own from the word Suri shared. The reply is still at his side of the board."
  (in "draw-bird" w.story) "Arno made a bird on his own reply card after seeing Suri's picture."
  (in "mark-wait" w.story) "Arno marked his own card with a circle to remind him to wait; he has not seen Suri's picture."
  (in "prepare" w.story) "Arno's separate reply card is blank."
  True "Arno has not yet set out his reply card."))
(defn custody [w]
 (cond
  (in "finish-word" w.story) "Suri keeps her folded picture in her cloth bag and holds Arno's separate reply."
  (any (gfor beat #("finish-show" "choose-keep" "choose-word") (in beat w.story))) "Suri's folded picture is in her own cloth bag. Arno's reply card is separate."
  (in "prepare" w.story) "Suri's picture is on her board; it remains hers and Arno has not been given it."
  True "Suri keeps her picture in her cloth bag."))
(setv base (connected-story "Suri Decides What to Show" road.id
 "Suri made a folded picture and Arno wants to know what is inside. She chooses what to tell him and whether he may see it, while he makes his own response to what she actually shares."
 "Let Suri control her picture and help Arno make an honest reply."
 {"finish-show" #("finish-show" "Arno saw the bird and made his own bird reply; Suri keeps her picture.") "finish-keep" #("finish-keep" "Arno made a waiting mark without seeing the picture; Suri keeps it folded.")}
 #(
 (Beat "ask-suri" "ask-suri" suri.id
  "Suri has made a small picture and folded it with the drawing inside. She carries it in her own cloth bag. Arno asks what is inside, but Suri has not decided whether she wants him to see it. Sacha suggests asking Suri how much she wants to tell him before anyone opens the paper."
  "Suri has made a small picture and folded it with the drawing inside." :pattern "ask ?thing about the folded picture")
 (Beat "ask-arno" "ask-arno" arno.id
  "Arno says he wants to make a small reply for Suri. He could draw what she chooses to show, or make a mark saying he will wait until she wants to share. He agrees that his wish to know does not give him permission to open her paper. His own reply card is separate from Suri's picture."
  "Arno says he wants to make a small reply for Suri." :pattern "ask ?thing about the question" :after #("ask-suri"))
 (Beat "ask-sacha" "ask-sacha" sacha.id
  "Sacha offers a clear place outside on Primrose Road for the family to sit together. Their home is a family place, so the visitor stays outside. Suri can take the folded picture from her bag herself. Sacha will help hold the board if Suri asks, but Suri decides whether the fold opens."
  "Sacha offers a clear place outside on Primrose Road for the family to sit together." :pattern "ask ?thing about the picture place" :after #("ask-arno"))
 (Beat "prepare" "prepare" suri.id
  "Suri takes her own folded picture out of her cloth bag and sets it on a small board at the clear public place. The drawing remains inside the fold. Arno sets his separate blank reply card beside the board. Sacha keeps the route past the place clear. The cloth bag remains with Suri."
  "Suri takes her own folded picture out of her cloth bag and sets it on a small board at the clear public place." :pattern "set out the picture board with ?thing" :after #("ask-sacha") :reveal #(#(board road.id) #(picture board) #(reply board)))
 (Beat "ask-fold" "ask-fold" suri.id
  "Suri points to the fold and says, ‘Mine. Inside.’ She wants to decide who sees the picture. Arno says he can wait without opening it. Sacha repeats that taking the paper out of the bag does not give anyone permission to unfold it. Suri can also put it back herself."
  "Suri points to the fold and says, ‘Mine." :pattern "ask ?thing about the fold" :after #("prepare"))
 (Beat "ask-reply" "ask-reply" arno.id
  "Arno points to his own blank reply card. He can make a small drawing if Suri shows him hers, or mark the card as a reminder to wait if she keeps hers closed. Either reply is his own work. He will not say he saw the inside if Suri has chosen not to show it."
  "Arno points to his own blank reply card." :pattern "ask ?thing about the reply card" :after #("ask-fold"))
 (Beat "check-board" "check-board" sacha.id
  "Sacha checks that the small board is flat and clear of the walking route. Suri's folded paper is on one side, and Arno's blank reply card is beside it. The fold has not been opened. Sacha moves neither paper and asks Suri whether she would like to speak before choosing."
  "Sacha checks that the small board is flat and clear of the walking route." :pattern "check the picture board with ?thing" :after #("ask-reply"))
 (Beat "hear-suri" "hear-suri" suri.id
  "Suri says, ‘Bird inside.’ She tells Arno that the picture is hers, but does not open it yet. Arno repeats only the words she gave him: there is a bird inside. He says that hearing this is not the same as seeing her drawing. Suri smiles and keeps the choice about the fold."
  "Suri says, ‘Bird inside." :pattern "ask ?thing what she wants to say" :after #("check-board"))
 (Beat "hear-arno" "hear-arno" arno.id
  "Arno says he would like to see the bird, but he will be happy to wait if Suri says no. If she opens the paper for him, he can make his own small bird on his reply card. If she keeps it closed, he will mark a waiting card instead and leave the drawing unseen. Suri can keep her picture either way."
  "Arno says he would like to see the bird, but he will be happy to wait if Suri says no." :pattern "ask ?thing about seeing or waiting" :after #("hear-suri"))
 (Beat "discuss" "discuss" sacha.id
  "Sacha asks Suri to choose: open her folded picture for Arno to see while she keeps it, or put it away and let him make a waiting card. Neither choice gives Arno the original picture. Arno promises to make only the reply that fits what Suri actually shares. Suri points to both choices before deciding."
  "Sacha asks Suri to choose: open her folded picture for Arno to see while she keeps it, or put it away and let him make a waiting card." :pattern "discuss suris picture choice with ?thing" :after #("hear-arno"))
 (Beat "choose-show" "choose-show" suri.id
  "Suri chooses to show Arno her bird. She opens the folded paper on her board herself, while keeping it in front of her. Arno can now see her actual drawing. Her cloth bag stays beside her. Sacha asks Arno to look without taking the paper; Suri has allowed a look, not a gift."
  "Suri chooses to show Arno her bird." :pattern "choose to show the bird with ?thing" :after #("discuss") :group "choice")
 (Beat "see-bird" "see-bird" arno.id
  "Arno looks at the bird on Suri's open picture. He tells Suri he sees her bird and points without moving the paper. Suri leaves it open while he makes a reply, and Sacha stays nearby. The picture remains hers. Arno has not yet drawn his own bird."
  "Arno looks at the bird on Suri's open picture." :pattern "study suris bird with ?thing" :after #("choose-show"))
 (Beat "draw-bird" "draw-bird" arno.id
  "Arno draws his own small bird on his separate reply card and places it beside Suri's open picture. Suri looks at his card. He says his card is a reply, not a copy that gives him Suri's paper. The two actual papers remain separate; Suri decides when to close her picture."
  "Arno draws his own small bird on his separate reply card and places it beside Suri's open picture."
  :pattern "draw a bird reply with ?thing" :after #("see-bird") :reveal #(#(seen-mark reply)))
 (Beat "finish-show" "finish-show" suri.id
  "Suri folds her own picture again and puts it back in her cloth bag. Arno leaves his own bird reply card on the board for Suri to see. He really saw her open picture and made the bird response; he did not take the original. Sacha checks the path remains clear."
  "Suri folds her own picture again and puts it back in her cloth bag." :pattern "finish the shown picture with ?thing" :after #("draw-bird") :group "ending" :reveal #(#(picture bag.id)))
 (Beat "choose-keep" "choose-keep" suri.id
  "Suri chooses to keep her folded picture closed. She puts it back into her cloth bag herself. Arno agrees not to open the bag or say he saw the drawing. He still knows the word bird because Suri chose to say it. His own reply card remains blank until he makes a waiting mark."
  "Suri chooses to keep her folded picture closed." :pattern "choose to keep the picture closed with ?thing" :after #("discuss") :group "choice" :reveal #(#(picture bag.id)))
 (Beat "mark-wait" "mark-wait" arno.id
  "Arno draws a small circle on his own reply card to remind him to wait. He does not draw Suri's bird or claim to have seen her picture. Suri keeps her folded picture inside her bag. Sacha reads the circle as Arno's own waiting mark, not a picture of what is hidden."
  "Arno draws a small circle on his own reply card to remind him to wait."
  :pattern "mark the waiting reply with ?thing" :after #("choose-keep") :reveal #(#(wait-mark reply)))
 (Beat "finish-keep" "finish-keep" suri.id
  "Suri keeps her picture folded in her cloth bag. Arno leaves his separate waiting card with its small circle on the board. He heard the word bird but has not seen the picture. Sacha thanks him for waiting; Suri can decide another time whether to show it, with no promise made now."
  "Suri keeps her picture folded in her cloth bag." :pattern "finish the closed picture with ?thing" :after #("mark-wait") :group "ending")
 (Beat "ask-owner" "ask-owner" suri.id
  "Suri says the folded picture is hers. She took it from her own cloth bag and put it on the board; putting it there did not give it away. Arno agrees to ask before opening it. Sacha says the visitor may look at the outside but Suri decides whether the inside is shown."
  "Suri says the folded picture is hers." :pattern "ask ?thing who owns the picture" :after #("prepare"))
 (Beat "ask-arno-later" "ask-arno-later" arno.id
  "Arno says Suri told him there is a bird inside, but he has not seen her picture. He will not open the fold just because he wants to know. The blank reply card is his, and he will make a response only after Suri decides what to share."
  "Arno says Suri told him there is a bird inside, but he has not seen her picture." :pattern "ask ?thing what he knows" :after #("hear-suri"))
 (Beat "ask-sacha-bag" "ask-sacha-bag" sacha.id
  "Sacha says the cloth bag belongs to Suri and came with her from the family home. Suri can shift it and decides what she puts inside. The visitor is welcome to stay at the public place, but a request to look at the picture does not include permission to take the bag. Arno agrees to let Suri open or close it herself."
  "Suri keeps control of her own cloth bag at the public place." :pattern "ask ?thing about the cloth bag" :after #("prepare"))
 (Beat "ask-suri-telling" "ask-suri-telling" suri.id
  "Suri says ‘bird’ again and points at the fold without opening it. Sacha says telling one word is a choice Suri can make without giving anyone the picture. Arno repeats that he heard her word; he will wait for her answer about seeing the drawing. Suri keeps the paper in front of her while she thinks."
  "Suri told Arno one word without opening the fold." :pattern "ask ?thing about telling" :after #("hear-suri"))

 ) :rooms [road.id home.id] :closed [home.id] :cast {suri.id road.id arno.id road.id sacha.id road.id}
 :props {bag.id suri.id board None picture bag.id reply None guide-rest None word-note None reply-mark None
         seen-mark None wait-mark None}
 :local {board (Entity "feature" "Suri's picture board" #("picture board" "board") "A small board at a clear public place.")
         picture (Entity "feature" "Suri's folded picture" #("folded picture" "picture") "Suri's own paper picture.")
         reply (Entity "feature" "Arno's reply card" #("reply card") "Arno's separate card for his response.")
         guide-rest (Entity "feature" "the outside guide place" #("guide place") "A place for the guide while the outside line is written.")
         word-note (Entity "feature" "Suri's outside word note" #("outside word note") "SURI SAID: BIRD. Suri chose that one word for the board.")
         reply-mark (Entity "feature" "Arno's bird from a word" #("word bird") "Arno drew his own bird from the word Suri said.")
         seen-mark (Entity "feature" "Arno's small bird reply" #("small bird reply") "Arno's drawing after he looked at Suri's open picture.")
         wait-mark (Entity "feature" "Arno's waiting circle" #("waiting circle") "Arno's circle to remind him to wait.")}
 :fixtures [bag.id board picture reply guide-rest word-note reply-mark seen-mark wait-mark]
 :open-holders {bag.id "in" board "on" guide-rest "on" reply "on"}
 :aliases {suri.id #("suri") arno.id #("arno") sacha.id #("sacha") bag.id #("cloth bag")}
 :answers {"what has arno seen" inside "what is on arnos reply" response "who keeps the picture" custody
           "where is suris picture" (fn [w] (at-item w picture)) "where is arnos reply" (fn [w] (at-item w reply))} :village v))
(defclass SuriChoice [base]
 (setv import-views {#("alderbank-ida-example" "ida-outside-line-guide")
        (ItemView guide (Entity "item" "Ida's outside line guide" #("outside line guide")
         "Ida's practice guide gives one place for an allowed line and another for the name of the person who said it."))}
       linked-outcomes {"story" {"finish-word" #("finish-word"
         "Suri shares one word. Arno gives her a bird he drew from what she said.")}}
       beats (+ base.beats #(
        (Beat "choose-word" "choose-word" suri.id
         "You lend Ida's practice guide to Sacha, who shows Suri the two places on it. Suri points to the place for one line and says, ‘Bird. My word.’ She allows Sacha to put that word and her name on a separate card. She slips her still-folded picture into her bag."
         "Suri chose one word for the outside line and put her original away folded."
         :pattern "ask what goes on the line with ?thing" :after #("discuss") :carry #(guide) :group "choice"
         :reveal #(#(guide-rest board) #(guide guide-rest) #(picture bag.id)))
        (Beat "write-word-line" "write-word-line" sacha.id
         "Following Ida's two places, Sacha writes SURI SAID: BIRD on a separate card and sets it on the board. Suri repeats the word while Sacha reads her name back. She points to Arno's blank reply and says he can draw a bird of his own from her word."
         "Sacha wrote Suri's one allowed word and who said it."
         :pattern "write the outside line with ?thing" :after #("choose-word")
         :reveal #(#(word-note board)))
        (Beat "draw-from-word" "draw-from-word" arno.id
         "Arno reads ‘Suri said bird’ and draws his own bird taking a step. He sets his reply beside the word note. ‘This is the bird I thought of,’ he says. Suri looks from his bird to the word she chose. Her bag remains closed."
         "Arno drew a bird from Suri's word on his separate reply."
         :pattern "draw from suris word with ?thing" :after #("write-word-line")
         :reveal #(#(reply-mark reply)))
        (Beat "finish-word" "finish-word" arno.id
         "Arno asks if Suri would like to keep his reply. She says yes and he hands it to her. Her own folded picture stays in her bag. Sacha leaves the agreed word on the board and returns Ida's guide to you."
         "Suri accepted Arno's reply drawn from her word, and Sacha returned Ida's guide."
         :pattern "give the word reply to suri with ?thing" :after #("draw-from-word")
         :reveal #(#(reply suri.id) #(guide "pack"))))))
 (defn take [self item]
  (when (and (= item guide) (= (.get self.positions item) guide-rest))
   (raise (RuleError "Sacha is using the guide until the reply reaches Suri.")))
  (.take (super) item))
 (defn beat-blocker [self beat] (or (when (and (= beat.id "see-bird") (not (in "choose-show" self.story))) "Suri has not chosen to open her picture for Arno.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond
  (and (= beat.id "ask-suri-telling") (any (gfor id #("choose-show" "choose-keep" "choose-word") (in id self.story)))) (.play-beat (super) (beat._replace :reply (inside self)))
  (and (= beat.id "ask-owner") (any (gfor id #("choose-show" "choose-keep" "choose-word") (in id self.story)))) (.play-beat (super) (beat._replace :reply (custody self)))
  (and (= beat.id "ask-arno-later") (any (gfor id #("see-bird" "choose-keep" "choose-word") (in id self.story)))) (.play-beat (super) (beat._replace :reply (inside self)))
  True (.play-beat (super) beat)))
 (defn description [self item] (cond
  (= item picture) (if (and (in "choose-show" self.story) (not (in "finish-show" self.story))) "Suri's picture is open on the board, showing her bird." "Suri's own picture is folded; its drawing is inside.")
  (= item reply) (response self) True (.description (super) item))))
(setv story-type SuriChoice entry-room road.id anchor-facts #("suri-noel" "suri-noel-cloth-bag" "arno-noel" "sacha-noel" "primrose-21-primrose-road" "primrose-road")
 walkthroughs {"finish-show" #("ask suri about the folded picture" "ask arno about the question" "ask sacha about the picture place" "set out the picture board with suri" "ask suri about the fold" "ask arno about the reply card" "check the picture board with sacha" "ask suri what she wants to say" "ask arno about seeing or waiting" "discuss suris picture choice with sacha" "choose to show the bird with suri" "study suris bird with arno" "draw a bird reply with arno" "finish the shown picture with suri") "finish-keep" #("ask suri about the folded picture" "ask arno about the question" "ask sacha about the picture place" "set out the picture board with suri" "ask suri about the fold" "ask arno about the reply card" "check the picture board with sacha" "ask suri what she wants to say" "ask arno about seeing or waiting" "discuss suris picture choice with sacha" "choose to keep the picture closed with suri" "mark the waiting reply with arno" "finish the closed picture with suri")})
(setv optional-walkthroughs {"finish-keep" #("ask suri about the folded picture" "ask arno about the question" "ask sacha about the picture place" "set out the picture board with suri" "ask suri who owns the picture" "ask suri about the fold" "ask arno about the reply card" "check the picture board with sacha" "ask suri what she wants to say" "ask arno what he knows" "ask arno about seeing or waiting" "discuss suris picture choice with sacha" "choose to keep the picture closed with suri" "mark the waiting reply with arno" "finish the closed picture with suri")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
