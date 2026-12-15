"Two Towels Waiting"
(import sys)
(import storylisps.adventures.network [ItemView])
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(import storylisps.village.worlds.maplefold-towel-marker-guide [checked-guide-text])
(setv v (Village) peg (v.fact "maple-first-aid-room-towel-peg") room (v.one peg.id "building") road (v.one room.id "street") sami (v.one room.id "stewards") erin (v.fact "erin-muir") ron (v.fact "ron-ford") marker (v.fact "maple-first-aid-room-towel-peg-location-marker") e-towel "towel-wait-erin" r-towel "towel-wait-ron" e-place "towel-wait-erin-place" r-place "towel-wait-ron-place" hook "towel-wait-peg" tray "towel-wait-tray" bag "towel-wait-ron-bag" card "towel-wait-card")
(assert (= "public" (get room.fields "access"))) (assert (= "public" (get peg.fields "access"))) (assert (room.allowed? "manage" sami.id)) (assert (= room.id (marker.one "owner"))) (assert (= peg.id (get (v.initial-placement marker.id) 0)))
(defn places-answer [w] (cond (in "hold-towels" w.story) "Erin holds her own folded towel and Ron holds his. The peg and tray are free." (in "hang-ron" w.story) "Ron’s towel is on the peg and Erin’s folded towel is on the tray." (in "choose-ron" w.story) "Erin’s folded towel is on the tray; Ron’s towel is still at its waiting place." (in "bag-ron" w.story) "Erin’s folded towel is on the peg and Ron’s towel is in his own bag." (in "choose-erin" w.story) "Erin’s folded towel is on the peg; Ron’s towel is still at its waiting place." (in "prepare" w.story) "Each towel is at its own waiting place; the peg and tray are free." True "The two towel places have not yet been set out."))
(defn private-answer [w] "Erin keeps the named side of her own towel folded inside; nobody needs to read it for this plan.")
(defn plan-answer [w] (cond (in "hang-ron" w.story) "The plan card says Ron's towel at the peg and Erin's towel at the tray." (in "bag-ron" w.story) "The plan card says Erin's towel at the peg and Ron's towel in his bag." True "No final towel plan card has been written."))
(setv base (connected-story "Two Towels Waiting" road.id
 "Erin and Ron each brought a personal towel while they wait at the public room. Sami offers one peg and a separate tray. Erin wants the name on her own towel kept folded inside, and Ron can use the peg or his own bag."
 "Let Erin and Ron agree where their actual towels wait, and record the places without revealing Erin's name."
 {"finish-ron" #("finish-ron" "Ron’s towel is on the peg and Erin’s is folded on the tray.") "finish-erin" #("finish-erin" "Erin’s towel is folded on the peg and Ron’s is in his bag.")}
 #(
 (Beat "ask-sami" "ask-sami" sami.id
  "Sami manages the public Maple First Aid Room. Erin and Ron each brought a clean personal towel while they wait for separate visits. There is one towel peg and a separate clean tray. Sami asks them to decide where each towel will wait rather than assuming either towel belongs to the room."
  "Sami manages the public Maple First Aid Room." :pattern "ask ?thing about the towel peg")
 (Beat "ask-erin" "ask-erin" erin.id
  "Erin says her towel has her name on one side. She wants to keep that side folded inside while she waits, whether her towel hangs at the peg or rests on the tray. She can choose where it goes. She has not given Sami or Ron permission to unfold it or read the name."
  "Erin says her towel has her name on one side." :pattern "ask ?thing about her towel" :after #("ask-sami"))
 (Beat "ask-ron" "ask-ron" ron.id
  "Ron says he wants to be able to pick up his own towel when his visit begins. He can hang it on the peg, or keep it in his own bag while Erin uses the peg. He asks Sami to keep the two personal towels apart. Erin agrees that both plans can leave her name folded inside."
  "Ron says he wants to be able to pick up his own towel when his visit begins." :pattern "ask ?thing about his towel" :after #("ask-erin"))
 (Beat "visit" "visit" sami.id
  "Sami invites the group to the public Towel Peg inside the room. The room location marker stays in its usual place. Erin and Ron keep their own towels; this is a plan for their things while they wait, not a care work. The group will leave the way to the room clear."
  "Sami invites the group to the public Towel Peg inside the room." :pattern "visit the towel peg with ?thing" :after #("ask-ron") :reveal #(#(sami.id peg.id) #(erin.id peg.id) #(ron.id peg.id)))
 (Beat "prepare" "prepare" sami.id
  "Sami points to one peg and puts a separate clean tray on a low table. Erin sets her own towel on a marked waiting place with the named side folded inside. Ron puts his own towel at a second waiting place beside his bag. Neither towel is on the peg or tray yet; the room marker remains in place."
  "Sami points to one peg and puts a separate clean tray on a low table." :pattern "set out the towel places with ?thing" :after #("visit") :reveal #(#(e-place peg.id) #(r-place peg.id) #(hook peg.id) #(tray peg.id) #(bag r-place) #(e-towel e-place) #(r-towel r-place)))
 (Beat "check-peg" "check-peg" sami.id
  "Sami points to the actual peg, which is free for one personal towel in this plan. Ron says he can reach his towel there. Erin says she can place hers there without opening the side with her name. They are discussing these actual towels and this wait, not promising that a peg is right for everyone."
  "Sami points to the actual peg, which is free for one personal towel in this plan." :pattern "check the towel peg with ?thing" :after #("prepare"))
 (Beat "check-tray" "check-tray" erin.id
  "Erin sets her folded towel briefly on the separate clean tray, keeping the named side inside. She can see which towel is hers without showing the name. She returns it to her waiting place before deciding. Ron's towel stays at its own place and the peg is still free."
  "Erin sets her folded towel briefly on the separate clean tray, keeping the named side inside." :pattern "check the clean tray with ?thing" :after #("check-peg"))
 (Beat "check-bag" "check-bag" ron.id
  "Ron opens his own bag and sets his own towel inside, then takes it back out. He says he can get it himself from the bag while waiting. The towel is now back at its waiting place; the bag is his, not owned by the room. Erin's folded towel remains separate."
  "Ron opens his own bag and sets his own towel inside, then takes it back out." :pattern "check the towel bag with ?thing" :after #("check-tray"))
 (Beat "discuss" "discuss" sami.id
  "Sami repeats the two agreed plans. Ron can hang his towel on the peg while Erin keeps hers folded on the tray. Or Ron can put his towel in his bag while Erin hangs hers folded at the peg. Both can reach their own things, and neither plan requires the named side of Erin's towel to be shown."
  "Sami repeats the two agreed plans." :pattern "discuss the two towel plans with ?thing" :after #("check-bag"))
 (Beat "hear-erin" "hear-erin" erin.id
  "Erin says the name is still folded inside her towel after the tray check. She is happy with the tray or the peg as long as the fold stays closed. She wants to place her towel herself. Ron agrees not to open it, and Sami says the plan card can name places without recording the private name."
  "Erin says the name is still folded inside her towel after the tray check." :pattern "ask ?thing about her folded name" :after #("discuss"))
 (Beat "hear-ron" "hear-ron" ron.id
  "Ron says he can use either the peg or his own bag. He prefers the peg because he can see the towel there, but accepts the bag if Erin chooses the peg. Sami says both people can change the arrangement later by asking; the group needs one clear plan for the present wait."
  "Ron says he can use either the peg or his own bag." :pattern "ask ?thing about choosing a place" :after #("hear-erin"))
 (Beat "choose-ron" "choose-ron" erin.id
  "Erin chooses the tray for her folded towel and agrees that Ron can use the peg. Ron agrees. She moves her actual towel from its waiting place to the tray without opening the named side. Ron still has to hang his towel; choosing the plan has not moved his towel yet."
  "Erin chooses the tray for her folded towel and agrees that Ron can use the peg." :pattern "choose rons peg and erins tray with ?thing" :after #("hear-ron") :group "choice" :reveal #(#(e-towel tray)))
 (Beat "hang-ron" "hang-ron" ron.id
  "Ron hangs his actual towel on the peg. Erin's folded towel remains on the separate tray with the named side inside. Sami writes a small plan card: Ron's towel at peg; Erin's towel at tray. Ron's bag remains beside the second waiting place, and neither person has taken the other's towel."
  "Ron hangs his actual towel on the peg." :pattern "hang rons towel with ?thing" :after #("choose-ron") :reveal #(#(r-towel hook) #(card peg.id)))
 (Beat "check-ron" "check-ron" sami.id
  "Sami points to Ron's towel on the peg and Erin's folded towel on the tray. Each person confirms their own item without opening Erin's private side. The plan card names the places, not the hidden name. The room location marker remains in its usual place."
  "Sami points to Ron's towel on the peg and Erin's folded towel on the tray." :pattern "check rons peg plan with ?thing" :after #("hang-ron"))
 (Beat "finish-ron" "finish-ron" ron.id
  "Ron can see his own towel on the peg, while Erin's towel stays folded on the tray. The plan card records those actual places. Erin keeps the named side private. Sami has not taken either towel, and the room marker stays where it belongs."
  "Ron can see his own towel on the peg, while Erin's towel stays folded on the tray." :pattern "finish the peg and tray plan with ?thing" :after #("check-ron") :group "ending")
 (Beat "choose-erin" "choose-erin" erin.id
  "Erin chooses the peg for her own folded towel. Ron agrees to keep his towel in his bag. Erin hangs her actual towel on the peg with the named side still inside. Ron has not yet put his towel into his bag; the second waiting place still holds it."
  "Erin chooses the peg for her own folded towel." :pattern "choose erins peg and rons bag with ?thing" :after #("hear-ron") :group "choice" :reveal #(#(e-towel hook)))
 (Beat "bag-ron" "bag-ron" ron.id
  "Ron puts his actual towel into his own bag and keeps the bag at his waiting place. Erin's folded towel remains on the peg with its named side inside. Sami writes a small plan card: Erin's towel at peg; Ron's towel in his bag. Neither person has taken the other's towel."
  "Ron puts his actual towel into his own bag and keeps the bag at his waiting place." :pattern "put rons towel in his bag with ?thing" :after #("choose-erin") :reveal #(#(r-towel bag) #(card peg.id)))
 (Beat "check-erin" "check-erin" sami.id
  "Sami points to Erin's folded towel on the peg and asks Ron to confirm his towel is in his own bag. Ron checks it without handing the bag over. Erin keeps the named side inside. The plan card names the places, not her private name, and the room marker remains in place."
  "Sami points to Erin's folded towel on the peg and asks Ron to confirm his towel is in his own bag." :pattern "check erins peg plan with ?thing" :after #("bag-ron"))
 (Beat "finish-erin" "finish-erin" erin.id
  "Erin's towel hangs folded on the peg and Ron's towel remains in his own bag. The plan card records those actual places. Erin keeps the named side private. Sami has not taken either towel, and the room marker stays where it belongs."
  "Erin's towel hangs folded on the peg and Ron's towel remains in his own bag." :pattern "finish the peg and bag plan with ?thing" :after #("check-erin") :group "ending")
 (Beat "ask-marker" "ask-marker" sami.id
  "Sami says the Towel Peg location marker belongs to the room and stays in its usual place. Sami can move or lend it, but has not offered it to a visitor. The marker is separate from both personal towels and the temporary plan card. The group does not need to shift it for either plan."
  "Sami says the Towel Peg location marker belongs to the room and stays in its usual place." :pattern "ask ?thing about the room marker" :after #("visit"))
 (Beat "ask-name" "ask-name" erin.id
  "Erin says her name is on the inside of her folded towel and she does not want it read aloud. She can tell which towel is hers without opening the fold. Ron and Sami agree to name the towel by its owner and place rather than unfold it. The final place has not yet been chosen."
  "Erin says her name is on the inside of her folded towel and she does not want it read aloud." :pattern "ask ?thing about the name" :after #("hear-erin"))
 ) :rooms [road.id room.id peg.id] :cast {sami.id road.id erin.id road.id ron.id road.id} :props {marker.id peg.id e-towel None r-towel None e-place None r-place None hook None tray None bag None card None}
 :local {e-towel (Entity "feature" "Erin's folded towel" #("erin towel") "Erin's own towel, with its named side folded inside.") r-towel (Entity "feature" "Ron's towel" #("ron towel") "Ron's own clean towel.") e-place (Entity "feature" "Erin's waiting place" #("erin waiting place") "The starting place for Erin's towel.") r-place (Entity "feature" "Ron's waiting place" #("ron waiting place") "The starting place for Ron's towel and bag.") hook (Entity "feature" "the personal towel peg" #("personal peg") "The single peg available for one personal towel.") tray (Entity "feature" "the clean towel tray" #("towel tray" "tray") "A separate clean tray for Erin's towel.") bag (Entity "feature" "Ron's towel bag" #("ron bag") "Ron's own bag for his towel.") card (Entity "feature" "the towel plan card" #("plan card") "A separate card for the agreed towel places.")}
 :fixtures [marker.id e-towel r-towel e-place r-place hook tray bag card] :open-holders {e-place "on" r-place "on" hook "on" tray "on" bag "in"} :aliases {sami.id #("sami") erin.id #("erin") ron.id #("ron") marker.id #("room marker")} :answers {"where are the two towels" places-answer "what is visible on erins towel" private-answer "what does the towel plan say" plan-answer "where is rons towel" (fn [w] (at-item w r-towel))} :village v))
(defclass TowelWait [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "hang-ron") (not (in "choose-ron" self.story))) "Erin and Ron have not chosen that plan yet.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond
  (and (= beat.id "ask-name") (or (in "choose-ron" self.story) (in "choose-erin" self.story) (in "hold-towels" self.story))) (.play-beat (super) (beat._replace :reply (+ (private-answer self) " " (places-answer self))))
  True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item card) (plan-answer self) (= item e-towel) (private-answer self) True (.description (super) item))))
(setv checked-here "towel-wait-borrowed-guide" check-rest "towel-wait-guide-rest"
      door-rest "towel-wait-door-rest" way-card "towel-wait-way-card")
(defn guide-answer [w]
 (cond (in "finish-way-card" w.story) "Ron found the peg using the short card. Sami left it at the room door and gave back Lise's guide."
       (in "finish-walk-way" w.story) "Ron found the peg with Sami beside him. Sami gave back Lise's guide at the peg."
       (in "follow-way-card" w.story) "Ron reached the peg after reading the card. He has yet to check the marker there."
       (in "walk-way" w.story) "Sami and Ron reached the peg together. Ron has yet to check the marker there."
       (in "leave-way-card" w.story) "Sami put the short card by the room door. Ron has yet to follow it."
       (in "try-guide" w.story) "Sami and Ron compared the guide with the marker at the peg."
       True "Sami has yet to use the checked guide."))
(defclass TowelWaitWithGuide [TowelWait]
 (setv import-views {#("maplefold-towel-marker-guide" "towel-guide-sheet")
                     (ItemView checked-here (Entity "item" "Tao's towel peg guide" #("towel guide" "guide") checked-guide-text))}
       answers (| TowelWait.answers {"how did ron find the peg" guide-answer})
       entities (| TowelWait.entities
                   {check-rest (Entity "feature" "the guide rest by the peg" #("guide rest") "A dry place for the guide next to the marker.")
                    door-rest (Entity "feature" "the room door table" #("door table") "A table just inside the public room.")
                    way-card (Entity "feature" "the card for the way to the peg" #("way card") "TOWEL PEG THIS WAY. The arrow points from this door into the peg space.")})
       starting-positions (| TowelWait.starting-positions {check-rest None door-rest None way-card None})
       open-holders (| TowelWait.open-holders {check-rest "on" door-rest "on"})
       linked-outcomes {"story" {"finish-way-card" #("back-to-the-peg-by-card" "Ron found the Towel Peg from Sami's short card.")
                                 "finish-walk-way" #("back-to-the-peg-with-sami" "Sami walked back to the Towel Peg with Ron.")}}
       beats (+ TowelWait.beats #(
        (Beat "try-guide" "try-guide" sami.id
         "Sami borrows Lise's checked guide and lays it beside the marker. Ron compares its outline and reads TOWEL PEG. ‘I'll hold my towel for now. Can you show me how to find this spot from the room?’ Erin says she would like to keep her towel with her too."
         "Ron checked the name and outline at the peg." :after #("hear-ron") :carry #(checked-here) :group "choice"
         :pattern "check the borrowed guide with ?thing" :reveal #(#(check-rest peg.id) #(checked-here check-rest)))
        (Beat "hold-towels" "hold-towels" erin.id
         "Erin picks up her own folded towel and Ron picks up his. Both waiting places are clear, and the peg and tray stay free. Erin waits by the peg while Ron goes to the room to try the way back."
         "Both people picked up their own towels." :after #("try-guide") :pattern "each keep a towel with ?thing"
         :reveal #(#(e-towel erin.id) #(r-towel ron.id)))
        (Beat "walk-to-door" "walk-to-door" sami.id
         "Sami walks to the room door with Ron and puts Lise's guide on the door table. From here Ron can try a short sign or walk back with Sami. Erin and the room marker are at the peg."
         "Sami and Ron went to the room door with the guide." :after #("hold-towels") :pattern "walk to the room door with ?thing"
         :reveal #(#(sami.id room.id) #(ron.id room.id) #(door-rest room.id) #(checked-here door-rest)))
        (Beat "leave-way-card" "leave-way-card" sami.id
         "Ron asks to try the way by himself. Sami makes a separate card with the words TOWEL PEG and an arrow toward the peg space. He sets it on the door table beside Lise's guide. Ron reads the short card before he sets off."
         "Sami put a separate way card at the door." :after #("walk-to-door") :group "show-way"
         :pattern "set a card for the way with ?thing" :reveal #(#(way-card door-rest)))
        (Beat "follow-way-card" "follow-way-card" ron.id
         "Ron follows the card's arrow from the room to the peg with his towel in his hands. Sami stays at the door and gives Lise's guide back to you to return. The separate card stays by the door for someone else to read."
         "Ron followed the card while Sami stayed at the door." :after #("leave-way-card") :pattern "follow the way card with ?thing"
         :reveal #(#(ron.id peg.id) #(checked-here "pack")))
        (Beat "finish-way-card" "finish-way-card" ron.id
         "Ron reads the marker beside Erin. ‘This is where the arrow brought me,’ he says. Erin keeps her towel folded and Ron holds his own. The card at the room door names the place."
         "Ron checked the marker after following the separate card." :after #("follow-way-card") :pattern "finish the card check with ?thing")
        (Beat "walk-way" "walk-way" sami.id
         "‘Can you come with me this time?’ Ron asks. Sami picks up the borrowed guide and walks with him into the peg space. Ron keeps his towel with him. At the peg Sami sets the guide beside the marker for the last check."
         "Sami walked back with Ron and set the guide beside the marker." :after #("walk-to-door") :group "show-way"
         :pattern "show the way back with ?thing"
         :reveal #(#(sami.id peg.id) #(ron.id peg.id) #(checked-here check-rest)))
        (Beat "finish-walk-way" "finish-walk-way" ron.id
         "Ron points from the drawn outline to the marker at the peg. ‘That's the one,’ he says. Erin is beside him holding her folded towel. Sami gives you the guide for Lise. The door table is clear."
         "Ron checked the marker with Sami and Sami returned the guide." :after #("walk-way")
         :pattern "finish the walk back with ?thing" :reveal #(#(checked-here "pack"))))))
 (defn take [self item]
  (when (and (= item checked-here) (in (.get self.positions item) #(check-rest door-rest)))
   (raise (RuleError "Sami will give back Lise's guide after the check.")))
  (.take (super) item)))
(setv story-type TowelWaitWithGuide entry-room road.id anchor-facts #("maple-first-aid-room-towel-peg" "maple-first-aid-room-towel-peg-location-marker" "maple-first-aid-room" "maple-drive" "sami-park" "erin-muir" "ron-ford")
 walkthroughs {"finish-ron" #("ask sami about the towel peg" "ask erin about her towel" "ask ron about his towel" "visit the towel peg with sami" "go to maple first aid room" "go to towel peg" "set out the towel places with sami" "check the towel peg with sami" "check the clean tray with erin" "check the towel bag with ron" "discuss the two towel plans with sami" "ask erin about her folded name" "ask ron about choosing a place" "choose rons peg and erins tray with erin" "hang rons towel with ron" "check rons peg plan with sami" "finish the peg and tray plan with ron") "finish-erin" #("ask sami about the towel peg" "ask erin about her towel" "ask ron about his towel" "visit the towel peg with sami" "go to maple first aid room" "go to towel peg" "set out the towel places with sami" "check the towel peg with sami" "check the clean tray with erin" "check the towel bag with ron" "discuss the two towel plans with sami" "ask erin about her folded name" "ask ron about choosing a place" "choose erins peg and rons bag with erin" "put rons towel in his bag with ron" "check erins peg plan with sami" "finish the peg and bag plan with erin")})
(setv optional-walkthroughs {"finish-ron" #("ask sami about the towel peg" "ask erin about her towel" "ask ron about his towel" "visit the towel peg with sami" "go to maple first aid room" "go to towel peg" "ask sami about the room marker" "set out the towel places with sami" "check the towel peg with sami" "check the clean tray with erin" "check the towel bag with ron" "discuss the two towel plans with sami" "ask erin about her folded name" "ask erin about the name" "ask ron about choosing a place" "choose rons peg and erins tray with erin" "hang rons towel with ron" "check rons peg plan with sami" "finish the peg and tray plan with ron")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
