"An oval in the window sends Pavel and Bea looking twice."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      key (v.fact "northmere-greenhouse-kit-bench-key")
      greenhouse (v.fact "northmere-greenhouse")
      lane (v.fact "northmere-lane")
      pavel (v.fact "pavel-cruz")
      bea (v.fact "bea-cruz")
      stand "oval-pause-stand"
      stone "oval-pause-stone"
      screen "oval-pause-screen"
      card "oval-pause-card"
      paper "oval-pause-paper")

(assert (= (key.one "owner") greenhouse.id))
(assert (key.allowed? "lend" pavel.id))
(assert (= (get greenhouse.fields "access") "staff"))
(assert (= (lane.attribute "access") "open"))
(assert (and (= (get pavel.fields "pronouns") "he")
             (= (get bea.fields "pronouns") "she")))

(setv entry-room lane.id
      anchor-facts #("northmere-greenhouse-kit-bench-key"
                     "northmere-greenhouse" "northmere-lane"
                     "pavel-cruz" "bea-cruz"))

(defn key-place [w] (at-item w key.id))
(defn screen-place [w] (at-item w screen))
(defn paper-place [w] (at-item w paper))

(defn red-oval [w]
  (cond
    (in "slide-screen" w.story)
    "The screen has moved. The red card is on the stand, and the oval is a hole in the screen."
    True
    "A red oval shows through the screen. From the lane, its edge looks like the edge of a small object."))

(defn pavel-guess [w]
  (if (in "hear-pavel" w.story)
    "Pavel guessed that the red oval was the bench key. He said so before the screen moved."
    "Pavel has not yet told you what he thinks the red oval is."))

(defn choice-state [w]
  (cond
    (in "bea-end" w.story) "Pavel has lent the bench key to Bea."
    (in "visitor-end" w.story) "Pavel has lent you the bench key."
    (in "choose-bea" w.story) "Bea is to receive the key, but Pavel has not handed it to her yet."
    (in "choose-visitor" w.story) "You are to receive the key, but Pavel has not handed it to you yet."
    True "No one has chosen who will receive the key."))

(defn bea-view [w]
  (cond
    (in "compare-views" w.story)
    "Bea saw red from the lane, then saw the card behind the oval hole when the screen moved."
    (in "slide-screen" w.story)
    "Bea can see a red card behind the moved screen, but you have not compared the two views with her yet."
    True
    "Bea sees a red oval from the lane and wants to know what makes it."))

