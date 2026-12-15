"A scrape at the door gives Lena and Ivy a new way to rehearse."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "fernwick-21-fern-road-doormat")
      home (v.fact "fernwick-21-fern-road")
      road (v.fact "fern-road")
      hal (v.fact "hal-amin")
      lena (v.fact "lena-amin")
      ivy (v.fact "ivy-amin"))

(assert (and (= (mat.one "owner") home.id)
             (= (mat.one "kept-at") home.id)
             (= (mat.attribute "base") "coir")))
(assert (= (get home.fields "access") "family"))
(assert (= (road.attribute "access") "open"))
(assert (in home.id (road.targets "buildings")))
(assert (and (= (get hal.fields "pronouns") "he")
             (= (get lena.fields "pronouns") "she")
             (= (get ivy.fields "pronouns") "she")))

(setv entry-room road.id
      anchor-facts #("fernwick-21-fern-road-doormat"
                     "fernwick-21-fern-road"
                     "fern-road"
                     "hal-amin"
                     "lena-amin"
                     "ivy-amin")
      card "scrape-rehearsal-card"
      tray "scrape-rehearsal-tray"
      board "scrape-rehearsal-board"
      tin "scrape-rehearsal-tin")

(defn card-place [w]
  (cond
    (= (.get w.positions card) ivy.id)
      "Ivy has the rehearsal card. She has not set it out yet."
    (and (= (.get w.positions card) tray)
         (= (.get w.positions tin) tray))
      "The rehearsal card is on the tray, under the tin. Its words are covered."
    (= (.get w.positions card) tray)
      "The rehearsal card is on the tray, with its words visible."
    (= (.get w.positions card) board)
      "The rehearsal card is on the board, with its words visible."
    True (at-item w card)))

(defn tin-place [w]
  (at-item w tin))

(defn scrape-source [w]
  (if (in "source" w.story)
    "Hal says the first scrape came from his boot on the coir doormat inside the door. The mat stayed where it was."
    "The first scrape came from the direction of the door. Hal has not yet said what made it."))

(defn listening-state [w]
  (cond
    (in "soft-line" w.story)
      "Lena tried the soft line while Ivy made the sound. One word was hard to hear."
    (in "read-line" w.story)
      "Lena read the line from the card on the board. Ivy waited for her cue."
    (in "catch-line" w.story)
      "You heard that Lena's last word was hard to catch beside the scratch."
    (in "scratch" w.story)
      "Ivy has tried a scratch on the card. Lena has not yet tried her line with it."
    True "Lena and Ivy have not yet tried the card sound with the line."))

(defn choice-state [w]
  (cond
    (in "sound-end" w.story)
      "Ivy's sound comes during Lena's line. The tin covers the card, and Lena has changed one word."
    (in "quiet-end" w.story)
      "Lena's card is visible on the board. Ivy makes her sound after the line."
    (in "sound-choice" w.story)
      "Ivy's plan puts the sound during the line. The choice itself has not moved the tin."
    (in "quiet-choice" w.story)
      "Lena's plan gives the line a quiet space. The choice itself has not moved the card."
    (in "plans" w.story)
      "Ivy wants the sound during the line. Lena wants a quiet space for the words."
    True "The two plans have not yet been set out."))

(defn cost-state [w]
  (cond
    (in "soft-line" w.story)
      "The tin covers the words, and the sound made one of Lena's words hard to hear. Lena found another way to say it."
    (and (= (.get w.positions tin) tray)
         (= (.get w.positions card) tray))
      "The tin covers the card. Lena cannot read the words from where she stands."
    (in "quiet-choice" w.story)
      "Ivy must wait until the line is done for her sound. The card can stay visible."
    (in "sound-choice" w.story)
      "Ivy's plan has been chosen, but the tin has not yet been set on the tray."
    True "No plan has yet made a cost clear."))

