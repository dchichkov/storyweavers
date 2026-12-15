"Two claims to a blue tin on Primrose Road."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "sacha-noel-pocket-tin")
      sacha (v.fact "sacha-noel")
      arno (v.fact "arno-noel")
      farah (v.fact "farah-bakr")
      home (v.fact "primrose-21-primrose-road")
      road (v.fact "primrose-road")
      meadow "low-meadow"
      patch "noel-tin-clear-patch"
      tray "noel-tin-small-tray"
      note "noel-tin-folded-note"
      paper "noel-tin-tracing-paper"
      pencil "noel-tin-pencil")

(assert (and (= (get sacha.fields "pronouns") "they")
             (= (get arno.fields "pronouns") "he")
             (= (get farah.fields "pronouns") "she")))
(assert (and (= (tin.one "owner") sacha.id)
             (tin.allowed? "shift" sacha.id)
             (= (tin.attribute "base") "tin")
             (= (tin.attribute "shape") "oval")))
(assert (and (= (tin.one "kept-at") home.id)
             (= (get tin.fields "slot") "shelf")
             (= (get home.fields "access") "family")))
(assert (and (in tin.id (sacha.targets "owns"))
             (in "arno-noel-pocket-tin" (arno.targets "owns"))))
(assert (and (= (road.attribute "access") "open")
             (in meadow (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("sacha-noel-pocket-tin" "sacha-noel" "arno-noel"
                     "farah-bakr" "primrose-21-primrose-road"
                     "primrose-road" "low-meadow"))

(defn tin-place [w]
  (at-item w tin.id))

(defn note-place [w]
  (at-item w note))

(defn paper-place [w]
  (at-item w paper))

(defn arno-memory [w]
  (cond
    (in "edge-test" w.story)
      "Arno expected a scratch on the back. The back was plain; he now says he may be remembering another thing."
    (in "arno-claim" w.story)
      "Arno thinks the tin could be his and expects a scratch on its back. Nobody has checked the back yet."
    True
      "Arno has not yet said what he remembers about the tin."))

(defn sacha-words [w]
  (cond
    (in "match-note" w.story)
      "Sacha predicted the words blue boat and ask Arno. You found both on the note, although the note alone cannot tell you when it was put in the tin."
    (in "open-tin" w.story)
      "Sacha predicted the words blue boat and ask Arno. The folded note is out, but you have not unfolded it yet."
    (in "word-prediction" w.story)
      "Sacha predicted a folded note with the words blue boat and ask Arno. The tin has not been opened here."
    True
      "Sacha has not made a prediction about a note."))

(defn tracing-state [w]
  (cond
    (in "compare-line" w.story)
      "Arno has seen the outline and knows he still needs to compare it with his own tin. The blue tin rests on the paper."
    (in "mark-line" w.story)
      "The outline has a small arrow beside it. The blue tin rests on the paper, and Arno has not yet considered the line."
    (in "trace-tin" w.story)
      "There is an outline on the paper under the blue tin. It has not yet been marked with an arrow."
    (in "paper-supplies" w.story)
      "Farah gave you paper and a pencil. You have not drawn around the tin."
    (in "choose-tracing" w.story)
      "Sacha agreed to a tracing, but there is no tracing yet."
    True
      "No tracing has been made."))

(defn claim-state [w]
  (cond
    (in "match-note" w.story)
      "The note matched Sacha's words. Sacha has taken the tin and the note; Arno knows the match is a reason, not a record of every hand that has touched the tin."
    (in "compare-line" w.story)
      "The closed tin has an outline for a later comparison. Arno has not compared his own tin with it."
    (in "edge-test" w.story)
      "Arno's expected scratch was not there. Sacha's plain blue tin sounds much like this one, but the outside has not settled both claims."
    (in "arno-claim" w.story)
      "Sacha and Arno each think the tin could be theirs. They have not tested Arno's memory of its back."
    True
      "Sacha has not yet heard Arno's claim."))

(setv story-type
  (connected-story
    "The Blue Boat in the Pocket Tin"
    road.id
    "A blue tin hits the paving with a sharp clink. Arno reaches for it, then stops when Sacha reaches too. A little tray stands beside a clear patch of Primrose Road; the tin has rolled onto the patch. Sacha brought a tin out from their shelf today, and Arno has a pocket tin of his own. Neither saw which one fell. Farah is near the Low Meadow corner."
    "Test the two claims, then help Sacha and Arno choose what to do with what remains uncertain."
    {"word-end" #("note-match" "Sacha holds the tin and the note. The tray is clear.")
     "line-end" #("outline-kept" "The closed tin rests on the marked outline, ready for a later comparison.")}
    #(
      (Beat "hear-clink" "hear-clink" sacha.id
        "Sacha crouches beside the clear patch, their hand above the tin but not touching it. ‘I brought mine out from the shelf,’ they say softly. ‘I thought it was in my pocket. Then I heard that.’ The blue surface is dull in the light. Arno looks down at his own pocket, then at the tin, and opens his mouth to speak."
        "Sacha heard the fall but did not see which tin fell."
        :pattern "listen to ?thing about the clink")

      (Beat "arno-claim" "arno-claim" arno.id
        "‘That could be mine,’ Arno says. ‘I had a tin too. I think mine has a scratch on the back, a little line near the edge.’ He holds a finger above the blue lid, but Sacha asks him to wait. ‘I don't want us to decide just because we both want to be right,’ they say. Arno draws his hand back."
        "Arno claimed the tin and expected a scratch."
        :after #("hear-clink")
        :pattern "hear the claim from ?thing")

      (Beat "edge-test" "edge-test" tin.id
        "You crouch and look closely at the part of the back that is visible against the paving. There is no scratch there, and the rest of the plain back can be seen from the side. ‘Oh,’ Arno says. ‘I was sure about the line. Maybe that was on something else.’ He is red in the face, but he does not take his claim back altogether."
        "The plain back did not match Arno's expected scratch."
        :after #("arno-claim")
        :pattern "study the back of ?thing")

      (Beat "shift-tin" "shift-tin" sacha.id
        "‘Let's get it off the path,’ Sacha says. They lift the tin from the paving and set it in the small tray. It gives a soft tap against the tray and stays there. Arno watches the empty patch. ‘I thought the scratch would tell us,’ he says. ‘It told us I remembered a scratch, anyway.’ Sacha gives him a quick smile."
        "Sacha moved their tin from the patch to the tray."
        :after #("edge-test")
        :reveal #(#(tin.id tray))
        :pattern "ask ?thing to shift the tin")

      (Beat "sacha-description" "sacha-description" sacha.id
        "Sacha points without touching the tin. ‘Mine is blue and oval, with a plain face. It feels light in my hand. That is a good description of this one, but it doesn't tell me what Arno's looks like.’ Arno nods. A breeze moves a few leaves along the curb. Sacha steadies the tray with one finger and leaves the tin closed."
        "Sacha described their tin without claiming the outside settled the question."
        :after #("shift-tin")
        :pattern "hear the description from ?thing")

      (Beat "compare-memories" "compare-memories" arno.id
        "Arno puts his hands in his pockets. ‘I remember blue too. I don't remember if mine is oval, and now I don't trust that scratch.’ He looks at the tray. ‘Can we find out something I haven't already guessed?’ Sacha suggests either a question about what might be inside or an outline to compare with his tin later. The tin stays closed."
        "Arno considered an inside test and a later comparison."
        :after #("sacha-description")
        :pattern "weigh the two tests with ?thing")

      (Beat "choose-words" "choose-words" sacha.id
        "‘Let's try words first,’ you say. Sacha agrees, but asks Arno to listen before anyone opens the lid. ‘If I can say what I expect, we can see whether the note agrees. It won't tell us who last put the tin down.’ Arno leans closer. The tin remains in the tray, closed; choosing a test has not moved it."
        "The group chose to test a prediction about the contents."
        :after #("compare-memories")
        :group "tin-test"
        :pattern "choose the word test with ?thing")

      (Beat "word-prediction" "word-prediction" sacha.id
        "Sacha thinks for a moment, then speaks slowly. ‘I folded a little note for myself. It says blue boat, and it says ask Arno. If that note is in my tin, those words should be inside the fold.’ Arno grins at the first two words. ‘You were going to ask me about my boat?’ Sacha nods but keeps their hands away from the lid."
        "Sacha predicted two groups of words before opening the tin."
        :after #("choose-words")
        :pattern "request the words from ?thing")

      (Beat "arno-prediction" "arno-prediction" arno.id
        "‘I keep bits of paper too,’ Arno says, ‘but I can't tell you words that would be in my tin.’ He thinks again, then shakes his head. ‘If I say blue boat now, that's because Sacha just said it.’ Sacha thanks him for saying so. The lid is still shut, and both can remember which words were spoken before it opens."
        "Arno could not independently predict the words on the note."
        :after #("word-prediction")
        :pattern "hear the paper memory from ?thing")

      (Beat "open-tin" "open-tin" sacha.id
        "Sacha opens the tin in the tray. A folded note lies inside. They lift the note out and set it beside the tin without opening the fold. ‘Will you read it?’ they ask you. Arno holds the tray steady while Sacha eases the lid back down. The paper has no writing visible on the outside, and the tin remains where Sacha placed it."
        "Sacha opened the tin and placed its folded note on the tray."
        :after #("arno-prediction")
        :reveal #(#(note tray))
        :pattern "open the tin with ?thing")

      (Beat "match-note" "match-note" note
        "You unfold the note on the tray. Inside are the words blue boat and ask Arno, just as Sacha said before the lid was opened. ‘That's a better reason than my scratch,’ Arno says. Sacha takes the note and the tin into their hands. ‘I remember writing it. Thank you for listening before we looked.’ The little tray is clear again."
        "The note matched Sacha's prediction; Sacha took both things."
        :after #("open-tin")
        :reveal #(#(tin.id sacha.id) #(note sacha.id))
        :pattern "unfold and match ?thing")

      (Beat "word-end" "word-end" sacha.id
        "Sacha holds the tin close and tucks the note against it. ‘I can ask about the boat now,’ they say. Arno laughs. ‘It needs a new sail. That was what I wanted to tell you.’ They begin to talk about paper and string as the breeze lifts a leaf across the empty patch. Sacha keeps hold of the tin while they listen."
        "Sacha kept the tin after the note matched."
        :after #("match-note")
        :pattern "finish the word test with ?thing")

      (Beat "choose-tracing" "choose-tracing" sacha.id
        "‘Let's make an outline instead,’ you suggest. ‘Then Arno can compare it with his tin without opening this one.’ Sacha likes that there will be something to check later. Arno points toward Low Meadow. ‘Farah had paper and a pencil at the corner. She might lend them.’ The blue tin stays closed in the tray while you decide who will fetch the paper."
        "The group chose a tracing and a later comparison."
        :after #("compare-memories")
        :group "tin-test"
        :pattern "choose the tracing test with ?thing")

      (Beat "paper-supplies" "paper-supplies" farah.id
        "Farah listens to your request and draws a sheet of paper and a pencil from her pouch. ‘Here. Bring the pencil back when you're done; the paper can stay with the tin.’ She gives you both. ‘An outline will show the shape, not whose pocket it came from.’ You can carry the supplies back along the road to Sacha and Arno."
        "Farah lent a pencil and gave the visitor paper."
        :after #("choose-tracing")
        :reveal #(#(paper "pack") #(pencil "pack"))
        :pattern "request tracing supplies from ?thing")

      (Beat "trace-tin" "trace-tin" paper
        "Back at the tray, you lay the paper flat. Sacha lifts the closed tin onto it and holds it steady while you draw around the base. Your pencil makes a soft line against the paper. Arno watches the curve come round to meet itself. Sacha leaves the tin on the sheet so that it cannot slide across the tray in the breeze."
        "The visitor drew around the tin; Sacha left it on the paper."
        :after #("paper-supplies")
        :carry #(paper pencil)
        :reveal #(#(paper tray) #(tin.id paper))
        :pattern "trace the tin on ?thing")

      (Beat "mark-line" "mark-line" arno.id
        "Arno points to the line at one end. ‘When I bring mine, how will I know which way you drew it?’ You add a small arrow beside the outline, clear of the tin. Sacha turns the tray so Arno can see the arrow and the end of the lid together. ‘Now I can line them up,’ he says. The pencil stays in your hand."
        "The visitor marked the outline for a later comparison."
        :after #("trace-tin")
        :carry #(pencil)
        :pattern "mark the outline with ?thing")

      (Beat "compare-line" "compare-line" arno.id
        "Arno bends until his eyes are level with the tray. ‘It's a long round shape, not a circle. I can't say mine will fit just by looking at this.’ He puts one hand over his pocket and laughs. ‘That scratch taught me not to fill in the parts I can't remember.’ He wants to bring his own tin out later and set it against the line."
        "Arno understood what the outline can and cannot show yet."
        :after #("mark-line")
        :pattern "consider the outline with ?thing")

      (Beat "line-end" "line-end" sacha.id
        "Sacha keeps the tray beside them, with the closed tin resting on the marked paper. ‘We'll wait here a little while,’ they say. ‘Arno can bring his tin out, and we can see whether it fits.’ Arno points at the arrow again, already planning how to line up the ends. Farah's pencil is still yours to return to her."
        "The closed tin remains on the outline for a later comparison."
        :after #("compare-line")
        :pattern "finish the tracing test with ?thing")

      (Beat "shelf-memory" "shelf-memory" sacha.id
        "‘My tin usually lives on the shelf at home,’ Sacha says. ‘I brought it out today, but I wasn't watching the tins when I heard the clink.’ They run a finger along their pocket seam. ‘I remember the shelf. I don't remember the fall, and those are two different bits of the story.’ Arno listens without adding a scratch this time."
        "Sacha separated their memory of the shelf from the fall."
        :after #("hear-clink")
        :pattern "ask ?thing about the shelf")

      (Beat "fall-memory" "fall-memory" arno.id
        "Arno points to the clear patch. ‘I saw the blue tin there after the sound. I didn't see it leave anyone's pocket.’ He rubs his thumb over his own pocket. ‘I thought I knew about a scratch. That's what I remembered then, whether it was on this tin or not.’ He can say what he saw without saying where the tin is now."
        "Arno described seeing the tin after the fall."
        :after #("edge-test")
        :pattern "ask ?thing what he saw")

      (Beat "corner-memory" "corner-memory" farah.id
        "‘I heard the clink from the corner,’ Farah says. ‘When I looked, Sacha and Arno were both looking at the paving. I saw a blue tin there, but I didn't see it fall.’ She smiles at your question. ‘A sound can make two people turn at once. It doesn't tell me which pocket the sound came from.’"
        "Farah heard the fall but did not see its source."
        :after #("arno-claim")
        :pattern "ask ?thing about the sound")
     )
    :rooms [road.id meadow home.id]
    :closed [home.id]
    :cast {sacha.id road.id arno.id road.id farah.id meadow}
    :props {tin.id patch patch road.id tray road.id note None paper None pencil None}
    :local {patch (Entity "feature" "the clear patch" #("patch")
                   "A clear patch of paving beside the path.")
            tray (Entity "feature" "the small tray" #("tray")
                  "A shallow tray beside the clear patch.")
            note (Entity "feature" "the folded note" #("note")
                  "A small piece of paper with a fold across it.")
            paper (Entity "item" "the tracing paper" #("paper" "sheet")
                   "A sheet of paper from Farah.")
            pencil (Entity "item" "the tracing pencil" #("pencil")
                    "Farah's pencil.")}
    :fixtures [tin.id patch tray note]
    :open-holders {patch "on" tray "on" paper "on"}
    :aliases {sacha.id #("sacha") arno.id #("arno") farah.id #("farah")
              tin.id #("tin" "pocket tin")}
    :answers {"where is the tin" tin-place
              "where is the note" note-place
              "where is the paper" paper-place
              "what did arno remember" arno-memory
              "what did sacha predict" sacha-words
              "what does the tracing show" tracing-state
              "what is known about the claims" claim-state}
    :village v))

(setv common
  #("listen to sacha about the clink"
    "where is the tin"
    "hear the claim from arno"
    "what did arno remember"
    "study the back of tin"
    "what did arno remember"
    "where is the tin"
    "ask sacha to shift the tin"
    "where is the tin"
    "hear the description from sacha"
    "weigh the two tests with arno"
    "what is known about the claims"))

(setv word-route
  #("choose the word test with sacha"
    "what did sacha predict"
    "request the words from sacha"
    "what did sacha predict"
    "hear the paper memory from arno"
    "where is the note"
    "open the tin with sacha"
    "where is the note"
    "what did sacha predict"
    "where is the tin"
    "unfold and match note"
    "where is the tin"
    "where is the note"
    "what is known about the claims"
    "finish the word test with sacha"))

(setv line-route
  #("choose the tracing test with sacha"
    "what does the tracing show"
    "go to low meadow"
    "where is the paper"
    "request tracing supplies from farah"
    "where is the paper"
    "go to primrose road"
    "where is the tin"
    "trace the tin on paper"
    "where is the tin"
    "where is the paper"
    "what does the tracing show"
    "mark the outline with arno"
    "consider the outline with arno"
    "what is known about the claims"
    "finish the tracing test with sacha"))

(setv walkthroughs
  {"word-end" (+ common word-route)
   "line-end" (+ common line-route)})

(setv optional-walkthroughs
  {"line-end"
   (+ common
      #("ask sacha about the shelf"
        "ask arno what he saw"
        "choose the tracing test with sacha"
        "go to low meadow"
        "ask farah about the sound"
        "request tracing supplies from farah"
        "go to primrose road"
        "trace the tin on paper"
        "mark the outline with arno"
        "consider the outline with arno"
        "where is the tin"
        "what does the tracing show"
        "finish the tracing test with sacha"))})
