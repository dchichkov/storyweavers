"A folded drawing, a blue pencil, and a surprise with two possible shapes."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "jules-penn-pencil")
      jules (v.fact "jules-penn")
      rafi (v.fact "rafi-penn")
      mara (v.fact "mara-venn")
      home (v.fact "alderbank-23-brook-turn")
      brook (v.fact "brook-turn")
      row (v.fact "miller-row")
      paper "penn-bun-paper"
      crate "penn-bun-crate"
      pavement "penn-bun-pavement"
      board "penn-bun-board"
      picture "penn-bun-picture"
      strip "penn-bun-strip")

(assert (and (= (pencil.one "owner") jules.id)
             (pencil.allowed? "shift" jules.id)
             (pencil.allowed? "lend" jules.id)))
(assert (and (= (pencil.attribute "base") "wood")
             (= (pencil.attribute "hue") "blue")
             (= (get pencil.fields "slot") "desk")))
(assert (and (= (get home.fields "access") "family")
             (= (pencil.one "kept-at") home.id)))
(assert (and (= (get jules.fields "pronouns") "he")
             (= (get rafi.fields "pronouns") "he")
             (= (get mara.fields "pronouns") "she")
             (= (rafi.one "parent") jules.id)))
(assert (and (= (brook.attribute "access") "open")
             (in row.id (brook.targets "joins"))))

(setv entry-room brook.id
      anchor-facts #("jules-penn-pencil" "jules-penn" "rafi-penn"
                     "mara-venn" "alderbank-23-brook-turn"
                     "brook-turn" "miller-row"))

(defn paper-place [w]
  (at-item w paper))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn surprise-state [w]
  (cond
    (in "open-picture" w.story)
      "Mara saw the bun and the words when the paper was opened. The picture won't be a surprise to her now."
    (in "tell-mara" w.story)
      "Mara knows a folded paper needs help, but she hasn't seen the picture inside it."
    True
      "Mara hasn't been told about the paper. Rafi wants the picture inside it to be a surprise."))

(defn slip-state [w]
  (if (in "corner-slip" w.story)
    (+ "Rafi tucked a corner under the crate; the paper slipped onto the pavement and the corner tore. "
       (paper-place w))
    "Rafi hasn't tucked the corner under the crate. The folded paper is still on top."))

(defn plan-state [w]
  (cond
    (in "patch-picture" w.story)
      "The open picture has a strip across its torn corner."
    (in "open-picture" w.story)
      "The paper is open on the board. Mara has seen the picture; the torn corner still needs its strip."
    (in "weight-paper" w.story)
      "Jules's pencil is across the folded paper on the crate."
    (in "slide-paper" w.story)
      "The folded paper is on the crate, but Jules hasn't placed the pencil across it yet."
    (in "choose-weight" w.story)
      "Rafi chose the pencil and the crate. The paper hasn't been moved for that plan yet."
    (in "choose-open" w.story)
      "Rafi chose to open the paper on the board. The paper hasn't been moved for that plan yet."
    (in "compare-plans" w.story)
      "Rafi can keep the picture folded under the pencil or open it on the board and mend the corner."
    True
      "Rafi hasn't chosen how to deal with the paper."))

(defn mara-view [w]
  (cond
    (in "open-picture" w.story)
      "Mara has seen the drawing of a great bun and the words for her."
    (in "tell-mara" w.story)
      (+ "Mara came to help with the folded paper. She hasn't seen inside it. "
         (paper-place w))
    True
      "Mara is on Miller Row. She hasn't seen the paper on Brook Turn."))

