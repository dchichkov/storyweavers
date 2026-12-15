"A kite, a chip, and a change of mind on Lime Fold."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      naji (v.fact "naji-hess")
      anwar (v.fact "anwar-hess")
      mae (v.fact "mae-cole")
      home (v.fact "birchfield-25-lime-fold")
      street (v.fact "lime-fold")
      kite "hess-kite-frame"
      chip "hess-kite-chip"
      board "hess-kite-board"
      stand "hess-kite-stand"
      tracing "hess-kite-tracing")

(assert (and (= (get naji.fields "pronouns") "he")
             (= (get anwar.fields "pronouns") "he")
             (= (get mae.fields "pronouns") "she")))
(assert (in naji.id (anwar.targets "child")))
(assert (in mae.id (anwar.targets "neighbor")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")))
(assert (and (= (home.one "street") street.id)
             (in home.id (street.targets "buildings"))))

(setv entry-room street.id
      anchor-facts #("naji-hess" "anwar-hess" "mae-cole"
                     "birchfield-25-lime-fold" "lime-fold"))

(defn kite-place [w] (at-item w kite))
(defn chip-place [w] (at-item w chip))
(defn tracing-place [w] (at-item w tracing))

(defn choice-state [w]
  (cond
    (.get w.story "choose-mend")
      "Naji chose to fit the chip and mend the kite."
    (.get w.story "choose-keep")
      "Naji chose to keep the break open and make a tracing."
    (.get w.story "weigh-ways")
      "Naji has heard both ideas and has not chosen either one."
    True
      "Naji has not yet decided what to do with the break."))

(defn break-state [w]
  (cond
    (.get w.story "bind-frame")
      "The chip is fitted against the frame and the split is bound with string."
    (.get w.story "fit-chip")
      "The chip is against the frame, but the split has not been bound."
    (.get w.story "set-chip")
      "The chip and the broken kite are separate on the board."
    (.get w.story "uncover-chip")
      "The break is open, and the chip has been found."
    True
      "The frame has split; the small chip has not been found."))

(defn memory-state [w]
  (if (.get w.story "remember-notch")
    "Anwar remembered making a small cut in the wood while cutting a notch earlier. He cannot say that the small cut alone caused the whole split."
    "Anwar has not yet remembered making a small cut in the frame."))

(setv story-type
 (connected-story
  "Naji and the Green Chip"
  street.id
  "Crack! Naji's small kite drops onto the paving on Lime Fold, its wooden frame split beside a red string. Anwar reaches for the loose string, ready to bind the break. Naji looks hard at his hand. ‘I pulled too hard,’ he says. Mae, their neighbour, stops at the curb. A tiny green edge shows beneath the fallen frame."
  "Help Naji find out what is under the frame and decide what to do with his kite."
  {"mend-end" #("kite-mended" "The kite stands with its split bound and the chip fitted against the frame.")
   "keep-end" #("break-kept" "The broken kite, chip and tracing remain together on the board.")}

  #((Beat "steady-fall" "steady-fall" naji.id
     "You crouch beside Naji and steady the kite where it fell. The paper gives a dry little rustle under your fingers. Naji's low voice is almost lost in the sound. ‘I only wanted to see if it would lift.’ He keeps his hand near the red string but doesn't pull it. The split runs along one side of the thin wooden frame."
     "You steadied the fallen kite."
     :pattern "steady the kite with ?thing")

    (Beat "hold-string" "hold-string" anwar.id
     "Anwar catches the loose string before it can wind round his boot. ‘I can tie the wood together now,’ he says. Naji looks at the split and shakes his head. At your suggestion, Anwar holds the string still instead. He is a grocer, used to making a quick tie; this time he waits for Naji to see what is under the frame."
     "Anwar held the string instead of binding the frame."
     :after #("steady-fall")
     :pattern "stay the string with ?thing")

    (Beat "uncover-chip" "uncover-chip" naji.id
     "You lift the edge of the frame with Naji and set it gently back on the paving. A little wooden chip comes free from beneath it. One side has a spot of green paint; the other has a straight, shallow cut. Naji crouches closer. ‘That wasn't on my hand,’ he says. The chip lies beside the kite where you can both see it."
     "You uncovered the chip beside the kite."
     :after #("hold-string")
     :reveal #(#(chip street.id))
     :pattern "uncover the green edge with ?thing")

    (Beat "compare-chip" "compare-chip" naji.id
     "You point from the green spot on the chip to a green spot beside the split. Naji follows the line with his finger, without fitting the pieces together. The cut on the chip meets the edge of a small notch in the frame. ‘So it came from there,’ he says. He looks up at Anwar, who has stopped winding the string."
     "Naji compared the chip with the notch."
     :after #("uncover-chip")
     :pattern "compare the green edges with ?thing")

    (Beat "remember-notch" "remember-notch" anwar.id
     "At your question, Anwar bends to see the straight cut. ‘Oh. I made that notch this morning, and I made a small cut in the wood beside it. I thought the little bit had stayed on.’ Naji blinks. Anwar lets the string hang loose. ‘I was ready to tie it at once. Let's leave it open until you've decided, Naji.’ Neither can tell whether the small cut alone caused the split."
     "Anwar remembered the earlier small cut and changed his mind about tying at once."
     :after #("compare-chip")
     :pattern "ask ?thing about the straight cut")

    (Beat "weigh-ways" "weigh-ways" naji.id
     "Naji rests his hands on his knees. ‘We could fit the chip back and tie the frame. I'd like to try the kite again.’ He looks at the green edge. ‘Or we could leave it apart and trace the pieces, so I can show where the notch was.’ You ask which matters today. He wants a moment to choose; nothing has moved."
     "Naji considered mending or keeping the break open."
     :after #("remember-notch")
     :pattern "weigh the two ways with ?thing")

    (Beat "choose-mend" "choose-mend" naji.id
     "Naji gives a quick smile. ‘Let's mend it. I want to see it in the air again, even if that has to wait.’ Anwar offers him the loose length of string, but keeps it still while Naji points to the split. The kite and chip remain where they are. Naji wants the green side of the chip to face out."
     "Naji chose to mend the kite."
     :after #("weigh-ways") :group "kite-choice"
     :pattern "choose the mend with ?thing")

    (Beat "fit-chip" "fit-chip" naji.id
     "You lift the chip from the paving and fit it against the split while Naji steadies the kite. The green spots meet. The little straight cut is still visible, though the chip will not stay in place without a tie. ‘There,’ Naji says, holding the frame flat with one hand. The chip is against the kite; the string is not tied yet."
     "You fitted the chip against the frame."
     :after #("choose-mend")
     :reveal #(#(chip kite))
     :pattern "fit the chip with ?thing")

    (Beat "bind-frame" "bind-frame" anwar.id
     "At your request, Anwar passes the loose red string around the frame while you and Naji keep the chip in place. Naji holds one end and Anwar ties the other. The string crosses the split and holds the chip against the wood. ‘Not too tight,’ Naji says, and Anwar eases the last turn before he makes the knot."
     "Anwar bound the split with Naji and the visitor helping."
     :after #("fit-chip")
     :pattern "bind the split with ?thing")

    (Beat "raise-kite" "raise-kite" naji.id
     "Together you lift the kite from the paving and rest it on the small stand beside the board. The red tie shows against the wood, and a bit of green still shows at its edge. Naji taps the paper lightly. It gives a soft sound instead of a crack. He leaves the kite on the stand rather than pulling the string."
     "You and Naji rested the mended kite on the stand."
     :after #("bind-frame")
     :reveal #(#(kite stand))
     :pattern "raise the kite with ?thing")

    (Beat "mend-end" "mend-end" naji.id
     "Naji steps back from the stand. ‘I still want to fly it, but I'll wait until I have room to try.’ Anwar smiles at the little red knot. Mae points out the green spot still showing beside it, and Naji leans over to see. ‘I won't forget where it was,’ he says. The kite stays on the stand."
     "Naji left the bound kite on the stand."
     :after #("raise-kite")
     :pattern "finish the mend with ?thing")

    (Beat "choose-keep" "choose-keep" naji.id
     "Naji looks once more at the chip. ‘I'd like to keep it apart for now. I can mend it another day, but I can't see the cut through a tight knot.’ Anwar lays the loose string beside the frame without tying it. The kite and chip are still on the paving. Naji points to the board as a place to work."
     "Naji chose to keep the break open."
     :after #("weigh-ways") :group "kite-choice"
     :pattern "choose the open break with ?thing")

    (Beat "set-kite" "set-kite" naji.id
     "You and Naji lift the broken kite by the paper edges and set it on the board. The split faces up. Anwar keeps the loose string from catching under the board as you move it. Naji looks back at the paving. ‘The chip is still there,’ he says. He leaves a space beside the kite for it."
     "You and Naji moved the broken kite onto the board."
     :after #("choose-keep")
     :reveal #(#(kite board))
     :pattern "set the broken kite with ?thing")

    (Beat "set-chip" "set-chip" naji.id
     "You pick the chip up by its plain edges and place it on the board beside the kite. Naji points the green spot toward the matching spot on the frame, leaving a little gap between them. ‘Now I can see both cuts,’ he says. Anwar leans close but doesn't touch either piece. The split remains open."
     "You placed the chip beside the broken kite."
     :after #("set-kite")
     :reveal #(#(chip board))
     :pattern "set the chip beside ?thing")

    (Beat "trace-break" "trace-break" naji.id
     "Naji brings out a small sheet and a pencil. You hold one edge of the sheet on the board while he draws the chip and the shape of the notch. He adds a little green mark beside each. ‘The gap is bigger in my drawing,’ he says with a laugh, and draws an arrow to make his meaning clear. He leaves the tracing on the board."
     "Naji made a tracing and left it on the board."
     :after #("set-chip")
     :reveal #(#(tracing board))
     :pattern "trace the break with ?thing")

    (Beat "keep-end" "keep-end" naji.id
     "Naji studies the drawing beside the actual chip. ‘I can show this when I ask about mending it,’ he says. Anwar reaches toward the string, then leaves it loose. Mae smiles at the arrow Naji added. The kite, chip and tracing stay on the board, with the cut and the matching green spots still open to view."
     "Naji left the break and tracing visible on the board."
     :after #("trace-break")
     :pattern "finish the tracing with ?thing")

    (Beat "mae-morning" "mae-morning" mae.id
     "Mae shifts her glasses and thinks back. ‘I saw Anwar with the kite this morning, before I went out. I was across the street, so I couldn't see what his hands were doing.’ She smiles at Naji. ‘I did see you hold it up afterward. The green paper was bright even from there.’ She doesn't claim to have seen the small cut."
     "Mae described what she saw earlier."
     :after #("steady-fall")
     :pattern "ask ?thing about the morning")

    (Beat "naji-kite" "naji-kite" naji.id
     "Naji says he likes the little kite because he can carry it outside without folding its paper. ‘I was going to try it here first, just a short lift.’ His quick smile returns. ‘I didn't mean to make that sound.’ He remembers the crack and his own hard pull, but he doesn't know from that sound alone where the wood first gave way."
     "Naji described his plan for the kite."
     :after #("steady-fall")
     :pattern "ask ?thing about his kite")

    (Beat "anwar-string" "anwar-string" anwar.id
     "Anwar describes the string that came loose when the kite fell. ‘There was enough left for a tie, and that's what I thought of first.’ He rubs a thumb along his sleeve. ‘At the store I tie things in a hurry. But this is Naji's kite, and I hadn't stopped to ask what he wanted to see before I tied anything over it.’"
     "Anwar explained why he first reached for the string."
     :after #("hold-string")
     :pattern "ask ?thing about the loose string")

    (Beat "mae-cut" "mae-cut" mae.id
     "Mae remembers the straight cut you compared with the notch. ‘Those edges told you where the little piece fit,’ she says. ‘I can't tell you the whole story just from looking at them.’ As a barber she knows a clean cut from a rough edge, but she doesn't pretend that makes her a kite maker. She asks Naji what he noticed first."
     "Mae distinguished the cut from a full account of the break."
     :after #("compare-chip")
     :pattern "ask ?thing about the cut")

    (Beat "naji-flight" "naji-flight" naji.id
     "‘A kite doesn't have to fly today,’ Naji says, though he glances up at the wide sky. ‘I wanted to know what we were doing with it before I pulled the string and hoped.’ He tells you he can ask Anwar to help another day too. His voice is quiet, but the wish is clear: he wants a turn at deciding about his own kite."
     "Naji said he wanted to decide about his kite."
     :after #("remember-notch")
     :pattern "ask ?thing about another flight"))

  :rooms [street.id home.id]
  :closed [home.id]
  :cast {naji.id street.id anwar.id street.id mae.id street.id}
  :props {kite street.id chip None board street.id stand street.id tracing None}
  :local {kite (Entity "feature" "small kite" #("kite")
                       "A small paper kite with a wooden frame, green paint and a red string.")
          chip (Entity "feature" "wooden chip" #("chip")
                       "A small wooden chip with a green spot and a shallow straight cut.")
          board (Entity "feature" "work board" #("board")
                        "A flat board with room for the kite and small pieces.")
          stand (Entity "feature" "small stand" #("stand")
                        "A small stand beside the work board.")
          tracing (Entity "feature" "break tracing" #("tracing")
                          "A sheet with a drawing of a chip, a notch and an arrow.")}
  :fixtures [kite chip board stand tracing]
  :open-holders {kite "on" board "on" stand "on"}
  :aliases {naji.id #("naji") anwar.id #("anwar") mae.id #("mae")}
  :answers {"where is the kite" kite-place
            "where is the chip" chip-place
            "where is the tracing" tracing-place
            "what did naji choose" choice-state
            "what happened to the break" break-state
            "what did anwar remember" memory-state}
  :village v))

(setv common
 #("steady the kite with naji"
   "stay the string with anwar"
   "ask anwar about the loose string"
   "where is the chip"
   "uncover the green edge with naji"
   "where is the chip"
   "compare the green edges with naji"
   "what did anwar remember"
   "ask anwar about the straight cut"
   "what did anwar remember"
   "weigh the two ways with naji"
   "what did naji choose"))

