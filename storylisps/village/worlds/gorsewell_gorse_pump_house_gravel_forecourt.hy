"A small choice on the Gravel Forecourt."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      forecourt (v.fact "gorse-pump-house-gravel-forecourt")
      road (v.one forecourt.id "street")
      house (v.one forecourt.id "building")
      lou (v.fact "lou-hart")
      kit (v.fact "kit-hart")
      pecan (v.fact "gorsewell-pecan")
      box "forecourt-try-box"
      square "forecourt-try-square"
      card "forecourt-try-card"
      post-side "forecourt-try-post-side"
      curb-side "forecourt-try-curb-side")

(assert (= (get forecourt.fields "access") "public"))
(assert (= (forecourt.attribute "ground") "stone"))
(assert (in forecourt.id (road.targets "places")))
(assert (= (get house.fields "access") "staff"))
(assert (and (= (get lou.fields "pronouns") "they")
             (= (get kit.fields "pronouns") "he")
             (in lou.id (kit.targets "parent"))
             (in pecan.id (lou.targets "pets"))))

(setv entry-room road.id
      anchor-facts #("gorse-pump-house-gravel-forecourt"
                     "gorse-way" "gorse-pump-house" "lou-hart"
                     "kit-hart" "gorsewell-pecan"))

(defn card-place [w]
  (at-item w card))

(defn square-place [w]
  (at-item w square))

(defn pecan-place [w]
  (at-item w pecan.id))

(defn first-choice [w]
  (if (in "first-try" w.story)
    "Pecan came out of the box and went to the cloth square, not to Kit's hand. The card fell and showed its marked side."
    "Kit has not yet opened the box for the first try."))

(defn next-try [w]
  (cond
    (in "post-try" w.story) "At the next try, Pecan went into the box. The square stayed by the post."
    (in "curb-try" w.story) "At the next try, Pecan went onto the square. It stayed by the curb."
    (in "post-place" w.story) "The square is by the post; the next try has not happened."
    (in "curb-place" w.story) "The square is by the curb; the next try has not happened."
    (in "choose-post" w.story) "You chose the post side, but the square has not been moved there."
    (in "choose-curb" w.story) "You chose the curb side, but the square has not been moved there."
    True "The next place for the square has not been chosen."))

