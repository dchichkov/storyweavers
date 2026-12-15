"An early invitation and a wet sheet on Willow Run."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      vik (v.fact "vik-crow")
      liv (v.fact "liv-aster")
      tara (v.fact "tara-crow")
      street (v.fact "willow-run")
      home (v.fact "kingfisher-25-willow-run")
      stall (v.fact "dock-tea-stall")
      board "early-welcome-board"
      table "early-welcome-table"
      patch "early-welcome-patch"
      sheet "early-welcome-sheet"
      border "early-welcome-border"
      strip "early-welcome-strip")

(assert (and (= (get vik.fields "pronouns") "he")
             (= (get liv.fields "pronouns") "she")
             (= (get tara.fields "pronouns") "she")))
(assert (in vik.id (tara.targets "parent")))
(assert (in liv.id (vik.targets "neighbor")))
(assert (and (= (street.attribute "access") "open")
             (= (get home.fields "access") "family")))
(assert (stall.allowed? "manage" vik.id))

(setv entry-room street.id
      anchor-facts #("vik-crow" "liv-aster" "tara-crow" "willow-run"
                     "kingfisher-25-willow-run" "dock-tea-stall"))

(defn paper-place [w]
  (at-item w sheet))

(defn border-place [w]
  (if (in "turn-back" w.story)
    (at-item w border)
    "The blue border is still part of the sheet."))

(defn invitation [w]
  (if (in "ask-meaning" w.story)
    "Vik meant Liv could come early and help make a welcome. His words did not say that clearly."
    "You have not yet asked Vik what he meant by his invitation."))

(defn liv-heard [w]
  (if (in "hear-liv" w.story)
    "Liv heard that she should come before tea. The words on the sheet made her think she had to wait."
    "Liv has not yet told you what she made of the invitation."))

(defn plan [w]
  (cond
    (in "make-strip" w.story)
      "Liv chose a separate strip. It is on the board; the wet sheet is on the table."
    (in "lift-front" w.story)
      "Liv chose a separate strip. The wet sheet is on the table, but the strip is not on the board yet."
    (in "choose-strip" w.story)
      "Liv chose to keep the blue side up and make a separate strip. The sheet has not moved yet."
    (in "letter-back" w.story)
      "Liv chose the back of the sheet. It is lettered on the board, and its torn border is on the patch."
    (in "turn-back" w.story)
      "Liv chose the back of the sheet. It is on the board; the blue border was torn off onto the patch."
    (in "choose-back" w.story)
      "Liv chose the back of the sheet. It has not moved yet."
    (in "discuss-welcome" w.story)
      "Liv can choose the back of the sheet or a separate strip. The sheet is still on the patch."
    (in "fall" w.story)
      "The sheet fell onto the wet patch. No new welcome has been chosen."
    True
      "The sheet is on the board. No new welcome has been chosen."))

(defn welcome [w]
  (cond
    (in "make-strip" w.story) "The new welcome is on the strip on the board."
    (in "letter-back" w.story) "The new welcome is on the back of the sheet on the board."
    (in "choose-strip" w.story) "The strip has been chosen, but the new welcome is not on the board yet."
    (in "choose-back" w.story) "The back has been chosen, but the new welcome has not been lettered yet."
    True "There is not yet a new welcome on the board."))

(defn liv-part [w]
  (cond
    (in "strip-end" w.story) "Liv is helping Tara welcome people beside the board."
    (in "back-end" w.story) "Liv is standing with Vik to welcome people beside the board."
    (in "discuss-welcome" w.story) "Liv wants to help make the welcome, not wait for tea."
    (in "hear-liv" w.story) "Liv came early, but thought she was supposed to wait."
    True "Liv has arrived early."))

