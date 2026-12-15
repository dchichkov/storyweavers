"An oval, a blue circle, and a folded afternoon."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tag (v.fact "orchard-press-crate-room-stock-tag")
      press (v.fact "orchard-press")
      crate-room (v.fact "orchard-press-crate-room")
      lime (v.fact "lime-fold")
      kite (v.fact "kite-rise")
      mae (v.fact "mae-cole")
      iona (v.fact "iona-bell")
      anwar (v.fact "anwar-hess")
      paper "oval-afternoon-paper"
      table "oval-afternoon-table")

(assert (= (tag.attribute "base") "wood"))
(assert (and (= (tag.one "owner") press.id)
             (= (tag.one "kept-at") crate-room.id)))
(assert (and (tag.allowed? "shift" mae.id)
             (tag.allowed? "lend" mae.id)))
(assert (and (= (lime.attribute "access") "open")
             (in kite.id (lime.targets "joins"))))
(assert (and (= (get mae.fields "pronouns") "she")
             (= (get iona.fields "pronouns") "she")
             (= (get anwar.fields "pronouns") "he")
             (= (get press.fields "access") "staff")
             (= (get crate-room.fields "access") "staff")
             (in mae.id (iona.targets "neighbor"))))

(setv entry-room lime.id
      anchor-facts #("orchard-press-crate-room-stock-tag"
                     "orchard-press"
                     "orchard-press-crate-room"
                     "lime-fold"
                     "kite-rise"
                     "mae-cole"
                     "iona-bell"
                     "anwar-hess"))

(defn tag-place [w] (at-item w tag.id))
(defn paper-place [w] (at-item w paper))

(defn paper-picture [w]
  (cond
    (in "open-fold" w.story)
    "The open paper shows a red oval and a separate blue circle. The fold had brought part of the circle close to the oval."
    (in "spread-paper" w.story)
    "The paper is folded. A blue arc sits close to the edge of a red oval; the rest of the drawing is hidden."
    True
    "Iona has a folded paper. Its drawing is not visible yet."))

(defn remembered [w]
  (cond
    (in "open-fold" w.story)
    "Iona remembers a blue circle on the tag. Mae remembers it beside the tag. The open drawing shows separate shapes, but neither woman can prove from it exactly what happened that afternoon."
    True
    "Iona remembers a blue circle on the tag. Mae remembers a blue circle beside it. They do not yet agree."))

(defn chosen [w]
  (cond
    (in "paper-end" w.story)
    "Anwar has the drawing. The part you told him is how the fold brought the shapes together."
    (in "tag-end" w.story)
    "Anwar has the tag on loan. The part you told him is that its two faces are plain now."
    (in "choose-paper" w.story)
    "You chose to tell Anwar about the folded drawing. The choice did not itself move the paper."
    (in "choose-tag" w.story)
    "You chose to tell Anwar about the tag as it is now. The choice did not itself move the tag."
    True
    "You have not chosen which part to tell Anwar."))

(defn tag-evidence [w]
  (cond
    (in "show-tag" w.story)
    "Mae showed both faces of the tag: they are plain now. That does not establish what was on or beside it that afternoon."
    (in "fetch-tag" w.story)
    "Mae has brought the tag outside, but has not yet shown both faces."
    True
    "The tag has not been brought outside for this conversation."))

