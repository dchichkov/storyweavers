"A strip, six steps, and Ada's mat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "alderbank-25-wren-lane-doormat")
      home (v.fact "alderbank-25-wren-lane")
      lane (v.fact "wren-lane")
      close (v.fact "alder-close")
      ada (v.fact "ada-firth")
      morgan (v.fact "morgan-dill")
      jules (v.fact "jules-penn"))

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "owner") home.id)))
(assert (and (not (get mat.fields "portable"))
             (not (mat.allowed? "shift" ada.id))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") lane.id)
             (= (lane.attribute "access") "open")))
(assert (and (= (get ada.fields "pronouns") "she")
             (= (get morgan.fields "pronouns") "they")
             (= (get jules.fields "pronouns") "he")))
(assert (and (in close.id (lane.targets "joins"))
             (in morgan.id (ada.targets "neighbor"))))

(setv entry-room lane.id
      anchor-facts #("alderbank-25-wren-lane-doormat"
                     "alderbank-25-wren-lane"
                     "wren-lane"
                     "alder-close"
                     "ada-firth"
                     "morgan-dill"
                     "jules-penn")
      strip "mat-count-paper-strip"
      board "mat-count-work-board"
      card "mat-count-card"
      ticks "mat-count-tick-slip"
      proof "mat-count-proof-slip"
      guide-rest "mat-count-guide-rest"
      long-rest "mat-count-long-rest"
      guide-mark "mat-count-guide-mark"
      arrow-mark "mat-count-arrow-mark")

(defn strip-place [w]
  (at-item w strip))

(defn mat-place [w]
  (at-item w mat.id))

(defn count-state [w]
  (cond
    (in "test-count" w.story)
    "The strip took three whole card lengths. The earlier six ticks counted half-card steps."
    (in "repeat-count" w.story)
    "Morgan repeated Ada's method and made six ticks. The whole-card test has not been done."
    (in "show-strip" w.story)
    "Ada said six cards, but the count has not yet been repeated outside."
    True
    "Ada has called the strip six cards wide; nobody has repeated her count outside yet."))

(defn prediction-state [w]
  (if (in "predict-short" w.story)
    (if (in "test-count" w.story)
      "You predicted fewer than six whole cards. The test gave three."
      "You predicted fewer than six whole cards. The test is still to come.")
    "You have not yet made a prediction about the whole-card count."))

(defn making-state [w]
  (cond
    (in "mark-guide" w.story)
    "The strip is a folded guide with a mark on its outside."
    (in "fold-guide" w.story)
    "The strip has been folded into a guide; its outside mark is still to come."
    (in "choose-guide" w.story)
    "Ada chose a folded guide. The choice did not fold or move the strip."
    (in "draw-arrow" w.story)
    "The strip is a long measure with an arrow at one end."
    (in "place-long" w.story)
    "The strip is on the long rest; its arrow is still to come."
    (in "choose-long" w.story)
    "Ada chose a long measure. The choice did not move the strip."
    True
    "Ada has not chosen what to make from the strip."))

(defn strip-mark-state [w]
  (cond
    (in "mark-guide" w.story)
    "A small pencil mark is visible on the outside of the folded strip."
    (in "draw-arrow" w.story)
    "A pencil arrow is visible at one end of the long strip."
    True
    "Neither the guide mark nor the arrow has been made."))

(defn slips-state [w]
  (cond
    (in "test-count" w.story)
    "The six-tick slip and the three-card proof slip are on the work board."
    (in "repeat-count" w.story)
    "The six-tick slip is on the work board. The proof slip has not been made."
    True
    "Neither count slip has been made."))

