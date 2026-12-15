"Elin changes the shape of her rope for a shared game."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) elin (village.fact "elin-venn") rope (village.fact "elin-venn-jump-rope") rafi (village.fact "rafi-penn") jules (village.fact "jules-penn") home (village.one elin.id "home") street (village.one home.id "street") card "elin-rope-game-card" stone "elin-game-stone")
(assert (= (rope.one "owner") elin.id))
(assert (rope.allowed? "lend" elin.id))
(assert (not (rope.allowed? "take" rafi.id)))
(assert (in rafi.id (jules.targets "child")))
(assert (= (get rope.fields "use") "skip"))
(setv entry-room street.id anchor-facts #("elin-venn-jump-rope" "elin-venn" "rafi-penn" "jules-penn" "alderbank-21-miller-row" "miller-row"))
(defn result [w] (cond (in "trail-end" w.story) "Elin made a rope trail and Rafi followed its bends. The space stayed open and nobody kept score." (in "shape-end" w.story) "Elin made a closed rope shape and Rafi chose a place inside it. The shape game used a smaller space." True "Elin and Rafi have not finished a rope game."))
(defn shape [w] (cond (in "shape-choice" w.story) "Elin's rope makes one closed shape on the ground." (in "trail-choice" w.story) "Elin's rope lies in an open trail with two bends." True "Elin's rope has not yet been arranged for the game."))
(setv story-type
 (connected-story "A Line That Can Change" street.id
  "Elin has brought her jump rope outside on Miller Row. Rafi wants to play, but does not want to jump it today. Jules suggests making a game on the ground. Elin owns the rope and is willing to arrange it for either an open trail or a closed shape, as long as they leave room for people to pass. Rafi gets to choose what kind of game they try."
  "Test the space, choose a rope shape, and try a game together."
  {"trail-end" #("rope-trail" "The rope became an open trail.") "shape-end" #("rope-shape" "The rope became a closed shape.")}
  #((Beat "heard" "ask-rope" elin.id
      "Elin shows the jump rope she brought from home. ‘It is mine, but I can put it on the ground for a game,’ she says. ‘Please ask before moving it.’ Rafi says he would rather follow a line or choose a space inside a shape than jump today. Jules offers to look after the clear path while they play."
      "Elin offered to arrange her rope for a ground game." :pattern "ask ?thing about the rope")
    (Beat "space" "check-space" jules.id
      "Jules checks a small clear space beside the path on Miller Row. Elin lays the rope beside it without blocking the way. Rafi walks around the edge to see where a person can pass. There is room for a short open trail with two bends, or a smaller closed shape, but not a long rope across the path."
      "The group found space without blocking the path." :after #("heard") :reveal #(#(rope.id street.id)) :pattern "check the space with ?thing")
    (Beat "rules" "ask-game" rafi.id
      "Rafi points to the clear space. ‘Can I follow the line without stepping over it? Or can we make a place for the little stone?’ Elin says she can move her own rope into either shape. An open trail gives Rafi a route to follow; a closed shape makes a place to choose inside. Jules says either can stop quickly if someone needs the path."
      "Rafi may choose an open trail or a closed shape." :after #("space") :pattern "ask ?thing about the game")
    (Beat "detail-owner" "detail-owner" elin.id
      "Elin says the rope is hers and she brought it out for this game. Rafi may suggest a shape, but she will move the rope unless she offers to lend it. Rafi asks before touching an end. Elin thanks him for asking and says she is happy to make either of the two shapes."
      "The group discussed owner." :after #("rules") :pattern "ask ?thing who owns the rope")
    (Beat "detail-jump" "detail-jump" rafi.id
      "Rafi says he does not want to jump the rope today. Elin asks whether he would rather watch or choose a game on the ground. He wants to play without jumping. Jules says there is no need to explain more; they can agree on a game that fits what Rafi wants today."
      "The group discussed jump." :after #("rules") :pattern "ask ?thing about jumping")
    (Beat "detail-trail" "detail-trail" elin.id
      "Elin shows how an open line could have two bends and two ends. Rafi could follow one side from end to end. Jules asks whether the rope would have to cross the path. Elin says no; she can make shorter bends in the clear space and stop if someone needs to pass."
      "The group discussed trail." :after #("rules") :pattern "ask ?thing about the trail")
    (Beat "detail-shape" "detail-shape" elin.id
      "Elin brings her hands together to show how the rope ends could meet. A closed line can make an inside for the stone, as long as the ends actually touch. Rafi asks whether he can choose more than one place inside. Elin says yes, after he shows where the inside is."
      "The group discussed shape." :after #("rules") :pattern "ask ?thing about a closed shape")
    (Beat "detail-stone" "detail-stone" rafi.id
      "Rafi found a small stone at the edge of the clear space. He wants to use it as a piece in the shape game, then put it back. Elin asks him to move the stone over the line rather than drag her rope out of place. Rafi agrees and shows how he can lift it."
      "The group discussed stone." :after #("rules") :pattern "ask ?thing about the stone")
    (Beat "detail-path" "detail-path" jules.id
      "Jules walks beside the clear space to check that someone can still pass. He asks Elin to keep both the rope and their feet out of the path. If someone needs more room, the players will stop and Elin can lift her rope. Rafi practices stepping back toward the wall rather than into the way."
      "The group discussed path." :after #("rules") :pattern "ask ?thing about the path")
    (Beat "detail-ends" "detail-ends" elin.id
      "Elin holds up both ends of her rope. For the trail she will leave them apart; for the shape she will bring them together. Rafi says the meeting ends matter more than whether the shape looks perfectly round. Elin agrees, and lets him point to the place where he thinks the ends meet."
      "The group discussed ends." :after #("rules") :pattern "ask ?thing about the two ends")
    (Beat "detail-bends" "detail-bends" rafi.id
      "Rafi draws two bends in the air with one finger. Elin asks whether he wants the trail to cross itself. He says no: he wants to follow from one end to the other without wondering which branch to take. She agrees to make a single open line, with room to walk alongside it."
      "The group discussed bends." :after #("rules") :pattern "ask ?thing about the bends")
    (Beat "detail-inside" "detail-inside" jules.id
      "Jules places a finger in the air over the empty space. Rafi says it will be inside only if Elin makes a line all the way around it. If the ends are apart, a gap remains. Elin asks him to check that point after she lays the rope, rather than assuming the ends met."
      "The group discussed inside." :after #("rules") :pattern "ask ?thing about inside")
    (Beat "detail-outside" "detail-outside" rafi.id
      "Rafi points to a spot well beyond the clear space. Jules says the outside includes that spot, but the players must not put the stone in the path. Rafi finds another outside spot beside the rope. They can keep the whole game in the space they have checked."
      "The group discussed outside." :after #("rules") :pattern "ask ?thing about outside")
    (Beat "detail-turns" "detail-turns" elin.id
      "Elin offers to make the shape and let Rafi decide what to do first. After his turn he can ask her to try the same move. Jules says he will watch the path and will not count anyone as a winner. Rafi likes the idea of showing Elin his route or the place he chose."
      "The group discussed turns." :after #("rules") :pattern "ask ?thing about taking turns")
    (Beat "detail-score" "detail-score" rafi.id
      "Rafi does not want to count points. He wants to see whether he can follow a line or choose a place inside it. Elin says that is enough for a game; they can describe what they did at the end. A mistake can be a reason to look again, not a lost point."
      "The group discussed score." :after #("rules") :pattern "ask ?thing about a score")
    (Beat "detail-card" "detail-card" jules.id
      "Jules offers a separate small card for the game. Elin can write down whether they made a trail or a shape, and Rafi can keep it as a reminder. It will not be tied to the rope or change who owns it. The card should describe the game they really play."
      "The group discussed card." :after #("rules") :pattern "ask ?thing about the card")
    (Beat "detail-change" "detail-change" elin.id
      "Elin says one piece of rope can make different lines, but she can only set one game at a time in this small space. If Rafi chooses a trail, they leave the closed shape for another day; if he chooses the shape, they leave the long trail. She waits for his choice before moving it."
      "The group discussed change." :after #("rules") :pattern "ask ?thing about changing the shape")
    (Beat "detail-clear" "detail-clear" jules.id
      "Jules says they will pause and give the person room. Elin can lift the rope if needed and then set the chosen shape again once the path is clear. Rafi asks whether that would end the game. Jules says no; they can resume when there is space, with Elin arranging her own rope."
      "The group discussed clear." :after #("rules") :pattern "ask ?thing what happens when someone comes")
    (Beat "detail-finish" "detail-finish" elin.id
      "Elin plans to coil her rope and take it home after the game. Rafi can keep the separate card, and the small stone will go back where it was found. Jules asks them to check that the path is clear before leaving. Elin says a good game can have a tidy end too."
      "The group discussed finish." :after #("rules") :pattern "ask ?thing about putting the rope away")
    (Beat "trail-choice" "choose-trail" rafi.id
      "Rafi chooses the trail. Elin takes both ends of her rope and lays it in an open line with two bends, both ends visible. Jules checks that the bends stay inside the clear space. Rafi can follow along one side, but there is no closed inside in which to place the stone."
      "Elin arranged an open rope trail with two bends." :after #("rules") :group "shape" :pattern "choose the rope trail with ?thing")
    (Beat "trail-test" "follow-trail" rafi.id
      "Rafi starts at one end, follows the first bend, and stops at the second. ‘I nearly crossed it there,’ he says. Elin asks him to trace the next part with his finger before moving his feet. He follows it to the other end. Jules keeps the path clear while they play; no one moves the rope without asking Elin."
      "Rafi followed both bends of the open trail." :after #("trail-choice") :pattern "follow the trail with ?thing")
    (Beat "trail-check" "check-trail" elin.id
      "Elin asks Rafi to find the two ends. He points to each and says there is a way out at both. Jules asks where the inside is. Rafi says the trail does not close, so they cannot use the same inside rule as the other game. Elin writes ‘open trail, two bends’ on the separate game card."
      "The trail is open at both ends." :after #("trail-test") :reveal #(#(card street.id)) :pattern "check the trail with ?thing")
    (Beat "trail-end" "finish-trail" elin.id
      "Elin coils her rope and takes it back. Rafi keeps the card so he can suggest the trail again. He liked choosing a route rather than jumping, and Elin liked seeing him find each bend. The stone game remains for another day. The path is clear."
      "Elin took back her rope after the trail game." :after #("trail-check") :reveal #(#(rope.id elin.id) #(card rafi.id)) :pattern "finish the trail game with ?thing")
    (Beat "shape-choice" "choose-shape" rafi.id
      "Rafi chooses a closed shape. Elin brings the rope ends together on the ground and makes one wide loop inside the clear space. Rafi points to where the ends meet. The loop gives them an inside and an outside, but there is no long trail to follow. Jules keeps the path open."
      "Elin arranged her rope in a closed shape." :after #("rules") :group "shape" :reveal #(#(stone street.id)) :pattern "choose the rope shape with ?thing")
    (Beat "shape-test" "place-stone" rafi.id
      "Rafi puts a small stone beside the loop. ‘Outside,’ Elin says. He moves it over the rope into the open middle. ‘Inside,’ he says, then asks if he can choose another place inside. Elin agrees. He slides the stone without moving her rope, and Jules checks that the ends still meet."
      "Rafi placed the stone inside the closed rope shape." :after #("shape-choice") :pattern "place the stone with ?thing")
    (Beat "shape-check" "check-shape" elin.id
      "Elin points to the meeting ends and asks Rafi whether the stone could leave without crossing the rope. He traces around the closed line and says no. Jules lifts the stone out only after Rafi agrees the round is finished. Elin writes ‘closed shape, stone inside’ on the separate game card."
      "The rope ends met and the stone was inside." :after #("shape-test") :reveal #(#(card street.id)) :pattern "check the shape with ?thing")
    (Beat "shape-end" "finish-shape" elin.id
      "Elin coils her rope and takes it back. Rafi keeps the game card and puts the stone back where he found it. He liked choosing a place without having to jump. Elin says they can ask about the open trail another day; today they made one closed shape. The path is clear."
      "Elin took back her rope after the shape game." :after #("shape-check") :reveal #(#(rope.id elin.id) #(card rafi.id)) :pattern "finish the shape game with ?thing"))
  :rooms [street.id] :cast {elin.id street.id rafi.id street.id jules.id street.id}
  :props {rope.id elin.id card None stone None}
  :local {card (Entity "item" "the rope game card" #("game card" "card") "A separate card for the shape and the game they actually tried.") stone (Entity "item" "the small game stone" #("stone") "A small stone for the closed-shape game.")}
  :fixtures [rope.id card stone] :aliases {elin.id #("elin") rafi.id #("rafi") jules.id #("jules")}
  :answers {"which rope game did they play" result "what shape is the rope" shape "where is elin's rope" (fn [w] (at-item w rope.id)) "where is the game card" (fn [w] (at-item w card))} :village village))
(defclass RopeGame [story-type]
 (defn description [self item]
  (if (= item rope.id)
   (cond (in "trail-end" self.story) "Elin's jump rope is coiled after the open trail game."
         (in "shape-end" self.story) "Elin's jump rope is coiled after the closed shape game."
         (in "trail-choice" self.story) "Elin's rope lies in an open trail with two bends and two visible ends."
         (in "shape-choice" self.story) "Elin's rope lies on the ground in a closed shape, with its two ends together."
         True (.description (super) item))
   (.description (super) item))))
(setv story-type RopeGame)
(setv walkthroughs {"trail-end" #("ask elin about the rope" "check the space with jules" "ask rafi about the game" "choose the rope trail with rafi" "follow the trail with rafi" "check the trail with elin" "finish the trail game with elin") "shape-end" #("ask elin about the rope" "check the space with jules" "ask rafi about the game" "choose the rope shape with rafi" "place the stone with rafi" "check the shape with elin" "finish the shape game with elin")})
(setv optional-walkthroughs {"shape-end" #("ask elin about the rope" "check the space with jules" "ask rafi about the game" "ask elin who owns the rope" "ask rafi about jumping" "ask elin about the trail" "ask elin about a closed shape" "ask rafi about the stone" "ask jules about the path" "ask elin about the two ends" "ask rafi about the bends" "ask jules about inside" "ask rafi about outside" "ask elin about taking turns" "ask rafi about a score" "ask jules about the card" "ask elin about changing the shape" "ask jules what happens when someone comes" "ask elin about putting the rope away" "choose the rope shape with rafi" "place the stone with rafi" "check the shape with elin" "finish the shape game with elin")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
