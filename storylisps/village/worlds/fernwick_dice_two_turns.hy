"Dice at the Two Turns"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) dice (v.fact "fernwick-dice") mara (v.one dice.id "owner") home (v.one dice.id "home") brae (v.one home.id "street") lead (v.fact "fernwick-dice-lead") tom (v.fact "tom-gill") ewan (v.fact "ewan-knox") cress (v.fact "cress-lane") hill (v.fact "bracken-hill") sam (v.fact "sam-flint") beth (v.fact "beth-knox") drawing "dice-tom-drawing" card "dice-ewan-card" note "dice-route-note")
(assert (= "dog" (get dice.fields "species")))
(assert (= mara.id (lead.one "owner")))
(assert (= dice.id (lead.one "used-with")))
(assert (= home.id (get (v.initial-placement lead.id) 0)))
(assert (lead.allowed? "shift" mara.id))
(assert (= mara.id (tom.one "parent")))
(assert (in beth.id (ewan.targets "parent")))
(assert (in cress.id (brae.targets "joins")))
(assert (in hill.id (brae.targets "joins")))
(defn result-answer [w] (cond (in "finish-cress" w.story) "Mara, Dice and Tom reached Cress Lane together; Ewan reached Bracken Hill with his card." (in "finish-hill" w.story) "Mara, Dice and Ewan reached Bracken Hill together; Tom reached Cress Lane with his drawing." True "Mara has not completed a chosen turn with Dice."))
(defn dog-answer [w] (cond (in "finish-cress" w.story) "Dice is with Mara on Cress Lane; Mara holds the lead." (in "finish-hill" w.story) "Dice is with Mara on Bracken Hill; Mara holds the lead." True "Dice is with Mara on School Brae; Mara holds the lead."))
(defn limit-answer [w] "The checked meeting places are on the joined streets. Reaching those places does not prove what any walker does later or that someone farther along a street is visible.")
(setv story-type (connected-story "Dice at the Two Turns" brae.id
 "On School Brae, Mara is walking her dog Dice. Tom wants to take his drawing to Sam on Cress Lane, while Ewan wants to meet Beth on Bracken Hill. Both streets join School Brae. Mara can accompany either walker with Dice while the other takes the other turn; she will keep the dog and lead with her."
 "Check the joined streets and the walkers' plans, then follow Mara and Dice on one actual turn."
 {"finish-cress" #("finish-cress" "Mara and Dice accompany Tom to Cress Lane while Ewan goes to Bracken Hill.") "finish-hill" #("finish-hill" "Mara and Dice accompany Ewan to Bracken Hill while Tom goes to Cress Lane.")}
 #((Beat "ask-mara" "ask-mara" mara.id
   "Mara holds Dice's lead on School Brae. ‘Tom and Ewan need different turns,’ she says. ‘Dice stays with me, and I will keep the lead. We can go with one of them while the other goes to his own meeting place.’ She asks the visitor to follow the chosen turn rather than assume both streets lead to the same place."
   "Mara offered to accompany one walker while keeping Dice and the lead with her." :pattern "ask ?thing about the walk" :reveal #(#(dice.id brae.id) #(lead.id mara.id) #(drawing tom.id) #(card ewan.id) #(note brae.id)))
   (Beat "ask-tom" "ask-tom" tom.id
   "Tom says he wants to show Sam his own small drawing on Cress Lane. He will keep the drawing until Sam agrees to look at it. He is happy for Mara and Dice to walk with him, but can also go to the joined Cress Lane meeting place while they accompany Ewan."
   "Tom plans to meet Sam on Cress Lane with his own drawing." :pattern "ask ?thing about cress lane" :after #("ask-mara"))
   (Beat "ask-ewan" "ask-ewan" ewan.id
   "Ewan says Beth is waiting on Bracken Hill and he has a small card to show her. He will keep the card until he meets her. He would enjoy walking beside Dice, but says Mara must keep the lead. If Mara goes with Tom, Ewan can take the joined Bracken Hill turn himself."
   "Ewan plans to meet Beth on Bracken Hill with his own card." :pattern "ask ?thing about bracken hill" :after #("ask-tom"))
   (Beat "check-dice" "check-dice" mara.id
   "Mara checks that Dice is beside her and that the lead is in her hand. The dog can look toward Tom and Ewan without being pulled toward either road. Mara asks everyone to wait at School Brae until she names the chosen turn. Dice's lead belongs to Mara and is not offered to another walker."
   "Mara checked Dice beside her and kept control of the lead." :pattern "check dice with ?thing" :after #("ask-ewan"))
   (Beat "check-joins" "check-joins" ewan.id
   "Ewan points to the two joined streets. Cress Lane meets School Brae here, and Bracken Hill meets it at the other turn. They are different streets, not two names for the same place. Tom says he will name Cress Lane aloud; Ewan says he will name Bracken Hill."
   "Ewan checked the two real joined streets and their separate names." :pattern "check the two turns with ?thing" :after #("check-dice"))
   (Beat "agree-sight" "agree-sight" tom.id
   "Tom repeats the agreement: Mara will keep Dice close enough to see and hold the lead on whichever turn she chooses. The person taking the other street will say where he is going before leaving. They can see one another at this School Brae meeting point; they will not claim to see around a later corner."
   "Tom agreed that Mara keeps Dice in sight and each walker names his street." :pattern "agree the turn with ?thing" :after #("check-joins"))
   (Beat "compare-plans" "compare-plans" mara.id
   "Mara compares the two plans. She and Dice can accompany Tom to Cress Lane while Ewan goes to Bracken Hill, or accompany Ewan to Bracken Hill while Tom goes to Cress Lane. In both plans she holds the lead, and the walker on the other road keeps his own item."
   "Mara compared walking with Tom with walking with Ewan." :pattern "compare the walk plans with ?thing" :after #("agree-sight"))
   (Beat "choose-cress" "choose-cress" mara.id
   "Mara chooses to accompany Tom to Cress Lane. She tells Ewan she and Dice are taking that turn while he takes Bracken Hill. Tom names Cress Lane, and Ewan names Bracken Hill. Mara takes Dice with her, still holding the lead. Both walkers carry their own items to their different joined streets."
   "Mara and Dice turned toward Cress Lane with Tom; Ewan took Bracken Hill." :pattern "choose the cress turn with ?thing" :after #("compare-plans") :group "turn" :reveal #(#(mara.id cress.id) #(dice.id cress.id) #(tom.id cress.id) #(ewan.id hill.id)))
   (Beat "check-cress" "check-cress" mara.id
   "On Cress Lane, Mara checks Dice is still beside her and the lead is still in her hand. Tom is here with his drawing; Ewan went to the separate Bracken Hill meeting place with his card. Mara does not claim she can still see Ewan from beyond the turn. Sam is nearby on Cress Lane."
   "Mara checked Dice beside her on Cress Lane while Ewan is on Bracken Hill." :pattern "check dice on cress lane with ?thing" :after #("choose-cress"))
   (Beat "meet-sam" "meet-sam" tom.id
   "Tom shows his drawing to Sam on Cress Lane. Sam says he would like to look, and Tom holds it where he can see. Mara keeps Dice beside her while they talk. Ewan is on Bracken Hill; this meeting does not claim that Beth has already seen his card."
   "Tom showed his own drawing to a willing Sam while Mara held Dice's lead." :pattern "show the drawing with ?thing" :after #("check-cress"))
   (Beat "finish-cress" "finish-cress" mara.id
   "Mara remains on Cress Lane with Dice and the lead. Tom keeps his drawing after Sam has looked. Ewan is at the Bracken Hill meeting place with his card. Mara writes the chosen turn on the separate note for the group; nobody claims to know Ewan's later actions from this street."
   "Mara and Dice accompanied Tom to Cress Lane; Ewan reached Bracken Hill separately." :pattern "finish the cress walk with ?thing" :after #("meet-sam") :group "ending" :reveal #(#(note cress.id)))
   (Beat "choose-hill" "choose-hill" mara.id
   "Mara chooses to accompany Ewan to Bracken Hill. She tells Tom she and Dice are taking that turn while he takes Cress Lane. Ewan names Bracken Hill, and Tom names Cress Lane. Mara takes Dice with her, still holding the lead. Both walkers carry their own items to their different joined streets."
   "Mara and Dice turned toward Bracken Hill with Ewan; Tom took Cress Lane." :pattern "choose the hill turn with ?thing" :after #("compare-plans") :group "turn" :reveal #(#(mara.id hill.id) #(dice.id hill.id) #(ewan.id hill.id) #(tom.id cress.id)))
   (Beat "check-hill" "check-hill" mara.id
   "On Bracken Hill, Mara checks Dice is still beside her and the lead is still in her hand. Ewan is here with his card; Tom went to the separate Cress Lane meeting place with his drawing. Mara does not claim she can still see Tom from beyond the turn. Beth is nearby on Bracken Hill."
   "Mara checked Dice beside her on Bracken Hill while Tom is on Cress Lane." :pattern "check dice on bracken hill with ?thing" :after #("choose-hill"))
   (Beat "meet-beth" "meet-beth" ewan.id
   "Ewan shows his card to Beth on Bracken Hill. Beth says she would like to look, and Ewan holds it where she can see. Mara keeps Dice beside her while they talk. Tom is on Cress Lane; this meeting does not claim that Sam has already seen his drawing."
   "Ewan showed his own card to a willing Beth while Mara held Dice's lead." :pattern "show the card with ?thing" :after #("check-hill"))
   (Beat "finish-hill" "finish-hill" mara.id
   "Mara remains on Bracken Hill with Dice and the lead. Ewan keeps his card after Beth has looked. Tom is at the Cress Lane meeting place with his drawing. Mara writes the chosen turn on the separate note for the group; nobody claims to know Tom's later actions from this street."
   "Mara and Dice accompanied Ewan to Bracken Hill; Tom reached Cress Lane separately." :pattern "finish the hill walk with ?thing" :after #("meet-beth") :group "ending" :reveal #(#(note hill.id)))
   (Beat "ask-lead" "ask-lead" mara.id
   "Dice's lead belongs to Mara and is kept at their family home when not in use. She brought it outside for this walk and will hold it throughout. Tom and Ewan can walk beside her without taking the lead; the visitor is not invited into the family home."
   "Mara retained her own lead and responsibility for Dice." :pattern "ask ?thing about the lead" :after #("ask-mara"))
   (Beat "ask-home" "ask-home" tom.id
   "Tom and Mara live at the nearby family home on School Brae. Dice lives there too. The visitor meets them on the public street and does not need to enter the home. Tom has brought his separate drawing outside and keeps it in his own hand."
   "Tom kept the meeting outside the family home." :pattern "ask ?thing about the home" :after #("ask-tom"))
   (Beat "ask-drawing" "ask-drawing" tom.id
   "Tom says the drawing is his. He wants to show it to Sam, not leave it on the street or promise it as a gift. If Sam wants to look, Tom can hold it up himself. Mara walking with him would not change who owns it."
   "Tom retained his drawing and plans to ask before showing it." :pattern "ask ?thing about the drawing" :after #("ask-tom"))
   (Beat "ask-card" "ask-card" ewan.id
   "Ewan says the card is his and he wants Beth to look at it. Beth is his mum, but he will still ask whether she is ready to look rather than claim she already has. The card travels with him whichever route Mara and Dice take."
   "Ewan kept his card and plans to offer Beth a look." :pattern "ask ?thing about the card" :after #("ask-ewan"))
   (Beat "ask-cress" "ask-cress" tom.id
   "Tom points to the joined Cress Lane turn. Sam is at a meeting place on that street, not inside the family home. Tom says reaching Cress Lane will put him at that meeting place in this walk; it will not by itself mean Sam has already looked at the drawing."
   "Tom distinguished reaching Cress Lane from Sam agreeing to look." :pattern "ask ?thing about the cress meeting" :after #("check-joins"))
   (Beat "ask-hill" "ask-hill" ewan.id
   "Ewan points to the joined Bracken Hill turn where Beth is waiting. He is not asking to enter the staff Bike Shed. He says arriving on the street and showing the card are separate actions; the group should not claim Beth has looked before they meet."
   "Ewan distinguished reaching Bracken Hill from showing Beth the card." :pattern "ask ?thing about the hill meeting" :after #("check-joins"))
   (Beat "ask-sight" "ask-sight" mara.id
   "Mara says keeping Dice in sight means watching the actual dog while holding the lead, not assuming the other walker remains visible after turning away. She can check Dice again at the chosen meeting place. Neither walker needs to take the dog or lead."
   "Mara distinguished seeing Dice nearby from seeing around the other turn." :pattern "ask ?thing about keeping dice in sight" :after #("agree-sight"))
   (Beat "ask-note" "ask-note" ewan.id
   "Ewan asks that the separate note name both streets and say who went with Dice. Tom agrees it should not say that the person on the other road completed a later meeting. Mara can write it after they reach the chosen place, once their actual positions are clear."
   "Ewan asked for a note of actual turns without invented later actions." :pattern "ask ?thing about the route note" :after #("compare-plans")))
 :rooms [brae.id cress.id hill.id home.id] :cast {mara.id brae.id tom.id brae.id ewan.id brae.id dice.id brae.id sam.id cress.id beth.id hill.id}
 :props {lead.id None drawing None card None note None}
 :local {drawing (Entity "feature" "Tom's small drawing" #("drawing") "Tom's drawing for Sam to look at if Sam agrees.") card (Entity "feature" "Ewan's small card" #("card") "Ewan's card for Beth to look at if she agrees.") note (Entity "feature" "Mara's two-turn note" #("note") "A note of the chosen route for Dice and the street of the other walker.")}
 :fixtures [lead.id drawing card note] :closed [home.id] :aliases {mara.id #("mara") tom.id #("tom") ewan.id #("ewan") dice.id #("dice") sam.id #("sam") beth.id #("beth")}
 :answers {"where did the walkers go" result-answer "where is dice" dog-answer "what do the joined roads prove" limit-answer} :village v))
(defclass DiceTurns [story-type]
 (defn description [self item]
  (if (= item note)
      (cond (in "finish-cress" self.story) "The note says Mara and Dice accompanied Tom to Cress Lane, while Ewan went to Bracken Hill."
            (in "finish-hill" self.story) "The note says Mara and Dice accompanied Ewan to Bracken Hill, while Tom went to Cress Lane."
            True "A note ready to record the actual two turns.")
      (.description (super) item))))
(setv story-type DiceTurns entry-room brae.id anchor-facts #("fernwick-dice" "fernwick-dice-lead" "fernwick-25-school-brae" "school-brae" "cress-lane" "bracken-hill" "mara-gill" "tom-gill" "ewan-knox" "beth-knox")
 walkthroughs {"finish-cress" #("ask mara about the walk" "ask tom about cress lane" "ask ewan about bracken hill" "check dice with mara" "check the two turns with ewan" "agree the turn with tom" "compare the walk plans with mara" "choose the cress turn with mara" "go to cress lane" "check dice on cress lane with mara" "show the drawing with tom" "finish the cress walk with mara") "finish-hill" #("ask mara about the walk" "ask tom about cress lane" "ask ewan about bracken hill" "check dice with mara" "check the two turns with ewan" "agree the turn with tom" "compare the walk plans with mara" "choose the hill turn with mara" "go to bracken hill" "check dice on bracken hill with mara" "show the card with ewan" "finish the hill walk with mara")})
(setv optional-walkthroughs {"finish-cress" #("ask mara about the walk" "ask mara about the lead" "ask tom about cress lane" "ask tom about the home" "ask tom about the drawing" "ask ewan about bracken hill" "ask ewan about the card" "check dice with mara" "check the two turns with ewan" "ask tom about the cress meeting" "ask ewan about the hill meeting" "agree the turn with tom" "ask mara about keeping dice in sight" "compare the walk plans with mara" "ask ewan about the route note" "choose the cress turn with mara" "go to cress lane" "check dice on cress lane with mara" "show the drawing with tom" "finish the cress walk with mara")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
