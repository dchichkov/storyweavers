"The Clear Part of the Rail"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      laundry (village.fact "gorsewell-laundry") rail (village.fact "gorsewell-laundry-drying-rail")
      clip (village.fact "gorsewell-laundry-drying-rail-spring-clip") eva (village.one laundry.id "stewards")
      ott (village.fact "ott-piper") enid (village.fact "enid-pike") gorse (village.one laundry.id "street")
      steps (village.fact "well-steps"))
(assert (= "public" (get laundry.fields "access") (get rail.fields "access")))
(assert (= laundry.id (rail.one "building") (clip.one "owner")))
(assert (= (get (village.initial-placement clip.id) 0) rail.id))
(assert (laundry.allowed? "manage" eva.id))
(assert (clip.allowed? "shift" eva.id))
(assert (= eva.id (ott.one "parent")))
(assert (in steps.id (gorse.targets "joins")))
(defn rail-answer [w]
  (cond (in "finish-practice" w.story) "Ott practiced first; Eva then hung Enid’s towels after the handoff." (in "finish-towels" w.story) "Enid’s towels went first; Ott then hung three cloths." (in "choose-practice" w.story) "Ott has the first turn and Eva will take over after the third peg." (in "choose-towels" w.story) "Eva has the first turn for Enid’s towels; Ott will wait for a release." True "The group has not chosen a rail order."))
(defn clip-answer [w]
  (cond (in "ask-clip" w.story) "Eva kept the laundry clip in its usual place, separate from the turn agreement." True "The laundry clip remains at the Drying Rail."))
(defn seat-answer [w]
  (cond (in "ask-seat" w.story) "Enid chose a seat with a view and wants to hear the last-peg signal." True "Enid has not checked the seat yet."))
(defn release-answer [w]
  (cond (in "ask-release" w.story) "Enid wants Eva to ask before taking the towels down and releasing the rail." True "The towel release has not been discussed."))

