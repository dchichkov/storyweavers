"The Number That Fits the Peg. Aled and Luka find out what a number still means after a coat moves."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      chair-tag (village.fact "northmere-barber-shop-waiting-chair-location-marker")
      peg (village.fact "northmere-barber-shop-coat-peg")
      peg-tag (village.fact "northmere-barber-shop-coat-peg-location-marker")
      shelf (village.fact "northmere-barber-shop-clippers-shelf")
      slip (village.fact "northmere-barber-shop-clippers-shelf-stock-slip")
      holder (village.fact "northmere-barber-shop-kit-price-holder")
      locker (village.fact "basin-edge-locker")
      rail (village.fact "basin-edge-locker-number-rail")
      clip (village.fact "basin-edge-locker-number-rail-spring-clip")
      tray (village.fact "basin-edge-locker-catch-tray")
      chair (village.one chair-tag.id "kept-at")
      barber (village.one peg.id "building")
      aled (village.one barber.id "stewards")
      kim (village.one locker.id "stewards")
      luka (village.fact "luka-pond")
      lane (village.one barber.id "street")
      mirror (village.one locker.id "street")
      count (get slip.fields "count")
      period "autumn-afternoon"
      coat "lukas-rain-coat"
      pocket "lukas-coat-pocket"
      old-number "loose-number-two"
      other-number "tray-example-number-two"
      rail-number "rail-example-number-two"
      pair "shop-peg-match"
      ticket "lukas-peg-ticket"
      collar-tag "lukas-collar-mark"
      leftover "board-for-coat-number")

(assert (= (luka.one "parent") aled.id))
(assert (= (get aled.fields "role") "postman"))
(assert (barber.allowed? "manage" aled.id))
(assert (locker.allowed? "manage" kim.id))
(assert (in mirror.id (lane.targets "joins")))
(for [place [chair peg shelf]]
  (assert (= (place.one "building") barber.id))
  (assert (= (get place.fields "access") "public")))
(for [place [rail tray]]
  (assert (= (place.one "building") locker.id))
  (assert (= (get place.fields "access") "staff")))
(for [[item place keeper slot] [[chair-tag chair aled "shelf"] [peg-tag peg aled "shelf"]
                                 [slip shelf aled "shelf"] [holder barber aled "hook"]
                                 [clip rail kim "shelf"]]]
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (item.allowed? "shift" keeper.id))
  (assert (not (item.allowed? "take" luka.id))))

(defn number-answer [world]
  (cond
    (and (= (.get world.positions pair) peg.id) (= (.get world.positions ticket) pocket)
         (= (.get world.positions coat) luka.id) (in "claim-the-coat-from-the-peg" world.story))
      "The paper says Peg Two. Luka matched his ticket to the copy before putting the coat on."
    (and (= (.get world.positions collar-tag) coat) (= (.get world.positions coat) luka.id)
         (= (.get world.positions leftover) rail.id))
      "Luka's name went on the coat itself. Kim used the rail copy and the collar mark to return it."
    True "The loose number hasn't been tied to one place or one coat yet."))