(setv story-type
  (connected-story
    "Ivy Keeps the Scrape"
    road.id
    "A long, dry scrape comes from the door at 21 Fern Road. Lena stops in the middle of a line. Ivy makes the sound again with her mouth: ‘Rasp!’ Hal comes down the front path with a smile for both of them. On the pavement are a small tray, a board and a tin. Lena wants her words heard; Ivy wants that sound in their rehearsal."
    "Help Lena and Ivy make a place for the scrape in their rehearsal."
    {"sound-end" #("sound-during-line"
                    "The tin stays over the card while Ivy makes the scrape during Lena's changed line.")
     "quiet-end" #("sound-after-line"
                    "The card stays visible on the board, and Ivy makes the scrape after Lena's line.")}
    #((Beat "hear-line" "hear-line" lena.id
        "‘The little boat came home,’ Lena says, starting again. Ivy makes a soft ‘rasp’ before Lena reaches the last word. Lena stops with her mouth still open. ‘I liked the boat,’ Ivy says. ‘I liked the sound too.’ Lena looks at you. ‘Did you hear home, or did you hear her?’ Hal waits beside them, listening."
        "Lena's line was interrupted by Ivy's sound."
        :pattern "hear the line with ?thing")
      (Beat "source" "source" hal.id
        "Hal points back toward the door. ‘That was my boot on our doormat. I wiped my feet before I came out.’ He makes a short scrape with one boot on the pavement, but it sounds sharper. ‘The mat is coir. It stayed on the floor inside; the boot did the moving.’ Ivy grins. ‘Your boot said the boat was coming!’"
        "Hal identified the first scrape."
        :after #("hear-line")
        :pattern "trace the scrape with ?thing")
      (Beat "set-card" "set-card" ivy.id
        "You invite Ivy to set out the card she has been holding. She lays it face up on the little tray, smoothing one corner with her palm. ‘The words live here,’ she says. Lena points to the last line without taking the card. Hal crouches beside the tray, and the three of you can see the dark writing in the soft light."
        "Ivy set the rehearsal card face up on the tray."
        :after #("source")
        :reveal #(#(card tray))
        :pattern "invite ?thing to set out the card")
      (Beat "scratch" "scratch" ivy.id
        "Ivy draws a fingernail lightly along the edge of the card. ‘Rasp,’ she says, making her voice follow the small dry sound. Hal tries it with his mouth and makes a short cough instead. Ivy laughs so hard that she has to start again. Lena waits, then asks her to keep the card flat so the writing can still be read."
        "Ivy tried a scratch and a voice sound beside the card."
        :after #("set-card")
        :pattern "try the scratch with ?thing")
      (Beat "catch-line" "catch-line" lena.id
        "At your nod, Lena says the boat line while Ivy makes the scratch. The first words are clear. At the end, the sound and Lena's low voice meet, and you cannot be sure whether she said ‘home’ or ‘comb.’ ‘Home,’ Lena says, a little louder. Ivy looks at the card. ‘I didn't mean to eat the word.’"
        "The scratch made Lena's last word hard to hear."
        :after #("scratch")
        :pattern "test the words with ?thing")
      (Beat "plans" "plans" hal.id
        "Hal taps the pavement beside the tin. ‘We could let the scrape come during the line, or give the words a space before it.’ Ivy points to the tin. ‘During! The boat is moving then.’ Lena points to the board. ‘After. I want to see my words and say them without a sound on top.’ Hal asks you to help them choose."
        "Hal put the two rehearsal plans side by side."
        :after #("catch-line")
        :pattern "weigh the plans with ?thing")
      (Beat "cue" "cue" lena.id
        "You ask Lena for a sign everyone can follow. She lifts one finger, then lowers it. Ivy watches the finger and makes no sound until it moves. ‘That can mean now,’ Lena says. Ivy tries the sign herself, lifting her whole hand instead. Hal watches both versions and says the bigger sign is easier for him to see."
        "Lena and Ivy tried a visible cue."
        :after #("plans")
        :pattern "find a cue with ?thing")
      (Beat "sound-choice" "sound-choice" ivy.id
        "You choose Ivy's plan: the scrape can come while Lena speaks. Ivy gives a quick bow to the tin. ‘It can be the boat on the water.’ Lena is willing to try, though she wants to know whether her words will still reach you. Nothing has been moved yet. Hal asks Ivy where she wants the tin."
        "The sound during the line was chosen; the tin has not moved."
        :after #("cue")
        :group "scrape-choice"
        :pattern "choose the moving boat with ?thing")
      (Beat "cover-card" "cover-card" ivy.id
        "At your invitation, Ivy sets the tin on the tray, over the card. She rubs a finger along its side: the sound is low and rough, much closer to Hal's boot on the mat. ‘There!’ she says. Lena leans forward. The tin hides the writing beneath it. Ivy had wanted a good sound, not a covered card, and her smile disappears."
        "Ivy placed the tin over the card, covering its words."
        :after #("sound-choice")
        :reveal #(#(tin tray))
        :pattern "set the sound tin with ?thing")
      (Beat "covered-words" "covered-words" lena.id
        "Lena bends to see around the tin, but the last line is under its base. ‘I thought I knew it,’ she says. She tries once and stops at ‘boat.’ Ivy lifts a finger from the tin. ‘Sorry. I only listened to the sound.’ Lena shakes her head. ‘Let's see what I can say without reading it.’"
        "Lena discovered that the tin covers the line she meant to read."
        :after #("cover-card")
        :pattern "find the covered words with ?thing")
      (Beat "soft-line" "soft-line" lena.id
        "You listen as Lena tries the line from memory and Ivy rubs the tin. The sound is lovely and low, but the last word is hard to hear again. Lena thinks for a moment. ‘The little boat is here,’ she says, giving each word room. Ivy repeats the sound, and this time you catch ‘here’ even while it goes on."
        "Lena changed the last word so it could be heard with the sound."
        :after #("covered-words")
        :pattern "shape the line with ?thing")
      (Beat "sound-end" "sound-end" ivy.id
        "Ivy watches Lena's raised hand. When it drops, Lena begins and Ivy rubs the tin through the line. Hal listens with his eyes on them, not on the covered card. ‘Here,’ he says with Lena at the end. Ivy lets the sound stop. She leaves the tin where it is, and Lena smiles at the word they could all hear."
        "Ivy made the sound during Lena's changed line."
        :after #("soft-line")
        :pattern "play the moving boat with ?thing")
      (Beat "quiet-choice" "quiet-choice" lena.id
        "You choose Lena's plan: the line gets a quiet space, and Ivy's sound comes afterward. Ivy's hand hovers over the tin. ‘I have to wait?’ she asks. Lena nods. ‘Only until I finish.’ Ivy looks at the board, then gives a slow nod of her own. The card is still on the tray; choosing has not moved it."
        "The quiet space was chosen; the card has not moved."
        :after #("cue")
        :group "scrape-choice"
        :pattern "choose the quiet line with ?thing")
      (Beat "move-card" "move-card" lena.id
        "You help Lena slide the card from the tray onto the board. The board is broad enough for it to lie flat, and the last line is clear in front of her. Ivy leaves the tin on the pavement. She puts both hands behind her back and watches Lena's face. Hal moves his head to see the card from beside you."
        "Lena and the visitor moved the card onto the board."
        :after #("quiet-choice")
        :reveal #(#(card board))
        :pattern "slide the card across with ?thing")
      (Beat "read-line" "read-line" lena.id
        "Lena reads from the card: ‘The little boat came home.’ No scratch crosses the last word. Ivy opens her mouth at ‘boat,’ then closes it when Lena's hand is still raised. ‘I nearly did it early,’ she says. Lena laughs. ‘I nearly forgot my hand.’ She tries the line again, and you hear every word."
        "Lena read the line clearly while Ivy held the sound."
        :after #("move-card")
        :pattern "read the boat line with ?thing")
      (Beat "wait-cue" "wait-cue" ivy.id
        "You watch Ivy's hands as Lena speaks once more. The waiting seems long to Ivy; she rocks on her boots and watches the raised hand. At the end Lena drops it. Ivy rubs the side of the tin, then adds her own bright ‘rasp.’ Hal turns toward the sound as though the boat has just reached the shore."
        "Ivy waited for the cue before making her sound."
        :after #("read-line")
        :pattern "wait for the sign with ?thing")
      (Beat "quiet-end" "quiet-end" hal.id
        "Hal asks for the line once more. Lena reads from the board, and Ivy waits, her lips pressed together. The hand drops; the scrape follows. ‘I heard the boat come home before I heard the water,’ Hal says. Ivy makes one small extra sound and grins. The card stays open on the board, and the tin stays beside the tray."
        "The clear line was followed by Ivy's sound."
        :after #("wait-cue")
        :pattern "hear the boat arrive with ?thing")
      (Beat "mat-memory" "mat-memory" hal.id
        "Hal remembers the scrape at the door. ‘It was one long wipe, then a little one with the other boot. I didn't know anyone was listening.’ He rubs his palms together to give you the shape of the sound. ‘This is not quite it. The mat had a dry, rough voice when my boot went across it.’"
        "Hal described the two boot sounds he made earlier."
        :after #("source")
        :pattern "ask ?thing about the first scrape")
      (Beat "boat-memory" "boat-memory" ivy.id
        "Ivy tells you what she heard when Lena first spoke. ‘Boat, then rasp, then a little bit of a word.’ She puts her hands around her ears and makes the sound very small. ‘I want people to hear the boat too. I just like making it move.’ She gives her hands a gentle push through the air."
        "Ivy described what she heard in the first line."
        :after #("catch-line")
        :pattern "ask ?thing what she heard")
      (Beat "word-memory" "word-memory" lena.id
        "Lena tells you why she picked the word home. ‘The boat has been out all day. I wanted it to have somewhere to come back to.’ She draws a small curve in the air with one finger. ‘I don't need a big voice for that. I do need the person listening to hear the end.’"
        "Lena explained why the end of her line matters to her."
        :after #("catch-line")
        :pattern "ask ?thing about the boat")
      (Beat "cue-memory" "cue-memory" hal.id
        "Hal shows you the sign Lena and Ivy tried: first one raised finger, then Ivy's whole hand. ‘I could see the hand more easily,’ he says. He holds his own hand up and lets it fall. ‘It gives the person making the sound something to watch, even when the words are taking all the listener's attention.’"
        "Hal described the cue they tried earlier."
        :after #("cue")
        :pattern "ask ?thing about the sign"))
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {hal.id road.id lena.id road.id ivy.id road.id}
    :props {mat.id home.id
            card ivy.id
            tray road.id
            board road.id
            tin road.id}
    :local {card (Entity "feature" "the rehearsal card" #("card")
                   "A small card with Lena's boat line written on it.")
            tray (Entity "feature" "the little tray" #("tray")
                   "A shallow tray with room for the card and the tin.")
            board (Entity "feature" "the broad board" #("board")
                    "A flat board with room for the rehearsal card.")
            tin (Entity "feature" "the sound tin" #("tin")
                  "A small tin with a rough side that makes a low sound when rubbed.")}
    :fixtures [mat.id card tray board tin]
    :open-holders {tray "on" board "on"}
    :holder-covers {tray tin}
    :aliases {hal.id #("hal")
              lena.id #("lena")
              ivy.id #("ivy")
              mat.id #("doormat" "mat")}
    :answers {"where is the card" card-place
              "where is the tin" tin-place
              "what made the first scrape" scrape-source
              "what happened to the line" listening-state
              "what plan did they choose" choice-state
              "what did the plan cost" cost-state}
    :village v))