(setv story-type
  (connected-story
    "Bea and the Borrowed Oval"
    lane.id
    "A red oval gleams in the low screen outside Northmere Greenhouse. ‘The key!’ Pavel says, and takes a quick step toward it. Bea catches his sleeve. From where she stands, the red seems much bigger than the little bench key he needs. The screen gives a soft clack in the breeze. There is room on the paved lane to look from another place."
    "Find out what makes the red oval, then help Pavel lend the real bench key."
    {"bea-end" #("key-with-bea" "Bea holds the bench key and her paper. Pavel waits beside her on Northmere Lane.")
     "visitor-end" #("key-with-visitor" "You hold the bench key. Bea keeps her paper, and Pavel waits beside you on Northmere Lane.")}
    #(
      (Beat "call-bea" "call-bea" bea.id
        "‘Wait,’ Bea says again, in a low voice. She points at the oval without touching it. ‘If that's the key, why does it look so wide?’ Pavel stops with one boot raised, then sets it down. Bea bends her knees to bring her eyes level with the screen. From there the red fills the opening, but she cannot see its edges."
        "Bea noticed that the red oval looked wider than usual."
        :pattern "ask ?thing about the red oval")

      (Beat "hear-pavel" "hear-pavel" pavel.id
        "Pavel gives a quick, awkward smile. ‘I thought I'd left the bench key out here. It's red, and I need it to adjust the bench.’ He looks again from the lane. ‘All I can really see is red in an oval. I was going to reach for it without checking.’ Bea folds her arms. ‘Can we find out first?’"
        "Pavel guessed that the red oval was the key."
        :after #("call-bea")
        :pattern "hear what ?thing thought")

      (Beat "slide-screen" "slide-screen" bea.id
        "You and Bea take opposite edges of the little screen. At her count you slide it onto the flat stone beside the stand. The screen scrapes, then settles with its oval opening clear of the stand. A red card lies where the screen had covered it. Bea moves her head from side to side. ‘The red didn't move with the hole!’"
        "The screen moved from the stand to the stone."
        :after #("hear-pavel")
        :reveal #(#(screen stone))
        :pattern "slide the screen with ?thing")

      (Beat "see-card" "see-card" bea.id
        "Bea points to the red card now showing on the stand. It is wider than the opening and has a straight edge. She holds her hand above it without lifting it. ‘From here I can see the corners. From back there I only saw the bit through the hole.’ The breeze lifts one corner and lets it fall with a soft, dry tap."
        "Bea saw the card's straight edge after the screen moved."
        :after #("slide-screen")
        :pattern "check the uncovered card with ?thing")

      (Beat "compare-views" "compare-views" pavel.id
        "You stand beside Pavel at the first spot, then step to the side with him. He follows the line from the old position of the screen to the card. ‘I took the edge of the hole for the edge of the key,’ he says. Bea holds the screen steady on the stone while he looks through it at the paving instead. This time the oval is gray."
        "Pavel compared the old sightline with a view through the moved screen."
        :after #("see-card")
        :pattern "compare the two views with ?thing")

      (Beat "fetch-key" "fetch-key" pavel.id
        "‘The real key should be on its hook inside,’ Pavel says. He goes into the greenhouse while you and Bea stay on the lane. A clock sounds softly through the door. He comes back with the small key in his hand and shuts the door behind him. ‘There it is. I was ready to fetch the wrong thing from the stand.’"
        "Pavel brought the bench key out from the greenhouse."
        :after #("compare-views")
        :reveal #(#(key.id pavel.id))
        :pattern "ask ?thing to fetch the key")

      (Beat "show-key" "show-key" pavel.id
        "Pavel lays the bench key on the flat stone beside the screen. The dull red surface has little shine in the soft light. Bea leans near but keeps her hands at her sides. ‘Now I can see an edge all the way round,’ she says. Pavel points out the small steel key; it is not nearly as wide as the card beneath the screen had been."
        "Pavel placed the real key on the stone."
        :after #("fetch-key")
        :reveal #(#(key.id stone))
        :pattern "ask ?thing to show the key")

      (Beat "compare-key" "compare-key" bea.id
        "Bea looks from the key to the hole and then to the red card. ‘That hole made a bigger oval than the key,’ she says. She holds a finger beside the key to measure with her eyes, leaving it on the stone. Pavel nods. The key has a plain face, while the red patch they saw had only seemed to have a shape of its own."
        "Bea compared the key with the screen and card."
        :after #("show-key")
        :pattern "compare the key with ?thing")

      (Beat "offer-options" "offer-options" pavel.id
        "Bea takes a folded piece of paper from her pocket. ‘I want to draw around the key before you use it,’ she says. Pavel considers the key on the stone. ‘I can lend it to you, or to our visitor to help you. Tell me which hand should take it.’ Bea looks up at you. The key stays beside the screen while you decide."
        "Pavel offered to lend the key to Bea or to the visitor."
        :after #("compare-key")
        :pattern "discuss the loan with ?thing")

      (Beat "choose-bea" "choose-bea" bea.id
        "‘Let me hold it,’ Bea says when you suggest that she receive the key. ‘You can watch the paper so it doesn't fold over.’ Pavel agrees to lend it to her for the drawing. He does not pick it up yet. Bea opens her fingers over the paper, making a space for the small key without reaching across the stone."
        "Bea was chosen to receive the key."
        :after #("offer-options") :group "key-recipient"
        :pattern "choose a loan to ?thing")

      (Beat "bea-paper" "bea-paper" bea.id
        "Bea unfolds her paper and smooths it on the stand beside the red card. A crease pops up, so you hold one edge while she presses the other with her palm. ‘There,’ she says. ‘I don't want the key to slide under a fold.’ The screen and the key are still on the stone. Pavel watches Bea make room before he moves either hand."
        "Bea placed her paper on the stand."
        :after #("choose-bea")
        :reveal #(#(paper stand))
        :pattern "smooth the paper with ?thing")

      (Beat "bea-practice" "bea-practice" bea.id
        "Bea draws a small oval in the air above the paper with one finger. ‘I'll hold the key here and draw round it with my other hand,’ she says. You keep the paper flat while she tries the movement once without the key. The crease stays down. Pavel smiles at her careful finger, then looks toward the key on the stone."
        "Bea practiced holding a place on the paper."
        :after #("bea-paper")
        :pattern "practice the outline with ?thing")

      (Beat "bea-end" "bea-end" pavel.id
        "Pavel picks up the key from the stone and places it in Bea's open hand. Its red surface is dull against her palm. ‘Just for the drawing,’ he says, and she nods. Bea carries it to her paper, while you keep the edge flat. She has not drawn around it yet. The oval hole in the screen shows only the gray stone."
        "Pavel lent the actual bench key to Bea."
        :after #("bea-practice")
        :reveal #(#(key.id bea.id))
        :pattern "invite ?thing to lend it to bea")

      (Beat "choose-visitor" "choose-visitor" pavel.id
        "You offer to hold the key while Bea makes her drawing. ‘All right,’ Pavel says. ‘I'll lend it to you for that.’ Bea asks you to keep it still when she is ready, because she wants to draw the edge rather than an oval from memory. For now the key remains on the stone, beside the screen. Pavel has not handed it over."
        "The visitor was chosen to receive the key."
        :after #("offer-options") :group "key-recipient"
        :pattern "choose a loan from ?thing")

      (Beat "visitor-paper" "visitor-paper" bea.id
        "Bea unfolds her paper on the stand, next to the red card. You press one corner and she presses the other. The center rises along a crease until she turns the paper over; then it lies flatter. ‘If you hold the key in the middle, I can get round it,’ she says. Neither of you has touched the key on the stone."
        "Bea placed her paper on the stand for the visitor to use."
        :after #("choose-visitor")
        :reveal #(#(paper stand))
        :pattern "flatten the paper with ?thing")

      (Beat "visitor-practice" "visitor-practice" bea.id
        "You place two fingers on the empty paper as if holding a small object. Bea moves her finger around them and stops at your thumb. ‘A little less hand,’ she says, with a smile. You try again, leaving more of the imagined edge clear. This time she can make a whole turn. Pavel waits with the key still visible beside the screen."
        "The visitor practiced leaving the edge clear for Bea."
        :after #("visitor-paper")
        :pattern "test the hand space with ?thing")

      (Beat "visitor-end" "visitor-end" pavel.id
        "Pavel lifts the key from the stone and places it in your hand. It feels small and cool. ‘For Bea's drawing, then back to me,’ he says. Bea points to the clear middle of her paper, ready for you to hold the key there. You have not placed it on the paper yet. The screen stays on the stone, with the red card visible on the stand."
        "Pavel lent the actual bench key to the visitor."
        :after #("visitor-practice")
        :reveal #(#(key.id "pack"))
        :pattern "invite ?thing to lend it to you")

      (Beat "remember-guess" "remember-guess" pavel.id
        "Pavel rubs a hand over his face and laughs softly. ‘I saw the red and thought of the job I wanted to finish. I didn't see a whole key at all.’ He points back to the place where he stood on the lane. ‘That was my guess from there. Moving the screen gave us another view, not another key.’"
        "Pavel described his earlier mistake."
        :after #("compare-views")
        :pattern "ask ?thing about his guess")

      (Beat "talk-card" "talk-card" bea.id
        "‘The card has corners,’ Bea says. She points to one on the stand, then points toward the oval opening in the screen. ‘I couldn't see those corners through the hole. I thought the red looked too big, but I didn't know it was a card until we moved the screen.’ She smiles at the straight edge. ‘It was hiding in plain sight.’"
        "Bea explained what she could and could not see."
        :after #("see-card")
        :pattern "ask ?thing about the corners")

      (Beat "talk-key" "talk-key" pavel.id
        "Pavel describes the bench key as small, light steel, with a dull red surface and a plain face. ‘It's for adjusting the bench,’ he says. ‘I know the color well enough, but that didn't tell me what I was looking at through the screen.’ He holds a thumb and finger a little way apart to show its size, without claiming to see where it is now."
        "Pavel described the key and its use."
        :after #("fetch-key")
        :pattern "ask ?thing about the little key")

      (Beat "talk-drawing" "talk-drawing" bea.id
        "Bea taps her folded paper against her knee, then stops and smiles. ‘I wanted the real edge, not the red shape we saw from the lane. I could draw that bigger oval too, but it wouldn't be the key.’ She describes how she plans to keep her line close to the edge. Pavel listens; the drawing has not been made yet."
        "Bea explained why she wants to draw the key."
        :after #("offer-options")
        :pattern "ask ?thing about her drawing")

      (Beat "talk-screen" "talk-screen" bea.id
        "Bea puts an ear near the screen and gives its edge a tiny tap. It answers with a dry clack. ‘That was the sound I heard when the breeze caught it,’ she says. Through its oval opening she can see the stone, not the red card. She leaves the screen where it rests and moves her hand away from the opening."
        "Bea noticed the sound of the screen and the view through it."
        :after #("slide-screen")
        :pattern "listen to the screen with ?thing")
    )
    :rooms [lane.id greenhouse.id]
    :closed [greenhouse.id]
    :cast {pavel.id lane.id bea.id lane.id}
    :props {key.id greenhouse.id
            stand lane.id stone lane.id
            screen stand card stand paper None}
    :local {
      stand (Entity "feature" "the low stand" #("stand")
              "A low stand beside the greenhouse, with a flat top.")
      stone (Entity "feature" "the flat stone" #("stone")
              "A flat stone beside the stand, large enough for the little screen.")
      screen (Entity "feature" "the oval screen" #("screen")
               "A small screen with an oval opening cut through it.")
      card (Entity "feature" "the red card" #("card")
             "A red card with straight edges and corners.")
      paper (Entity "feature" "Bea's paper" #("paper")
              "A piece of paper with a fold across its middle.")}
    :fixtures [key.id stand stone screen card paper]
    :open-holders {stand "on" stone "on"}
    :holder-covers {stand screen}
    :aliases {pavel.id #("pavel") bea.id #("bea") key.id #("bench key" "key")}
    :answers {"where is the bench key" key-place
              "where is the screen" screen-place
              "where is the paper" paper-place
              "what makes the red oval" red-oval
              "what did pavel think" pavel-guess
              "who will hold the key" choice-state
              "what did bea see" bea-view}
    :village v))

(setv common
  #("ask bea about the red oval"
    "hear what pavel thought"
    "what did pavel think"
    "where is the screen"
    "what makes the red oval"
    "slide the screen with bea"
    "where is the screen"
    "what makes the red oval"
    "check the uncovered card with bea"
    "compare the two views with pavel"
    "where is the bench key"
    "ask pavel to fetch the key"
    "where is the bench key"
    "ask pavel to show the key"
    "where is the bench key"
    "compare the key with bea"
    "discuss the loan with pavel"
    "who will hold the key"))

(setv walkthroughs
  {"bea-end"
   (+ common #("choose a loan to bea"
               "who will hold the key"
               "smooth the paper with bea"
               "practice the outline with bea"
               "invite pavel to lend it to bea"))
   "visitor-end"
   (+ common #("choose a loan from pavel"
               "who will hold the key"
               "flatten the paper with bea"
               "test the hand space with bea"
               "invite pavel to lend it to you"))})

(setv optional-walkthroughs
  {"bea-end"
   (+ common #("ask pavel about his guess"
               "ask bea about the corners"
               "ask pavel about the little key"
               "ask bea about her drawing"
               "listen to the screen with bea"
               "choose a loan to bea"
               "smooth the paper with bea"
               "where is the paper"
               "practice the outline with bea"
               "invite pavel to lend it to bea"))
   "visitor-end"
   (+ common #("ask pavel about his guess"
               "ask bea about the corners"
               "listen to the screen with bea"
               "choose a loan from pavel"
               "flatten the paper with bea"
               "ask pavel about the little key"
               "ask bea about her drawing"
               "test the hand space with bea"
               "where is the paper"
               "invite pavel to lend it to you"))})