(setv NumberThatFitsThePeg
  (connected-story
    "The Number That Fits the Peg" barber.id
    "You're Aled Pond. Luka has worked out that a number on the chair can mean your turn, and a number by the peg can mean where your coat goes. He found a loose Two in his pocket and wants to know which of those it meant. You're looking after the shop this afternoon. Before anybody calls for a coat, you want to try both ways of keeping a name with one."
    "Find out why Two alone is ambiguous. Help Luka claim his own coat using a better label."
    {"claim-the-coat-from-the-peg" #("peg-two-and-your-ticket" "Luka says Peg Two once more after the coat is on. He checks the chair before sitting and grins. The coat doesn't need to be in that place anymore.")
     "claim-the-coat-by-its-name" #("the-name-goes-with-the-coat" "Luka puts the coat on and rolls the collar down far enough to see the mark. He doesn't have to look round the door to see which side Kim hung it from.")}
    #((Beat "ask-which-two" "read-the-chair-marker" chair-tag.id
        (+ "Luka sits by the " (chair-tag.attribute "hue" period) " marker and holds his Two up. "
           "Someone waiting would think it meant their place in the queue. You ask what made it a coat number. "
           "“It came out of my coat,” he says, which is the only part the paper doesn't say.")
        "Luka found that a loose Two beside the chair could mean a queue position."
        :pattern "read the loose number beside ?thing")
      (Beat "try-the-label-on-the-peg" "put-the-coat-in-its-place" peg-tag.id
        (+ "You use the " (peg-tag.attribute "hue" period) " marker to show Luka where the shop coats go. "
           "He takes his own coat off and hangs it, then puts the Two beside it. It looks like the right label until he holds it back over the chair. "
           "“Still the same Two,” he says.")
        "Luka moved the coat to the peg and found the number alone didn't name the place."
        :after #("ask-which-two") :reveal #(#(coat peg.id) #(old-number peg.id))
        :pattern "compare the same number beside ?thing")
      (Beat "check-a-stock-number" "separate-a-count-from-a-claim" slip.id
        f"The clippers slip says {count} tools. Luka tries reading it as a place in line and gets as far as Three before he laughs. You keep the slip on the shelf. “We can say which job a number is doing,” you tell him. “All three jobs aren't the same.”"
        "Aled used the real clippers stock count as a third kind of number."
        :after #("try-the-label-on-the-peg") :pattern "read the clippers count on ?thing")
      (Beat "bring-the-question-to-kim" "keep-the-loose-number-flat" holder.id
        (+ "You clip the loose Two in the " (holder.attribute "hue" period) " holder while Luka puts his coat back on. "
           "Kim said they'd show you what happens to numbers at the locker. Leave the ambiguous one here for now, where nobody will pick it up for a claim.")
        "Aled left the loose strip at the shop and Luka put his coat back on before the walk to Mirror Turn."
        :after #("check-a-stock-number")
        :reveal #(#(old-number holder.id) #(coat luka.id) #(luka.id mirror.id))
        :pattern "leave the loose strip in ?thing")
      (Beat "compare-the-rail-and-tray" "ask-where-a-number-belongs" kim.id
        (+ "Kim meets you on Mirror Turn. They show you the number rail from the open doorway. "
           "A strip clipped in their " (clip.attribute "hue" period) " clip belongs with a place on the rail. There's another Two lying in the Catch Tray. "
           "Kim shows both, then sets the loose one back. “That one only tells me what someone dropped.”")
        "Kim tested a clipped number against an unassigned one in the staff catch tray."
        :after #("bring-the-question-to-kim")
        :reveal #(#(rail-number clip.id) #(other-number tray.id))
        :pattern "ask ?thing about a clipped number and a loose one")
      (Beat "choose-the-peg-pair" "make-one-number-match-another" luka.id
        "You ask Luka if he'd rather keep one slip when his coat is off. He says he'll remember it if the word Peg fits on it. Kim makes a pencil line on two pieces to show you how a pair can match. You take both pieces back to the barber shop."
        "Luka chose a matched pair that explicitly names the shop peg."
        :after #("compare-the-rail-and-tray") :group "coat-label"
        :reveal #(#(pair "pack") #(ticket "pack") #(luka.id peg.id))
        :pattern "offer a matching peg ticket to ?thing")
      (Beat "put-the-copy-by-the-coat" "fit-the-two-peg-copies" peg.id
        "You write Peg Two on both slips. One goes on the peg over the coat. Luka holds the other until he can read the same words on both. He tucks the claim in his trouser pocket and steps back to the chair, leaving the coat where you can both see it."
        "Aled and Luka paired one named slip with the peg and one with the wearer."
        :after #("choose-the-peg-pair") :carry #(pair ticket)
        :reveal #(#(pair peg.id) #(coat peg.id) #(ticket luka.id) #(luka.id chair.id))
        :pattern "fit the matching slips at ?thing")
      (Beat "claim-the-coat-from-the-peg" "test-the-matched-claim" luka.id
        "Luka comes back with the claim slip and says both words. You hold up the slip by the coat. He matches them, puts the coat back on, and moves his copy to the coat pocket so he can show you where it goes when he's wearing it."
        "Luka claimed the coat by matching the two explicit peg slips."
        :after #("put-the-copy-by-the-coat")
        :reveal #(#(coat luka.id) #(ticket pocket) #(luka.id peg.id)) :pattern "check both peg slips with ?thing")
      (Beat "choose-a-collar-mark" "keep-the-name-on-the-coat" kim.id
        "Luka tries holding a strip against the inside of his collar. “I could keep my name here when I take it off,” he says. Kim lets him choose the side where it won't curl under. They put a copy with the coat's place on the rail and take the coat inside to try handing it back."
        "Kim fitted a name mark directly to the coat and kept a matching rail entry."
        :after #("compare-the-rail-and-tray") :group "coat-label"
        :reveal #(#(collar-tag coat) #(leftover rail.id) #(coat locker.id))
        :pattern "ask ?thing to try a collar mark")
      (Beat "claim-the-coat-by-its-name" "check-the-name-at-the-door" luka.id
        "Luka asks for his coat without saying a number. Kim looks at the entry by the rail, brings the coat to the doorway and turns the collar so Luka can find his name. He puts it on without taking the mark off."
        "Luka claimed the coat by its attached name while Kim kept the locker copy."
        :after #("choose-a-collar-mark")
        :reveal #(#(coat luka.id)) :pattern "check the coat name with ?thing"))
    :rooms [barber.id chair.id peg.id shelf.id lane.id mirror.id locker.id rail.id tray.id]
    :cast {luka.id chair.id kim.id mirror.id}
    :props {chair-tag.id None peg-tag.id None slip.id None holder.id None clip.id None
            coat luka.id pocket coat old-number pocket other-number None rail-number None
            pair None ticket None collar-tag None leftover None}
    :local {coat (Entity "item" "Luka's coat" #("coat") "The inside of its collar can show a name.")
            pocket (Entity "feature" "Luka's coat pocket" #("pocket") "A slip can travel inside here.")
            old-number (Entity "item" "the loose Two" #("number") "It says Two without a name for the place.")
            other-number (Entity "item" "the loose locker strip" #() "Another Two, unassigned in the Catch Tray.")
            rail-number (Entity "item" "the clipped rail strip" #() "A Two held next to its place on the rail.")
            pair (Entity "item" "the fixed peg slip" #() "Peg Two.")
            ticket (Entity "item" "Luka's claim slip" #() "Peg Two.")
            collar-tag (Entity "item" "Luka's collar mark" #("name mark") "Luka Pond.")
            leftover (Entity "item" "the locker coat entry" #() "Luka Pond. Find the mark inside the collar.")}
    :details {barber.id "Aled is looking after the public shop at 48 Northmere Lane."
              mirror.id "Kim can bring things to the staff locker door at 50 Mirror Turn."}
    :aliases {luka.id #("luka") kim.id #("kim") holder.id #("price holder")}
    :fixtures [chair-tag.id peg-tag.id slip.id holder.id clip.id coat old-number other-number rail-number pair ticket collar-tag leftover]
    :closed [locker.id rail.id tray.id]
    :open-holders {coat "on" pocket "in" holder.id "in" clip.id "in"}
    :answers {"how did luka claim his coat" number-answer
              "where is the loose two" (fn [world] (at-item world old-number))
              "where is luka's coat" (fn [world] (at-item world coat))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check NumberThatFitsThePeg
    {"claim-the-coat-from-the-peg" [["How did Luka claim his coat?" "Luka matched his ticket"]
                                   ["Where is the loose Two?" "in Northmere Barber Shop price holder"]
                                   ["Where is Luka's coat?" "Luka Pond has"]]
     "claim-the-coat-by-its-name" [["How did Luka claim his coat?" "Luka's name went on the coat"]
                                   ["Where is the loose Two?" "in Northmere Barber Shop price holder"]
                                   ["Where is Luka's coat?" "Luka Pond has"]]}))