(setv story-type
  (connected-story
    "Ada's Six Half Steps"
    lane.id
    "Ada comes out to Wren Lane with a strip of paper and an impossible count. ‘My mat is six cards wide,’ she says, holding up a small card. Morgan sets a work board on the pavement and looks from the card to the strip. The strip looks much too short. Jules is just round the corner on Alder Close, where the two streets join."
    "Repeat Ada's count, predict what whole cards will show, and help her make something from the strip."
    {"guide-end" #("folded-guide" "Ada keeps the folded guide on its rest for now.")
     "long-end" #("long-measure" "Ada leaves the long measure on its rest for now.")}
    #(
      (Beat "show-strip" "show-strip" ada.id
        "Ada lays the paper strip on Morgan's work board. ‘I measured across my doormat with this before I came out. I left the mat on the floor.’ The cream coir mat has a gray edge, she says, and the strip reaches across its width. Morgan places the small card beside the paper. Even without counting, six whole cards look like far too many."
        "Ada put her mat-width strip on the work board."
        :reveal #(#(strip board))
        :pattern "ask ?thing to show the strip")

      (Beat "repeat-count" "repeat-count" morgan.id
        "Morgan takes the card and follows Ada's directions along the strip. ‘Start at the end. Move it halfway, then make a tick. Do that again.’ The card slides with a soft scrape; Morgan makes six ticks on a slip beside it. Ada smiles, then stops. Morgan's finger stays on the last tick. ‘Six moves,’ they say. ‘But were they six cards?’"
        "Morgan repeated the half-card steps and made six ticks."
        :after #("show-strip")
        :reveal #(#(ticks board))
        :pattern "repeat the count with ?thing")

      (Beat "predict-short" "predict-short" jules.id
        "At the corner you tell Jules about the six half-card moves. He holds his hands apart, then brings them closer. ‘I think fewer than six whole cards will fit. I don't know how many yet.’ You make the same prediction before either of you sees a whole-card test. Jules smiles. ‘Tell Morgan not to throw the six ticks away. They're useful too.’"
        "You predicted fewer than six whole cards."
        :after #("repeat-count")
        :pattern "predict a shorter result with ?thing")

      (Beat "test-count" "test-count" morgan.id
        "Back on Wren Lane, you ask Morgan to test the count. They put the card end to end along the strip, without the half-card overlap, and draw a short line for each whole length on a fresh slip. One, two, three. The third reaches the far end. Ada lets out a laugh. ‘Six little steps, three whole cards. I counted the moves as if each one was the full card.’"
        "The whole-card test gave three card lengths."
        :after #("repeat-count" "predict-short")
        :reveal #(#(proof board))
        :pattern "test the count with ?thing")

      (Beat "make-plans" "make-plans" ada.id
        "Ada touches one end of the strip. ‘I wanted something I could use when I plan a place for a tray near my door. I don't need another mat.’ She considers the paper. A folded guide could go in her pocket; a long measure would show the width at a glance. Morgan clears two rests beside the board. Ada waits for you to help her choose."
        "Ada considered a folded guide and a long measure."
        :after #("test-count")
        :pattern "ask ?thing what to make")

      (Beat "choose-guide" "choose-guide" ada.id
        "You suggest a folded guide. Ada nods quickly. ‘I can carry that out to the garden without the wind catching the whole length.’ Morgan points to the small rest and offers to fold the paper at the half-card steps. Ada agrees, but leaves the strip on the work board for the moment. It is still the same long strip, not yet folded."
        "Ada chose a folded guide; the strip has not moved."
        :after #("make-plans")
        :group "strip-choice"
        :pattern "choose the folded guide with ?thing")

      (Beat "fold-guide" "fold-guide" morgan.id
        "Morgan lays the card beside the paper and folds the strip back and forth at each half-card step. Six short sections make a neat stack. They place the folded strip on the small rest, keeping the ends together. Ada tries it against her palm and laughs. ‘That will fit in my pocket. I couldn't have put six whole cards in there.’"
        "Morgan folded the strip and placed it on the guide rest."
        :after #("choose-guide")
        :reveal #(#(strip guide-rest))
        :pattern "fold the guide with ?thing")

      (Beat "mark-guide" "mark-guide" strip
        "You make a small pencil mark on the outside of the folded paper. Ada holds the stack steady while you work. The mark gives her an end to start from when she opens it; it does not add another section. Morgan taps the six-tick slip on the board. ‘Those were the short moves. We can still see why you got six.’"
        "You marked the outside of the folded guide."
        :after #("fold-guide")
        :reveal #(#(guide-mark strip))
        :pattern "mark the outside of ?thing")

      (Beat "guide-end" "guide-end" ada.id
        "Ada opens one fold, then closes it again without lifting the guide from its rest. ‘I can count the short sections when I need them, or open the whole thing to see the width.’ She looks toward her door, then at Morgan. ‘Next time I say six cards, ask me what I moved.’ Morgan gives a quiet laugh, and Ada grins back."
        "The marked guide remains folded on its rest."
        :after #("mark-guide")
        :pattern "finish the guide with ?thing")

      (Beat "choose-long" "choose-long" ada.id
        "You suggest keeping the measure long. Ada holds her hands apart as if setting a tray between them. ‘Yes. I want to see the width without opening anything.’ Morgan points out the long rest beside the work board. Ada agrees to use it, but nobody has moved the strip yet. The six ticks and the whole-card test remain side by side."
        "Ada chose a long measure; the strip has not moved."
        :after #("make-plans")
        :group "strip-choice"
        :pattern "choose the long measure with ?thing")

      (Beat "place-long" "place-long" morgan.id
        "Morgan lifts the strip by its ends and places it straight along the long rest. A breeze raises one corner; Ada steadies it with a finger. The paper shows the width she brought out from the mat, not six whole cards. ‘I like seeing the ends,’ she says. Morgan leaves enough space at one end for a clear pencil arrow."
        "Morgan moved the strip to the long rest."
        :after #("choose-long")
        :reveal #(#(strip long-rest))
        :pattern "lay the long measure with ?thing")

      (Beat "draw-arrow" "draw-arrow" strip
        "You draw an arrow at one end of the long strip. Ada follows its point to the paper's edge. ‘That tells me where to start,’ she says. Morgan sets the card beside the rest for a moment: three end-to-end card lengths reach the other end. Ada grins at the old six-tick slip, still on the work board, and leaves it there."
        "You drew an arrow on the long measure."
        :after #("place-long")
        :reveal #(#(arrow-mark strip))
        :pattern "draw an arrow on ?thing")

      (Beat "long-end" "long-end" ada.id
        "Ada holds her hands over the two ends without covering the arrow. ‘That's the space I want to see before I bring a tray out,’ she says. She takes her hands away and leaves the long strip on its rest. Morgan gives the paper a last glance. The arrow points to the starting end; the other end stays clear and easy to see."
        "The arrow-marked measure remains on the long rest."
        :after #("draw-arrow")
        :pattern "finish the measure with ?thing")

      (Beat "mat-detail" "mat-detail" ada.id
        "‘It's plain on both sides,’ Ada says when you ask about the mat. ‘Cream coir, a gray edge, and round at the ends. I like wiping my boots there before I come in.’ She explains that she measured across it indoors and brought only the paper outside. The mat stayed on its floor; nobody needs to lift it for this work."
        "Ada described her mat and the earlier measurement."
        :pattern "ask ?thing about the mat")

      (Beat "overlap-detail" "overlap-detail" morgan.id
        "Morgan holds the card above the board, with one finger halfway along it. ‘On the earlier count I moved this far each time, not from one end of the card to the other.’ They point to a tick on the slip. ‘A tick is a good count of a move. It's only a bad count of whole cards if we forget how far the card moved.’"
        "Morgan explained the earlier half-card moves."
        :after #("repeat-count")
        :pattern "ask ?thing about the overlap")

      (Beat "card-detail" "card-detail" jules.id
        "Jules listens to your account of the card and the strip. ‘A familiar card can fool you if you watch your hand instead of the ends,’ he says softly. He makes two short moves in the air with his right hand. ‘I do that with a tool now and then. I'd rather hear how the test came out than guess the number for you.’"
        "Jules spoke about watching the ends of a measure."
        :after #("repeat-count")
        :pattern "ask ?thing about the card")

      (Beat "end-detail" "end-detail" morgan.id
        "Morgan points to the two ends of the proof slip. ‘The first whole card started at one end of Ada's strip. The third ended at the other. We didn't need to move her mat or make a mark on it.’ They turn the little slip so you can read its three lines. The earlier six-tick slip remains a separate record of the smaller moves."
        "Morgan explained where the whole-card test began and ended."
        :after #("test-count")
        :pattern "ask ?thing about the ends")

      (Beat "garden-detail" "garden-detail" ada.id
        "Ada rubs a little dry soil from her cuff. ‘I'm a gardener. I often bring a tray to the door, then find I've guessed the space badly. This strip gives me something to compare it with before I carry the tray.’ She smiles at the work board. ‘It won't tell me how heavy a tray is. I'll still have to find that out.’"
        "Ada explained why the width matters to her."
        :after #("make-plans")
        :pattern "ask ?thing about the tray")

      (Beat "rests-detail" "rests-detail" morgan.id
        "Morgan shows you the small rest and the long rest beside the board. ‘One has room for a folded stack. The other has room for the strip to lie out straight.’ They run a finger along the edge of each rest, not across the paper. ‘Either way, Ada can read her own measure. The rests don't change the width she measured.’"
        "Morgan described the two rests."
        :after #("test-count")
        :pattern "ask ?thing about the rests")

      (Beat "guide-detail" "guide-detail" ada.id
        "‘A fold is useful when my hands are full,’ Ada says. She shows you the width of her pocket with her fingers. ‘I can open the guide when I want the full width, or count the short sections if I need to talk about the steps.’ She glances at the slips. ‘I'll call them half-card steps, not whole cards this time.’"
        "Ada described how she could use the folded guide."
        :after #("choose-guide")
        :pattern "ask ?thing about the guide")

      (Beat "long-detail" "long-detail" morgan.id
        "Morgan looks along the long rest. ‘An arrow at the end gives Ada a place to start. The paper itself gives her the other end.’ They hold up the card, then lower it again. ‘She can compare the whole width without adding up the ticks. If she wants the count as well, the slips show how we got it.’"
        "Morgan described the use of the long measure."
        :after #("choose-long")
        :pattern "ask ?thing about the arrow")
      )
    :rooms [lane.id close.id home.id]
    :closed [home.id]
    :cast {ada.id lane.id morgan.id lane.id jules.id close.id}
    :props {mat.id home.id
            strip ada.id
            board lane.id
            card board
            ticks None
            proof None
            guide-rest lane.id
            long-rest lane.id
            guide-mark None
            arrow-mark None}
    :local {strip (Entity "feature" "the paper strip" #("strip" "paper")
                   "A strip of paper with an end at each side.")
            board (Entity "feature" "the work board" #("work board" "board")
                   "Morgan's low board gives the paper a flat place on the pavement.")
            card (Entity "feature" "the measuring card" #("measuring card" "card")
                  "A small straight card, useful for comparing lengths.")
            ticks (Entity "feature" "the six tick slip" #("six tick slip" "tick slip")
                   "A slip with six pencil ticks.")
            proof (Entity "feature" "the proof slip" #("proof slip")
                   "A slip with three lines, one for each whole card length.")
            guide-rest (Entity "feature" "the guide rest" #("guide rest")
                        "A small flat rest beside the work board.")
            long-rest (Entity "feature" "the long rest" #("long rest")
                       "A long flat rest beside the work board.")
            guide-mark (Entity "feature" "the guide mark" #("guide mark")
                        "A small pencil mark.")
            arrow-mark (Entity "feature" "the arrow mark" #("arrow mark" "arrow")
                        "A pencil arrow.")}
    :fixtures [mat.id strip board card ticks proof guide-rest long-rest guide-mark arrow-mark]
    :open-holders {board "on" guide-rest "on" long-rest "on" strip "on"}
    :aliases {ada.id #("ada") morgan.id #("morgan") jules.id #("jules")
              mat.id #("doormat" "mat")
              lane.id #("lane")
              close.id #("close")}
    :answers {"where is the strip" strip-place
              "where is the mat" mat-place
              "what did the measurement show" count-state
              "what did i predict" prediction-state
              "what will ada make" making-state
              "what is on the strip" strip-mark-state
              "where are the slips" slips-state}
    :village v))

(setv q #("where is the strip")
      beginning #("ask ada to show the strip")
      common (+ beginning q
                #("repeat the count with morgan") q
                #("go to alder close") q
                #("predict a shorter result with jules") q
                #("go to wren lane") q
                #("test the count with morgan") q
                #("ask ada what to make") q)
      guide-route (+ #("choose the folded guide with ada") q
                     #("fold the guide with morgan") q
                     #("mark the outside of strip") q
                     #("finish the guide with ada"))
      long-route (+ #("choose the long measure with ada") q
                    #("lay the long measure with morgan") q
                    #("draw an arrow on strip") q
                    #("finish the measure with ada"))
      longer-common (+ beginning q
                       #("ask ada about the mat") q
                       #("repeat the count with morgan") q
                       #("ask morgan about the overlap") q
                       #("go to alder close") q
                       #("ask jules about the card") q
                       #("predict a shorter result with jules") q
                       #("go to wren lane") q
                       #("test the count with morgan") q
                       #("ask morgan about the ends") q
                       #("ask morgan about the rests") q
                       #("ask ada what to make") q
                       #("ask ada about the tray") q)
      longer-guide (+ #("choose the folded guide with ada") q
                      #("ask ada about the guide") q
                      #("fold the guide with morgan") q
                      #("mark the outside of strip") q
                      #("finish the guide with ada"))
      longer-long (+ #("choose the long measure with ada") q
                     #("ask morgan about the arrow") q
                     #("lay the long measure with morgan") q
                     #("draw an arrow on strip") q
                     #("finish the measure with ada")))

(setv walkthroughs
  {"guide-end" (+ common guide-route)
   "long-end" (+ common long-route)}
  optional-walkthroughs
  {"guide-end" (+ longer-common longer-guide)
   "long-end" (+ longer-common longer-long)})
