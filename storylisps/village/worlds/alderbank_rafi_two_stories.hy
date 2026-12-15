"Rafi Tells the Order"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) rafi (v.fact "rafi-penn") jules (v.fact "jules-penn") elin (v.fact "elin-venn") home (v.one rafi.id "home") road (v.one home.id "street") board "rafi-order-board" tray "rafi-order-tray" first "rafi-order-first" next "rafi-order-next" drop "rafi-order-drop" umbrella "rafi-order-umbrella" card "rafi-order-card")
(assert (= jules.id (rafi.one "parent"))) (assert (= "family" (get home.fields "access")))
(defn order [w] (cond (in "choose-drop" w.story) "The drop picture is first and the umbrella picture is next." (in "choose-umbrella" w.story) "The umbrella picture is first and the drop picture is next." (in "try-umbrella" w.story) "The umbrella is first and the drop is next for the second trial; Rafi has not chosen a final story." (in "reset" w.story) "Both pictures are on the tray; the story places are empty." (in "try-drop" w.story) "The drop is first and the umbrella is next for the first trial; Rafi has not chosen a final story." True "No picture order has yet been tried."))
(defn telling [w] (cond (in "tell-drop" w.story) "Rafi told the drop-first story: the drop fell before the umbrella opened." (in "tell-umbrella" w.story) "Rafi told the umbrella-first story: the umbrella opened before the drop fell." True "Rafi has not yet told a chosen final story."))
(defn owner [w] (if (in "try-drop" w.story) "Rafi owns both picture cards. He allowed Jules to move them for the trials; he did not give them away." "Rafi owns both picture cards and has not yet let Jules move them for a trial."))
(setv base (connected-story "Rafi Tells the Order" road.id
 "Rafi has drawn a drop and an opening umbrella. He and Jules try both picture orders, then Rafi chooses and tells the story he wants. Elin records only the chosen telling."
 "Try the actual pictures in both orders, then let Rafi tell and leave his chosen story."
 {"finish-drop" #("finish-drop" "Rafi tells drop before umbrella and leaves the pictures in that order.") "finish-umbrella" #("finish-umbrella" "Rafi tells umbrella before drop and leaves the pictures in that order.")}
 #(
 (Beat "ask-rafi" "ask-rafi" rafi.id
  "Rafi has drawn two little pictures: a cloud with one drop, and a person opening an umbrella. He wants to tell Jules a story using both. He has not decided which picture comes first. Jules says the same two pictures can make different stories if Rafi chooses the order."
  "Rafi has drawn two little pictures: a cloud with one drop, and a person opening an umbrella." :pattern "ask ?thing about his pictures")
 (Beat "ask-jules" "ask-jules" jules.id
  "Jules says he will listen while Rafi tells the story and will not move the pictures without asking. A drop first could mean the person opens the umbrella after feeling rain; an umbrella first could mean the person opens it before the drop. Neither drawing alone tells them which happened."
  "Jules says he will listen while Rafi tells the story and will not move the pictures without asking." :pattern "ask ?thing about the story" :after #("ask-rafi"))
 (Beat "ask-elin" "ask-elin" elin.id
  "Elin offers a separate board with a first place and a next place. She says Rafi can put one actual picture at each place and then change them if he wants another story. The board can sit at a clear public place on Brook Turn. Rafi keeps ownership of both drawings."
  "Elin offers a separate board with a first place and a next place." :pattern "ask ?thing about the picture board" :after #("ask-jules"))
 (Beat "prepare" "prepare" rafi.id
  "Rafi sets his two actual picture cards on a waiting tray beside the board. The board has a first place and a next place, both empty. Jules and Elin can see both cards without choosing an order. A blank story card is nearby. The public path remains clear."
  "Rafi sets his two actual picture cards on a waiting tray beside the board." :pattern "set out the story pictures with ?thing" :after #("ask-elin") :reveal #(#(board road.id) #(tray road.id) #(first board) #(next board) #(drop tray) #(umbrella tray) #(card road.id)))
 (Beat "look-drop" "look-drop" rafi.id
  "Rafi points to the cloud and single drop on his first picture. Jules says he can see the drop, but cannot tell from this picture whether the umbrella was already open. Rafi leaves the drop card on the tray. He has not placed either card in the story order yet."
  "Rafi points to the cloud and single drop on his first picture." :pattern "show the drop picture with ?thing" :after #("prepare"))
 (Beat "look-umbrella" "look-umbrella" rafi.id
  "Rafi points to the person opening an umbrella on his other picture. Elin says the picture does not show when the drop fell. Rafi says he wants to choose that part himself. Both cards remain on the tray, and the first and next places are still empty."
  "Rafi points to the person opening an umbrella on his other picture." :pattern "show the umbrella picture with ?thing" :after #("look-drop"))
 (Beat "try-drop" "try-drop" jules.id
  "With Rafi's permission Jules puts the actual drop card at the first place and the umbrella card at the next place. Rafi says, ‘Drop, then open.’ Jules repeats that in this version the person feels the first drop before opening the umbrella. They have tried one order; it is not yet the final story."
  "With Rafi's permission Jules puts the actual drop card at the first place and the umbrella card at the next place." :pattern "try the drop first with ?thing" :after #("look-umbrella") :reveal #(#(drop first) #(umbrella next)))
 (Beat "reset" "reset" rafi.id
  "Rafi moves both actual picture cards back to the waiting tray. The two story places are empty again. Elin says returning the cards lets them try the other order without saying the first story never happened. Rafi still owns both pictures and can choose which order to tell."
  "Rafi moves both actual picture cards back to the waiting tray." :pattern "return the pictures to the tray with ?thing" :after #("try-drop") :reveal #(#(drop tray) #(umbrella tray)))
 (Beat "try-umbrella" "try-umbrella" jules.id
  "With Rafi's permission Jules puts the actual umbrella card at the first place and the drop card at the next place. Rafi says, ‘Open, then drop.’ Jules repeats that in this version the umbrella opens before the first drop. They have now tried both orders with the same two real pictures."
  "With Rafi's permission Jules puts the actual umbrella card at the first place and the drop card at the next place." :pattern "try the umbrella first with ?thing" :after #("reset") :reveal #(#(umbrella first) #(drop next)))
 (Beat "compare" "compare" elin.id
  "Elin repeats the two trials. Drop first means the first drop comes before the umbrella opens; umbrella first means the opening comes before the drop. Jules says neither is a correction of the drawing: Rafi is making a story. The cards remain in the second trial order until he chooses."
  "Elin repeats the two trials." :pattern "compare the two picture stories with ?thing" :after #("try-umbrella"))
 (Beat "ask-choice" "ask-choice" rafi.id
  "Rafi says he likes both stories. He can tell the drop-first version or the umbrella-first version, and Jules will listen to the order he chooses. Elin offers to write the chosen order on the blank story card after Rafi tells it. The other trial remains something they actually tried, not a lost drawing."
  "Rafi says he likes both stories." :pattern "ask ?thing which story he wants" :after #("compare"))
 (Beat "ask-listener" "ask-listener" jules.id
  "Jules says he will point to each actual picture as Rafi tells his chosen version. He will not say an event happened before the picture Rafi puts first. Rafi can correct him if he gets the order wrong. Elin will record the chosen telling afterward, rather than write the answer for Rafi."
  "Jules says he will point to each actual picture as Rafi tells his chosen version." :pattern "ask ?thing about listening" :after #("ask-choice"))
 (Beat "choose-drop" "choose-drop" rafi.id
  "Rafi chooses the drop-first story. He puts his drop picture at the first place and his umbrella picture at the next place. Jules agrees to follow that actual order. The story card is still blank; Rafi has not yet told the chosen story merely by arranging the pictures."
  "Rafi chooses the drop-first story." :pattern "choose drop before umbrella with ?thing" :after #("ask-listener") :group "choice" :reveal #(#(drop first) #(umbrella next)))
 (Beat "tell-drop" "tell-drop" rafi.id
  "Rafi points to the first picture and says, ‘A drop!’ He points to the next and says, ‘Open!’ Jules repeats: the first drop fell, then the person opened the umbrella. Rafi says yes. Elin writes DROP THEN OPEN on the separate story card and sets it beside the board. The actual picture cards remain in that order."
  "Rafi points to the first picture and says, ‘A drop!’ He points to the next and says, ‘Open!’ Jules repeats: the first drop fell, then the person opened the umbrella." :pattern "tell the drop first story with ?thing" :after #("choose-drop"))
 (Beat "finish-drop" "finish-drop" jules.id
  "Jules points to Rafi's drop picture first and umbrella picture next, then reads the story card. Rafi has told the version in which a drop comes before the opening. Elin leaves his two drawings in that order on the board. Rafi owns them and may change the story another time; no other version has been erased."
  "Jules points to Rafi's drop picture first and umbrella picture next, then reads the story card." :pattern "finish the drop first story with ?thing" :after #("tell-drop") :group "ending")
 (Beat "choose-umbrella" "choose-umbrella" rafi.id
  "Rafi chooses the umbrella-first story. He lifts both picture cards to the tray, then puts his umbrella picture at the first place and his drop picture at the next place. Jules agrees to follow that actual order. The story card is still blank; Rafi has not yet told the chosen story."
  "Rafi chooses the umbrella-first story." :pattern "choose umbrella before drop with ?thing" :after #("ask-listener") :group "choice" :reveal #(#(umbrella first) #(drop next)))
 (Beat "tell-umbrella" "tell-umbrella" rafi.id
  "Rafi points to the first picture and says, ‘Open!’ He points to the next and says, ‘A drop!’ Jules repeats: the person opened the umbrella, then the first drop fell. Rafi says yes. Elin writes OPEN THEN DROP on the separate story card and sets it beside the board. The actual picture cards remain in that order."
  "Rafi points to the first picture and says, ‘Open!’ He points to the next and says, ‘A drop!’ Jules repeats: the person opened the umbrella, then the first drop fell." :pattern "tell the umbrella first story with ?thing" :after #("choose-umbrella"))
 (Beat "finish-umbrella" "finish-umbrella" jules.id
  "Jules points to Rafi's umbrella picture first and drop picture next, then reads the story card. Rafi has told the version in which the opening comes before the drop. Elin leaves his two drawings in that order on the board. Rafi owns them and may change the story another time; no other version has been erased."
  "Jules points to Rafi's umbrella picture first and drop picture next, then reads the story card." :pattern "finish the umbrella first story with ?thing" :after #("tell-umbrella") :group "ending")
 (Beat "ask-owner" "ask-owner" rafi.id
  "Rafi says the two drawings are his. He has allowed Jules to move them for the two trials, but that is not a gift. Rafi will choose the final order and may ask for the cards back. Elin's board is separate from his drawings, and the blank story card has not yet been written."
  "Rafi says the two drawings are his." :pattern "ask ?thing who owns the pictures" :after #("prepare"))
 (Beat "ask-first" "ask-first" jules.id
  "Jules says they tried the drop picture first and the umbrella picture next. Rafi said ‘Drop, then open.’ It was one trial, not yet his final choice. They can reset the two pictures before trying the other order."
  "Jules says they tried the drop picture first and the umbrella picture next." :pattern "ask ?thing about the first trial" :after #("try-drop"))
 ) :rooms [road.id home.id] :closed [home.id] :cast {rafi.id road.id jules.id road.id elin.id road.id} :props {board None tray None first None next None drop None umbrella None card None}
 :local {board (Entity "feature" "the story board" #("story board" "board") "A board with separate first and next places.") tray (Entity "feature" "the picture waiting tray" #("waiting tray" "tray") "A tray for Rafi's pictures between trials.") first (Entity "feature" "the first story place" #("first place") "The place for the first picture.") next (Entity "feature" "the next story place" #("next place") "The place for the next picture.") drop (Entity "feature" "Rafi's drop picture" #("drop picture") "Rafi's picture of a cloud and one drop.") umbrella (Entity "feature" "Rafi's umbrella picture" #("umbrella picture") "Rafi's picture of a person opening an umbrella.") card (Entity "feature" "the story order card" #("story card") "A separate card for the chosen telling.")}
 :fixtures [board tray first next drop umbrella card] :open-holders {board "on" tray "on" first "on" next "on"} :aliases {rafi.id #("rafi") jules.id #("jules") elin.id #("elin")} :answers {"what order are the pictures in" order "what story did rafi tell" telling "who owns the pictures" owner "where is the drop picture" (fn [w] (at-item w drop))} :village v))
(defclass RafiOrder [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "tell-drop") (not (in "choose-drop" self.story))) "Rafi has not chosen the drop-first story yet.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond
  (and (= beat.id "ask-owner") (not (in "try-drop" self.story))) (.play-beat (super) (beat._replace :reply (owner self)))
  (and (= beat.id "ask-owner") (or (in "choose-drop" self.story) (in "choose-umbrella" self.story))) (.play-beat (super) (beat._replace :reply (+ (owner self) " " (order self))))
  (and (= beat.id "ask-first") (in "reset" self.story)) (.play-beat (super) (beat._replace :reply (+ "Jules says the earlier trial put the drop first. " (order self))))
  True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item card) (cond (in "tell-drop" self.story) "The card says DROP THEN OPEN." (in "tell-umbrella" self.story) "The card says OPEN THEN DROP." True "The separate story card is blank.") True (.description (super) item))))
(setv story-type RafiOrder entry-room road.id anchor-facts #("rafi-penn" "jules-penn" "elin-venn" "alderbank-23-brook-turn" "brook-turn")
 walkthroughs {"finish-drop" #("ask rafi about his pictures" "ask jules about the story" "ask elin about the picture board" "set out the story pictures with rafi" "show the drop picture with rafi" "show the umbrella picture with rafi" "try the drop first with jules" "return the pictures to the tray with rafi" "try the umbrella first with jules" "compare the two picture stories with elin" "ask rafi which story he wants" "ask jules about listening" "choose drop before umbrella with rafi" "tell the drop first story with rafi" "finish the drop first story with jules") "finish-umbrella" #("ask rafi about his pictures" "ask jules about the story" "ask elin about the picture board" "set out the story pictures with rafi" "show the drop picture with rafi" "show the umbrella picture with rafi" "try the drop first with jules" "return the pictures to the tray with rafi" "try the umbrella first with jules" "compare the two picture stories with elin" "ask rafi which story he wants" "ask jules about listening" "choose umbrella before drop with rafi" "tell the umbrella first story with rafi" "finish the umbrella first story with jules")})
(setv optional-walkthroughs {"finish-drop" #("ask rafi about his pictures" "ask jules about the story" "ask elin about the picture board" "set out the story pictures with rafi" "ask rafi who owns the pictures" "show the drop picture with rafi" "show the umbrella picture with rafi" "try the drop first with jules" "ask jules about the first trial" "return the pictures to the tray with rafi" "try the umbrella first with jules" "compare the two picture stories with elin" "ask rafi which story he wants" "ask jules about listening" "choose drop before umbrella with rafi" "tell the drop first story with rafi" "finish the drop first story with jules")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
