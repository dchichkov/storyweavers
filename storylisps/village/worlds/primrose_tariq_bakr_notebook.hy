"A rumor catches on a brown cover."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      book (v.fact "tariq-bakr-notebook")
      tariq (v.fact "tariq-bakr")
      farah (v.fact "farah-bakr")
      sacha (v.fact "sacha-noel")
      home (v.fact "primrose-23-low-meadow")
      street (v.fact "low-meadow")
      crate "rumor-scene-crate"
      box "rumor-scene-box"
      card "rumor-scene-card"
      stand "rumor-scene-stand"
      sketch "rumor-scene-sketch")

(assert (and (= (book.attribute "base") "paper")
             (= (book.one "owner") tariq.id)))
(assert (and (book.allowed? "shift" tariq.id)
             (book.allowed? "take" tariq.id)))
(assert (and (= (get tariq.fields "pronouns") "he")
             (= (get farah.fields "pronouns") "she")
             (= (get sacha.fields "pronouns") "they")))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (in sacha.id (farah.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("tariq-bakr-notebook" "tariq-bakr" "farah-bakr"
                     "sacha-noel" "primrose-23-low-meadow" "low-meadow"))

(defn book-place [w]
  (at-item w book.id))

(defn card-place [w]
  (at-item w card))

(defn sketch-place [w]
  (at-item w sketch))

(defn rumor-state [w]
  (cond
    (in "book-end" w.story)
      "Sacha has corrected the story on the card. The notebook line helped show what Farah meant, but it does not give the hall's hours."
    (in "voice-end" w.story)
      "Sacha has corrected the story on the card. The voice test helped them find the words they missed; it did not establish the hall's hours."
    (in "compare" w.story)
      "Sacha knows they added the hall to words they only partly heard. The correction is not yet out for people to read."
    (in "repeat" w.story)
      "Sacha repeated that the hall would be closed tomorrow, but has not yet followed the words back."
    True
      "Sacha has just said that the hall will be closed tomorrow."))

(defn heard-state [w]
  (cond
    (in "test" w.story)
      "Sacha heard the words closed tomorrow from behind the box. In the test, they missed the first words again until Farah spoke toward them."
    (in "trace" w.story)
      "Farah says she was speaking about the box. Sacha remembers hearing closed tomorrow, but not the first words."
    (in "repeat" w.story)
      "Sacha heard closed tomorrow and saw Tariq's brown notebook. They did not see what was written inside it."
    True
      "Sacha has not yet explained what they heard."))

(defn choice-state [w]
  (cond
    (in "book-end" w.story)
      "Tariq showed the line in his notebook. The notebook remains on the crate, and he has his loose sketch."
    (in "voice-end" w.story)
      "Tariq kept his notebook with him. Farah and Sacha used their voices and the box instead."
    (in "open-book" w.story)
      (if (in "catch-sketch" w.story)
        "Tariq opened the notebook on the crate. He has recovered his loose sketch."
        "Tariq opened the notebook on the crate. His loose sketch blew onto the street.")
    (in "choose-book" w.story)
      "Tariq agreed to show one line. He has not opened or moved the notebook yet."
    (in "choose-voice" w.story)
      "Tariq chose the voice test. His notebook has not been opened for it."
    True
      "Tariq has not yet chosen how to help."))

(defn box-state [w]
  (if (in "trace" w.story)
    "Farah said the small box would be closed tomorrow. Sacha had heard only the end of her sentence."
    "Farah has not yet explained what she was speaking about."))

(setv story-type
 (connected-story
  "The Words Behind Farah's Box"
  street.id
  "‘The hall's closed tomorrow,’ Sacha says. Tariq nearly drops his brown notebook. ‘What? Where did you hear that?’ A gust lifts a blank card from Farah's hand; she catches one corner against a crate. She wants to stop the story before it travels farther. Sacha looks at the notebook and says, ‘I thought it was written in there.’"
  "Help the neighbors find what Sacha heard, then make a correction without pretending to know the hall's hours."
  {"book-end" #("book-line"
                "The correction stands by the street. Tariq's notebook is open on the crate; his sketch is back in his hand.")
   "voice-end" #("voice-test"
                 "The correction stands by the street. Tariq has kept his notebook with him.")}
  #(
    (Beat "steady" "steady-card" farah.id
      "You press the card flat while Farah slides it onto the crate. Its corners jump under your fingers, but the wood gives it enough support. ‘Thanks,’ she says. ‘I brought that out for a note about my box, not a notice about the hall.’ Tariq holds his notebook close. Sacha watches the card and looks suddenly less sure."
      "You steadied the card on the crate."
      :reveal #(#(card crate))
      :pattern "steady the card with ?thing")

    (Beat "repeat" "repeat-rumor" sacha.id
      "Sacha speaks softly. ‘I told two people the hall would be closed tomorrow. I heard Farah say “closed tomorrow,” and I saw Tariq with that book. I thought he had written it down.’ Tariq turns the plain brown cover toward them. ‘You saw the outside,’ he says. ‘You didn't read it.’ Sacha's quick smile goes away."
      "Sacha named the words they heard and the cover they saw."
      :after #("steady")
      :pattern "trace the rumor with ?thing")

    (Beat "trace" "trace-words" farah.id
      "Farah taps a small box beside the card. ‘I said, “The box will be closed tomorrow.” I want to keep what is in it dry until then.’ She turns the box so Sacha can see its lid. ‘I wasn't talking about the hall.’ Sacha frowns. ‘I was on the other side of it. I heard the end, not the beginning.’"
      "Farah identified the box as what her sentence was about."
      :after #("repeat")
      :pattern "follow the words with ?thing")

    (Beat "test" "test-distance" sacha.id
      "You stand with Sacha behind the box while Farah says the sentence at the same low level. The box and a passing step cover the first words. ‘Closed tomorrow,’ Sacha says, then stops. Farah turns toward you both and says the whole sentence again. This time Sacha hears ‘the box’ too. Their face warms. ‘I filled the gap myself.’"
      "A voice test showed how Sacha missed the first words."
      :after #("trace")
      :pattern "test the distance with ?thing")

    (Beat "record" "ask-record" tariq.id
      "Tariq rests a finger on the gray trim of his notebook. ‘I did write something about the box. I like having a record, but there are other things in here too.’ He wants the wrong story put right without opening every page to the street. ‘Ask me before you use it,’ he says. Farah nods and keeps her hands off the book."
      "Tariq offered to discuss his record without giving it away."
      :after #("test")
      :pattern "ask ?thing about his record")

    (Beat "compare" "compare-accounts" sacha.id
      "You ask Sacha to put the two bits together. ‘I heard the last words,’ they say. ‘I saw the cover. I didn't see the writing, and I didn't hear Farah say hall.’ Farah wants the two people Sacha spoke to given a correction. Tariq wants his other notes left alone. Sacha says they will put their own name to what they got wrong."
      "Sacha separated what they heard and saw from their guess."
      :after #("record")
      :pattern "compare the accounts with ?thing")

    (Beat "choose-book" "choose-book" tariq.id
      "Tariq considers the crate. ‘I can show you the one line about the box,’ he says. ‘Please don't turn the other pages.’ Sacha would like to see the line before writing the correction; Farah thinks it may help them remember exactly what she said. Tariq agrees to open the book himself. For now he still holds it closed."
      "Tariq chose to show one line; the notebook has not moved."
      :after #("compare") :group "rumor-choice"
      :pattern "choose the book line with ?thing")

    (Beat "open-book" "open-notebook" tariq.id
      "Tariq places his notebook open on the crate and holds down one page. A loose sketch slips from between the others. Before he can catch it, the wind carries it onto the street, drawing a sharp breath from him. It is a private drawing, not part of the box record. Sacha turns their face away. Farah reaches for neither page nor sketch."
      "Tariq opened his notebook; a loose sketch blew onto the street."
      :after #("choose-book")
      :reveal #(#(book.id crate) #(sketch street.id))
      :pattern "open the notebook with ?thing")

    (Beat "catch-sketch" "recover-sketch" tariq.id
      "You catch one corner of the sketch before another gust can carry it farther. Tariq takes it from you and folds it with the drawing inside. ‘I forgot it was loose,’ he says, holding it against his coat. Sacha keeps their eyes on the paving. Tariq leaves the notebook open on the crate, with only the box line turned toward you."
      "You recovered the sketch and returned it to Tariq."
      :after #("open-book")
      :reveal #(#(sketch tariq.id))
      :pattern "recover the sketch with ?thing")

    (Beat "read-line" "read-box-line" tariq.id
      "Tariq points to his own small writing: ‘Farah: the box will be closed tomorrow.’ He explains that he wrote it when she spoke, because he wanted to remember when to come back to the box. Sacha reads that line and no other. ‘I was right that you wrote something,’ they say, ‘and wrong about what it was.’"
      "Tariq showed the line he wrote about Farah's box."
      :after #("catch-sketch")
      :pattern "read the box line with ?thing")

    (Beat "book-end" "share-book-correction" sacha.id
      "Sacha writes on the card: ‘I heard “closed tomorrow” and said it was the hall. Farah was speaking about her box. I don't know the hall's hours. Sacha.’ You help set the card on the small stand, facing the street. Tariq keeps his folded sketch in hand. His open notebook stays on the crate, turned to the box line."
      "Sacha's correction is visible on the stand; the book remains open on the crate."
      :after #("read-line")
      :reveal #(#(card stand))
      :pattern "share the book correction with ?thing")

    (Beat "choose-voice" "choose-voice" tariq.id
      "Tariq shakes his head at the open space on the crate. ‘I'd rather keep the notebook closed. We can try Farah's words again instead.’ Sacha agrees, though they would have liked to see the writing. Farah offers to help them make a card that says only what they can stand behind. Tariq keeps the notebook in his hand."
      "Tariq chose the voice test; the notebook has not moved."
      :after #("compare") :group "rumor-choice"
      :pattern "choose the voice test with ?thing")

    (Beat "mark-card" "mark-correction" farah.id
      "Farah holds the card still while you write the words Sacha gives you. They stop you at ‘the hall is open.’ ‘I don't know that,’ they say. Together you change the line to ‘I don't know the hall's hours.’ The card also says Farah was speaking about her box. Sacha adds their name in a small, careful hand."
      "You wrote Sacha's correction without claiming to know the hall's hours."
      :after #("choose-voice")
      :pattern "write the correction with ?thing")

    (Beat "place-card" "place-correction" farah.id
      "You lift the card from the crate and slide it onto Farah's little stand. She holds the stand while you turn the writing toward the street. The card gives a small flap and then settles. ‘That can be read from here,’ she says. Sacha steps back to check the words, then asks you to leave their name where it can be seen."
      "You moved the correction from the crate to the stand."
      :after #("mark-card")
      :reveal #(#(card stand))
      :pattern "set the correction with ?thing")

    (Beat "voice-end" "carry-correction" sacha.id
      "Sacha reads the card aloud once, without adding the hall to Farah's sentence. ‘I'll tell the two people I spoke to as well,’ they say. Tariq holds his closed notebook against his coat. Farah taps the box lid and smiles at him. A step sounds on the paving; this time Sacha waits until it passes before speaking again."
      "Sacha read the correction and plans to speak to the two people."
      :after #("place-card")
      :pattern "finish the voice test with ?thing")

    (Beat "distance-detail" "ask-distance" sacha.id
      "Sacha points to the place where they stood earlier. ‘The box was between us. I heard Farah's voice, then those last two words. Tariq had his book out, so I thought the two things went together.’ They rub a thumb along their coat. ‘I didn't ask him. I was already walking away when I made up my mind.’"
      "Sacha described where they stood when they heard Farah."
      :after #("repeat")
      :pattern "ask ?thing about the distance")

    (Beat "box-detail" "ask-box" farah.id
      "Farah puts a hand on the box lid. ‘I want it closed tomorrow so what I've put in it can stay dry. That's all I meant.’ She smiles at the memory of Sacha's face. ‘The words sound quite different when you know which thing I was pointing at. They couldn't see my hand from where they were standing.’"
      "Farah explained the box and the gesture Sacha missed."
      :after #("trace")
      :pattern "ask ?thing about the box")

    (Beat "notes-detail" "ask-notes" tariq.id
      "‘Some notes are for remembering, not for everybody to read,’ Tariq says. He tells you he wrote the box line because he did not want to ask Farah the same question twice. Other pages are his own. ‘I can tell someone what one line says without handing over the whole book. That should count for something too.’"
      "Tariq explained why he keeps a record and wants to keep it private."
      :after #("record")
      :pattern "ask ?thing about his notes")

    (Beat "certainty-detail" "ask-certainty" sacha.id
      "Sacha says, ‘I didn't mean to make a story. I thought I was passing on something useful.’ They pause, then add, ‘But I can remember the bit I added. It felt right because I had seen the book.’ They look down the street. ‘Next time I can ask what the words were about before I pass them on.’"
      "Sacha remembered adding something they assumed to the words they heard."
      :after #("compare")
      :pattern "ask ?thing about being sure")

    (Beat "tomorrow-detail" "ask-tomorrow" farah.id
      "Farah looks toward the hall and then back at Sacha. ‘I want people to know I was talking about this box. I haven't said what time the hall opens or closes tomorrow.’ She does not want a second guess to follow the first. ‘A small card can say what we know. Sacha can also speak to the people they told.’"
      "Farah distinguished her box plan from the hall's hours."
      :after #("compare")
      :pattern "ask ?thing about tomorrow")

    (Beat "cover-detail" "ask-cover" tariq.id
      "Tariq describes the brown cover and gray trim of his notebook. ‘From outside you can tell it's a book,’ he says, ‘not what I've put in it.’ He laughs a little. ‘I could write about a box, a bird, or a very bad piece of bread. The cover would look just the same for any of them.’"
      "Tariq distinguished the cover of the notebook from its contents."
      :after #("record")
      :pattern "ask ?thing about the cover")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {tariq.id street.id farah.id street.id sacha.id street.id}
  :props {book.id tariq.id crate street.id box crate card farah.id
          stand street.id sketch None}
  :local {crate (Entity "feature" "the small crate" #("crate")
                  "A small wooden crate beside Farah's box.")
          box (Entity "feature" "Farah's box" #("box")
                "A small box with a lid, on the crate.")
          card (Entity "feature" "the correction card" #("card")
                 "A card with room for a short note.")
          stand (Entity "feature" "the card stand" #("stand")
                  "A small stand facing the public street.")
          sketch (Entity "feature" "Tariq's sketch" #("sketch")
                   "A loose sheet of paper belonging to Tariq.")}
  :details {book.id "A small brown paper notebook with gray trim and a plain cover."}
  :aliases {tariq.id #("tariq") farah.id #("farah") sacha.id #("sacha")
            book.id #("notebook")}
  :fixtures [book.id crate box card stand sketch]
  :open-holders {crate "on" stand "on"}
  :answers {"where is tariqs notebook" book-place
            "where is the card" card-place
            "where is the sketch" sketch-place
            "what is the rumor" rumor-state
            "what did sacha hear" heard-state
            "what did tariq choose" choice-state
            "what did farah mean" box-state}
  :village v))

(setv common #("steady the card with farah"
               "trace the rumor with sacha"
               "follow the words with farah"
               "test the distance with sacha"
               "ask tariq about his record"
               "compare the accounts with sacha"))

(setv walkthroughs
 {"book-end"
   (+ common #("choose the book line with tariq"
               "open the notebook with tariq"
               "recover the sketch with tariq"
               "read the box line with tariq"
               "share the book correction with sacha"))
  "voice-end"
   (+ common #("choose the voice test with tariq"
               "write the correction with farah"
               "set the correction with farah"
               "finish the voice test with sacha"))})

(setv optional-walkthroughs
 {"book-end"
   (+ common #("ask sacha about the distance"
               "ask farah about the box"
               "ask tariq about his notes"
               "ask sacha about being sure"
               "ask farah about tomorrow"
               "ask tariq about the cover"
               "choose the book line with tariq"
               "open the notebook with tariq"
               "recover the sketch with tariq"
               "read the box line with tariq"
               "share the book correction with sacha"))})