(setv story-type
 (connected-story
  "Rafi's Bun Under a Blue Pencil"
  brook.id
  "A folded paper jumps on a crate as a breeze comes round Brook Turn. Rafi catches it with both hands. ‘It's for Mara,’ he whispers. Inside is his drawing of a great bun and a few words for her. He wants her to see it as a surprise. Jules stands beside him, watching the corner lift again."
  "Help Rafi deal with the folded drawing and its torn corner."
  {"weight-end" #("folded-surprise" "The folded drawing stays on the crate under Jules's pencil. Mara has not seen its picture.")
   "open-end" #("open-picture" "The drawing is open on the board with its corner mended. Mara has seen it sooner than Rafi intended.")}
  #(
   (Beat "notice-paper" "notice-paper" rafi.id
    "Rafi keeps one hand on the paper and points with the other. ‘I drew a bun as big as Mara's head. Don't tell her that bit!’ Jules smiles, then catches the rising fold with a fingertip. The crate is low and dry, but a little air can get under the paper. Rafi wants both hands free to get the corner to stay."
    "Rafi explained what he wants to keep a surprise."
    :pattern "notice the paper with ?thing")

   (Beat "fetch-pencil" "fetch-pencil" jules.id
    "‘My pencil might hold a fold,’ Jules says softly. He goes to his home and comes back with the blue wooden pencil from his desk. He holds it in his own hand, turning its plain side toward you. ‘I'll place it if Rafi wants it there. First let's see what the paper needs.’ The pencil has not touched the drawing."
    "Jules brought his pencil from his desk and holds it."
    :after #("notice-paper")
    :reveal #(#(pencil.id jules.id))
    :pattern "ask ?thing to fetch the pencil")

   (Beat "corner-slip" "corner-slip" rafi.id
    "Rafi pushes one corner under the edge of the crate. ‘There. It can't fly now.’ He lets go too soon. The fold slides off the top, catches on the edge and tears with a small dry sound. The paper lands on the pavement, still folded. Rafi's mouth opens. ‘I thought the crate would hold it, not catch it.’"
    "Rafi's attempt moved the paper to the pavement and left a corner torn."
    :after #("notice-paper")
    :reveal #(#(paper pavement))
    :pattern "watch ?thing tuck the corner")

   (Beat "send-for-mara" "send-for-mara" rafi.id
    "Rafi crouches but doesn't pull at the torn corner. ‘Mara is on Miller Row. She's good with her hands. Could you ask her to help, without telling her what's in it?’ Jules nods. ‘She'll need to know about the fold and the tear. She doesn't need the words inside just yet.’ Rafi gives you a quick, worried look."
    "Rafi asked the visitor to find Mara without giving away the picture."
    :after #("fetch-pencil" "corner-slip")
    :pattern "ask ?thing how to find help")

   (Beat "tell-mara" "tell-mara" mara.id
    "You find Mara on Miller Row and tell her that a folded paper has a torn corner. Rafi would like help without having the inside seen. ‘I can look at the edge,’ she says. ‘I can't promise I can mend what I can't see.’ She walks ahead to Brook Turn, leaving you to follow. Her boots make a quick, even sound on the paving."
    "Mara heard enough to offer help and went to Brook Turn."
    :after #("send-for-mara")
    :reveal #(#(mara.id brook.id))
    :pattern "tell ?thing about the folded paper")

   (Beat "test-edge" "test-edge" mara.id
    "Mara crouches beside the paper and lets a fingertip rest near the tear. ‘The corner has split across the fold. If I pull it while it's shut, I might make the split longer.’ Rafi leans close, then draws back. Mara doesn't open the sheet. Jules holds his pencil clear while she shows you the small gap in the edge."
    "Mara found the split without opening the paper."
    :after #("tell-mara")
    :pattern "test the torn edge with ?thing")

   (Beat "compare-plans" "compare-plans" jules.id
    "Jules points to the crate and then to the flat board beside it. ‘We could move the paper back to the crate and I could set my pencil across the fold. The tear would wait. Or we could open it on the board and mend the corner now.’ Mara adds, ‘If we open it, I'll see the inside.’ Rafi takes a long breath."
    "Jules offered a folded plan and an open plan."
    :after #("test-edge")
    :pattern "compare the two plans with ?thing")

   (Beat "choose-weight" "choose-weight" rafi.id
    "Rafi looks at Mara, then puts a hand over his own eyes and laughs. ‘The pencil, please. I still want to show her later.’ Mara turns her face away from the fold. Jules agrees to place his pencil once the paper is back on the crate. For now the pencil is in his hand and the paper is still on the pavement."
    "Rafi chose to keep the drawing folded."
    :after #("compare-plans") :group "paper-choice"
    :pattern "choose the folded plan with ?thing")

   (Beat "slide-paper" "slide-paper" paper
    "You lift the folded paper by its sound edge and slide it onto the top of the crate. The torn corner stays clear of the crate's edge this time. Rafi watches your hands rather than reaching under the fold. ‘That side goes on top,’ he says, pointing to the blank outside. The pencil is still with Jules."
    "The visitor moved the folded paper from the pavement to the crate."
    :after #("choose-weight")
    :reveal #(#(paper crate))
    :pattern "slide ?thing onto the crate")

   (Beat "weight-paper" "weight-paper" jules.id
    "Jules lays his blue pencil across the fold. It rests along the paper, not over the torn corner, and the fold stops lifting in the breeze. Rafi tests the air with an open hand and grins. Mara keeps her eyes on him. ‘I'm very interested in this paper,’ she says, ‘but I can wait for the inside.’"
    "Jules placed his pencil on the folded paper."
    :after #("slide-paper")
    :reveal #(#(pencil.id paper))
    :pattern "ask ?thing to weight the fold")

   (Beat "weight-end" "weight-end" rafi.id
    "Rafi walks around the crate to see whether the blank side still covers the drawing. It does. ‘I'll show you when I'm ready,’ he tells Mara. She gives him a little bow. Jules leaves the pencil where he put it; its blue side is visible across the fold. The torn corner is still not mended, but the surprise is still Rafi's to give."
    "The drawing remains folded under the pencil."
    :after #("weight-paper")
    :pattern "leave the surprise folded with ?thing")

   (Beat "choose-open" "choose-open" rafi.id
    "Rafi looks from the split corner to Mara. ‘I'd rather mend it now,’ he says. ‘Even if you see it.’ Mara asks him if he is sure, and he nods, though his smile has gone small. Jules offers the flat board as a place to work. The paper remains folded on the pavement; nobody has opened or moved it yet."
    "Rafi chose to open and mend the drawing."
    :after #("compare-plans") :group "paper-choice"
    :pattern "choose the open plan with ?thing")

   (Beat "shift-paper" "shift-paper" paper
    "You lift the folded sheet by its sound edge and carry it the short distance to the board. Rafi holds the board steady while you lower the paper onto it. The torn corner lies free, away from the board's edge. Mara brings her hands close but waits for Rafi. Jules keeps the blue pencil in his own hand."
    "The visitor moved the folded paper from the pavement to the board."
    :after #("choose-open")
    :reveal #(#(paper board))
    :pattern "shift ?thing onto the board")

   (Beat "open-picture" "open-picture" mara.id
    "At Rafi's nod, you hold one side while Mara opens the other. A great round bun fills the page, with Mara's name below it and a small ‘thank you’ at the top. ‘Oh!’ she says. Rafi had wanted to see her face later; now she has seen the picture early. He looks down, then lets her smile draw one from him."
    "Mara saw Rafi's picture when the paper was opened."
    :after #("shift-paper")
    :reveal #(#(picture paper))
    :pattern "open the drawing with ?thing")

   (Beat "patch-picture" "patch-picture" rafi.id
    "Rafi brings a narrow strip from his pocket. Mara holds the two sides of the split together while he presses the strip across them. It covers a small bit of the bun's edge, but the corner stays flat when he lifts a finger. ‘A bun with a patch,’ he says. Mara answers, ‘That's a bun I'd remember.’"
    "Rafi and Mara mended the corner with a visible strip."
    :after #("open-picture")
    :reveal #(#(strip paper))
    :pattern "mend the corner with ?thing")

   (Beat "open-end" "open-end" jules.id
    "Jules sets a hand beside the board, careful not to cover the drawing. ‘You found a way to keep the corner,’ he tells Rafi. Mara traces the air above the enormous bun and thanks its maker. Rafi leaves the picture open on the board for her to see. His surprise came early, and the corner with its patch is there in plain sight."
    "The mended drawing remains open for Mara."
    :after #("patch-picture")
    :pattern "leave the drawing open with ?thing")

   (Beat "bun-story" "bun-story" rafi.id
    "‘Mara gave me a small bun once,’ Rafi tells you. ‘I wanted to draw one so big it would need both her hands.’ He spreads his arms much wider than the page. ‘Jules said I could write the words myself. I made the letters slowly.’ He points to the fold, not to the side with the drawing."
    "Rafi explained why he drew a large bun."
    :after #("notice-paper")
    :pattern "ask ?thing about the bun")

   (Beat "wood-story" "wood-story" jules.id
    "Jules turns his empty hand as though it still holds the pencil. ‘It's wood, and it writes well for me. I keep it at my desk when I'm home.’ He smiles at Rafi. ‘A pencil can make a picture, but this time it might help a picture stay where we want it. That wasn't what I went in to fetch it for yesterday.’"
    "Jules described his pencil and its usual place."
    :after #("fetch-pencil")
    :pattern "ask ?thing about the blue wood")

   (Beat "corner-story" "corner-story" rafi.id
    "Rafi points to the edge of the crate. ‘I thought the corner would be held underneath. I didn't see it catch when the rest slid.’ He makes a little sliding motion with his hand, then stops before touching anything. ‘Next time I want to watch the part I can't see from the top.’ Jules listens without taking over his account."
    "Rafi described how the corner caught."
    :after #("corner-slip")
    :pattern "ask ?thing about the caught corner")

   (Beat "edge-story" "edge-story" mara.id
    "Mara holds up two fingers with a small gap between them. ‘That's about how much of the corner I could see when I first bent down. The split went into the fold, so I couldn't tell how far it reached without opening the paper.’ She brings her fingers together. ‘A small edge can be hard to judge when the rest is hidden.’"
    "Mara described what she saw at the first inspection."
    :after #("test-edge")
    :pattern "ask ?thing what the edge showed")

   (Beat "plans-story" "plans-story" jules.id
    "‘A weight can keep a fold shut,’ Jules says, ‘but it won't mend a tear. A strip can join the corner, but someone has to see enough to place it.’ He taps the board beside the crate. ‘I like having both ideas on the table before Rafi decides what matters most to him.’ He leaves the decision to Rafi."
    "Jules described what each plan can do."
    :after #("compare-plans")
    :pattern "ask ?thing about weights and strips")

   (Beat "trace-crease" "trace-crease" paper
    "You run a finger just beside the crease, without pulling the paper. The line is sharp near the middle and softer toward the torn corner. Rafi watches your finger travel and follows it in the air with his own. ‘I folded it twice to make the edges meet,’ he says. ‘The first time they didn't quite fit.’"
    "The visitor followed the crease without moving the paper."
    :after #("test-edge")
    :pattern "trace the crease beside ?thing")
   )
  :rooms [brook.id row.id home.id]
  :closed [home.id]
  :cast {jules.id brook.id rafi.id brook.id mara.id row.id}
  :props {pencil.id home.id paper crate crate brook.id pavement brook.id
          board brook.id picture None strip rafi.id}
  :local {paper (Entity "feature" "the folded paper" #("paper" "drawing")
                  "A sheet of paper with a crease and a corner.")
          crate (Entity "feature" "the low crate" #("crate")
                  "A low crate with a flat top and a firm edge.")
          pavement (Entity "feature" "the pavement" #("paving")
                      "A patch of paving beside the crate.")
          board (Entity "feature" "the flat board" #("board")
                   "A flat board with room for a sheet of paper.")
          picture (Entity "feature" "the bun picture" #("picture" "bun")
                     "A great round bun drawn on paper, with words for Mara.")
          strip (Entity "feature" "the narrow strip" #("strip")
                   "A narrow strip for joining paper.")}
  :fixtures [pencil.id paper crate pavement board picture strip]
  :open-holders {crate "on" pavement "on" board "on" paper "on"}
  :aliases {jules.id #("jules") rafi.id #("rafi") mara.id #("mara")
            pencil.id #("pencil" "blue pencil")}
  :answers {"where is the paper" paper-place
            "where is the pencil" pencil-place
            "is the picture still a surprise" surprise-state
            "what did rafi do" slip-state
            "what is the plan" plan-state
            "what can mara see" mara-view}
  :village v))

(setv common
 #("notice the paper with rafi"
   "ask jules to fetch the pencil"
   "watch rafi tuck the corner"
   "ask rafi how to find help"
   "go to miller row"
   "tell mara about the folded paper"
   "go to brook turn"
   "test the torn edge with mara"
   "compare the two plans with jules"))

(setv folded-route
 #("choose the folded plan with rafi"
   "slide paper onto the crate"
   "ask jules to weight the fold"
   "leave the surprise folded with rafi"))

(setv open-route
 #("choose the open plan with rafi"
   "shift paper onto the board"
   "open the drawing with mara"
   "mend the corner with rafi"
   "leave the drawing open with jules"))

(setv walkthroughs
 {"weight-end" (+ common folded-route)
  "open-end" (+ common open-route)})

(setv optional-actions
 #("ask rafi about the bun"
   "ask jules about the blue wood"
   "ask rafi about the caught corner"
   "ask mara what the edge showed"
   "ask jules about weights and strips"
   "trace the crease beside paper"))

(setv optional-walkthroughs
 {"weight-end" (+ common optional-actions folded-route)
  "open-end" (+ common optional-actions open-route)})
