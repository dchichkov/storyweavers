"An unsteady word and a pencil on Long Paddock."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "aki-kish-pencil")
      aki (v.fact "aki-kish")
      hana (v.fact "hana-kish")
      pio (v.fact "pio-kish")
      home (v.fact "hazelcross-25-long-paddock")
      road (v.fact "long-paddock")
      card "pencil-rumor-card"
      patch "pencil-rumor-patch"
      stop "pencil-rumor-stop"
      tray "pencil-rumor-tray"
      entry-room road.id
      anchor-facts #("aki-kish-pencil" "aki-kish" "hana-kish" "pio-kish"
                     "hazelcross-25-long-paddock" "long-paddock"))

(assert (and (= (pencil.one "owner") aki.id)
             (= (pencil.one "kept-at") home.id)))
(assert (and (= (pencil.attribute "base") "wood")
             (= (pencil.attribute "state") "ready")
             (pencil.allowed? "shift" aki.id)))
(assert (and (= (get aki.fields "pronouns") "they")
             (= (get hana.fields "pronouns") "she")
             (= (get pio.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (= (road.attribute "access") "open"))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn pio-saw [w]
  (if (.get w.story "trace-pio")
    "Pio saw a gray pencil through the window. He could not see its end; he did not say it could not write."
    "Pio has not yet said what he saw."))

(defn hana-heard [w]
  (cond
    (.get w.story "trace-hana")
    "Hana heard Pio say he could not see a point. She turned that into a claim that the pencil had no point."
    (.get w.story "hear-hana")
    "Hana has repeated a claim about the pencil, but has not yet followed the words she heard back to their source."
    True "Hana has not yet explained her shout."))

(defn prediction [w]
  (cond
    (.get w.story "guess-roll") "You predicted that the pencil would roll when the card was tipped."
    (.get w.story "guess-still") "You predicted that the pencil would stay when the card was tipped."
    True "You have not predicted what the pencil will do on the tipped card."))

(defn test-result [w]
  (if (or (.get w.story "roll-test") (.get w.story "still-test"))
    "When you tipped the card, the pencil rolled down to the patch and stopped against the block."
    "The tipped card has not yet been tested."))

(defn writing-result [w]
  (cond
    (.get w.story "tray-end") "Aki made a short line with the pencil and returned it to the tray."
    (.get w.story "hand-end") "Aki made a short line with the pencil and kept it in their hand."
    True "Aki has not yet made a line in this test."))

(setv story-type
  (connected-story
    "A Point in the Window"
    road.id
    "Hana's shout cuts across Long Paddock: ‘Aki's pencil has no point! It can't write!’ Aki stops beside a dry patch of paving. Pio turns back toward them, his hand still raised from a wave. A card, a little block and a tray lie nearby. Aki looks from Hana to the window of home. ‘Who said that?’ they ask."
    "Trace the words, predict what the pencil will do, and see what Aki makes of the result."
    {"tray-end" #("pencil-on-tray"
                  "Aki leaves their pencil on the tray, beside the line they made.")
     "hand-end" #("pencil-in-hand"
                  "Aki keeps their pencil in hand, and the line stays on the card.")}
    #(
      (Beat "hear-hana" "hear-hana" hana.id
        "Hana puts a hand over her mouth, then lets it fall. ‘I told you too fast,’ she says. ‘Pio said he couldn't see a point, and I thought he meant the pencil didn't have one.’ Her voice is low now. Aki asks whether Pio actually tried to write with it. Hana looks at him instead of answering for him."
        "Hana named Pio as the source of the words."
        :pattern "ask ?thing about the shout")

      (Beat "trace-pio" "trace-pio" pio.id
        "Pio shakes his head. ‘I saw a gray pencil through the window earlier. I couldn't see its end from where I stood. That's all I meant by not seeing a point.’ He holds two fingers a little way apart. ‘I didn't try it, and I didn't say it couldn't write.’ Hana's face goes warm. ‘Oh. I added that bit.’"
        "Pio described his limited view."
        :after #("hear-hana")
        :pattern "ask ?thing what he saw")

      (Beat "trace-hana" "trace-hana" hana.id
        "‘I heard the words, not the whole view,’ Hana says. She points toward the window, then lowers her hand. ‘I thought a pencil with no point would be no use, so I said it couldn't write. I didn't see the end myself.’ Aki gives her a quick look. ‘You could have asked me before telling the street.’ Hana nods."
        "Hana admitted what she added."
        :after #("trace-pio")
        :pattern "ask ?thing how the words changed")

      (Beat "ask-aki" "ask-aki" aki.id
        "Aki speaks softly, but neither Hana nor Pio has to lean in. ‘It's my pencil. I left it at my desk, ready to write. I haven't tried it out here today.’ They glance at the card on the paving. ‘I can bring it out and make a line. First, though, I want to see what it does on that card.’"
        "Aki offered to bring their own pencil."
        :after #("trace-hana")
        :pattern "ask ?thing about the pencil")

      (Beat "fetch-pencil" "fetch-pencil" aki.id
        "Aki goes inside and returns with their gray wooden pencil. They hold it out for you to see, without giving it away. The pencil is plain and light, with a firm oval body. Hana bends to look at its end. ‘There is a point,’ she says. Pio smiles at her. ‘And now you've seen it yourself.’"
        "Aki brought their pencil outside and holds it."
        :after #("ask-aki")
        :reveal #(#(pencil.id aki.id))
        :pattern "ask ?thing to bring the pencil")

      (Beat "set-pencil" "set-pencil" aki.id
        "At your suggestion, Aki lays the pencil across the flat card. It stays where they put it. The card rests on the paving, with its far edge beside the dry patch. ‘If we lift this edge, where will it go?’ Aki asks. Hana crouches for a closer view, careful not to touch either the card or the pencil."
        "Aki placed the pencil on the flat card."
        :after #("fetch-pencil")
        :reveal #(#(pencil.id card))
        :pattern "ask ?thing to set the pencil")

      (Beat "study-pencil" "study-pencil" aki.id
        "You look along the pencil with Aki. Its gray body has a rounded edge, but it is oval rather than a ball. ‘That flat way up might matter,’ Aki says. Hana holds one hand level, then tips it. ‘Or the slope might be enough.’ Pio lets both of them look. No one has lifted the card yet."
        "The group noticed the oval body of the pencil."
        :after #("set-pencil")
        :pattern "study the shape with ?thing")

      (Beat "set-stop" "set-stop" pio.id
        "You slide the small block onto the far side of the patch. Pio watches the space between the card and the block. ‘It can catch the pencil if it comes down this way,’ he says. Aki leaves the pencil where it is. Hana puts her hands on her knees and waits for you to say what you think will happen."
        "You placed the block on the patch."
        :after #("study-pencil")
        :reveal #(#(stop patch))
        :pattern "set the stop with ?thing")

      (Beat "guess-roll" "guess-roll" aki.id
        "‘I think it will roll down,’ you tell Aki. They look at the pencil, then at the edge of the card you are going to lift. ‘I'm not sure,’ they say. Hana puts a finger on her own knee as if marking the place to watch. Your prediction has not moved the card or the pencil."
        "You predicted that the pencil would roll."
        :after #("set-stop")
        :group "pencil-prediction"
        :pattern "predict a roll with ?thing")

      (Beat "guess-still" "guess-still" aki.id
        "‘I think it will stay,’ you tell Aki. ‘That broad side looks steady.’ Aki tips their head, thinking about it. Hana grins. ‘I want to see.’ Pio keeps his hands clear, leaving the lift to you. The pencil is still on the flat card; saying what you expect has not moved it."
        "You predicted that the pencil would stay."
        :after #("set-stop")
        :group "pencil-prediction"
        :pattern "predict a rest with ?thing")

      (Beat "roll-test" "roll-test" card
        "You lift the near edge of the card. For a moment the pencil stays across it. Then it turns, rolls down the slope and taps the block on the patch. ‘You got the roll,’ Hana says, surprised by the little sound. Aki crouches beside the patch. They can see their pencil there, against the block."
        "The pencil rolled to the patch and stopped at the block."
        :after #("guess-roll")
        :reveal #(#(pencil.id patch))
        :pattern "tip ?thing after the roll guess")

      (Beat "still-test" "still-test" card
        "You lift the near edge of the card. The pencil stays for a moment, just as you expected. Then it turns, rolls down and taps the block on the patch. ‘I thought it would stay too,’ Hana says. Aki crouches beside the patch and smiles. ‘A moment wasn't the whole test. There it is, against the block.’"
        "The pencil rolled despite the prediction that it would stay."
        :after #("guess-still")
        :reveal #(#(pencil.id patch))
        :pattern "tip ?thing after the rest guess")

      (Beat "tray-pencil" "tray-pencil" aki.id
        "Aki picks up their pencil from beside the block and sets it on the little tray. ‘That was a good catch,’ they say. Hana taps the edge of the tray, not the pencil. ‘It won't go far on this flat bit.’ Aki turns the card over to find a clear place for the line they promised to make."
        "Aki moved the pencil from the patch to the tray."
        :after #("roll-test")
        :reveal #(#(pencil.id tray))
        :pattern "ask ?thing to rest the pencil")

      (Beat "hand-pencil" "hand-pencil" aki.id
        "Aki picks up their pencil from beside the block and keeps it in their hand. ‘I'd like to feel that shape again,’ they say, turning it between finger and thumb. Hana looks at the card. ‘I was so sure the broad side would hold.’ Aki turns the card over, finding a clear place for a line."
        "Aki moved the pencil from the patch into their hand."
        :after #("still-test")
        :reveal #(#(pencil.id aki.id))
        :pattern "ask ?thing to hold the pencil")

      (Beat "tray-end" "tray-end" aki.id
        "Aki takes the pencil from the tray and draws a short gray line on the card. It is a little crooked, but clear. ‘It writes,’ Hana says, and gives Aki a smile. ‘I won't send that story on.’ Aki returns the pencil to the tray. Pio looks at the line rather than trying to make it less crooked."
        "Aki wrote a line and returned the pencil to the tray."
        :after #("tray-pencil")
        :reveal #(#(pencil.id tray))
        :pattern "ask ?thing to write by the tray")

      (Beat "hand-end" "hand-end" aki.id
        "Aki puts the pencil to the card and draws a short gray line. Hana follows it with her eyes. ‘It writes. I was wrong about that too.’ Aki lifts the pencil and keeps it in their hand. Pio grins. ‘A line is easier to see from here than a point through a window.’ Hana laughs, and Aki laughs with her."
        "Aki wrote a line and kept the pencil in hand."
        :after #("hand-pencil")
        :pattern "ask ?thing to write by hand")

      (Beat "pio-words" "pio-words" pio.id
        "Pio rubs his chin. ‘I could have said, “I can't see the end from here.” That would have made my meaning clearer.’ He speaks as though trying the words for size. ‘Still, Hana can ask me what I mean, and I can ask her what she heard.’ His warm voice makes room for an answer rather than a quick nod."
        "Pio considered a clearer way to describe his view."
        :after #("trace-pio")
        :pattern "ask ?thing about his words")

      (Beat "hana-window" "hana-window" hana.id
        "Hana makes a small frame with her hands. ‘From where Pio stood, the window gave him a view of part of the desk. I didn't stand there with him. I only heard him speak afterward.’ She lets her hands drop. ‘I made a picture in my head and forgot it wasn't something I'd seen.’"
        "Hana separated her imagined view from Pio's."
        :after #("trace-hana")
        :pattern "ask ?thing about the window")

      (Beat "aki-desk" "aki-desk" aki.id
        "‘I like having a pencil ready at my desk,’ Aki says. ‘When I want to write, I don't want to search every pocket first.’ They smile at Hana. ‘You can always ask me about it. I might say yes or no if you want to borrow it, but then I'll know what you're asking.’"
        "Aki explained why they keep the pencil ready."
        :after #("ask-aki")
        :pattern "ask ?thing about their desk")

      (Beat "pio-slope" "pio-slope" pio.id
        "Pio holds one hand level and tips the other beside it. ‘A flat card and a sloping card aren't quite the same place for a pencil,’ he says. ‘Seeing it rest on one doesn't tell us everything about the other.’ He lowers his hands. ‘I like a test where we can watch the change, not just hear someone describe it.’"
        "Pio compared a level surface with a slope."
        :after #("study-pencil")
        :pattern "compare the slope with ?thing")

      (Beat "hana-sound" "hana-sound" hana.id
        "‘I kept hearing “no point” in my head,’ Hana says. ‘It sounded like a much shorter story than “Pio couldn't see the end.” I liked having the short version ready to tell.’ She gives a little huff. ‘Next time I can leave the missing bit in, even if it takes another breath to say.’"
        "Hana explained why she repeated the shorter version."
        :after #("trace-hana")
        :pattern "ask ?thing about the short version")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {aki.id road.id hana.id road.id pio.id road.id}
    :props {pencil.id home.id
            card road.id patch road.id stop road.id tray road.id}
    :local {
      card (Entity "feature" "the card" #("card")
                   "A plain card with a clear side and an edge that can be lifted.")
      patch (Entity "feature" "the dry patch" #("patch")
                    "A dry patch of paving beside the card.")
      stop (Entity "feature" "the small block" #("block" "stop")
                   "A small wooden block, low enough to catch a rolling pencil.")
      tray (Entity "feature" "the little tray" #("tray")
                   "A flat tray with a low edge.")}
    :fixtures [pencil.id card patch stop tray]
    :open-holders {card "on" patch "on" tray "on"}
    :aliases {aki.id #("aki") hana.id #("hana") pio.id #("pio")
              pencil.id #("pencil")}
    :answers {"where is akis pencil" pencil-place
              "what did pio see" pio-saw
              "what did hana hear" hana-heard
              "what is the prediction" prediction
              "what happened in the test" test-result
              "what did aki write" writing-result
              "where is the block" (fn [w] (at-item w stop))}
    :village v))

(setv common
  #("ask hana about the shout"
    "ask pio what he saw"
    "ask hana how the words changed"
    "ask aki about the pencil"
    "ask aki to bring the pencil"
    "ask aki to set the pencil"
    "study the shape with aki"
    "set the stop with pio"))

(setv walkthroughs
  {"tray-end"
   (+ common #("predict a roll with aki"
               "tip card after the roll guess"
               "ask aki to rest the pencil"
               "ask aki to write by the tray"))
   "hand-end"
   (+ common #("predict a rest with aki"
               "tip card after the rest guess"
               "ask aki to hold the pencil"
               "ask aki to write by hand"))})

(setv optional-walkthroughs
  {"tray-end"
   (+ common #("ask pio about his words"
               "ask hana about the window"
               "ask aki about their desk"
               "compare the slope with pio"
               "ask hana about the short version"
               "predict a roll with aki"
               "tip card after the roll guess"
               "ask aki to rest the pencil"
               "ask aki to write by the tray"))})