(setv story-type
  (connected-story
    "Mae and Iona's Folded Circle"
    lime.id
    "A blue arc gleams from Iona's folded paper as the breeze catches it. She catches one corner before it can reach the curb. ‘There! The circle was on the red tag,’ she says. Mae shakes her head: she remembers the circle beside it. Anwar has stopped on Lime Fold to hear what happened. He would like one thing to carry while he tells the story, but first he wants to know which part you think he should tell."
    "Explore the drawing and the tag, then choose what to tell Anwar and give him the thing that goes with it."
    {"paper-end" #("drawing-in-hand" "Anwar carries the drawing, with the fold open so the two shapes can be seen.")
     "tag-end" #("tag-on-loan" "Anwar carries the stock tag on a short loan from Mae.")}
    #(
      (Beat "catch-fold" "catch-fold" iona.id
        "You catch the lifting corner with one finger. Iona keeps hold of the paper while the breeze passes, then gives a small laugh. ‘I nearly let my proof go down the street.’ The blue arc has disappeared inside the fold again. Mae watches it with her head on one side, as if she is trying to see yesterday through the paper."
        "You helped Iona keep the folded paper from blowing away."
        :pattern "catch the fold with ?thing")

      (Beat "iona-memory" "iona-memory" iona.id
        "‘The tag was red, and I saw blue on it,’ Iona says softly. ‘I remember thinking it looked like an eye.’ She makes a circle with her finger, then stops before touching Mae's coat. ‘I could be wrong about where the blue was, but I'm not making up the colour.’ Mae nods at that. The colour is not what they disagree about."
        "Iona described the blue circle she remembers on the tag."
        :after #("catch-fold") :pattern "hear the blue memory from ?thing")

      (Beat "mae-memory" "mae-memory" mae.id
        "Mae points to the gap between two paving stones. ‘I thought the circle was beside the oval, like this gap beside my boot. I didn't see a blue mark on the wood.’ She smiles at Iona, then frowns. ‘I said that as if I could see the afternoon again. I can only remember it, and I wasn't looking every minute.’"
        "Mae described remembering the circle beside the oval."
        :after #("iona-memory") :pattern "hear the other memory from ?thing")

      (Beat "spread-paper" "spread-paper" iona.id
        "Iona sets the folded paper on the small table she brought outside. A red oval shows on one part; a blue arc runs close to it at the fold. ‘That's what I meant,’ she says. Mae bends near. ‘It does look as if the blue touches the red.’ For a moment she takes the drawing as support for Iona's memory, though part of it is still hidden."
        "Iona put the folded drawing on the table."
        :after #("mae-memory") :reveal #(#(paper table))
        :pattern "show the folded drawing with ?thing")

      (Beat "open-fold" "open-fold" iona.id
        "You hold one edge while Iona opens the fold. The paper gives a dry little crackle. Now the red oval and the blue circle sit apart, with plain paper between them. The fold had brought the blue arc close to the oval. Mae draws back. ‘I was too quick. I thought I could tell from the bit we could see.’ Iona studies the gap without speaking."
        "The opened drawing showed separate shapes."
        :after #("spread-paper") :pattern "open the drawing with ?thing")

      (Beat "iona-rethink" "iona-rethink" iona.id
        "Iona traces the air above the blue circle. ‘The fold confused me just now, too. I still remember the blue on the tag, but this drawing doesn't prove it was there.’ She turns the paper slightly so Mae can see the clear strip between the shapes. Anwar leans over the other side of the table. ‘That gap is the part I nearly missed,’ he says."
        "Iona separated her memory from what the drawing shows."
        :after #("open-fold") :pattern "consider the gap with ?thing")

      (Beat "fetch-tag" "fetch-tag" mae.id
        "‘Wait here. I can bring the tag out,’ Mae says. She goes into Orchard Press and returns with the small wooden oval in her hand. Its red surface is dull, and its rounded edge rests against her thumb. Iona makes room at the table. Mae keeps hold of the tag for the moment; Anwar does not reach across her for it."
        "Mae brought the stock tag outside from the Crate Room."
        :after #("iona-rethink") :reveal #(#(tag.id mae.id))
        :pattern "invite the tag outside with ?thing")

      (Beat "show-tag" "show-tag" mae.id
        "Mae turns the tag over in her hand, then sets it on the table beside the open paper. Both faces are plain now. Iona brings her finger close to the drawing without covering either shape. ‘The red is like the oval I drew,’ she says. Mae agrees, but neither takes a plain face today as proof that nothing was near it yesterday."
        "Mae showed the plain faces and placed the tag on the table."
        :after #("fetch-tag") :reveal #(#(tag.id table))
        :pattern "compare the tag with ?thing")

      (Beat "measure-gap" "measure-gap" mae.id
        "You point first to the space on the drawing and then to the unmarked face of the tag. ‘Those answer different questions,’ Mae says. ‘One shows where Iona drew the shapes. The other shows what the tag looks like now.’ Anwar gives a slow nod. ‘If I carry one of them, I don't want to tell people it proves more than that.’"
        "You distinguished the drawing from the present tag."
        :after #("show-tag") :pattern "separate the questions with ?thing")

      (Beat "offer" "offer" anwar.id
        "Anwar rests his hands at his sides. ‘I'd like to carry one thing while I tell this. Which part do you want me to tell?’ He could take Iona's drawing and show how the fold changed its look, or borrow the tag from Mae and show its plain faces. Iona wants the paper kept open. Mae says a short loan of the tag would be all right."
        "Anwar offered to carry the drawing or borrow the tag."
        :after #("measure-gap") :pattern "weigh the two stories with ?thing")

      (Beat "choose-paper" "choose-paper" iona.id
        "You choose the drawing. Iona's shoulders ease. ‘Then tell him about the fold,’ she says. ‘He can show the gap without saying my memory has gone away.’ She leaves the paper flat on the table and points out which edge had folded over. Anwar waits on the other side; neither the drawing nor the tag has changed hands yet."
        "You chose the drawing; it remains on the table."
        :after #("offer") :group "story-choice"
        :pattern "choose the drawing with ?thing")

      (Beat "lift-paper" "lift-paper" iona.id
        "Iona lifts her hands clear and invites you to take the drawing. You slide your fingers under the open sheet and pick it up, keeping the red oval and blue circle apart. The light paper bends, but you catch the other edge before the fold closes. ‘That's it,’ Iona says. Mae holds the table steady while the breeze passes again."
        "You took Iona's open drawing from the table."
        :after #("choose-paper") :reveal #(#(paper "pack"))
        :pattern "lift the drawing with ?thing")

      (Beat "tell-fold" "tell-fold" anwar.id
        "With the paper in your hands, you show Anwar the old fold and then the gap between the shapes. He follows the line with a finger held above the page. ‘So the fold made the blue look close, and opening it changed what you could see.’ Iona says yes. She adds that her memory of the tag is still a memory, not something the paper can settle."
        "You told Anwar how the fold affected the view."
        :after #("lift-paper") :carry #(paper)
        :pattern "tell the fold to ?thing")

      (Beat "paper-end" "paper-end" anwar.id
        "You pass the open drawing to Anwar. He takes it by two corners, leaving the gap visible, and turns it toward the light. ‘I'll tell that part,’ he says. Iona watches until he has a good hold, then lets her hands fall. Mae picks up the tag to return it inside. The paper goes with Anwar; the tag does not."
        "Anwar took the drawing; Mae took the tag for return."
        :after #("tell-fold") :carry #(paper)
        :reveal #(#(paper anwar.id) #(tag.id mae.id))
        :pattern "hand the paper to ?thing")

      (Beat "choose-tag" "choose-tag" mae.id
        "You choose the tag. Mae touches the table beside it, not the wood itself. ‘You may take it to Anwar for a short loan,’ she says. ‘Please tell him it belongs back on the Crate Room shelf when he's finished.’ Iona looks at the plain red oval. ‘Tell him what it shows now, then. Don't make it speak for yesterday.’"
        "You chose the tag; Mae agreed to a short loan."
        :after #("offer") :group "story-choice"
        :pattern "choose the tag with ?thing")

      (Beat "lift-tag" "lift-tag" mae.id
        "With Mae's agreement, you lift the tag from the table. It is light, with a firm edge against your fingers. You turn it once: one plain face, then the other. Mae watches and points toward Anwar. ‘He can hold it while he tells that part. I'll bring it back to its shelf afterward.’ The drawing stays open on the table."
        "You took the tag from the table for the agreed loan."
        :after #("choose-tag") :reveal #(#(tag.id "pack"))
        :pattern "lift the tag with ?thing")

      (Beat "tell-faces" "tell-faces" anwar.id
        "You show Anwar each face in turn. ‘Plain now,’ he says, taking care not to touch the tag before you offer it. Mae confirms that he may borrow it briefly. Iona points to the drawing. ‘And the blue circle there is beside the oval. I still remember it on the tag, but I can't show you that afternoon on either thing.’"
        "You told Anwar what the tag shows now."
        :after #("lift-tag") :carry #(tag.id)
        :pattern "tell the plain faces to ?thing")

      (Beat "tag-end" "tag-end" anwar.id
        "You pass the tag to Anwar. He closes his hand around the small oval, then opens it to see the red face again. ‘Plain now,’ he says, ‘and back to Mae when I'm finished.’ Mae agrees to return it to the shelf. Iona picks up her drawing, leaving the table clear. Anwar has the actual tag, not the paper."
        "Anwar took the tag on loan; Iona took her drawing."
        :after #("tell-faces") :carry #(tag.id)
        :reveal #(#(tag.id anwar.id) #(paper iona.id))
        :pattern "hand the tag to ?thing")

      (Beat "ask-shelf" "ask-shelf" mae.id
        "‘The tag is kept on a high shelf in the Crate Room,’ Mae says. ‘It's a stock tag for marking, though its faces are plain at present.’ She keeps her voice warm as she answers Anwar's question about the red wood. ‘Being small makes it easy to hold. It doesn't make it a note of everything that happened near it.’"
        "Mae explained where the tag is kept and what it is for."
        :after #("show-tag") :pattern "ask about the shelf with ?thing")

      (Beat "ask-sight" "ask-sight" iona.id
        "Iona closes one eye and holds up a finger. ‘Yesterday I saw blue and red close together. I remember the blue on the tag. When we opened my drawing today, I saw a gap between the shapes on the paper.’ She lowers her hand. ‘Those are two different moments. I don't want Anwar to think I watched the tag the whole afternoon.’"
        "Iona distinguished her earlier memory from the open drawing."
        :after #("iona-rethink") :pattern "ask about the two sights with ?thing")

      (Beat "ask-anwar" "ask-anwar" anwar.id
        "‘A thing in my hand helps me keep a story straight,’ Anwar says. ‘But I don't want to carry both and pretend they say the same thing.’ He smiles at Mae and Iona. ‘You two can still remember it differently. I only need to know which part you want me to show, and what I must not say it proves.’"
        "Anwar explained why he wants one thing to carry."
        :after #("offer") :pattern "ask about the telling with ?thing")
    )
    :rooms [lime.id kite.id press.id crate-room.id]
    :closed [press.id crate-room.id]
    :cast {mae.id lime.id iona.id lime.id anwar.id lime.id}
    :props {tag.id crate-room.id paper iona.id table lime.id}
    :local {paper (Entity "item" "the drawing" #("drawing" "paper")
                    "Iona's sheet of paper has a fold across it.")
            table (Entity "feature" "the small table" #("table")
                    "A small table with room for a sheet of paper and a light tag.")}
    :fixtures [tag.id paper table]
    :open-holders {table "on"}
    :aliases {mae.id #("mae") iona.id #("iona") anwar.id #("anwar")
              tag.id #("stock tag" "tag")}
    :answers {"where is the stock tag" tag-place
              "where is the paper" paper-place
              "what does the paper show" paper-picture
              "what do they remember" remembered
              "what did we choose" chosen
              "what does the tag show" tag-evidence}
    :village v))

(setv common
  #("catch the fold with iona"
    "where is the paper"
    "hear the blue memory from iona"
    "hear the other memory from mae"
    "where is the paper"
    "what does the paper show"
    "show the folded drawing with iona"
    "where is the paper"
    "what does the paper show"
    "open the drawing with iona"
    "what does the paper show"
    "consider the gap with iona"
    "where is the stock tag"
    "invite the tag outside with mae"
    "where is the stock tag"
    "what does the tag show"
    "compare the tag with mae"
    "where is the stock tag"
    "what does the tag show"
    "separate the questions with mae"
    "weigh the two stories with anwar"))

(setv walkthroughs
  {"paper-end"
   (+ common
      #("what did we choose"
        "where is the paper"
        "choose the drawing with iona"
        "what did we choose"
        "where is the paper"
        "lift the drawing with iona"
        "where is the paper"
        "tell the fold to anwar"
        "where is the paper"
        "where is the stock tag"
        "hand the paper to anwar"))
   "tag-end"
   (+ common
      #("what did we choose"
        "where is the stock tag"
        "choose the tag with mae"
        "what did we choose"
        "where is the stock tag"
        "lift the tag with mae"
        "where is the stock tag"
        "tell the plain faces to anwar"
        "where is the stock tag"
        "where is the paper"
        "hand the tag to anwar"))})

(setv optional-walkthroughs
  {"paper-end"
   (+ common
      #("ask about the shelf with mae"
        "ask about the two sights with iona"
        "ask about the telling with anwar"
        "what do they remember"
        "choose the drawing with iona"
        "where is the paper"
        "lift the drawing with iona"
        "where is the paper"
        "tell the fold to anwar"
        "hand the paper to anwar"))
   "tag-end"
   (+ common
      #("ask about the shelf with mae"
        "ask about the telling with anwar"
        "choose the tag with mae"
        "where is the stock tag"
        "lift the tag with mae"
        "where is the stock tag"
        "ask about the two sights with iona"
        "what do they remember"
        "tell the plain faces to anwar"
        "hand the tag to anwar"))})