(setv story-type
 (connected-story
  "Pecan and the Turned Card"
  road.id
  "On Gorse Way, Pecan turns away from Kit's card and noses the side of an open box. Kit looks up in surprise. Lou is carrying a cloth square, and the three of them are on their way to the Gravel Forecourt. The air is still; their steps sound clear on the paved street."
  "Watch Pecan's first choice, then help Kit and Lou prepare a different next try."
  {"post-end" #("square-by-post" "The square remains by the post, and Pecan is in the box.")
   "curb-end" #("square-by-curb" "The square remains by the curb, with Pecan on it.")}
  #(
   (Beat "ask-kit" "hear-kit" kit.id
    "Kit holds up a small card, keeping the side he wants you to see toward you. ‘I thought Pecan might come to my hand,’ he says. ‘I drew a line so I could tell which way I was holding it.’ Lou smiles. ‘Let's see what Pecan actually chooses. The forecourt has room for us to wait.’"
    "Kit explained his plan for the card."
    :pattern "hear the plan from ?thing")

   (Beat "walk-over" "send-ahead" kit.id
    "Kit carries the open box toward the Gravel Forecourt, with Pecan inside. Lou follows with the square, and Kit keeps the card in his other hand. ‘Come on,’ he calls back. From the street you can see the wide forecourt and its wooden post. There is a low curb at the edge."
    "Kit and Lou went ahead to the forecourt."
    :after #("ask-kit")
    :reveal #(#(kit.id forecourt.id) #(lou.id forecourt.id)
              #(box forecourt.id) #(square lou.id))
    :pattern "walk ahead with ?thing")

   (Beat "first-try" "watch-first" kit.id
    "Kit sets the cloth square beside the box and offers his card at the opening. Pecan comes out, goes straight onto the square and noses Kit's hand. The card slips from his fingers and turns over on the cloth. A dark line shows on the side Kit had thought was blank. ‘Oh,’ he says."
    "Pecan chose the square and the card turned over."
    :after #("walk-over")
    :reveal #(#(square forecourt.id) #(pecan.id square) #(card square))
    :pattern "watch the first try with ?thing")

   (Beat "read-clue" "study-line" card
    "The dark pencil line is close to one short end of the card. A faint mark crosses it, where Kit's thumb rubbed the paper. The other side, which he had held out, is blank. Kit bends beside you. ‘I turned it over without knowing. I thought I could see my line from here.’"
    "The visitor saw the line on the fallen card."
    :after #("first-try")
    :pattern "study the line on ?thing")

   (Beat "clear-square" "notice-mistake" kit.id
    "Kit reaches toward the card, then stops. ‘I was watching my hand, not the side facing me. I got it wrong.’ Pecan steps off the square onto the stone. Lou waits beside the box. ‘You saw where Pecan went,’ they say. ‘Let's leave the card where it fell until we've chosen what to do.’"
    "Kit noticed his mistake and Pecan stepped off the square."
    :after #("first-try")
    :reveal #(#(pecan.id forecourt.id))
    :pattern "notice the mistake with ?thing")

   (Beat "discuss" "weigh-places" lou.id
    "Lou points first to the post and then to the curb. ‘We could set the square beside either one. The box can stay here, and Kit can leave the card with me for the next try.’ Kit wants to see Pecan choose again. ‘Not a race,’ he says. ‘I want to watch.’"
    "Lou offered two places for the square."
    :after #("clear-square")
    :pattern "weigh the places with ?thing")

   (Beat "choose-post" "choose-post" lou.id
    "You choose the post side. Lou looks from the wooden post to the square and nods. ‘There's room there for the cloth to lie flat.’ Kit holds his hands behind his back so he won't offer the card again just yet. Nothing has been moved by the choice; the card is still on the square."
    "The visitor chose the post side."
    :after #("discuss") :group "square-place"
    :pattern "choose the post side with ?thing")

   (Beat "post-place" "set-post" lou.id
    "At your suggestion, Lou lifts the card from the square and folds it into their hand. Then they carry the square to the post side and spread it flat on the stone. The dark line is no longer visible. Kit leaves the box where it is and crouches nearby. Pecan watches without being carried."
    "Lou took the card and moved the square to the post."
    :after #("choose-post")
    :reveal #(#(card lou.id) #(square post-side))
    :pattern "set the square by the post with ?thing")

   (Beat "post-try" "watch-post" kit.id
    "Kit waits with his hands on his knees. Pecan noses the edge of the square, turns and goes into the box instead. Kit's mouth opens. ‘That wasn't what I thought!’ Lou laughs softly. The square stays flat beside the post, and the open box stays where Kit set it. Nobody moves Pecan back."
    "Pecan chose the box on the post side try."
    :after #("post-place")
    :reveal #(#(pecan.id box))
    :pattern "watch the post side try with ?thing")

   (Beat "post-end" "finish-post" kit.id
    "Kit sits back on his heels and looks into the box. ‘Pecan can stay there a bit. I can watch without waving the card.’ Lou keeps the folded card in their hand. The square is still beside the post; the box is still open. A soft sound comes from inside, and Kit smiles."
    "Kit left Pecan in the box and the square by the post."
    :after #("post-try")
    :pattern "finish the post side try with ?thing")

   (Beat "choose-curb" "choose-curb" lou.id
    "You choose the curb side. Lou looks along the low edge and finds a flat place for the cloth. ‘We can keep the box where it is,’ they say. Kit puts his hands behind his back, ready to watch. The choice has not moved anything: the card still lies on the square."
    "The visitor chose the curb side."
    :after #("discuss") :group "square-place"
    :pattern "choose the curb side with ?thing")

   (Beat "curb-place" "set-curb" lou.id
    "At your suggestion, Lou lifts the card from the square and folds it into their hand. They carry the square to the curb side and spread it flat on the stone. The dark line is hidden in their hand now. Kit leaves the box where it is and crouches nearby. Pecan watches without being carried."
    "Lou took the card and moved the square to the curb."
    :after #("choose-curb")
    :reveal #(#(card lou.id) #(square curb-side))
    :pattern "set the square by the curb with ?thing")

   (Beat "curb-try" "watch-curb" kit.id
    "Kit waits with his hands on his knees. Pecan passes the open box, noses along the low curb and settles on the square. Kit grins. ‘There you are. I thought you might go back in the box.’ Lou watches too. The cloth stays beside the curb, and nobody moves Pecan off it."
    "Pecan chose the square on the curb side try."
    :after #("curb-place")
    :reveal #(#(pecan.id square))
    :pattern "watch the curb side try with ?thing")

   (Beat "curb-end" "finish-curb" kit.id
    "Kit sits back on his heels and watches Pecan on the cloth. ‘You can stay there a bit. I can watch without waving the card.’ Lou keeps the folded card in their hand. The square remains beside the curb, and the box stays open where Kit set it. Pecan noses the cloth again."
    "Kit left Pecan on the square by the curb."
    :after #("curb-try")
    :pattern "finish the curb side try with ?thing")

   (Beat "ask-card" "hear-card" kit.id
    "Kit rubs his thumb and looks a little sheepish. ‘Before it fell, I thought the line was on the side I could see. I was wrong. I drew it to help me hold the card the same way, not to tell Pecan what to do.’ Lou gives him a quick smile. ‘Now we know what you saw.’"
    "Kit explained what he thought before the card fell."
    :after #("first-try")
    :pattern "hear about the card from ?thing")

   (Beat "ask-wait" "hear-wait" lou.id
    "‘I like having time to see,’ Lou says. ‘Kit can want Pecan to come to his hand, and Pecan can still go somewhere else.’ They point across the wide stone. ‘The first time, Pecan went onto the cloth. We can remember that without saying what Pecan must do on another try.’"
    "Lou explained why they wanted time to watch."
    :after #("first-try")
    :pattern "hear about waiting from ?thing")

   (Beat "ask-box" "hear-box" kit.id
    "Kit points to the open box. ‘I brought it so Pecan would have a place to go. I didn't want to carry Pecan out in my hands.’ He looks at Lou. ‘When Pecan came out, I was so busy holding the card that I nearly missed where those first steps went.’"
    "Kit explained why he brought the box."
    :after #("first-try")
    :pattern "hear about the box from ?thing")
   )
  :rooms [road.id forecourt.id house.id]
  :closed [house.id]
  :cast {lou.id road.id kit.id road.id pecan.id box}
  :props {box road.id square lou.id card kit.id
          post-side forecourt.id curb-side forecourt.id}
  :local {box (Entity "feature" "the open box" #("box")
               "An open box with room for Pecan.")
          square (Entity "feature" "the cloth square" #("square" "cloth")
                  "A small cloth square that can lie flat.")
          card (Entity "feature" "the small card" #("card")
                "One face of the card has a dark line near a short end; the other is blank.")
          post-side (Entity "feature" "the post side" #("post side")
                     "A flat place on the stone beside the wooden post.")
          curb-side (Entity "feature" "the curb side" #("curb side")
                     "A flat place on the stone beside the low curb.")}
  :fixtures [pecan.id box square card post-side curb-side]
  :open-holders {box "in" square "on" post-side "on" curb-side "on"}
  :aliases {lou.id #("lou") kit.id #("kit") pecan.id #("pecan")
            forecourt.id #("forecourt")}
  :answers {"where is the card" card-place
            "where is the square" square-place
            "where is pecan" pecan-place
            "what did pecan choose" first-choice
            "what happened on the next try" next-try}
  :village v))

(setv common #("hear the plan from kit"
               "walk ahead with kit"
               "go to gravel forecourt"
               "watch the first try with kit"
               "notice the mistake with kit"
               "weigh the places with lou")
      post-route #("choose the post side with lou"
                   "set the square by the post with lou"
                   "watch the post side try with kit"
                   "finish the post side try with kit")
      curb-route #("choose the curb side with lou"
                   "set the square by the curb with lou"
                   "watch the curb side try with kit"
                   "finish the curb side try with kit")
      longer #("hear the plan from kit"
               "walk ahead with kit"
               "go to gravel forecourt"
               "watch the first try with kit"
               "study the line on card"
               "hear about the card from kit"
               "hear about the box from kit"
               "notice the mistake with kit"
               "hear about waiting from lou"
               "weigh the places with lou")
      walkthroughs {"post-end" (+ common post-route)
                    "curb-end" (+ common curb-route)}
      optional-walkthroughs {"post-end" (+ longer post-route)
                             "curb-end" (+ longer curb-route)})
