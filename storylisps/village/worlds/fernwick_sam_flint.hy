"Sam's welcome catches the wind."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      sam (v.fact "sam-flint")
      lake (v.fact "lake-flint")
      ivy (v.fact "ivy-amin")
      hal (v.fact "hal-amin")
      library (v.fact "cress-steps-library")
      lane (v.fact "cress-lane")
      brae (v.fact "school-brae"))

(assert (= (get sam.fields "pronouns") "they"))
(assert (and (= (get lake.fields "pronouns") "they")
             (= (get ivy.fields "pronouns") "she")
             (= (get hal.fields "pronouns") "he")))
(assert (and (= (lake.one "parent") sam.id)
             (< (get ivy.fields "age") (get lake.fields "age"))
             (< (get lake.fields "age") (get hal.fields "age"))))
(assert (and (= (get sam.fields "role") "mechanic")
             (= (get hal.fields "role") "librarian")
             (library.allowed? "manage" sam.id)))
(assert (and (= (lane.attribute "access") "open")
             (in brae.id (lane.targets "joins"))))

(setv entry-room lane.id
      anchor-facts #("sam-flint" "lake-flint" "ivy-amin" "hal-amin"
                     "cress-steps-library" "cress-lane" "school-brae")
      banner "flint-welcome-banner"
      path "flint-welcome-path"
      box "flint-welcome-box"
      frame "flint-welcome-frame"
      table "flint-welcome-table"
      stone "flint-welcome-stone"
      card "flint-welcome-card"
      bicycle "flint-welcome-bicycle")

(defn banner-place [w]
  (at-item w banner))

(defn path-state [w]
  (if (in "clear-paper" w.story)
    "The banner has been lifted off the walk. The walk is clear of the welcome things."
    "The banner is spread across the walk. A passer has had to stop."))

(defn arrival-state [w]
  (if (in "late-arrival" w.story)
    "Sam arrived from School Brae with a bicycle whose wheel was hard to turn."
    "Lake, Ivy and Hal are waiting for Sam, who is later than Lake expected."))

(defn choice-state [w]
  (cond
    (in "frame-end" w.story) "Sam has a welcome on the frame, held by a stone."
    (in "table-end" w.story) "Sam has a folded welcome and Ivy's card on the table."
    (in "weight-paper" w.story) "The banner is on the frame with the stone holding it."
    (in "hang-paper" w.story) "The banner is on the frame, but the stone is still on the box."
    (in "draw-card" w.story) "The folded banner and Ivy's card are on the table."
    (in "fold-paper" w.story) "The folded banner is on the table; Ivy has not added her card."
    (in "choose-frame" w.story) "Lake chose the frame. The banner has not been moved there yet."
    (in "choose-table" w.story) "Lake chose the table. The banner has not been moved there yet."
    (in "hear-sam" w.story) "Sam has offered the frame or the table; Lake has not chosen."
    True "No one has chosen where the welcome will stay."))

(defn card-place [w]
  (at-item w card))

(defn sam-wish [w]
  (if (in "hear-sam" w.story)
    "Sam would like a welcome they can see without it taking up the walk. They offered Lake the frame or the table."
    (if (in "late-arrival" w.story)
      "Sam has arrived and is looking at the welcome. They have not yet offered a choice."
      "Sam has not arrived at the welcome yet. Lake wants to surprise them.")))

