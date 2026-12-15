"An eighteen on Hal's ruler sends a picture marker outdoors."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "cress-steps-library-picture-alcove-location-marker")
      library (v.fact "cress-steps-library")
      alcove (v.fact "cress-steps-library-picture-alcove")
      lane (v.fact "cress-lane")
      sam (v.fact "sam-flint")
      hal (v.fact "hal-amin")
      shelf "picture-test-high-shelf"
      board "picture-test-work-board"
      ruler "picture-test-ruler"
      strip "picture-test-strip"
      paper "picture-test-paper"
      frame "picture-test-paper-frame"
      card "picture-test-direction-card"
      stand "picture-test-card-stand")

(assert (= (marker.one "owner") library.id))
(assert (= (marker.one "kept-at") alcove.id))
(assert (marker.allowed? "shift" sam.id))
(assert (and (= (get sam.fields "pronouns") "they")
             (= (get hal.fields "pronouns") "he")))
(assert (= (lane.attribute "access") "open"))

(setv entry-room lane.id
      anchor-facts #("cress-steps-library-picture-alcove-location-marker"
                     "cress-steps-library"
                     "cress-steps-library-picture-alcove"
                     "cress-lane"
                     "sam-flint"
                     "hal-amin"))

(defn marker-place [w]
  (at-item w marker.id))

(defn strip-place [w]
  (at-item w strip))

(defn reading [w]
  (cond
    (in "subtract" w.story)
      "The strip runs from ten to eighteen. The difference is eight, not eighteen."
    (in "find-start" w.story)
      "The strip starts at ten and ends at eighteen. Hal has not yet worked out the difference."
    (in "repeat-reading" w.story)
      "The end is at eighteen, but the other end has not yet been read."
    True
      "Hal called the strip eighteen, but the reading has not yet been repeated."))

(defn making [w]
  (cond
    (in "fit-frame" w.story)
      "The marker is on the paper frame. Sam has not marked the wooden face."
    (in "cut-frame" w.story)
      "The paper frame is cut and the marker is beside it."
    (in "trace-frame" w.story)
      "The marker is on the paper while you trace around it."
    (in "choose-frame" w.story)
      "You chose a paper frame. The marker has not moved because of that choice."
    (in "stand-card" w.story)
      "The direction card is on its stand; the marker remains on the work board."
    (in "draw-card" w.story)
      "The direction card is on the work board; the marker is still there too."
    (in "choose-card" w.story)
      "You chose a direction card. The marker has not moved because of that choice."
    (in "compare" w.story)
      "A paper frame and a direction card are both possible. Nothing has been chosen."
    True
      "No paper plan has been chosen."))

(defn paper-place [w]
  (cond
    (in "cut-frame" w.story) (at-item w frame)
    (in "draw-card" w.story) (at-item w card)
    True (at-item w paper)))

(defn marker-face [w]
  (if (in "bring-marker" w.story)
    "Sam brought the blue wooden marker out. Its face is plain; neither plan calls for writing on it."
    "The blue wooden marker is kept at the Picture Alcove. Its face is plain."))

(defn mistake [w]
  (cond
    (in "subtract" w.story)
      "Hal first read the end number as the length. After finding the start at ten, he worked out eight."
    (in "find-start" w.story)
      "Hal first read the end number as the length. He has now seen that the strip starts at ten."
    (in "repeat-reading" w.story)
      "The repeated reading has the same end number Hal saw: eighteen. The start still needs a look."
    True
      "Hal saw eighteen at one end of the strip and called that its length."))

