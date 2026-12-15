"Sid's hen has two sides."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      spool (v.fact "maplefold-spool")
      lise (v.fact "lise-clay")
      sid (v.fact "sid-clay")
      moss (v.fact "moss-dan")
      home (v.fact "maplefold-25-acorn-row")
      road (v.fact "acorn-row")
      next-road (v.fact "red-sill")
      card "spool-joke-hen-card"
      stand "spool-joke-stand"
      screen "spool-joke-screen"
      left "spool-joke-left-place"
      right "spool-joke-right-place"
      frame "spool-joke-frame"
      tray "spool-joke-tray")

(assert (and (= (spool.attribute "species") "hen")
             (= (spool.attribute "front") "black")
             (= (spool.attribute "back") "brown")))
(assert (and (= (spool.one "owner") lise.id)
             (= (spool.one "home") home.id)))
(assert (and (= (get lise.fields "pronouns") "she")
             (= (get sid.fields "pronouns") "he")
             (= (get moss.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in next-road.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("maplefold-spool" "lise-clay" "sid-clay" "moss-dan"
                     "maplefold-25-acorn-row" "acorn-row" "red-sill"))

(defn card-place [w]
  (at-item w card))

(defn screen-place [w]
  (at-item w screen))

(defn hen-place [w]
  (at-item w spool.id))

(defn view-state [w]
  (cond
    (in "frame-card" w.story)
    "The card is on the frame with its black side facing the street. Its brown side is still there, behind it."
    (in "tray-card" w.story)
    "The card is on the tray with its brown side up. Its black side is underneath."
    (in "back-view" w.story)
    "After the screen moved, you looked at the brown back of the card. It is still on the stand."
    (in "slide-screen" w.story)
    "The screen is at the right place. The way to look at the back of the card is open, but you have not checked it yet."
    (in "front-view" w.story)
    "You saw the black side of the shape. The screen is still at the left place."
    True
    "A black hen shape faces the street. The screen stands beside it, and you have not checked the other side."))

(defn choice-state [w]
  (cond
    (in "frame-card" w.story)
    "You set the card on the frame, black side toward the street."
    (in "tray-card" w.story)
    "You set the card on the tray, brown side up."
    (in "choose-frame" w.story)
    "You chose the frame. The card is still on its stand."
    (in "choose-tray" w.story)
    "You chose the tray. The card is still on its stand."
    True
    "No place has been chosen for the card."))

(defn joke-state [w]
  (cond
    (in "compare-hen" w.story)
    "Sid made the card as a joke. You and Lise later saw Spool through the home window; the hen and the card are not the same thing."
    (in "sid-admits" w.story)
    "Sid has said that he made the shape as a joke. You have not yet compared it with Spool at the window."
    (in "call-sid" w.story)
    "Sid called out that Spool was outside. Lise has not yet heard his explanation."
    True
    "Sid has just called out that Spool is outside. A black hen shape is by the street."))

(setv story-type
  (connected-story
    "Sid's Hen Has Two Sides"
    road.id
    "‘Spool's out!’ Sid calls. A black hen shape stands beside Acorn Row, and Lise turns so quickly that her boots scrape the paving. Moss, passing with a little tray, stops short. A small screen stands beside the shape. The wide window of 25 Acorn Row is behind them; Spool's home is not open to visitors."
    "Find out what Sid has made, change the view, and decide where to leave it."
    {"frame-end" #("hen-on-frame" "The card stands on the frame, black side toward the street.")
     "tray-end" #("hen-on-tray" "The card rests on the tray, brown side up.")}
    #(
      (Beat "call-sid" "call-sid" sid.id
        "‘Where?’ Lise asks. Sid points at the black shape. For a moment his quick smile gives him away, but Lise is already looking toward the home window. Moss sets their tray beside the stand and says, ‘That hen hasn't moved a bit.’ Sid puts a hand over his mouth. He is trying not to laugh."
        "Sid's call drew Lise and Moss to the shape."
        :pattern "answer the call with ?thing")

      (Beat "front-view" "front-view" lise.id
        "You stand beside Lise and look at the shape. Its black front is cut like a small hen, with a long tail. The screen hides the way around one side. Lise bends her head. ‘I thought Spool had come out. The black is right, but those feet haven't taken a step.’ A breeze moves the screen, not the hen."
        "You saw the black front and noticed that it did not move."
        :after #("call-sid") :pattern "study the black shape with ?thing")

      (Beat "sid-admits" "sid-admits" sid.id
        "Sid pulls his hand away from his mouth. ‘It's card. I wanted you to call it Spool before you looked properly.’ Lise lets out a breath and gives him a look over her glasses. ‘You got that part. I thought I had left the door open.’ Sid's smile disappears. ‘Oh. I didn't mean that part.’"
        "Sid admitted making the card, and Lise told him what she was afraid of."
        :after #("front-view") :pattern "question the maker with ?thing")

      (Beat "notice-mistake" "notice-mistake" moss.id
        "Moss walks a little way to the side, then stops at the screen. ‘There's brown at the edge. Is there another hen behind it?’ Sid shakes his head, but he cannot see the hidden side from where he stands. Lise says, ‘I was sure it was all black from here.’ Moss points to the low handle of the screen."
        "Moss noticed brown at the edge and suggested another view."
        :after #("sid-admits") :pattern "follow the brown edge with ?thing")

      (Beat "slide-screen" "slide-screen" sid.id
        "You take the low handle of the screen and slide it from the left place to the right. Its feet scrape softly over the paving. Sid steadies the stand without touching the card. From the newly open side you can get behind the shape; the screen now stands on the other side. ‘I should have left a way round,’ he says."
        "You moved the screen from the left place to the right."
        :after #("notice-mistake") :reveal #(#(screen right))
        :pattern "slide the screen with ?thing")

      (Beat "back-view" "back-view" lise.id
        "You and Lise step to the open side of the stand. The back of the same card is brown from head to tail. There is no second shape behind it. Lise laughs once, low and short. ‘I said all black, didn't I? That was only the side I could see.’ Sid points to the edge where the two colours meet."
        "You saw the brown back of the card and corrected Lise's guess."
        :after #("slide-screen") :pattern "check the other side with ?thing")

      (Beat "compare-hen" "compare-hen" lise.id
        "Lise takes you to the wide window, still on the public path. Inside, Spool turns slowly: black at the front, brown across the back, with a long tail. The hen gives a quiet cluck. ‘That's what I was trying to make,’ Sid says. Lise smiles. ‘You got both sides. You also got me looking in the wrong place.’"
        "You compared the card with Spool through the home window."
        :after #("back-view") :pattern "compare the window view with ?thing")

      (Beat "choose-frame" "choose-frame" sid.id
        "Sid points to the small frame beside the stand. ‘We could leave the card there, black side out. Someone coming along the street would see the shape first, as Lise did.’ You choose the frame. Lise gives Sid a questioning look, and Sid adds, ‘I'll tell them it's card.’ Nobody has moved the shape yet."
        "You chose the frame; the card remains on its stand."
        :after #("compare-hen") :group "card-place"
        :pattern "choose the frame with ?thing")

      (Beat "frame-card" "frame-card" sid.id
        "You lift the card from the stand and set its lower edge on the frame. Sid holds the frame steady while you turn the black side toward the street. The card stands upright without his hand. From the other side its brown back remains visible. Lise looks at it from the path and gives Sid a small nod."
        "You moved the card from the stand onto the frame."
        :after #("choose-frame") :reveal #(#(card frame))
        :pattern "set the card on the frame with ?thing")

      (Beat "frame-test" "frame-test" moss.id
        "Moss comes at the frame from the side where the screen now stands. ‘Black from here,’ they say. They walk around the frame and find the brown back. Sid watches their face, waiting. ‘You can see both if you move,’ Moss says. ‘But one look won't tell you both colours.’ Sid turns the empty stand out of their way."
        "Moss checked both sides of the card on the frame."
        :after #("frame-card") :pattern "test the frame view with ?thing")

      (Beat "frame-end" "frame-end" lise.id
        "Lise stands beside Sid and looks at the card on the frame. ‘It's a good shape,’ she says. ‘Next time, don't tell me the door is open when it isn't.’ Sid nods. ‘I'll say I made a hen. They can find the brown side themselves.’ A quiet cluck comes through the window, and Lise's smile returns."
        "Sid will introduce the card as a card."
        :after #("frame-test") :pattern "finish beside the frame with ?thing")

      (Beat "choose-tray" "choose-tray" moss.id
        "Moss points to the tray they set beside the stand. ‘Lay it down brown side up. The colour that surprised us can be the first one people see.’ You choose the tray. Sid looks at his black hen shape, then at the tray. ‘All right. I want to see what Lise says to that.’ The card remains upright for now."
        "You chose the tray; the card remains on its stand."
        :after #("compare-hen") :group "card-place"
        :pattern "choose the tray with ?thing")

      (Beat "tray-card" "tray-card" sid.id
        "You lift the card from the stand and turn it over the tray. Sid keeps the tray level while you lay the hen shape down, brown side up. Its black side rests underneath. Moss moves a finger around the long tail without lifting the card. ‘Now the brown is easy to see,’ they say. The stand is empty."
        "You moved the card from the stand onto the tray."
        :after #("choose-tray") :reveal #(#(card tray))
        :pattern "lay the card on the tray with ?thing")

      (Beat "tray-test" "tray-test" lise.id
        "Lise looks down at the brown card. ‘If I hadn't seen the other side, I'd call it brown all over.’ Sid catches himself before turning it. Instead he bends low and finds a thin black edge beneath the brown. ‘You'd still have to pick it up to see the front,’ he says. He leaves it on the tray."
        "Lise checked the tray view without turning the card."
        :after #("tray-card") :pattern "test the tray view with ?thing")

      (Beat "tray-end" "tray-end" moss.id
        "Moss leaves the tray beside the stand. The brown hen shape rests flat in the soft light, with a line of black at its edge. ‘That's a quieter surprise,’ they say. Sid grins. ‘I can live with quiet.’ Lise looks through the window once more, then taps the edge of the empty stand with one boot."
        "The card remains brown side up on the tray."
        :after #("tray-test") :pattern "finish beside the tray with ?thing")

      (Beat "ask-making" "ask-making" sid.id
        "Sid says he cut the tail first and nearly made it too short. ‘Then I held the card up and thought of Lise seeing it from the street.’ He made the black side and the brown side on the same piece. ‘I wanted a laugh, not a search for an open door.’ His voice is quiet now."
        "Sid explained how he made the card."
        :after #("sid-admits") :pattern "ask ?thing about making the hen")

      (Beat "ask-spool" "ask-spool" lise.id
        "‘Spool is my hen,’ Lise says. ‘It has a black front and a brown back. It likes grain, and it can make a fine mess by spreading it around.’ She rubs a little dust from her glasses. ‘A shape can remind me of it, but a shape can't tell me where the real hen is.’"
        "Lise described Spool and its grain."
        :after #("sid-admits") :pattern "ask ?thing about spool")

      (Beat "ask-screen" "ask-screen" moss.id
        "Moss holds their hands apart to show the narrow space they noticed earlier. ‘I saw brown at the edge and guessed there was another hen. I couldn't see enough to know.’ They lower their hands. ‘Moving the screen gave us room to check. My guess was useful only because we could go and look.’"
        "Moss explained their earlier guess about the brown edge."
        :after #("back-view") :pattern "ask ?thing about the brown edge")

      (Beat "ask-joke" "ask-joke" sid.id
        "Sid says he thought the black front would be enough to make Lise stop. He did not think she would be worried about the door. ‘I heard my own words after I said them,’ he says. ‘They sounded different then.’ He has stopped trying to hide his smile, but he is listening for Lise's answer."
        "Sid considered the effect of his call."
        :after #("sid-admits") :pattern "ask ?thing about the call")

      (Beat "ask-window" "ask-window" lise.id
        "Lise remembers the view through the window: Spool turned, and the brown back came into sight after the black front. ‘The card doesn't turn by itself,’ she says. ‘We had to go around it.’ She points out the long tail in Sid's cut shape. ‘That part made me look twice, even after I knew.’"
        "Lise compared what she saw through the window with the card."
        :after #("compare-hen") :pattern "ask ?thing about the window")

      (Beat "ask-colours" "ask-colours" moss.id
        "‘I like the brown side,’ Moss says. ‘It was a surprise I could check, not just a word I had to believe.’ They remember first seeing only a thin edge beside the screen. ‘From there I couldn't tell how much brown there was. It could have been a mark instead of a whole side.’"
        "Moss recalled how little of the brown they first saw."
        :after #("back-view") :pattern "ask ?thing about the colours")
    )
    :rooms [road.id next-road.id home.id]
    :closed [home.id]
    :cast {lise.id road.id sid.id road.id moss.id road.id spool.id home.id}
    :props {card stand stand road.id screen left left road.id right road.id
            frame road.id tray road.id}
    :local {
      card (Entity "feature" "the hen card" #("card" "hen card")
        "A card cut like a small hen, black on one side and brown on the other.")
      stand (Entity "feature" "the small stand" #("stand")
        "A small stand that can hold the hen card upright.")
      screen (Entity "feature" "the low screen" #("screen")
        "A low screen with a handle and feet that slide over the paving.")
      left (Entity "feature" "the left place" #("left place")
        "A place on the paving beside the stand.")
      right (Entity "feature" "the right place" #("right place")
        "A place on the paving on the other side of the stand.")
      frame (Entity "feature" "the small frame" #("frame")
        "A frame with a ledge that can hold the card upright.")
      tray (Entity "feature" "Moss's tray" #("tray")
        "A shallow tray with room for the card to lie flat.")}
    :fixtures [card stand screen left right frame tray]
    :open-holders {stand "on" left "on" right "on" frame "on" tray "on"}
    :aliases {lise.id #("lise") sid.id #("sid") moss.id #("moss")
              spool.id #("spool")}
    :answers {
      "where is the card" card-place
      "where is the screen" screen-place
      "where is spool" hen-place
      "what can i see on the card" view-state
      "where will the card go" choice-state
      "what was the joke" joke-state}
    :village v))

(setv common
  #("answer the call with sid"
    "study the black shape with lise"
    "question the maker with sid"
    "follow the brown edge with moss"
    "slide the screen with sid"
    "check the other side with lise"
    "compare the window view with lise"))

(setv frame-route
  #("choose the frame with sid"
    "set the card on the frame with sid"
    "test the frame view with moss"
    "finish beside the frame with lise"))

(setv tray-route
  #("choose the tray with moss"
    "lay the card on the tray with sid"
    "test the tray view with lise"
    "finish beside the tray with moss"))

(setv walkthroughs
  {"frame-end" (+ common frame-route)
   "tray-end" (+ common tray-route)})

(setv optional-common
  #("answer the call with sid"
    "study the black shape with lise"
    "question the maker with sid"
    "ask sid about making the hen"
    "ask lise about spool"
    "ask sid about the call"
    "follow the brown edge with moss"
    "slide the screen with sid"
    "check the other side with lise"
    "ask moss about the brown edge"
    "ask moss about the colours"
    "compare the window view with lise"
    "ask lise about the window"))

(setv optional-walkthroughs
  {"frame-end" (+ optional-common frame-route)
   "tray-end" (+ optional-common tray-route)})
