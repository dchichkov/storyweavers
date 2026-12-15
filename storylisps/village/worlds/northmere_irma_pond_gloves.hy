"An afternoon picture and a pair of borrowed gloves."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "irma-pond-gloves")
      irma (v.fact "irma-pond")
      aled (v.fact "aled-pond")
      luka (v.fact "luka-pond")
      home (v.fact "northmere-27-basin-edge")
      street (v.fact "basin-edge"))

(assert (and (= (gloves.one "owner") irma.id)
             (gloves.allowed? "lend" irma.id)
             (gloves.allowed? "shift" irma.id)))
(assert (and (= (gloves.attribute "base") "wool")
             (= (gloves.attribute "hue") "brown")
             (= (gloves.attribute "loan") "ask")))
(assert (and (= (get irma.fields "pronouns") "she")
             (= (get aled.fields "pronouns") "he")
             (= (get luka.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in home.id (street.targets "buildings"))))

(setv entry-room street.id
      anchor-facts #("irma-pond-gloves" "irma-pond" "aled-pond"
                     "luka-pond" "northmere-27-basin-edge" "basin-edge")
      picture "pond-picture-sheet"
      tray "pond-picture-tray"
      box "pond-picture-box"
      frame "pond-picture-frame"
      cord "pond-picture-cord"
      stone "pond-picture-stone")

(defn picture-place [w]
  (at-item w picture))

(defn gloves-place [w]
  (at-item w gloves.id))

(defn cord-place [w]
  (at-item w cord))

(defn picture-side [w]
  (cond
    (in "read-picture" w.story)
      "The boat and red sun face out. Aled turned the picture back after Luka found the blank side."
    (in "turn-picture" w.story)
      "The blank side faces up. Luka turned the picture over, and the boat can't be seen."
    True
      "The boat and red sun are on the side facing up."))

(defn loan-state [w]
  (cond
    (in "return-after-frame" w.story)
      "Irma agreed to a little more time, and Aled has now returned her gloves."
    (in "return-now" w.story)
      "Aled returned the gloves to Irma."
    (in "settle-loan" w.story)
      "Irma agreed that Aled could keep the gloves until the picture was tied to the frame."
    (in "choose-more" w.story)
      "You asked Irma to consider more time. She hasn't agreed to it yet."
    (in "choose-return" w.story)
      "Aled plans to return the gloves now, but he hasn't handed them back yet."
    True
      "Irma lent Aled her gloves until she came out. He hasn't returned them."))

(defn plan-state [w]
  (cond
    (in "seat-picture" w.story)
      "The folded picture is on the box, low enough to stand without the frame."
    (in "crease-picture" w.story)
      "The picture has a folded base, but it is still on the tray."
    (in "fasten-picture" w.story)
      "The picture is tied high on the frame."
    (in "thread-cord" w.story)
      "The cord is on the frame, but the picture is still on the tray."
    (in "choose-return" w.story)
      "Aled chose to return the gloves. The picture hasn't been folded yet."
    (in "choose-more" w.story)
      "Irma is being asked for more time. The picture hasn't been tied up yet."
    True
      "The picture needs a way to stand where its boat can be seen."))

(defn mistake-state [w]
  (cond
    (in "read-picture" w.story)
      "Luka turned the picture over and found the blank side. Aled then turned the boat toward the path."
    (in "turn-picture" w.story)
      "Luka turned the picture over. The blank side is showing."
    True
      "Luka hasn't turned the picture over."))