(setv mend-route
 #("choose the mend with naji"
   "what did naji choose"
   "where is the chip"
   "fit the chip with naji"
   "where is the chip"
   "what happened to the break"
   "bind the split with anwar"
   "what happened to the break"
   "where is the kite"
   "raise the kite with naji"
   "where is the kite"
   "finish the mend with naji"))

(setv keep-route
 #("choose the open break with naji"
   "what did naji choose"
   "where is the kite"
   "set the broken kite with naji"
   "where is the kite"
   "where is the chip"
   "set the chip beside naji"
   "where is the chip"
   "where is the tracing"
   "trace the break with naji"
   "where is the tracing"
   "finish the tracing with naji"))

(setv walkthroughs
 {"mend-end" (+ common mend-route)
  "keep-end" (+ common keep-route)})

(setv optional-common
 #("steady the kite with naji"
   "ask mae about the morning"
   "ask naji about his kite"
   "stay the string with anwar"
   "ask anwar about the loose string"
   "where is the chip"
   "uncover the green edge with naji"
   "where is the chip"
   "compare the green edges with naji"
   "ask mae about the cut"
   "ask anwar about the straight cut"
   "ask naji about another flight"
   "weigh the two ways with naji"))

(setv optional-walkthroughs
 {"mend-end" (+ optional-common mend-route)
  "keep-end" (+ optional-common keep-route)})