(setv story-type
  (connected-story
    "The Welcome That Caught the Wind"
    lane.id
    "A long paper welcome slips from Hal's hands and lands across the paved walk on Cress Lane. A passer stops short. Ivy points at the paper, Lake calls after a corner slipping away, and Hal looks from the walk to the grass beside it. They were hoping to surprise Sam when they came back, but Sam is late. A box, a folding frame and a small table stand on the grass."
    "Clear the walk, meet Sam, and help Lake make a welcome that can stay beside the path."
    {"frame-end" #("welcome-on-frame"
                    "The open welcome stays on the frame beside the walk.")
     "table-end" #("welcome-on-table"
                    "The folded welcome and Ivy's card stay on the table beside the walk.")}
    #(
      (Beat "ivy-warning" "ivy-warning" ivy.id
        "‘It goes all the way across,’ Ivy says. She points from one paper edge to the other, then at the passer waiting on the paving. Hal had thought the paper would be easy to step over. Ivy shakes her head. ‘Their feet aren't all the same as yours.’ Hal looks again and holds up his hands. ‘You're right. Let's lift it.’"
        "Ivy showed Hal that the fallen paper blocks the walk."
        :pattern "listen to ?thing about the paper")

      (Beat "clear-paper" "clear-paper" box
        "You lift the long banner from the paving and lay it across the low box on the grass. One corner gives a dry flap before you smooth it down. The passer goes on, with a quiet thank you. Lake keeps a hand near the paper but leaves the words covered for now. Hal moves his feet off the walk and looks rather pink."
        "The visitor moved the banner from the walk onto the box."
        :after #("ivy-warning")
        :reveal #(#(banner box))
        :pattern "lift banner onto ?thing")

      (Beat "ivy-correction" "ivy-correction" ivy.id
        "Ivy walks a little way along the now clear paving. ‘See? I can go here without stepping on it.’ Hal says he had meant to hold the banner up, not leave it on the ground. ‘But it fell,’ she says. He laughs at himself. ‘It did. I thought about my hands and forgot about everyone else's feet.’ Ivy gives him a quick nod."
        "Ivy corrected Hal's mistake after the banner came down."
        :after #("clear-paper")
        :pattern "hear ?thing explain the path")

      (Beat "lake-plan" "lake-plan" lake.id
        "Lake lifts the edge of the paper just enough to show you a painted blue wheel. ‘It's for Sam. They work on bikes, and I wanted them to come back to a big hello.’ Lake lets the edge fall again. ‘I thought they'd be here already.’ Hal listens for steps from School Brae, while Ivy holds a small card close to her coat."
        "Lake showed the visitor part of the surprise."
        :after #("ivy-correction")
        :pattern "ask ?thing about the welcome")

      (Beat "late-arrival" "late-arrival" hal.id
        "‘There they are,’ Hal says, but Sam is not coming at the quick pace Lake expected. They are walking a bicycle from School Brae, stopping to turn a wheel by hand. It gives a small scrape. Sam brings it onto the grass beside the others. ‘Sorry I'm late. This wheel wouldn't turn freely, and I didn't want to leave the bike in anyone's way.’"
        "Sam arrived late with a bicycle and brought it beside the walk."
        :after #("lake-plan")
        :reveal #(#(sam.id lane.id) #(bicycle lane.id))
        :pattern "wait with ?thing for sam")

      (Beat "hear-sam" "hear-sam" sam.id
        "Lake calls, ‘Surprise!’ Sam's quick smile appears as Lake shows them the blue wheel on the paper. ‘Oh, that's for me?’ They look from the banner to the clear walk. ‘I can see it on the frame, or we could fold it on the table and look at it close. Lake, which would you like?’ Lake studies both places."
        "Sam offered Lake two places for the welcome."
        :after #("late-arrival")
        :pattern "hear ?thing on the welcome")

      (Beat "choose-frame" "choose-frame" lake.id
        "‘The frame,’ Lake says. ‘I want Sam to see the whole wheel at once.’ Sam holds the bicycle steady and looks toward the folding frame on the grass. Hal offers to stand beside it while you lift the paper. The banner is still on the box; Lake's choice has not moved it. Ivy reaches toward the stone and waits."
        "Lake chose to show the open banner on the frame."
        :after #("hear-sam")
        :group "welcome-choice"
        :pattern "choose the frame with ?thing")

      (Beat "hang-paper" "hang-paper" frame
        "You lift the banner from the box and spread it across the folding frame. Hal steadies the frame while Lake pulls one corner straight. The blue wheel and the word WELCOME show together. Sam leans closer with a smile, but a breeze lifts the lower edge. Ivy points to the stone on the box. ‘That can hold it,’ she says."
        "The visitor moved the open banner from the box to the frame."
        :after #("choose-frame")
        :reveal #(#(banner frame))
        :pattern "hang banner on ?thing")

      (Beat "weight-paper" "weight-paper" frame
        "You carry the smooth stone from the box and set it on the lower edge of the banner. The paper flutters once, then rests against the frame. Ivy tries a gentle puff of air and grins when the corner stays down. ‘I was going to hold it all afternoon,’ Hal says. ‘Your way leaves me a hand for my tea.’"
        "The visitor set the stone on the banner at the frame."
        :after #("hang-paper")
        :reveal #(#(stone frame))
        :pattern "set stone on ?thing")

      (Beat "frame-end" "frame-end" sam.id
        "Sam reads the welcome aloud, slowly enough for Lake to join in. ‘You even gave the wheel a blue rim,’ they say. Lake points out a tiny yellow bell painted beside it. Ivy asks if Sam heard her puff at the paper; Sam answers with a puff of their own. The stone holds, and the open banner stays on the frame."
        "Sam enjoyed the open welcome on the frame."
        :after #("weight-paper")
        :pattern "share the open welcome with ?thing")

      (Beat "choose-table" "choose-table" lake.id
        "Lake looks at the breeze and chooses the table. ‘I want Sam to come close and find the little bits,’ they say. Sam nods and stands the bicycle beside the grass. Ivy keeps her card in her hand, with its picture turned toward her coat. The banner remains on the box until someone folds and moves it."
        "Lake chose to fold the banner on the table."
        :after #("hear-sam")
        :group "welcome-choice"
        :pattern "choose the table with ?thing")

      (Beat "fold-paper" "fold-paper" table
        "You bring the banner from the box to the small table. Lake helps you fold the long ends inward, leaving the blue wheel on top. The paper makes a soft crackle under your fingers. Sam bends to see a tiny yellow bell beside the wheel. ‘I nearly missed that,’ they say. Ivy brings her card out from beside her coat."
        "The visitor folded the banner and moved it to the table."
        :after #("choose-table")
        :reveal #(#(banner table))
        :pattern "fold banner at ?thing")

      (Beat "draw-card" "draw-card" ivy.id
        "Ivy puts her small card beside the folded banner and shows Sam the marks she has drawn: four people, a wheel and a very large yellow bell. ‘That's the sound,’ she says, tapping the bell. Sam gives a bright little ring with their voice. Lake laughs and taps the bell on the banner, as if the two pictures can answer each other."
        "Ivy placed her drawn card beside the banner."
        :after #("fold-paper")
        :reveal #(#(card table))
        :pattern "show the small card with ?thing")

      (Beat "table-end" "table-end" sam.id
        "Sam rests a fingertip beside Ivy's yellow bell, without covering it. ‘I like having both pictures together,’ they say. Lake shows Sam the little painted spokes, one by one. Hal watches from the grass and says the pictures are easier to see close than he expected. The folded banner and the card remain side by side on the table."
        "Sam enjoyed the folded welcome and card together."
        :after #("draw-card")
        :pattern "share the close welcome with ?thing")

      (Beat "ivy-breeze" "ivy-breeze" ivy.id
        "Ivy holds up a finger to feel the air. ‘It came from there,’ she says, pointing along the lane. She saw the paper lift before Hal did, but her shout came just as it slipped. Hal thanks her for shouting anyway. Ivy tries another shout, much softer this time, and Lake says it sounds like a tiny animal with a very important idea."
        "Ivy described the breeze that caught the banner."
        :after #("clear-paper")
        :pattern "ask ?thing about the breeze")

      (Beat "hal-mistake" "hal-mistake" hal.id
        "Hal rubs a hand over his curls. ‘I thought a person could just step over the paper if it fell. Then I saw the passer stop, and Ivy told me to look at the whole width.’ He glances at Ivy. ‘She was quicker than I was.’ Ivy says, ‘I was nearer the ground.’ Hal gives her a small bow."
        "Hal acknowledged what Ivy noticed about the fallen paper."
        :after #("clear-paper")
        :pattern "ask ?thing about his mistake")

      (Beat "lake-about-sam" "lake-about-sam" lake.id
        "‘Sam can make a funny noise like a bicycle bell,’ Lake says. ‘Not a real bell. Just their voice.’ Lake cups both hands around their mouth and tries it, then starts to laugh halfway through. ‘I wanted to make something big enough to make them laugh too. But the little bell is my favorite part of the picture.’"
        "Lake described a sound Sam makes and a favorite part of the picture."
        :after #("lake-plan")
        :pattern "ask ?thing about sam")

      (Beat "hal-library" "hal-library" hal.id
        "Hal looks toward Cress Steps Library. ‘I work there, and Sam helps look after it too,’ he says. ‘Today I wanted to help with Lake's welcome instead of making Lake do it alone.’ He touches the edge of his satchel. ‘I brought the box and the frame. I didn't bring a plan for a sudden gust, though.’"
        "Hal explained his connection to the library and the welcome."
        :after #("clear-paper")
        :pattern "ask ?thing about the library")

      (Beat "sam-work" "sam-work" sam.id
        "‘I work at the bike shed,’ Sam tells you. ‘I like the moment a wheel starts to turn easily again. You can feel it before you hear it.’ They turn one hand in the air to show you. Lake makes a small circle with a finger too. ‘But I like coming back to my people even more,’ Sam adds."
        "Sam described something they enjoy about their work and about coming back."
        :after #("late-arrival")
        :pattern "ask ?thing about working on bikes")

      (Beat "sam-wheel" "sam-wheel" sam.id
        "Sam points to the bicycle they brought. ‘The wheel scraped when I turned it on the way here. I stopped to look, and that's why I was late.’ They do not say they have fixed it. ‘I can look more closely later. Right now I'd rather hear what Lake and Ivy have been making.’ Lake gives Ivy an excited glance."
        "Sam explained the delay without claiming to have fixed the wheel."
        :after #("late-arrival")
        :pattern "ask ?thing about the wheel")

      (Beat "ivy-witness" "ivy-witness" ivy.id
        "‘First the corner went up,’ Ivy says, raising her hand. ‘Then all of it went down.’ She spreads both arms wide to show how she saw the banner land earlier. ‘Hal looked surprised.’ Hal makes his surprised face again, with his mouth open, and Ivy laughs. She says the passer waited while they worked out what to do."
        "Ivy recalled seeing the banner fall and a passer wait."
        :after #("clear-paper")
        :pattern "ask ?thing what she saw")
      )
    :rooms [lane.id brae.id]
    :cast {sam.id brae.id lake.id lane.id ivy.id lane.id hal.id lane.id}
    :props {banner path path lane.id box lane.id frame lane.id table lane.id
            stone box card ivy.id bicycle sam.id}
    :local {
      banner (Entity "feature" "the welcome banner" #("banner" "paper")
               "A long paper banner with a blue wheel and painted words.")
      path (Entity "feature" "the paved walk" #("walk" "path")
             "The public walk runs along Cress Lane beside the grass.")
      box (Entity "feature" "the low box" #("box")
            "A low box on the grass, with room for the banner.")
      frame (Entity "feature" "the folding frame" #("frame")
              "A folding frame on the grass, large enough to show the banner.")
      table (Entity "feature" "the small table" #("table")
              "A small table on the grass, beside the box and frame.")
      stone (Entity "feature" "the smooth stone" #("stone")
              "A smooth stone, heavy enough to hold down a paper edge.")
      card (Entity "feature" "the small card" #("card")
             "Ivy's card has four people, a wheel and a large yellow bell.")
      bicycle (Entity "feature" "Sam's bicycle" #("bicycle" "bike")
                "A bicycle Sam brought; its wheel scraped on the way here.")}
    :fixtures [banner path box frame table stone card bicycle]
    :open-holders {path "on" box "on" frame "on" table "on"}
    :aliases {sam.id #("sam") lake.id #("lake") ivy.id #("ivy") hal.id #("hal")}
    :answers {"where is the banner" banner-place
              "is the path clear" path-state
              "where is sam" arrival-state
              "what is the welcome plan" choice-state
              "where is ivys card" card-place
              "what does sam want" sam-wish}
    :village v))

(setv common
  #("listen to ivy about the paper"
    "lift banner onto box"
    "hear ivy explain the path"
    "ask lake about the welcome"
    "wait with hal for sam"
    "hear sam on the welcome")
  frame-route
  #("choose the frame with lake"
    "hang banner on frame"
    "set stone on frame"
    "share the open welcome with sam")
  table-route
  #("choose the table with lake"
    "fold banner at table"
    "show the small card with ivy"
    "share the close welcome with sam")
  extras
  #("ask ivy about the breeze"
    "ask hal about his mistake"
    "ask lake about sam"
    "ask hal about the library"
    "ask sam about working on bikes"
    "ask sam about the wheel"
    "ask ivy what she saw"))

(setv walkthroughs
  {"frame-end" (+ common frame-route)
   "table-end" (+ common table-route)})

(setv optional-walkthroughs
  {"frame-end" (+ common extras frame-route)
   "table-end" (+ common extras table-route)})