(setv story-type
  (connected-story
    "Hal's Eighteen and the Blue Oval"
    lane.id
    "‘Eighteen!’ Hal says, holding a paper strip up to the light. ‘That can't be right.’ The strip is short enough to lie across his hand. Sam leans over a work board outside Cress Steps Library, where a ruler has a broken end. Hal wants a way to help people find the Picture Alcove without writing on its plain marker. Sam wants to find out where the extra length came from first."
    "Repeat the reading, find the mistake, and make either a paper frame or a direction card."
    {"frame-end" #("paper-frame" "The blue marker rests on its new paper frame.")
     "card-end" #("direction-card" "The direction card stands outside; the marker rests on the work board.")}
    #(
      (Beat "hear-number" "hear-number" hal.id
        "Hal sets the strip down with a little slap. ‘I read eighteen, so I drew a paper frame eighteen long. It was much too big for the strip I was using to try the idea.’ Sam turns the ruler around and gives it a tap. ‘Let's do it again before we cut anything else.’ Hal holds the work board steady for you."
        "Hal showed you the reading he isn't sure of."
        :pattern "hear the odd number from ?thing")

      (Beat "repeat-reading" "repeat-reading" sam.id
        "You lay the strip along the ruler while Sam holds the ruler still. The far end comes to eighteen again. ‘There it is,’ Sam says. ‘Same number, same surprise.’ The near end of the strip lies at the broken end of the ruler, where a number is partly under the paper. Hal bends close, his finger hovering above the eighteen."
        "You repeated Hal's reading with the strip on the ruler."
        :after #("hear-number")
        :reveal #(#(strip ruler))
        :pattern "repeat the reading with ?thing")

      (Beat "find-start" "find-start" hal.id
        "You lift the near corner just enough for Hal to see the mark underneath. ‘Ten,’ he says. He looks from ten to eighteen and lets out a short laugh. ‘I started at ten and called the other end the whole length.’ Sam doesn't move the strip; the two numbers stay side by side with the paper between them."
        "Hal found that the strip starts at ten."
        :after #("repeat-reading")
        :pattern "uncover the starting number with ?thing")

      (Beat "subtract" "subtract" sam.id
        "Sam counts the spaces from ten to eighteen with you. ‘Eight. The eighteen tells us where the end is, not how long the strip is.’ Hal turns his hand over and checks the count once more. ‘I made ten extra spaces out of thin air.’ The strip remains along the ruler, with both ends of the reading available to see."
        "You and Sam counted eight spaces from ten to eighteen."
        :after #("find-start")
        :pattern "count the spaces with ?thing")

      (Beat "bring-marker" "bring-marker" sam.id
        "Sam goes into the library and returns with the Picture Alcove marker from its high shelf. They set the blue wooden oval on the work board beside the ruler. Its gray trim catches a little light; both faces are plain. ‘I can shift it,’ Sam says. ‘Let's keep the wood as it is.’ Hal makes room without brushing the strip off the ruler."
        "Sam brought the library marker from its shelf to the board."
        :after #("subtract")
        :reveal #(#(marker.id board))
        :pattern "invite ?thing to bring the marker")

      (Beat "notice-face" "notice-face" hal.id
        "Hal points to the plain face without touching it. ‘A word on the wood would be easy to see up close, but I don't want to change this marker.’ He holds a hand behind the oval, then lowers it. Against the dark board the blue is hard to pick out; against his hand its shape is clear. Sam studies the edge instead."
        "Hal noticed the plain face and the outline of the marker."
        :after #("bring-marker")
        :pattern "study the oval with ?thing")

      (Beat "compare" "compare" sam.id
        "Sam spreads a blank piece of paper on the board. ‘We could trace around the marker and cut a light frame for it to rest on. Or we could make a card that points people toward the alcove.’ Hal likes the card's words; Sam likes the shape of a frame. You can choose which one to make. The paper and marker stay where they are for now."
        "Sam offered a paper frame or a direction card."
        :after #("notice-face")
        :pattern "weigh the two ideas with ?thing")

      (Beat "choose-frame" "choose-frame" sam.id
        "‘The frame,’ you say. Sam smiles and holds a finger a little way from the edge of the marker. ‘Let's leave a border. The oval can rest on it without any glue or marks.’ Hal has a pencil ready and asks how much paper to leave around the shape. You show him a finger's width. Nobody has moved the marker yet."
        "You chose the frame; the marker remains on the board."
        :after #("compare") :group "paper-choice"
        :pattern "choose the frame with ?thing")

      (Beat "trace-frame" "trace-frame" sam.id
        "Sam slides the marker onto the blank paper and holds it by its rounded edge. You draw around the oval, then add a wider line outside the first. Hal turns the board a little so you can reach the far side. ‘That's the border,’ he says. The marker still rests on the paper, inside the line you have just made."
        "Sam placed the marker on the paper and you drew its outline."
        :after #("choose-frame")
        :reveal #(#(marker.id paper))
        :pattern "trace around the marker with ?thing")

      (Beat "cut-frame" "cut-frame" hal.id
        "Sam lifts the marker back onto the board. Hal holds the paper while you cut along the outer line, leaving the oval outline visible inside a pale border. A small paper offcut curls toward the ruler; Hal catches it and sets it aside. The new frame lies flat beside the marker. It is a separate piece, not a mark on the wood."
        "You cut a paper frame and Sam returned the marker to the board."
        :after #("trace-frame")
        :reveal #(#(marker.id board) #(paper None) #(frame board))
        :pattern "cut the paper frame with ?thing")

      (Beat "fit-frame" "fit-frame" sam.id
        "Sam lowers the blue oval onto the paper frame, following the outline you drew. A pale border shows all around it. They lift one edge of the frame and let it settle again; the marker stays on the paper, and the wood is still plain. Hal looks from the street. ‘I can see the shape now,’ he says in a pleased voice."
        "Sam placed the marker on the separate paper frame."
        :after #("cut-frame")
        :reveal #(#(marker.id frame))
        :pattern "fit the marker with ?thing")

      (Beat "frame-end" "finish-frame" hal.id
        "Hal stands back from the work board and points out the blue oval to a passing visitor. The pale paper makes its edge easy to follow. ‘The Picture Alcove is inside,’ he says, and the visitor looks toward the library door. Sam keeps the frame flat on the board for the moment. The marker rests on it, with no writing or glue on the wood."
        "The marker remains visible on the paper frame."
        :after #("fit-frame")
        :pattern "show the framed oval with ?thing")

      (Beat "choose-card" "choose-card" hal.id
        "‘The card,’ you say. Hal picks up the pencil but waits for you to decide what should go on it. ‘A person needs the place as well as the shape,’ he says. Sam suggests a blue oval beside a short arrow. You agree to try both. The blank paper stays on the board and the marker stays beside it; choosing has moved neither."
        "You chose a direction card; the paper and marker have not moved."
        :after #("compare") :group "paper-choice"
        :pattern "choose the card with ?thing")

      (Beat "draw-card" "draw-card" hal.id
        "You fold the paper into a card and draw a blue oval on its face. Hal writes ‘Picture Alcove’ beside it, and you add an arrow toward the library door. He reads the words quietly while the pencil makes a soft sound on the fold. The card lies open on the board. Sam leaves the real wooden marker beside it, untouched by pencil."
        "You and Hal made a direction card from the paper."
        :after #("choose-card")
        :reveal #(#(paper None) #(card board))
        :pattern "draw the direction card with ?thing")

      (Beat "test-card" "test-card" sam.id
        "Sam reads the card from the other side of the board. ‘Picture Alcove, that way,’ they say, following the arrow with one finger toward the door. ‘The oval tells me what to look for once I get there.’ Hal asks whether the words need to be bigger. Sam steps back and reads them again. ‘I can read them from here.’"
        "Sam read the card and followed its arrow toward the library."
        :after #("draw-card")
        :pattern "try the card from here with ?thing")

      (Beat "stand-card" "stand-card" hal.id
        "You set the direction card on the small stand at the edge of the work board. Hal turns the stand so the words face along the public path and the arrow still points toward the library door. A breeze lifts the paper edge, then lets it fall. The blue wooden marker remains on the board, separate from the drawing on the card."
        "You placed the direction card on its stand."
        :after #("test-card")
        :reveal #(#(card stand))
        :pattern "stand the direction card with ?thing")

      (Beat "card-end" "finish-card" sam.id
        "A visitor slows beside the stand and reads the card. ‘Inside?’ they ask. Sam points toward the library door. ‘Yes, the Picture Alcove is inside.’ The visitor follows the arrow with their eyes and goes toward the door. Hal watches the paper settle after another little breeze. The card remains on its stand and the wooden marker on the work board."
        "The card remains on its stand, separate from the marker."
        :after #("stand-card")
        :pattern "offer the direction with ?thing")

      (Beat "ask-mistake" "ask-mistake" hal.id
        "Hal rubs his forehead. ‘I was in a hurry to make the first frame. I saw the eighteen at the far end and didn't ask where the paper started.’ He holds his hands apart as if showing that first, oversized piece. ‘It looked wrong as soon as I put the short strip beside it. That's why I called Sam over.’"
        "Hal explained why the first frame looked wrong."
        :after #("repeat-reading")
        :pattern "ask ?thing about the first frame")

      (Beat "ask-sam" "ask-sam" sam.id
        "‘I like a shape I can follow with a finger,’ Sam says. ‘A border might make this oval easier to pick out. But Hal's right: a word and an arrow can tell someone where to go before they see it.’ They glance toward the library door. ‘I'm glad we can try something in paper without changing the marker itself.’"
        "Sam explained what they like about the two paper ideas."
        :after #("compare")
        :pattern "ask ?thing about shapes and words")

      (Beat "ask-origin" "ask-origin" sam.id
        "Sam points toward the library. ‘This marker belongs to the library and is kept at the Picture Alcove. I brought it from the high shelf for our test.’ They run a finger along the air beside its rounded edge, not across its face. ‘The blue and gray are already there. Whatever we make can stay separate from the wood.’"
        "Sam described where the library marker came from."
        :after #("bring-marker")
        :pattern "ask ?thing about the blue marker")

      (Beat "ask-words" "ask-words" hal.id
        "‘I want someone on the lane to know the alcove is inside,’ Hal says. ‘An oval alone might make them stop, but it won't tell them which door to use.’ He points toward the library entrance, then smiles at Sam. ‘A frame could help once they are close enough to see the marker. I can see a use for either idea.’"
        "Hal explained why a direction might need words."
        :after #("compare")
        :pattern "ask ?thing about the doorway")
     )
    :rooms [lane.id library.id alcove.id]
    :cast {sam.id lane.id hal.id lane.id}
    :props {marker.id shelf
            shelf alcove.id
            board lane.id
            ruler board
            strip board
            paper board
            frame None
            card None
            stand lane.id}
    :local {
      shelf (Entity "feature" "high shelf" #("shelf")
        "A high shelf in the Picture Alcove, kept for library use.")
      board (Entity "feature" "work board" #("board")
        "A flat board set outside the library for this paper test.")
      ruler (Entity "feature" "broken ruler" #("ruler")
        "A ruler with a broken end. Its remaining numbers begin at ten.")
      strip (Entity "feature" "paper strip" #("strip")
        "A short strip of paper used to try a measurement.")
      paper (Entity "feature" "blank paper" #("paper")
        "A piece of paper for trying one of the two ideas.")
      frame (Entity "feature" "paper frame" #("frame")
        "A pale paper shape with an oval outline and a wider border.")
      card (Entity "feature" "direction card" #("card")
        "A folded card with an oval, a place name and an arrow.")
      stand (Entity "feature" "card stand" #("stand")
        "A small stand beside the work board.")
    }
    :fixtures [marker.id shelf board ruler strip paper frame card stand]
    :open-holders {board "on" ruler "on" paper "on" frame "on" stand "on"}
    :aliases {sam.id #("sam") hal.id #("hal") marker.id #("marker" "picture marker")}
    :answers {
      "where is the picture marker" marker-place
      "where is the strip" strip-place
      "what is the reading" reading
      "what are we making" making
      "where is the paper" paper-place
      "what is on the marker" marker-face
      "what was hals mistake" mistake
    }
    :village v))

(setv question "where is the picture marker"
      common #("hear the odd number from hal"
               "where is the picture marker"
               "repeat the reading with sam"
               "where is the picture marker"
               "uncover the starting number with hal"
               "count the spaces with sam"
               "where is the picture marker"
               "invite sam to bring the marker"
               "where is the picture marker"
               "study the oval with hal"
               "weigh the two ideas with sam")
      walkthroughs {
        "frame-end"
          (+ common #("choose the frame with sam"
                      "where is the picture marker"
                      "trace around the marker with sam"
                      "where is the picture marker"
                      "cut the paper frame with hal"
                      "where is the picture marker"
                      "fit the marker with sam"
                      "where is the picture marker"
                      "show the framed oval with hal"))
        "card-end"
          (+ common #("choose the card with hal"
                      "where is the picture marker"
                      "draw the direction card with hal"
                      "where is the picture marker"
                      "try the card from here with sam"
                      "where is the picture marker"
                      "stand the direction card with hal"
                      "where is the picture marker"
                      "offer the direction with sam"))
      }
      optional-walkthroughs {
        "frame-end"
          (+ common #("ask hal about the first frame"
                      "ask sam about the blue marker"
                      "ask sam about shapes and words"
                      "ask hal about the doorway"
                      "choose the frame with sam"
                      "where is the picture marker"
                      "trace around the marker with sam"
                      "where is the picture marker"
                      "cut the paper frame with hal"
                      "where is the picture marker"
                      "fit the marker with sam"
                      "where is the picture marker"
                      "show the framed oval with hal"))
        "card-end"
          (+ common #("ask hal about the first frame"
                      "ask sam about the blue marker"
                      "ask sam about shapes and words"
                      "ask hal about the doorway"
                      "choose the card with hal"
                      "where is the picture marker"
                      "draw the direction card with hal"
                      "where is the picture marker"
                      "try the card from here with sam"
                      "where is the picture marker"
                      "stand the direction card with hal"
                      "where is the picture marker"
                      "offer the direction with sam"))
      })