(setv common
  #("hear the line with lena"
    "trace the scrape with hal"
    "where is the card"
    "invite ivy to set out the card"
    "where is the card"
    "try the scratch with ivy"
    "test the words with lena"
    "weigh the plans with hal"
    "find a cue with lena"))

(setv walkthroughs
  {"sound-end"
   (+ common
      #("choose the moving boat with ivy"
        "where is the tin"
        "where is the card"
        "set the sound tin with ivy"
        "where is the tin"
        "where is the card"
        "find the covered words with lena"
        "shape the line with lena"
        "play the moving boat with ivy"))
   "quiet-end"
   (+ common
      #("choose the quiet line with lena"
        "where is the card"
        "slide the card across with lena"
        "where is the card"
        "read the boat line with lena"
        "wait for the sign with ivy"
        "hear the boat arrive with hal"))})

(setv optional-walkthroughs
  {"sound-end"
   (+ common
      #("ask hal about the first scrape"
        "ask ivy what she heard"
        "ask lena about the boat"
        "ask hal about the sign"
        "choose the moving boat with ivy"
        "what did the plan cost"
        "where is the tin"
        "where is the card"
        "set the sound tin with ivy"
        "where is the tin"
        "where is the card"
        "what did the plan cost"
        "find the covered words with lena"
        "shape the line with lena"
        "what happened to the line"
        "play the moving boat with ivy"))
   "quiet-end"
   (+ common
      #("ask hal about the first scrape"
        "ask ivy what she heard"
        "choose the quiet line with lena"
        "where is the card"
        "slide the card across with lena"
        "where is the card"
        "read the boat line with lena"
        "wait for the sign with ivy"
        "ask lena about the boat"
        "ask hal about the sign"
        "what did the plan cost"
        "hear the boat arrive with hal"))})