(setv story-type
 (connected-story "The Clear Part of the Rail" laundry.id
 "At Gorsewell Laundry, Eva has one clear section of the Drying Rail. Ott wants to practice hanging three small cloths, and Enid is waiting for her towels. The section cannot hold both sets at once. Eva asks them to choose an order and make the change of turn clear."
 "Test the rail and agree which task comes first."
 {"finish-practice" #("finish-practice" "Ott practices first, then Enid’s towels take the rail.") "finish-towels" #("finish-towels" "Enid’s towels go first, then Ott practices.")}
 #(
  (Beat "ask-eva" "ask-eva" eva.id
   "Eva is sorting clean cloth at Gorsewell Laundry. Ott wants to help hang it, and Enid has brought a small pile of towels to collect. ‘We have one clear part of the rail,’ Eva says. ‘Ott can use it to practice hanging, or I can use it to finish Enid's towels first. Nobody has to stand with wet cloth in the doorway while we decide.’ She asks you to see what each person needs before assigning the first turn."
   "Eva has one clear rail section and asks the group to decide whose task comes first." :pattern "ask ?thing about the rail")
  (Beat "ask-ott" "ask-ott" ott.id
   "Ott holds a peg between finger and thumb. ‘I want to make a line of three cloths without them touching the floor,’ he says. ‘If I have to stop halfway, I want to know which place I was using.’ He can practice first or wait while Eva hangs the towels. He asks for a clear start and end either way. Eva says she will not move his cloth while he is placing it, and Ott agrees to keep the path to the sink clear."
   "Ott wants three cloths hung without touching the floor and a clear start and end." :pattern "ask ?thing about practicing" :after #("ask-eva"))
  (Beat "ask-enid" "ask-enid" enid.id
   "Enid points to the towels Eva has set aside. ‘I can wait through Ott's practice if I have a seat and know when my turn begins,’ she says. ‘Or Eva can hang these first and Ott can practice while they finish drying.’ She does not want the cloth moved back and forth just to keep everyone busy. You ask what would help her see when the rail is free. ‘Tell me when the last peg is in place,’ she says."
   "Enid can wait for a stated handoff or have her towels hung first." :pattern "ask ?thing about waiting" :after #("ask-ott"))
  (Beat "test-space" "test-space" rail.id
   "At the Drying Rail, Eva shows you the spring clip that belongs to the laundry. She may shift it and returns it to its usual shelf after the check. Three small cloths fit along the clear part without covering the doorway. Enid's towels can use that section too, but not at the same time without folding over the little cloths. You try passing a peg to Ott from the clear side; he can reach it without stepping into the path."
   "The rail section fits either three practice cloths or Enid’s towels, but not both at once." :pattern "test the space at ?thing" :after #("ask-enid"))
  (Beat "ask-gap" "ask-gap" ott.id
   "Ott lays three pegs along the table to show where he wants the cloths to go. Eva asks him to leave a little space at both ends as well as between them, so the outside pieces are not pressed against the posts. He moves the first peg inward and checks the distance to the second. Enid watches from her seat and says she can see all three places. They leave the pegs on the table until the first rail turn is chosen."
   "Ott planned three distinct places and kept space at each end of the rail." :pattern "ask ?thing to plan the gaps" :after #("test-space"))
  (Beat "ask-last-peg" "ask-last-peg" eva.id
   "Eva asks the group to practice the words for the last peg. Ott says ‘third peg in place,’ and Enid answers that she heard. Eva asks whether that means she may move the cloth immediately. ‘No,’ Ott says, ‘ask me if I'm ready to hand it over.’ Eva asks, he says yes, and she reaches for the practice cloth only then. They undo the practice and leave the order undecided. Hearing a count and receiving a turn are related but separate steps."
   "Ott and Eva practiced asking after the last peg before changing the rail turn." :pattern "ask ?thing to practice the last peg" :after #("test-space"))
  (Beat "choose-practice" "choose-practice" eva.id
   "You ask Eva to let Ott practice first. Enid takes the offered seat and agrees to wait until the third peg is in place. Eva gives Ott three small cloths and holds the remaining towels. ‘Tell me when the space is yours again,’ she says. Ott repeats the order: three cloths, last peg, then Eva takes the rail. This early choice gives Ott the first turn and makes the handoff to Eva part of the plan."
   "Ott has the first rail turn; Eva will take it after the third peg." :pattern "choose practice first with ?thing" :after #("test-space") :group "order")
  (Beat "choose-towels" "choose-towels" eva.id
   "You ask Eva to hang Enid's towels first. Ott helps hand over the pegs, then will use the rail after Eva says the towels are ready to come down. Enid can see the whole section from her seat. ‘Please tell me before you move them,’ she says. Eva agrees. This early choice gives the rail to the towels first and asks Ott to wait for a clear release before his practice."
   "Eva has the first rail turn for Enid’s towels; Ott will wait for a release." :pattern "choose towels first with ?thing" :after #("test-space") :group "order")
  (Beat "practice-first" "practice-first" ott.id
   "Ott hangs one cloth, then another, and reaches for the third peg. It slips from his fingers onto the clear table, not the floor. Eva waits while he picks it up and secures the last cloth. ‘Third peg in place,’ he says. Enid answers that she heard. Eva asks Ott if he is ready to give her the section; he says yes and helps take the practice cloths down. Enid's towels can now go up without covering them."
   "Ott hung three cloths and named the handoff before Eva took the rail." :pattern "finish the practice turn with ?thing" :after #("choose-practice"))
  (Beat "towels-first" "towels-first" enid.id
   "Eva hangs Enid's towels and asks her to check that none is folded over another. Enid points to one corner that needs room. Eva moves it, and Enid says the towels can dry as they are. Ott keeps his three practice cloths on the table while they wait. When the towels are ready, Eva tells Enid before taking them down. Enid takes them, then says ‘the rail is free’ to Ott, who brings his cloths to the clear section."
   "Enid checked the towels and released the rail before Ott began his practice." :pattern "finish the towel turn with ?thing" :after #("choose-towels"))
  (Beat "finish-practice" "finish-practice" eva.id
   "Eva hangs Enid's towels in the section Ott has cleared. Enid watches the last peg go on and knows her turn has begun. Ott counts his three practice cloths back onto the table. He had an uninterrupted first try; Enid waited for it, but never had to guess when the rail changed hands. Eva says the words they used can be repeated the next time the section is shared."
   "Ott practiced first; Enid’s towels then took the rail after a spoken handoff." :pattern "begin the towels after practice with ?thing" :after #("choose-practice") :group "ending")
  (Beat "finish-towels" "finish-towels" ott.id
   "Ott hangs his three practice cloths after Enid takes her towels. He puts each peg on before reaching for the next cloth, and none touches the floor. Enid has her towels first and stays to see the last peg. ‘Now you can say you used the whole space,’ she tells him. Ott waited longer for his try, but he began only after the rail had been clearly released."
   "Enid received the towels first; Ott then completed three practice cloths." :pattern "begin the practice after towels with ?thing" :after #("towels-first") :group "ending")
  (Beat "ask-clip" "ask-clip" eva.id
   "You ask whether the laundry's spring clip can mark who owns the rail. Eva says it is for clipping cloth, and it belongs to the laundry rather than either visitor. She may shift it while working, but will return it to the shelf. ‘A person can hold a turn without taking a fixture away,’ she says. Ott practices using one of the loose pegs for his cloth instead. The clip remains available where the next worker expects it."
   "Eva kept the laundry clip separate from the turn arrangement." :pattern "ask ?thing about the clip" :after #("test-space"))
  (Beat "ask-three" "ask-three" ott.id
   "You ask why Ott wants three cloths rather than one. He says the first lets him find the peg, the second lets him see whether he can leave room, and the third tells him whether he can repeat the spacing. Eva asks him to show the spaces with his fingers before touching the rail. He leaves a gap between each pair. ‘Now the air can reach both sides,’ Enid says. Ott asks her to check again after the cloths are up."
   "Ott explained what he wants to learn from each of three cloths." :pattern "ask ?thing about the three cloths" :after #("ask-ott"))
  (Beat "ask-seat" "ask-seat" enid.id
   "Enid tries the seat where she can see the rail. You ask whether she wants it moved closer. ‘No, I can see the pegs from here, and nobody has to pass behind my chair to reach the sink,’ she says. Eva checks that the door still opens. Enid asks only to hear when the last peg is in place; she does not need someone to describe every movement. Ott practices saying the sentence once, then waits for her answer."
   "Enid chose a seat with a view and asked to hear the last-peg signal." :pattern "ask ?thing about the seat" :after #("ask-enid"))
  (Beat "ask-floor" "ask-floor" eva.id
   "You ask where a dropped peg should go before it is used again. Eva puts a clean spare on the table and points out where she will check any peg that falls. Ott practices picking one up from the table while holding a cloth clear of the floor. He asks Eva to hold the cloth while he uses both hands. She agrees after he asks. They keep the practice about the work, not about rushing to rescue a peg before he can try."
   "Eva and Ott practiced a requested handoff when a peg needs attention." :pattern "ask ?thing about a dropped peg" :after #("test-space"))
  (Beat "ask-release" "ask-release" enid.id
   "You ask what Enid wants to hear when the towels are ready to move. ‘Tell me before taking them down. I can say whether I'm ready to collect them,’ she replies. Eva repeats the request and agrees not to announce the rail free until Enid has her towels. Ott asks whether he can stand ready at the table. Enid says yes, provided he does not begin hanging until she has answered. The release is an exchange, not a guess from an empty-looking rail."
   "Enid asked Eva to check before taking down the towels and releasing the rail." :pattern "ask ?thing about releasing the rail" :after #("test-space"))
  (Beat "ask-swap" "ask-swap" ott.id
   "Ott asks whether choosing one order means they must always use it. Eva says the next group can make a new agreement, but this one should finish the order they choose today unless everyone agrees to change. Enid says she would like to be asked before a change that makes her wait longer. Ott repeats that to her and asks if she would tell him too. She agrees. The rule is about hearing a change, not about fixing one person at the front forever."
   "The group will ask everyone affected before changing today’s chosen order." :pattern "ask ?thing about changing the order" :after #("test-space")))
 :rooms [laundry.id rail.id gorse.id steps.id]
 :cast {eva.id laundry.id ott.id laundry.id enid.id laundry.id}
 :props {clip.id None}
 :local {}
 :fixtures [clip.id]
 :aliases {eva.id #("eva") ott.id #("ott") enid.id #("enid") rail.id #("drying rail" "rail")}
 :answers {"rail" rail-answer "clip" clip-answer "seat" seat-answer "release" release-answer}
 :village village))
(defclass RailTurn [story-type]
  (setv import-views {#("gorsewell-turn-card" "pump-turn-sketch")
    (ItemView "borrowed-turn-sketch" (Entity "item" "Kit's turn sketch" #("turn sketch" "sketch")
      "Kit drew an arrow to the waiting place and hands passing the responsibility."))}
    beats (+ story-type.beats #((Beat "used-pump-sketch" "use-pump-sketch" ott.id
      "You show Kit's turn sketch to Ott. He follows the arrow to the waiting place and points to the two hands. ‘The hands are the part where one person asks the other to take over,’ he says. Eva uses that idea at the rail: Ott will say when the last peg is in place, then ask before she takes his turn. Enid adds that she will answer before the towels move. Ott gives you the sketch back. The pump drawing has helped the laundry group make its own handoff, without making either place's plan the same as the other."
      "Ott used Kit's pump sketch to explain the laundry handoff; you kept the sketch." :after #("test-space") :carry #("borrowed-turn-sketch") :pattern "show the turn sketch to ?thing")
     (Beat "sketch-handoff" "sketch-handoff" ott.id
      "Ott hangs three cloths and holds up Kit's sketch. He points to the first hand. ‘Third peg in place. Eva, will you take the rail now?’ Eva points to the other hand. ‘Yes, I have it.’ Enid says she heard the exchange. Ott takes his practice cloths down, leaving Eva the clear section. The sketch gave the two helpers a way to enact the handoff they learned at the pump; you keep it after the practice."
      "Ott used Kit's sketch to ask Eva to take the rail; Eva answered before he cleared it."
      :after #("used-pump-sketch" "choose-practice") :carry #("borrowed-turn-sketch")
      :pattern "use the sketch handoff with ?thing")))
    answers (| story-type.answers {"how did the pump sketch help"
      (fn [w] (if (in "used-pump-sketch" w.story) "Ott used Kit's pump sketch to explain asking and answering before the rail changes hands." "The pump sketch has not been used at the rail."))}))
  (defn beat-blocker [self beat]
    (or (.beat-blocker (super) beat)
      (when (and (= beat.id "finish-practice")
                 (not (or (in "practice-first" self.story) (in "sketch-handoff" self.story))))
        "Finish Ott's practice turn or use the sketch handoff first.")))
  (defn toward-beat [self id]
    (if (and (= id "finish-practice") (in "choose-practice" self.story)
             (not (or (in "practice-first" self.story) (in "sketch-handoff" self.story))))
      (self.toward-beat (if (in "used-pump-sketch" self.story) "sketch-handoff" "practice-first"))
      (.toward-beat (super) id))))
(setv story-type RailTurn)
(setv entry-room laundry.id anchor-facts #("gorsewell-laundry-drying-rail-spring-clip" "gorsewell-laundry-drying-rail" "gorsewell-laundry" "eva-piper" "ott-piper" "enid-pike" "gorse-way")
 walkthroughs {"finish-practice" #("ask eva about the rail" "ask ott about practicing" "ask enid about waiting" "go to drying rail" "test the space at drying rail" "go to gorsewell laundry" "choose practice first with eva" "finish the practice turn with ott" "begin the towels after practice with eva") "finish-towels" #("ask eva about the rail" "ask ott about practicing" "ask enid about waiting" "go to drying rail" "test the space at drying rail" "go to gorsewell laundry" "choose towels first with eva" "finish the towel turn with enid" "begin the practice after towels with ott")})
(setv optional-walkthroughs {"finish-practice" #("ask eva about the rail" "ask ott about practicing" "ask ott about the three cloths" "ask enid about waiting" "ask enid about the seat" "go to drying rail" "test the space at drying rail" "go to gorsewell laundry" "ask eva about the clip" "ask eva about a dropped peg" "ask enid about releasing the rail" "ask ott about changing the order" "ask ott to plan the gaps" "ask eva to practice the last peg" "choose practice first with eva" "finish the practice turn with ott" "begin the towels after practice with eva")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
