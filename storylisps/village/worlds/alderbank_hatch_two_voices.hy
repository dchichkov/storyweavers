"Two Voices at the Hatch"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) hatch (v.fact "wren-weigh-house-grain-hatch") house (v.one hatch.id "building") road (v.one house.id "street") ada (v.one house.id "stewards") jules (v.fact "jules-penn") mei (v.fact "mei-vale") nora (v.fact "nora-vale") marker (v.fact "wren-weigh-house-grain-hatch-location-marker") left "hatch-voice-left" right "hatch-voice-right" reader "hatch-voice-reader" table "hatch-voice-table" note "hatch-voice-message" slip "hatch-voice-reply-slip" local-sign "hatch-voice-local-sign" hand "hatch-voice-jules-hand" pad "hatch-voice-pointer-pad" head "hatch-voice-pointer-head" dir-left "hatch-voice-pointer-left" dir-right "hatch-voice-pointer-right")
(assert (= "staff" (get hatch.fields "access")))
(assert (= "staff" (get house.fields "access")))
(assert (house.allowed? "manage" ada.id))
(assert (marker.allowed? "shift" ada.id))
(assert (= hatch.id (get (v.initial-placement marker.id) 0)))
(assert (in jules.id (ada.targets "neighbor")))
(assert (= nora.id (mei.one "parent")))
(defn hearing-answer [w] (cond (in "repeat-right" w.story) "Ada heard Jules request left on the first try. She did not catch Mei's side until Mei repeated right clearly." (in "hear-right" w.story) "Ada heard Jules request left. Mei asked from the right, but Ada did not catch the side and has not yet heard a repeat." (in "hear-left" w.story) "Ada heard Jules request left; Mei has not yet made her request." True "Neither request has yet been heard at the hatch."))
(defn message-answer [w] (cond (= (.get w.positions note) left) "The actual practice message waits at the left side." (= (.get w.positions note) right) "The actual practice message waits at the right side." (in "prepare" w.story) "The practice message is still on the table." True "The practice message has not yet been set out."))
(defn slip-answer [w] (cond (= (.get w.positions slip) left) "Jules placed the separate blank reply slip at the left side." (= (.get w.positions slip) right) "Jules placed the separate blank reply slip at the right side." (in "prepare" w.story) "The separate blank reply slip remains on the table." True "The reply slip has not yet been set out."))
(setv story-type (connected-story "Two Voices at the Hatch" road.id
 "At the staff Grain Hatch, Jules requests a message on the left and Mei requests it on the right. Ada hears Jules clearly but must ask Mei to repeat her quiet request. After both agree to either side, Ada places the actual message and Nora checks a sign from the reader place."
 "Check both spoken requests, agree a side, and leave the actual message with a readable direction sign."
 {"finish-left" #("finish-left" "The agreed message waits on the left with the sign pointing left.") "finish-right" #("finish-right" "The agreed message waits on the right with the sign pointing right.")}
 #(
 (Beat "ask-ada" "ask-ada" ada.id
  "Ada manages the staff Wren Weigh House. Jules and Mei want the message at different sides of the Grain Hatch. She offers one supervised listening visit and asks the group not to guess words she cannot hear."
  "Ada offered a supervised listening visit." :pattern "ask ?thing about the hatch")
 (Beat "ask-jules" "ask-jules" jules.id
  "Jules wants the message at the left side, where he can see it. He will say so from that side and let Ada repeat his words. He will hear Mei before the group decides."
  "Jules requested the left side." :pattern "ask ?thing about the left side" :after #("ask-ada"))
 (Beat "ask-mei" "ask-mei" mei.id
  "Mei wants the message at the right side, where she expects to return. She sometimes speaks quietly and asks Ada to request a repeat rather than guess what she said."
  "Mei requested the right side." :pattern "ask ?thing about the right side" :after #("ask-jules"))
 (Beat "ask-nora" "ask-nora" nora.id
  "Nora can check a sign from a separate reader place. Jules offers to hold the local sign. Nora says an arrow can show the chosen side, but cannot prove Ada heard either request."
  "Nora offered to check the sign." :pattern "ask ?thing about reading the sign" :after #("ask-mei"))
 (Beat "invite" "invite" ada.id
  "Ada invites you, Jules, Mei and Nora into the staff Weigh House and Grain Hatch for one supervised visit. She handles the house marker. This practice does not move grain or change the working hatch; leaving ends the invitation."
  "Ada invited the group inside." :pattern "ask ?thing to invite us to the hatch" :after #("ask-nora") :reveal #(#(ada.id hatch.id) #(jules.id hatch.id) #(mei.id hatch.id) #(nora.id hatch.id)))
 (Beat "prepare" "prepare" ada.id
  "Ada sets left and right waiting places and a reader place. Jules goes left, Mei right, and Nora stands beside Ada at the reader place. The practice message, reply slip and local sign wait on a table."
  "The group prepared the two sides." :pattern "prepare the two speaking sides with ?thing" :after #("invite") :reveal #(#(left hatch.id) #(right hatch.id) #(reader hatch.id) #(table hatch.id) #(hand reader) #(pad hatch.id) #(jules.id left) #(mei.id right) #(nora.id reader) #(ada.id reader) #(note table) #(slip table) #(local-sign table) #(marker.id hatch.id)))
 (Beat "hear-left" "hear-left" jules.id
  "From the left Jules says, ‘Please leave the message on the left.’ Ada hears and repeats ‘left’; Jules confirms it. The message is still on the table, and Mei has not yet asked."
  "Ada heard and repeated left." :pattern "hear the left request with ?thing" :after #("prepare"))
 (Beat "hear-right" "hear-right" mei.id
  "From the right Mei quietly says, ‘Please leave the message on the right.’ Ada hears ‘leave the message’ but cannot make out the side; Nora cannot confirm it either. Ada says so instead of guessing."
  "Ada missed Mei’s side on the first try." :pattern "hear the right request with ?thing" :after #("hear-left"))
 (Beat "repeat-right" "repeat-right" mei.id
  "Mei repeats more clearly from the right: ‘Please leave the message on the right.’ Ada repeats ‘right’ and Mei confirms it. Jules requested left; Mei requested right. The message remains on the table."
  "Ada heard Mei repeat right." :pattern "ask for the right request again with ?thing" :after #("hear-right"))
 (Beat "compare" "compare" ada.id
  "Ada heard Jules ask for left on the first try. Mei's side was unclear until she repeated right. A sign can show a later choice, but it cannot replace either spoken check."
  "Ada compared both checks." :pattern "compare the two heard requests with ?thing" :after #("repeat-right"))
 (Beat "ask-jules-plans" "ask-jules-plans" jules.id
  "Jules would accept the message at either side if the sign points there. He can hold the local sign after the choice. He has not moved the message or decided for Mei."
  "Jules accepted either side." :pattern "ask ?thing about jules waiting plans" :after #("compare"))
 (Beat "ask-mei-plans" "ask-mei-plans" mei.id
  "Mei says she would accept either side if the sign points there. Nora hears her agreement. Both original requests remain recorded, even though each person will accept either final place."
  "Mei accepted either side." :pattern "ask ?thing about meis waiting plans" :after #("ask-jules-plans"))
 (Beat "discuss" "discuss" ada.id
  "Ada says either side is possible because Jules and Mei each agreed to both. Jules walks to the reader place and takes the local sign; Nora can check it there. The message remains on the table until Ada moves it."
  "Both people agreed to either side." :pattern "discuss the waiting side with ?thing" :after #("ask-mei-plans") :reveal #(#(jules.id reader) #(local-sign hand)))
 (Beat "choose-left" "choose-left" mei.id
  "Mei chooses the left side after hearing Jules's request; Jules agrees. Ada will move the message and the sign must show left. The message is still on the table."
  "Mei chose left and Jules agreed." :pattern "choose the left waiting side with ?thing" :after #("discuss") :group "choice")
 (Beat "place-left" "place-left" ada.id
  "Ada carries the actual message from the table to the left waiting place. The local sign points left, and Nora checks it from the reader place. Mei's first quiet request was not clear."
  "Ada placed the message on the left." :pattern "place the message on the left with ?thing" :after #("choose-left") :reveal #(#(note left)))
 (Beat "finish-left" "finish-left" nora.id
  "Nora checks the message at the left side and the local sign pointing left in Jules's hand. Ada heard Jules first and Mei's side after her repeat; both agreed to this placement."
  "The message and sign indicate left." :pattern "finish the left waiting place with ?thing" :after #("place-left") :group "ending")
 (Beat "choose-right" "choose-right" jules.id
  "Jules chooses the right side after hearing Mei's repeat; Mei agrees. Ada will move the message and the sign must show right. The message is still on the table."
  "Jules chose right and Mei agreed." :pattern "choose the right waiting side with ?thing" :after #("discuss") :group "choice")
 (Beat "place-right" "place-right" ada.id
  "Ada carries the actual message from the table to the right waiting place. The local sign points right, and Nora checks it from the reader place. Mei's first quiet request was not clear."
  "Ada placed the message on the right." :pattern "place the message on the right with ?thing" :after #("choose-right") :reveal #(#(note right)))
 (Beat "finish-right" "finish-right" nora.id
  "Nora checks the message at the right side and the local sign pointing right in Jules's hand. Ada heard Jules first and Mei's side after her repeat; both agreed to this placement."
  "The message and sign indicate right." :pattern "finish the right waiting place with ?thing" :after #("place-right") :group "ending")
 (Beat "ask-first" "ask-first" nora.id
  "Nora says Ada heard Mei ask to leave the message but missed the side. Mei can repeat rather than have someone fill in the missing word."
  "Nora recalled the unclear first request." :pattern "ask ?thing about meis first words" :after #("hear-right"))
 ) :rooms [road.id house.id hatch.id] :cast {ada.id road.id jules.id road.id mei.id road.id nora.id road.id}
 :props {marker.id hatch.id left None right None reader None table None note None slip None local-sign None hand None pad None head None dir-left None dir-right None}
 :local {left (Entity "feature" "the left waiting side" #("left side") "Jules's speaking side and one possible message place.") right (Entity "feature" "the right waiting side" #("right side") "Mei's speaking side and one possible message place.") reader (Entity "feature" "the hatch reader place" #("reader place") "Nora's place for checking the direction sign.") table (Entity "feature" "the hatch message table" #("message table" "table") "The starting table for the practice message and reply slip.") note (Entity "feature" "the practice message" #("practice message" "message") "The single message the group will place.") slip (Entity "feature" "the blank reply slip" #("reply slip" "slip") "A separate blank slip waiting on the table.") local-sign (Entity "feature" "the local direction sign" #("local sign" "sign") "A separate sign Jules can hold toward the chosen side.") hand (Entity "feature" "Jules's sign hand" #("sign hand") "The place where Jules holds the local sign.") pad (Entity "feature" "the flat pointer pad" #("pointer pad" "pad") "A flat place that can be tested for a separate pointer.") head (Entity "feature" "the spare pointer arrow" #("pointer arrow") "The movable arrow on the visitor's separate pointer.") dir-left (Entity "feature" "the pointer left position" #("pointer left") "The arrow position toward the left waiting side.") dir-right (Entity "feature" "the pointer right position" #("pointer right") "The arrow position toward the right waiting side.")}
 :fixtures [marker.id left right reader table note slip local-sign hand pad head dir-left dir-right] :open-holders {left "on" right "on" reader "on" table "on" hand "on" pad "on" dir-left "on" dir-right "on"} :aliases {ada.id #("ada") jules.id #("jules") mei.id #("mei") nora.id #("nora") marker.id #("hatch marker" "location marker")}
 :answers {"what did ada hear at the hatch" hearing-answer "where is the practice message" message-answer "where is the blank reply slip" slip-answer} :village v))
(defclass HatchVoices [story-type]
 (setv import-views {#("alderbank-wheel-rack-two-supports" "jules-spare-arrow-pointer") (ItemView "jules-arrow" (Entity "item" "Jules's spare arrow pointer" #("spare pointer" "arrow pointer") "A separately owned pointer given by Jules, with a flat base and a movable arrow; test it at this hatch."))}
  beats (+ story-type.beats #((Beat "place-pointer" "place-pointer" ada.id
   "Ada places the visitor's pointer on the flat hatch pad. Jules sets the local sign on the table. The arrow points left; Nora remains at the reader place. Both directions need a real check here."
   "Ada placed the pointer for a left check." :pattern "place jules pointer on the pad with ?thing" :after #("discuss") :carry #("jules-arrow") :reveal #(#("jules-arrow" pad) #(local-sign table) #(dir-left pad) #(dir-right pad) #(head dir-left)))
   (Beat "test-pointer-left" "test-pointer-left" nora.id
   "From the reader place Nora sees the pointer stand on the pad and its arrow point left. They still need to check the right direction from the same place."
   "Nora checked the standing pointer and left direction." :pattern "check the pointer left from the reader place with ?thing" :after #("place-pointer"))
   (Beat "turn-pointer-right" "turn-pointer-right" ada.id
   "Ada turns the same standing arrow on the pointer toward the right. Its base stays on the pad, and Nora stays at the reader place. She has not yet checked this direction."
   "Ada turned the arrow right." :pattern "turn the pointer right with ?thing" :after #("test-pointer-left") :reveal #(#(head dir-right)))
   (Beat "test-pointer-right" "test-pointer-right" nora.id
   "Nora sees the arrow point right from the reader place; the base remains standing on the pad. Both directions have now been checked here. The arrow shows a place, not what Ada heard."
   "Nora checked the right direction and base." :pattern "check the pointer right from the reader place with ?thing" :after #("turn-pointer-right"))
   (Beat "point-left" "point-left" ada.id
   "Ada turns the tested arrow left. Nora sees it from the reader place, and Jules can leave that place while the pointer stands. The message is still on the table."
   "Ada pointed the arrow left." :pattern "point jules arrow left with ?thing" :after #("choose-left" "test-pointer-right") :reveal #(#(head dir-left)))
   (Beat "point-right" "point-right" ada.id
   "Ada checks the tested arrow still points right. Nora sees it from the reader place, and Jules can leave that place while the pointer stands. The message is still on the table."
   "Ada confirmed the arrow points right." :pattern "point jules arrow right with ?thing" :after #("choose-right" "test-pointer-right") :reveal #(#(head dir-right)))
   (Beat "add-left-slip" "add-left-slip" jules.id
   "With the pointer standing left, Jules leaves the reader place and carries the separate blank reply slip to the left beside the message. No reply has been written; the pointer remains on the pad."
   "Jules placed the blank slip at left." :pattern "carry the reply slip left with ?thing" :after #("place-left" "point-left") :reveal #(#(slip left) #(jules.id left)))
   (Beat "add-right-slip" "add-right-slip" jules.id
   "With the pointer standing right, Jules leaves the reader place and carries the separate blank reply slip to the right beside the message. No reply has been written; the pointer remains on the pad."
   "Jules placed the blank slip at right." :pattern "carry the reply slip right with ?thing" :after #("place-right" "point-right") :reveal #(#(slip right) #(jules.id right)))
   (Beat "return-pointer" "return-pointer" ada.id
   "Ada returns the visitor's pointer from the pad to the pack. Jules returns to the reader place and holds the local sign toward the chosen side. The message and blank slip stay together."
   "Ada returned the pointer and restored the sign." :pattern "return jules pointer after the message with ?thing" :after #("test-pointer-right") :reveal #(#("jules-arrow" "pack") #(head "jules-arrow") #(jules.id reader) #(local-sign hand)))))
  answers (| story-type.answers {"how did jules pointer help" (fn [w] (cond (in "return-pointer" w.story) "The pointer let Jules place a blank reply slip beside the message. Ada returned it; Jules holds the sign." (or (in "add-left-slip" w.story) (in "add-right-slip" w.story)) "Jules placed a blank reply slip beside the message; the pointer remains on the pad." (in "test-pointer-right" w.story) "Nora saw both arrow directions from the reader place; the pointer stood on the pad." (in "place-pointer" w.story) "The pointer is on the pad; both directions have not yet been checked." True "Jules's spare pointer has not been used at the hatch."))}))
 (defn before-travel [self room]
  (when (and (= (.get self.positions "jules-arrow") pad) (!= room hatch.id)) (raise (RuleError "First finish the message task and ask Ada to return the pointer.")))
  (when (in room #(house.id hatch.id))
   (when (not (in "invite" self.story)) (raise (RuleError "Ada must invite you for the supervised hatch visit first.")))
   (when (and (= room house.id) (= self.location road.id) (in hatch.id self.visited)) (raise (RuleError "That supervised house visit has ended; the staff building is closed to this visitor.")))
   (when (and (= room hatch.id) (in hatch.id self.visited)) (raise (RuleError "That supervised hatch visit has ended; the staff hatch is closed to this visitor."))))
  (.before-travel (super) room))
 (defn take [self item]
  (when (and (= item "jules-arrow") (= (.get self.positions "jules-arrow") pad)) (raise (RuleError "The pointer is in use; ask Ada to return it afterward.")))
  (.take (super) item))
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "place-left") (not (in "choose-left" self.story))) "First agree to the left waiting side.")
      (when (and (= beat.id "place-right") (not (in "choose-right" self.story))) "First agree to the right waiting side.")
      (when (and (= beat.id "repeat-right") (not (in "hear-right" self.story))) "First hear what Ada can and cannot make out from Mei's first request.")
      (when (and (= beat.id "place-pointer") (or (in "choose-left" self.story) (in "choose-right" self.story))) "Offer the pointer before the waiting side is chosen.")
      (when (and (in beat.id #("choose-left" "choose-right")) (in "place-pointer" self.story) (not (in "test-pointer-right" self.story))) "First check both pointer directions from the reader place.")
      (when (and (= beat.id "place-left") (in "place-pointer" self.story) (not (in "point-left" self.story))) "First point the tested arrow toward the chosen left side.")
      (when (and (= beat.id "place-right") (in "place-pointer" self.story) (not (in "point-right" self.story))) "First point the tested arrow toward the chosen right side.")
      (when (and (= beat.id "return-pointer") (not (or (in "add-left-slip" self.story) (in "add-right-slip" self.story)))) "First carry the blank reply slip to the chosen message side.")
      (when (and (in beat.id #("finish-left" "finish-right")) (in "place-pointer" self.story) (not (in "return-pointer" self.story))) "Ask Ada to return the pointer after the message and reply slip are placed.")
      (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-first") (in "repeat-right" self.story)) (.play-beat (super) (beat._replace :reply "Nora says Ada missed the side in Mei's first quiet request, then heard right when Mei repeated it clearly."))
        (and (= beat.id "place-left") (in "place-pointer" self.story)) (.play-beat (super) (beat._replace :reply "Ada places the message left. Nora sees the tested arrow, and Jules can leave the reader place to carry the reply slip."))
        (and (= beat.id "place-right") (in "place-pointer" self.story)) (.play-beat (super) (beat._replace :reply "Ada places the message right. Nora sees the tested arrow, and Jules can leave the reader place to carry the reply slip."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item note) (message-answer self)
        (= item slip) (slip-answer self)
        (= item left) (+ (if (= (.get self.positions note) left) "The left side holds the actual practice message. " "The left side does not hold the message. ") (if (= (.get self.positions slip) left) "The separate blank reply slip is beside it." "The reply slip is not here."))
        (= item right) (+ (if (= (.get self.positions note) right) "The right side holds the actual practice message. " "The right side does not hold the message. ") (if (= (.get self.positions slip) right) "The separate blank reply slip is beside it." "The reply slip is not here."))
        (= item local-sign) (cond (and (= (.get self.positions local-sign) table) (in "place-pointer" self.story)) "Jules set the local sign on the table while the visitor's pointer is used." (= (.get self.positions local-sign) table) "The local sign waits on the table." (= (.get self.positions note) left) "Jules holds the local sign toward the left waiting side." (= (.get self.positions note) right) "Jules holds the local sign toward the right waiting side." True "Jules holds the local sign; no waiting side has yet been chosen.")
        (= item pad) (if (= (.get self.positions "jules-arrow") pad) "The flat hatch pad holds the visitor's standing pointer." "The pad does not hold the pointer.")
        (= item "jules-arrow") (if (= (.get self.positions "jules-arrow") pad) (if (= (.get self.positions head) dir-left) "The visitor's pointer stands on the flat pad with its arrow aimed left." "The visitor's pointer stands on the flat pad with its arrow aimed right.") (.description (super) item))
        (= item head) (if (= (.get self.positions head) dir-left) "The spare pointer arrow is aimed at the left waiting side." "The spare pointer arrow is aimed at the right waiting side.")
        (= item reader) "Nora stands at the reader place for the actual direction checks."
        True (.description (super) item))))
(setv story-type HatchVoices entry-room road.id anchor-facts #("wren-weigh-house-grain-hatch" "wren-weigh-house-grain-hatch-location-marker" "wren-weigh-house" "alder-close" "ada-firth" "jules-penn" "mei-vale" "nora-vale")
 walkthroughs {"finish-left" #("ask ada about the hatch" "ask jules about the left side" "ask mei about the right side" "ask nora about reading the sign" "ask ada to invite us to the hatch" "go to wren weigh house" "go to grain hatch" "prepare the two speaking sides with ada" "hear the left request with jules" "hear the right request with mei" "ask for the right request again with mei" "compare the two heard requests with ada" "ask jules about jules waiting plans" "ask mei about meis waiting plans" "discuss the waiting side with ada" "choose the left waiting side with mei" "place the message on the left with ada" "finish the left waiting place with nora")
 "finish-right" #("ask ada about the hatch" "ask jules about the left side" "ask mei about the right side" "ask nora about reading the sign" "ask ada to invite us to the hatch" "go to wren weigh house" "go to grain hatch" "prepare the two speaking sides with ada" "hear the left request with jules" "hear the right request with mei" "ask for the right request again with mei" "compare the two heard requests with ada" "ask jules about jules waiting plans" "ask mei about meis waiting plans" "discuss the waiting side with ada" "choose the right waiting side with jules" "place the message on the right with ada" "finish the right waiting place with nora")})
(setv optional-walkthroughs {"finish-left" #("ask ada about the hatch" "ask jules about the left side" "ask mei about the right side" "ask nora about reading the sign" "ask ada to invite us to the hatch" "go to wren weigh house" "go to grain hatch" "prepare the two speaking sides with ada" "hear the left request with jules" "hear the right request with mei" "ask nora about meis first words" "ask for the right request again with mei" "compare the two heard requests with ada" "ask jules about jules waiting plans" "ask mei about meis waiting plans" "discuss the waiting side with ada" "choose the left waiting side with mei" "place the message on the left with ada" "finish the left waiting place with nora")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