(setv story-type
  (connected-story
    "Irma's Gloves and the Flying Boat"
    street.id
    "A paper boat flies across Basin Edge. Not a real boat: Luka's picture has slipped from its tray and landed on the paving, with a blue boat and a red sun facing the sky. Luka catches one corner with his boot. Aled has Irma's borrowed brown gloves, and Irma has just come out. He said he'd give them back when she did, but the picture still needs to stand up."
    "Help Luka make his picture stand, while Aled and Irma settle the loan of her gloves."
    {"fold-end" #("low-picture" "The picture stands low on its folded base. Irma has her gloves.")
     "frame-end" #("high-picture" "The picture is tied high on the frame. Irma has her gloves again.")}
    #(
      (Beat "steady-picture" "steady-picture" luka.id
        "You catch the other corner before the breeze can lift it. Luka slides his boot away and helps you set the sheet back on the shallow tray. The blue boat is still facing up. ‘I thought it would stay there,’ he says, watching the edge lift and settle. The tray's lip holds the paper for the moment, but it doesn't make a picture stand."
        "You and Luka moved the picture from the paving onto the tray."
        :reveal #(#(picture tray))
        :pattern "steady the sheet with ?thing")

      (Beat "turn-picture" "turn-picture" luka.id
        "Luka thinks the sheet might stand better with its other side against the tray. He asks you to help him turn it. Together you lift and turn the paper, and he lets go with a pleased little nod. Then he looks down. ‘Oh. That's the back.’ The blank side faces up, and his boat has disappeared from view."
        "Luka turned the picture over and exposed its blank back."
        :after #("steady-picture")
        :pattern "turn the sheet with ?thing")

      (Beat "read-picture" "read-picture" aled.id
        "Aled bends beside the tray. ‘The boat hasn't gone anywhere,’ he says, and turns the sheet back with you. Blue paint and the red sun come into view again. Luka laughs, then presses a finger against the tray's lip. He wants people on the path to see that side, not the blank one. Aled lets him choose which way the boat should face."
        "Aled helped turn the picture back to its painted side."
        :after #("turn-picture")
        :pattern "find the boat with ?thing")

      (Beat "hear-time" "hear-time" irma.id
        "Irma holds out a hand to feel the cool air. ‘I lent Aled my gloves until I came out,’ she says softly. ‘I want them for my walk, but I haven't started yet.’ Aled looks at his hands. He borrowed the wool pair to keep warm while he worked on Luka's picture. He has not finished the job, and the time he promised has arrived."
        "Irma explained when the borrowed gloves were due."
        :after #("read-picture")
        :pattern "hear the loan time from ?thing")

      (Beat "test-breeze" "test-breeze" luka.id
        "You hold your hand above the tray. A puff of air lifts the paper's edge against your fingers. Luka points to the little frame beside the box. ‘Up there, the boat would be high!’ he says. Then he crouches by the box and squints. ‘It could be low, too, if it stood on its own.’ He tries both views without moving the sheet."
        "You and Luka found two possible heights for the picture."
        :after #("hear-time")
        :pattern "feel the breeze with ?thing")

      (Beat "compare-plans" "compare-plans" aled.id
        "Aled takes a length of cord from the tray and lays it straight again. ‘I could tie the picture to the frame if my hands stay warm,’ he says. ‘Or I could give the gloves back now, and you and Luka could fold a base for it on the box.’ Irma listens. Luka likes the high frame, but he likes seeing the boat more."
        "Aled described a tied frame and a folded base."
        :after #("test-breeze")
        :pattern "compare the picture plans with ?thing")

      (Beat "choose-return" "choose-return" aled.id
        "You suggest returning the gloves now and making a base from the paper. Aled nods at Irma. ‘That's what I said I'd do. We'll find another way to make the boat stand.’ Luka puts a hand beside the tray, ready to help with the fold. Aled still has the gloves; he has not handed them to Irma yet."
        "Aled chose to return the gloves before the picture was finished."
        :after #("compare-plans")
        :group "picture-choice"
        :pattern "choose the folded base with ?thing")

      (Beat "return-now" "return-now" aled.id
        "Aled pulls off the brown wool gloves and passes the pair to Irma. She takes them in one hand and smiles at him. ‘Thank you. I'll have these when I start.’ His bare fingers curl in the cool air. He looks toward the tray, then gives Luka room beside it. The picture still lies flat; returning the gloves hasn't folded it."
        "Aled returned Irma's gloves to her."
        :after #("choose-return")
        :reveal #(#(gloves.id irma.id))
        :pattern "return the gloves with ?thing")

      (Beat "crease-picture" "crease-picture" luka.id
        "You show Luka how to turn the bottom edge back. He holds the boat clear while you press a straight crease, then presses the other end with his thumb. The paper makes a crisp sound. Aled watches with his hands tucked into his sleeves. Luka lifts the folded edge a little: the boat can face out, and the new base can rest behind it."
        "You and Luka folded a base into the picture."
        :after #("return-now")
        :pattern "crease the base with ?thing")

      (Beat "seat-picture" "seat-picture" luka.id
        "You and Luka lift the folded sheet from the tray and set its base on the box. Luka lets go one finger at a time. The picture leans, then stands, the painted boat facing the path. It is much lower than the frame. ‘You have to come close,’ he says, and crouches until his eyes are level with the red sun."
        "You and Luka moved the folded picture onto the box."
        :after #("crease-picture")
        :reveal #(#(picture box))
        :pattern "seat the folded sheet with ?thing")

      (Beat "weight-fold" "weight-fold" aled.id
        "Aled notices the folded base lifting at one end. You take the small stone from the tray and set it on the base, clear of the blue paint. The paper settles against the box. He steps back, then takes a slow step past it. ‘I can see the boat from here,’ he says. Luka asks him to come close enough to see the red sun as well."
        "You weighted the folded base with the stone."
        :after #("seat-picture")
        :reveal #(#(stone picture))
        :pattern "weight the folded base with ?thing")

      (Beat "fold-end" "finish-fold" luka.id
        "Luka crouches beside his low picture and invites you to see it from his height. The boat seems almost ready to leave the paper. ‘I like the little place behind it,’ he says, pointing to the folded base. Irma slips her gloves into her pocket for her walk. Aled looks at the crease and asks Luka to show him how you made it."
        "Luka's weighted picture stands on the box."
        :after #("weight-fold")
        :pattern "finish the low picture with ?thing")

      (Beat "choose-more" "choose-more" irma.id
        "You ask Irma whether she would consider giving Aled a little more time with the gloves. She looks from his hands to Luka's frame. ‘Perhaps,’ she says. ‘Tell me how much more work there is first.’ Aled stops reaching for the cord. He still has the gloves, but your question has not changed the time of the loan."
        "You asked Irma to consider more time; she has not agreed yet."
        :after #("compare-plans")
        :group "picture-choice"
        :pattern "ask for more loan time from ?thing")

      (Beat "settle-loan" "settle-loan" irma.id
        "Aled says he needs time to thread the cord and tie the sheet to the frame. Irma considers the short walk she has planned. ‘All right. Keep them until the picture is tied, then give them back to me.’ Aled thanks her. Luka grins at the frame, and Irma asks you to help him hold the cord where Aled can reach it."
        "Irma agreed to lend the gloves until the picture was tied."
        :after #("choose-more")
        :pattern "settle the later return with ?thing")

      (Beat "warm-hands" "warm-hands" aled.id
        "Aled pulls the borrowed gloves snug over his fingers. The brown wool is plain, with gray trim at the wrists. He opens and closes his hands and picks up one end of the cord. ‘That's better,’ he says quietly. Irma watches him without hurrying. The sheet is still on the tray; a warm pair of hands has not put it on the frame."
        "Aled made his hands ready for tying."
        :after #("settle-loan")
        :pattern "ready the tying hands with ?thing")

      (Beat "thread-cord" "thread-cord" luka.id
        "You lift the cord from the tray and pass one end around the frame while Luka holds the other. The cord catches for a moment at a corner; he eases it free rather than pulling hard. Together you leave both ends hanging where Aled can reach them. Luka steps back to see the space for his picture. The sheet remains on the tray."
        "You and Luka moved the cord from the tray to the frame."
        :after #("warm-hands")
        :reveal #(#(cord frame))
        :pattern "thread the cord with ?thing")

      (Beat "fasten-picture" "fasten-picture" aled.id
        "You lift the picture from the tray and hold it against the frame, boat facing the path. Aled loops the cord around the paper and frame, then ties it while Luka holds the lower edge. When you let go, the sheet stays high above the box. Aled gives the knot a gentle tug. Irma opens her hand for the gloves, and he nods."
        "You and Aled fastened the picture high on the frame."
        :after #("thread-cord")
        :reveal #(#(picture frame))
        :pattern "fasten the sheet with ?thing")

      (Beat "return-after-frame" "return-after-frame" aled.id
        "Aled takes off the gloves and places them in Irma's waiting hand. She rubs the wool with her thumb and slips the pair into her pocket. ‘Just enough time,’ she says. Luka walks past the frame and looks up at his boat. Aled looks where Luka is looking, then turns back to thank Irma for changing the time they had agreed."
        "Aled returned the gloves after tying the picture."
        :after #("fasten-picture")
        :reveal #(#(gloves.id irma.id))
        :pattern "return the warm gloves with ?thing")

      (Beat "frame-end" "finish-frame" luka.id
        "Luka takes a few steps along the path, looking back at the picture. ‘The boat's up high,’ he says, and waves to the red sun. The cord holds the sheet against the frame. Irma is ready to start her walk with her gloves in her pocket; Aled stays beside Luka, who wants to see how far away the boat can still be seen."
        "Luka's picture remains tied high on the frame."
        :after #("return-after-frame")
        :pattern "finish the high picture with ?thing")

      (Beat "wool-talk" "ask-wool" irma.id
        "Irma touches the gray trim at her cuff and smiles at the question. ‘The gloves are brown wool, plain on both sides. They keep my hands warm, and they're easy for me to find.’ She says she likes to know who has them when she lends them. Her voice is soft, but Luka hears and stops to listen before returning his attention to the picture."
        "Irma described her wool gloves."
        :pattern "ask ?thing about the wool")

      (Beat "boat-talk" "ask-boat" luka.id
        "Luka points to the blue boat in his picture. ‘The sun is red because I wanted it red,’ he says. ‘It doesn't have to be the color you expect.’ He has left a wide white space around the boat. He tells you he wants a person walking past to find the little blue shape before noticing how much paper is around it."
        "Luka described the boat and sun he painted."
        :pattern "ask ?thing about the boat")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {irma.id street.id aled.id street.id luka.id street.id}
    :props {gloves.id aled.id
            picture street.id
            tray street.id
            box street.id
            frame street.id
            cord tray
            stone tray}
    :local {picture (Entity "feature" "the picture" #("picture" "sheet")
                      "A sheet of paper with a blue boat and a red sun on one side.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with a lip around its edge.")
            box (Entity "feature" "the small box" #("box")
                  "A small box with a flat top.")
            frame (Entity "feature" "the standing frame" #("frame")
                    "A light frame standing beside the box.")
            cord (Entity "feature" "the cord" #("cord")
                   "A length of cord for tying the picture.")
            stone (Entity "feature" "the small stone" #("stone")
                    "A small, smooth stone.")}
    :fixtures [gloves.id picture tray box frame cord stone]
    :open-holders {tray "on" box "on" frame "on" picture "on"}
    :aliases {irma.id #("irma") aled.id #("aled") luka.id #("luka")
              gloves.id #("gloves")}
    :answers {"where is the picture" picture-place
              "where are the gloves" gloves-place
              "where is the cord" cord-place
              "what side is up" picture-side
              "what has irma agreed" loan-state
              "what is the picture plan" plan-state
              "what happened when luka turned the picture" mistake-state}
    :village v))

(setv common
  #("steady the sheet with luka"
    "where is the picture"
    "what side is up"
    "turn the sheet with luka"
    "what side is up"
    "find the boat with aled"
    "what side is up"
    "hear the loan time from irma"
    "what has irma agreed"
    "where are the gloves"
    "feel the breeze with luka"
    "compare the picture plans with aled"))

(setv walkthroughs
  {"fold-end"
   (+ common
      #("choose the folded base with aled"
        "what is the picture plan"
        "what has irma agreed"
        "return the gloves with aled"
        "where are the gloves"
        "what has irma agreed"
        "crease the base with luka"
        "what is the picture plan"
        "where is the picture"
        "seat the folded sheet with luka"
        "where is the picture"
        "weight the folded base with aled"
        "finish the low picture with luka"))
   "frame-end"
   (+ common
      #("ask for more loan time from irma"
        "what has irma agreed"
        "settle the later return with irma"
        "what has irma agreed"
        "ready the tying hands with aled"
        "where is the cord"
        "thread the cord with luka"
        "where is the cord"
        "where is the picture"
        "fasten the sheet with aled"
        "where is the picture"
        "where are the gloves"
        "return the warm gloves with aled"
        "where are the gloves"
        "what has irma agreed"
        "finish the high picture with luka"))})

(setv optional-common
  (+ common
     #("ask irma about the wool"
       "ask luka about the boat"
       "what happened when luka turned the picture")))

(setv optional-walkthroughs
  {"fold-end"
   (+ optional-common
      #("choose the folded base with aled"
        "return the gloves with aled"
        "where are the gloves"
        "crease the base with luka"
        "seat the folded sheet with luka"
        "where is the picture"
        "weight the folded base with aled"
        "what is the picture plan"
        "finish the low picture with luka"))
   "frame-end"
   (+ optional-common
      #("ask for more loan time from irma"
        "settle the later return with irma"
        "ready the tying hands with aled"
        "thread the cord with luka"
        "where is the cord"
        "fasten the sheet with aled"
        "what is the picture plan"
        "return the warm gloves with aled"
        "what has irma agreed"
        "finish the high picture with luka"))})