(setv story-type
  (connected-story
    "Liv Before Tea"
    street.id
    "Liv is already on Willow Run, looking closely at a sheet on a board. In blue letters it says WAIT FOR TEA. ‘Oh,’ she says, with one hand still raised to wave. Vik's smile goes away. Tara, beside him, looks from the sheet to Liv. A breeze lifts one corner of the paper."
    "Find out what the invitation meant and help Liv make a welcome."
    {"back-end" #("welcome-on-back"
                   "Liv stays beside Vik at the board. Tara's blue border lies on the wet patch.")
     "strip-end" #("welcome-on-strip"
                    "Liv stays beside Tara at the board. The blue sheet rests on the table to dry.")}
    #(
      (Beat "hear-liv" "hear-liv" liv.id
        "‘I came before tea, like Vik said,’ Liv tells you. ‘Then I saw that. I thought I was meant to stand here until it was time.’ She gives the board a small, warm smile, but keeps her hands in her pockets. ‘I was hoping to help, actually. I don't mind being early. I mind being in the way.’"
        "Liv explained why she thought she had to wait."
        :pattern "listen to ?thing about arriving")

      (Beat "ask-meaning" "ask-meaning" vik.id
        "Vik rubs his chin. ‘I meant come early and help us welcome people. I should have said the help part.’ His low voice carries only as far as the board. He points to the blue words. ‘Those were for people passing before the tea was ready. I didn't think what they'd say to Liv.’ Liv lets out a breath."
        "Vik explained the invitation he had meant to give."
        :after #("hear-liv") :pattern "ask ?thing what he meant")

      (Beat "fall" "tip-board" tara.id
        "‘I'll turn it round,’ Tara says. She lifts one end of the board to reach the sheet. The paper slides before she can catch it and lands blue side down on a wet patch by the curb. ‘Oh, no. The ink!’ Vik steadies the board. Tara crouches near the sheet, her hand above it but not touching."
        "Tara tipped the board and the sheet fell onto the wet patch."
        :after #("ask-meaning") :reveal #(#(sheet patch))
        :pattern "help ?thing tip the board")

      (Beat "read-wet" "read-wet" liv.id
        "You crouch beside Liv. The blue has begun to run at one edge of the sheet. Liv points without touching it. ‘Tara made those little waves, didn't she? I saw them before it fell.’ Tara nods. The words are against the wet ground now. Liv looks at Vik. ‘I'd still like to help, if there's something useful to do.’"
        "Liv noticed the wet blue edge and offered to help."
        :after #("fall") :pattern "study the wet edge with ?thing")

      (Beat "tara-border" "ask-border" tara.id
        "Tara holds her thumb and finger apart. ‘The border took me a long time. I made each wave a little different.’ She looks at the wet edge and then at Liv. ‘I didn't mean that you had to wait. I thought the words would tell people tea wasn't ready.’ Her voice is soft, but she makes sure Liv can hear her."
        "Tara explained her border and the words she had lettered."
        :after #("read-wet") :pattern "ask ?thing about the blue waves")

      (Beat "test-edge" "test-edge" vik.id
        "You touch the dry corner with one fingertip. It lifts, but the wet edge stays against the patch. Vik kneels beside you. ‘The back looks dry enough to write on,’ he says. ‘Or we could leave the blue side up to dry and make something else for the board.’ He does not pull the sheet. Tara watches your finger come away."
        "You tested the dry corner without moving the sheet."
        :after #("tara-border") :pattern "test the dry corner with ?thing")

      (Beat "discuss-welcome" "discuss-welcome" liv.id
        "Liv looks between the board and the sheet. ‘A welcome now would be nice,’ she says. ‘We could use the dry back, or put the sheet on the table and make a separate strip.’ Vik offers his pencil. Tara wants her waves to survive, but she also wants Liv beside them. Liv asks you which way she should try."
        "Liv offered two ways to make a welcome."
        :after #("test-edge") :pattern "discuss the welcome with ?thing")

      (Beat "choose-back" "choose-back" liv.id
        "‘Let's use the back,’ you suggest. Liv nods. ‘Then people can read it as soon as we've written it.’ Tara offers to help turn the sheet, keeping her hands above the wet edge. Vik holds the pencil ready. Nobody has lifted the paper yet; the blue side is still against the patch."
        "Liv chose to use the back; the sheet is still on the patch."
        :after #("discuss-welcome") :group "welcome-choice"
        :pattern "choose the dry back with ?thing")

      (Beat "turn-back" "turn-back" tara.id
        "You lift the dry corner with Tara. As she eases the wet edge up, it catches on the patch and tears. A narrow piece with blue waves stays behind. ‘That's my border,’ she says. You set the rest of the sheet dry side up on the board. Liv looks at the torn piece. ‘I'm sorry. I didn't know it would catch.’"
        "The sheet moved to the board and its wet border was torn off."
        :after #("choose-back")
        :reveal #(#(sheet board) #(border patch))
        :pattern "turn the sheet with ?thing")

      (Beat "letter-back" "letter-back" tara.id
        "Tara takes Vik's pencil and makes a small mark on the dry back. You write COME EARLY beside it. Liv adds WELCOME, pressing the pencil down with care. The letters fill the space where the blue words cannot now be seen. Tara looks once more at the patch, then draws one new wave under the last word."
        "You, Tara and Liv lettered a welcome on the back."
        :after #("turn-back") :pattern "letter the back with ?thing")

      (Beat "back-end" "welcome-beside-vik" vik.id
        "Vik stands beside Liv and holds out his hand to the first person passing. ‘Come early,’ he reads, and Liv adds, ‘There's room for you.’ Tara stays near the board, looking at the new wave she drew. The torn blue border remains on the patch. Vik passes his pencil back to his pocket and gives Liv a quick smile."
        "Liv and Vik welcomed people beside the lettered back."
        :after #("letter-back") :pattern "welcome people beside ?thing")

      (Beat "choose-strip" "choose-strip" liv.id
        "‘Let's keep the blue side up to dry and make a strip,’ you suggest. Liv smiles. ‘Then we can still use Tara's sheet later.’ Vik says he has a narrow piece of paper in his pocket. Tara points to the table as a place for the wet sheet. No one has moved it or put the strip on the board yet."
        "Liv chose a separate strip; the sheet is still on the patch."
        :after #("discuss-welcome") :group "welcome-choice"
        :pattern "choose a separate strip with ?thing")

      (Beat "lift-front" "lift-front" tara.id
        "You and Tara lift the sheet by its dry corners, slowly enough to free the wet edge. You set it blue side up on the table. The border is still attached, though a little blue has run into the paper. Tara leans close. ‘The waves are there,’ she says. Liv moves her hand away so Tara can see them."
        "The blue sheet moved from the patch to the table."
        :after #("choose-strip") :reveal #(#(sheet table))
        :pattern "lift the blue sheet with ?thing")

      (Beat "make-strip" "make-strip" vik.id
        "Vik brings the narrow strip from his pocket and holds it on the board. You write COME EARLY. Liv adds WELCOME underneath, and Tara draws a blue wave in the space at the end. Vik leaves the strip on the board. The wet sheet stays on the table, where its old words and running blue edge can still be seen."
        "You and the others made a welcome on a strip on the board."
        :after #("lift-front") :reveal #(#(strip board))
        :pattern "make the welcome strip with ?thing")

      (Beat "strip-end" "welcome-beside-tara" tara.id
        "Tara stands beside Liv at the board. A passer slows, and Liv reads the strip aloud. ‘Come early. Welcome.’ Tara points to her little wave, then to the sheet drying on the table. ‘I made more of those.’ The passer bends to see. Vik stays close, with a smile for the two of them rather than calling anyone to wait."
        "Liv and Tara welcomed people beside the new strip."
        :after #("make-strip") :pattern "greet people beside ?thing")

      (Beat "liv-arrival" "ask-arrival" liv.id
        "‘I saw Vik's hand go up when I came round the bend,’ Liv says. ‘I thought he was waving me over. Then I read the sheet and wasn't sure if he meant later.’ She gives a short laugh. ‘I could have asked him at once. I was too busy trying to look as if I knew where to stand.’"
        "Liv described her arrival and her uncertainty."
        :after #("hear-liv") :pattern "ask ?thing about her arrival")

      (Beat "vik-stall" "ask-stall" vik.id
        "Vik says he helps manage the Dock Tea Stall. ‘I spend a fair bit of time thinking about tea and people waiting for it. Today I wanted to do something out here with Tara and Liv, too.’ He smiles at Tara. ‘I can make a sign about tea, it seems. Making the rest clear takes a bit more thought.’"
        "Vik spoke about the tea stall and his wish for a welcome."
        :after #("ask-meaning") :pattern "ask ?thing about the tea stall")

      (Beat "tara-words" "ask-words" tara.id
        "‘I chose big words so people could read them while walking,’ Tara says. ‘Dad said tea would be later, so I wrote that people should wait for it.’ She makes a square in the air with her fingers. ‘I didn't think the words might sound as if the people had to wait too. Liv heard something I didn't see.’"
        "Tara explained how she chose the first words."
        :after #("ask-meaning") :pattern "ask ?thing about her words")

      (Beat "liv-waves" "remember-waves" liv.id
        "Liv holds one finger in the air and draws a small wave. ‘I noticed Tara's blue line when I first arrived. One wave was taller than the next, and one had a little dot beside it.’ Tara smiles at that. ‘The dot was an accident,’ she says. ‘I liked it, so I left it there.’"
        "Liv remembered the blue waves she saw on arrival."
        :after #("read-wet") :pattern "ask ?thing what she noticed")

      (Beat "tara-pencil" "ask-pencil" tara.id
        "Tara holds out an imaginary pencil. ‘I like making the letters first and the small marks after,’ she says. ‘If I start with the waves, I never leave enough room for the words.’ Vik laughs quietly. Tara lifts her chin. ‘That happened once. It was still a good wave, even if the last word had to be small.’"
        "Tara described how she likes to make a sign."
        :after #("tara-border") :pattern "ask ?thing about making letters")

      (Beat "vik-guest" "ask-guest" vik.id
        "‘Liv is our neighbour,’ Vik says. ‘I asked her because I like having her here, not because I needed another pair of hands.’ He looks toward her. ‘Though she does have good ideas.’ Liv answers, ‘Then ask for them properly next time.’ Vik puts his hand over his heart. ‘I will try my best.’"
        "Vik said why he wanted Liv there."
        :after #("ask-meaning") :pattern "ask ?thing why he invited liv")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {vik.id street.id liv.id street.id tara.id street.id}
    :props {board street.id table street.id patch street.id
            sheet board border None strip None}
    :local {
      board (Entity "feature" "the welcome board" #("board")
              "A board beside the public path, with room for a sheet or a narrow strip.")
      table (Entity "feature" "the small table" #("table")
              "A small table beside the path, with a flat top.")
      patch (Entity "feature" "the wet patch" #("patch")
              "A damp patch beside the curb.")
      sheet (Entity "feature" "the blue sheet" #("sheet" "paper")
              "A sheet of paper with blue marks on one side.")
      border (Entity "feature" "the torn border" #("border")
               "A narrow piece of paper with blue waves on it.")
      strip (Entity "feature" "the welcome strip" #("strip")
              "A narrow strip of paper with room for a few words.")}
    :fixtures [board table patch sheet border strip]
    :open-holders {board "on" table "on" patch "on"}
    :aliases {vik.id #("vik") liv.id #("liv") tara.id #("tara")}
    :answers {"where is the paper" paper-place
              "where is the border" border-place
              "what did vik mean" invitation
              "what did liv hear" liv-heard
              "what is the plan" plan
              "where is the welcome" welcome
              "what is liv doing" liv-part}
    :village v))

(setv common
  #("listen to liv about arriving"
    "ask vik what he meant"
    "where is the paper"
    "help tara tip the board"
    "where is the paper"
    "study the wet edge with liv"
    "ask tara about the blue waves"
    "test the dry corner with vik"
    "discuss the welcome with liv"))

(setv walkthroughs
  {"back-end"
    (+ common
       #("where is the border"
         "choose the dry back with liv"
         "where is the paper"
         "turn the sheet with tara"
         "where is the paper"
         "where is the border"
         "letter the back with tara"
         "welcome people beside vik"))
   "strip-end"
    (+ common
       #("choose a separate strip with liv"
         "where is the paper"
         "lift the blue sheet with tara"
         "where is the paper"
         "make the welcome strip with vik"
         "where is the welcome"
         "greet people beside tara"))})

(setv optional-walkthroughs
  {"strip-end"
    (+ #("listen to liv about arriving"
         "ask liv about her arrival"
         "ask vik what he meant"
         "ask vik about the tea stall"
         "ask tara about her words"
         "ask vik why he invited liv"
         "where is the paper"
         "help tara tip the board"
         "where is the paper"
         "study the wet edge with liv"
         "ask liv what she noticed"
         "ask tara about the blue waves"
         "ask tara about making letters"
         "test the dry corner with vik"
         "discuss the welcome with liv")
       #("choose a separate strip with liv"
         "where is the paper"
         "lift the blue sheet with tara"
         "where is the paper"
         "make the welcome strip with vik"
         "where is the welcome"
         "greet people beside tara"))})
