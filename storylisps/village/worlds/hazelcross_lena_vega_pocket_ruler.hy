"A street sign gives three people two ways to hear an instruction."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ruler (v.fact "lena-vega-pocket-ruler")
      lena (v.fact "lena-vega")
      inez (v.fact "inez-vega")
      huw (v.fact "huw-lang")
      home (v.fact "hazelcross-21-hazel-crescent")
      bindery (v.fact "clock-lane-bookbindery")
      street (v.fact "hazel-crescent"))

(assert (and (= (ruler.one "owner") lena.id)
             (ruler.allowed? "shift" lena.id)
             (ruler.allowed? "lend" lena.id)))
(assert (and (= (ruler.attribute "base") "wood")
             (= (ruler.attribute "mark") "none")
             (= (ruler.attribute "size") "small")))
(assert (and (= (get lena.fields "pronouns") "she")
             (= (get inez.fields "pronouns") "she")
             (= (get huw.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (get bindery.fields "access") "staff")
             (= (street.attribute "access") "open")))
(assert (and (in bindery.id (street.targets "buildings"))
             (in bindery.id (huw.targets "works-at"))
             (in lena.id (inez.targets "child"))))

(setv entry-room street.id
      anchor-facts #("lena-vega-pocket-ruler" "lena-vega" "inez-vega"
                     "huw-lang" "hazelcross-21-hazel-crescent"
                     "clock-lane-bookbindery" "hazel-crescent")
      sign "vega-edge-sign"
      ground "vega-edge-ground"
      board "vega-edge-board"
      fold-pad "vega-edge-fold-pad"
      trial-pad "vega-edge-trial-pad"
      flat-pad "vega-edge-flat-pad"
      cup "vega-edge-cup")

(defn sign-place [w]
  (at-item w sign))

(defn ruler-place [w]
  (at-item w ruler.id))

(defn cup-place [w]
  (at-item w cup))

(defn sign-words [w]
  (cond
    (in "fold-sign" w.story)
    "The blank end is folded under. TEA HERE is visible."
    (and (in "try-fold" w.story) (not (in "open-sign" w.story)))
    "Huw's first fold covers TEA HERE. Inez has not opened it again yet."
    True
    "TEA HERE is visible on the sign."))

(defn edge-choice [w]
  (cond
    (in "fold-sign" w.story)
    "The blank end is folded under. The sign takes less room on the fold patch."
    (in "slide-sign" w.story)
    "The whole sign lies flat on the far patch. It takes more room than a folded sign."
    (in "choose-fold" w.story)
    "Inez has chosen to fold the blank end, but the sign has not been folded for that choice yet."
    (in "choose-slide" w.story)
    "Inez has chosen to keep the sign flat, but it has not been slid to the far patch yet."
    (in "try-slide" w.story)
    "The sign lies flat on the trial patch. Inez has not chosen a final place for it."
    (in "open-sign" w.story)
    "Inez opened the first fold. The sign is flat again."
    (in "try-fold" w.story)
    "Huw folded the written end under for the first trial."
    True
    "No one has tried either reading of the instruction yet."))

(defn instruction-state [w]
  (cond
    (in "compare" w.story)
    "The two readings are to fold an edge under or to slide the whole sign. Inez compared them."
    (in "try-slide" w.story)
    "The fold and the slide have both been tried. Inez has not yet compared them aloud."
    (in "try-fold" w.story)
    "Huw heard fold the edge under. The other reading has not been tried yet."
    (in "words" w.story)
    "Lena said, ‘Bring the edge in.’ She did not say whether to fold or slide."
    True
    "Lena has not given her instruction yet."))

(defn ruler-use [w]
  (cond
    (in "measure-space" w.story)
    "Lena used her ruler as a length to compare the space, then took it back into her hand."
    (in "offer-ruler" w.story)
    "Lena has set her ruler on the board for the space check. She has not made the comparison yet."
    (in "choose-slide" w.story)
    "The flat plan needs a space check; Lena has not set out her ruler yet."
    True
    "Lena has not used her ruler for the space check."))

(setv story-type
  (connected-story
    "The Edge Inez Meant"
    street.id
    "A sheet slides across the paving just as Inez reaches for it. TEA HERE moves quickly past her boot, and Huw catches the corner with his foot. Lena has a small board ready outside, but the breeze has other ideas. Inez wants the sign seen without taking up the whole board. Huw wants the words to face the path. Neither wants to lose the sheet."
    "Help Inez test an instruction, then make the sign fit in a way she chooses."
    {"fold-end" #("blank-end-folded" "The blank end stays folded under on the board.")
     "slide-end" #("whole-sign-flat" "The whole sign stays flat on the far patch.")}
    #((Beat "catch-sign" "rescue-sign" sign
       "You lift the sheet from the paving and set it on the board before the breeze can take it again. Huw moves his boot and laughs at the dark print on the bottom of it. ‘I nearly stood on the tea,’ he says. Inez smooths the air above the paper with one hand. The words are at one end; the other end is blank."
       "You rescued the sign and set it on the board."
       :reveal #(#(sign board)) :pattern "lift ?thing onto the board")
      (Beat "words" "hear-words" lena.id
       "Lena looks from the sheet to the board. ‘Bring the edge in,’ she says. Huw reaches toward the written end, then stops. Inez points at the space beside the sheet, but Lena is watching the corner that caught the breeze. ‘Wait,’ Huw says. ‘Do you mean bring just the edge in, or bring the whole thing in?’"
       "Lena gave an instruction that has two possible readings."
       :after #("catch-sign") :pattern "ask ?thing for the words")
      (Beat "try-fold" "try-first-fold" huw.id
       "‘I heard fold it,’ Huw says. He turns the written end under and presses a light crease with his fingers, leaving the sheet on the fold patch. The paper gives a dry little crackle. He steps back with a quick smile. Inez leans forward instead. The patch is clear beside the folded sheet, but the words are underneath."
       "Huw tried folding the written end under."
       :after #("words") :reveal #(#(sign fold-pad))
       :pattern "try the fold with ?thing")
      (Beat "hidden-words" "find-hidden-words" inez.id
       "Inez bends until her curls nearly touch the board. ‘Where's the tea gone?’ she asks. Huw's smile drops. He lifts a corner just enough for her to see the first letter, then lets it fall back. ‘I made it smaller,’ he says, ‘but I hid what you wanted people to read.’ Inez taps the board, not the paper."
       "Inez found that Huw's first fold hid the words."
       :after #("try-fold") :pattern "find the words with ?thing")
      (Beat "open-sign" "open-first-fold" inez.id
       "At your suggestion Inez opens the folded end and lays the sheet flat on the middle of the board. The crease remains, but the letters show again. Huw rubs his thumb against his palm. ‘I went for the first thing I heard,’ he says. Inez smiles at him. ‘Good. Now we've seen what that first thing does.’"
       "Inez opened the first fold and brought the words back into view."
       :after #("hidden-words") :reveal #(#(sign board))
       :pattern "open the trial fold with ?thing")
      (Beat "try-slide" "try-whole-slide" huw.id
       "This time Huw keeps the sheet open and slides the whole sign onto the trial patch, farther from the edge of the board. Nothing is folded under. ‘That's another way to bring an edge in,’ he says. Inez can still read TEA HERE, though the open sheet covers more of the board than it did in the fold trial."
       "Huw tried sliding the whole sign without folding it."
       :after #("open-sign") :reveal #(#(sign trial-pad))
       :pattern "try the slide with ?thing")
      (Beat "compare" "compare-readings" inez.id
       "Inez holds a finger over the blank end. ‘A fold can save room without hiding the words, if we fold this end instead,’ she says. Huw points to the far patch. ‘Or the whole sheet can stay open there, if it fits.’ Lena asks Inez which she wants. The sheet remains flat on the trial patch while she thinks."
       "Inez compared a blank-end fold with a flat sign on the far patch."
       :after #("try-slide") :pattern "compare the readings with ?thing")
      (Beat "choose-fold" "choose-blank-fold" inez.id
       "‘Let's fold the blank end,’ Inez says. ‘I want some clear board beside the words for a cup.’ Huw nods at the end she indicates. Lena asks you to help Inez make the fold, rather than guessing which end she means. Inez has only made her choice; the sign is still open on the trial patch."
       "Inez chose to fold the blank end."
       :after #("compare") :group "edge-plan"
       :pattern "choose the blank fold with ?thing")
      (Beat "fold-sign" "fold-blank-end" inez.id
       "You hold the written end still while Inez turns the blank end underneath. Together you move the folded sign onto the fold patch. The paper makes a softer crackle than it did under Huw's hand. This time TEA HERE stays on top. Inez sets her finger beside the letters and finds a clear patch of board next to them."
       "You and Inez folded the blank end and moved the sign to the fold patch."
       :after #("choose-fold") :reveal #(#(sign fold-pad))
       :pattern "fold the sign with ?thing")
      (Beat "read-fold" "read-folded-sign" huw.id
       "Huw walks a few steps toward the path and reads the sign aloud. ‘Tea here.’ He comes back and points to the open space beside it. ‘That fold did what I wanted, too. I can read it from there.’ Inez presses the blank end once more, carefully keeping her hand away from the letters. The sheet stays on the fold patch."
       "Huw read the words after the blank end was folded."
       :after #("fold-sign") :pattern "read the folded sign with ?thing")
      (Beat "fold-end" "finish-folded-sign" inez.id
       "Inez holds her empty cup over the clear part of the board, then sets it down beside the folded sign. ‘Room for both,’ she says. Lena reads the words from the path, and Huw gives the corner a last glance as the breeze passes. The folded blank end remains under the sign; the letters remain on top."
       "The folded sign leaves clear board beside the cup."
       :after #("read-fold") :reveal #(#(cup board))
       :pattern "finish the small sign with ?thing")
      (Beat "choose-slide" "choose-flat-slide" inez.id
       "Inez shakes her head at the fold. ‘I'd rather keep the whole sheet open. That crease is enough for one morning.’ She points to the far patch, where the sheet might sit clear of the board's edge. Lena offers to check the space before anyone moves it there. The sign remains on the trial patch while they talk."
       "Inez chose to keep the sign flat and check the far patch."
       :after #("compare") :group "edge-plan"
       :pattern "choose the flat sign with ?thing")
      (Beat "offer-ruler" "set-out-ruler" lena.id
       "Lena takes her small wooden ruler from her pocket. Its plain face catches the soft light as she lays it on the board beside the sign. ‘I can use its length to compare the space,’ she says. ‘I don't need to write a number on anything.’ She leaves the sheet where it is; the ruler is ready for the check."
       "Lena set her ruler on the board for a length comparison."
       :after #("choose-slide") :reveal #(#(ruler.id board))
       :pattern "ask ?thing to set out her ruler")
      (Beat "measure-space" "measure-far-space" lena.id
       "Lena picks up her ruler and places it along the far patch, then along the open sheet. You keep a fingertip at each end as she compares the lengths. The patch is long enough for this sheet. ‘Just enough,’ Lena says, taking the ruler back into her hand. The sign has not moved from the trial patch yet."
       "Lena compared the far patch with the sheet and holds her ruler again."
       :after #("offer-ruler") :reveal #(#(ruler.id lena.id))
       :pattern "measure the far space with ?thing")
      (Beat "slide-sign" "slide-to-far-patch" inez.id
       "You and Inez slide the open sign together onto the far patch. She keeps the written end facing the path while you guide the blank end inside the edge of the board. It fits, just as the comparison suggested. Huw watches the last corner settle. The full sheet covers the patch, and no new fold hides any part of it."
       "You and Inez moved the whole sign to the far patch."
       :after #("measure-space") :reveal #(#(sign flat-pad))
       :pattern "slide the sign with ?thing")
      (Beat "slide-end" "finish-flat-sign" huw.id
       "Huw goes toward the path and reads the sign without bending down. ‘Tea here,’ he calls back. The breeze lifts one corner and lets it fall on the board again. Inez keeps her cup in her hand; the open sheet takes the space she might otherwise have used. Lena slips the ruler into her pocket, pleased with the fit."
       "The whole sign remains flat on the far patch."
       :after #("slide-sign") :pattern "finish the open sign with ?thing")
      (Beat "ask-wish" "hear-inez-wish" inez.id
       "‘It's only a little sign for our tea,’ Inez says. ‘I want someone passing to be able to read it, and I'd like a place for my cup if there is one.’ She grins at the thought of Huw's boot on the paper. ‘A sign under a boot isn't much use. I'm glad you caught it before it went farther.’"
       "Inez explained what she wants from the sign."
       :after #("catch-sign") :pattern "ask ?thing about her tea")
      (Beat "ask-mistake" "hear-huw-mistake" huw.id
       "Huw rubs the print from his boot with the side of his other shoe. ‘I heard edge and thought of a fold,’ he says. ‘When I did it, I chose the written end without asking. Inez was the one who saw what that covered.’ He looks at her with a small smile. ‘Next time I'll listen for which end, too.’"
       "Huw described the choice he made in the first trial."
       :after #("hidden-words") :pattern "ask ?thing about his fold")
      (Beat "ask-board" "hear-board-space" lena.id
       "Lena points out the patches on the board. ‘The middle gave us room to open the sheet. The fold patch and the far patch are places for different arrangements.’ She holds her hands apart to show the width, then brings them closer. ‘The sheet doesn't change size when we slide it. A fold is different.’"
       "Lena explained the space used by the two arrangements."
       :after #("try-slide") :pattern "ask ?thing about the patches")
      (Beat "ask-ruler" "hear-ruler-detail" lena.id
       "‘It's my pocket ruler,’ Lena says. ‘The wood is light, and its face is plain. I can compare one length with another without putting a mark on the board.’ She holds her hands a small distance apart to show its length. Huw says he likes a tool that fits in a pocket; Lena smiles and says she does too."
       "Lena described her small wooden ruler and the comparison it can make."
       :pattern "ask ?thing about her ruler")
      (Beat "ask-instruction" "hear-lena-thought" lena.id
       "Lena says, ‘I could see the corner near the edge, so I said bring it in. I didn't say what should move.’ She looks at Inez. ‘I should have asked whether you wanted the sheet smaller or farther from the edge.’ Huw says both are things a person might hear. Lena nods and watches the paper settle."
       "Lena explained why her instruction could be heard in two ways."
       :after #("words") :pattern "ask ?thing what she meant"))
    :rooms [street.id home.id bindery.id]
    :closed [home.id bindery.id]
    :cast {lena.id street.id inez.id street.id huw.id street.id}
    :props {ruler.id lena.id sign ground ground street.id board street.id
            fold-pad board trial-pad board flat-pad board cup inez.id}
    :local {sign (Entity "feature" "the street sign" #("sign" "sheet")
                   "A paper sign with TEA HERE at one end and a blank end.")
            ground (Entity "feature" "the paving patch" #("paving patch")
                     "A clear patch of paving beside the board.")
            board (Entity "feature" "the small board" #("board")
                    "A small board set outside for Inez's tea sign.")
            fold-pad (Entity "feature" "the fold patch" #("fold patch")
                       "A patch of the board used for a folded sign.")
            trial-pad (Entity "feature" "the trial patch" #("trial patch")
                        "A patch of the board used to try a slide.")
            flat-pad (Entity "feature" "the far patch" #("far patch")
                       "A patch farther from the edge of the board.")
            cup (Entity "feature" "the tea cup" #("cup" "tea cup")
                  "Inez's empty cup.")}
    :fixtures [ruler.id sign ground board fold-pad trial-pad flat-pad cup]
    :open-holders {ground "on" board "on" fold-pad "on"
                   trial-pad "on" flat-pad "on"}
    :aliases {lena.id #("lena") inez.id #("inez") huw.id #("huw")
              ruler.id #("ruler" "pocket ruler")}
    :answers {"where is the sign" sign-place
              "where is the ruler" ruler-place
              "where is the cup" cup-place
              "what can be read" sign-words
              "what has happened to the edge" edge-choice
              "what was the instruction" instruction-state
              "how was the space checked" ruler-use}
    :village v))

(setv common
  #("lift sign onto the board"
    "where is the sign"
    "ask lena for the words"
    "what was the instruction"
    "try the fold with huw"
    "where is the sign"
    "what can be read"
    "find the words with inez"
    "open the trial fold with inez"
    "where is the sign"
    "what can be read"
    "try the slide with huw"
    "where is the sign"
    "compare the readings with inez"))

(setv walkthroughs
  {"fold-end"
   (+ common #("choose the blank fold with inez"
               "where is the sign"
               "what has happened to the edge"
               "fold the sign with inez"
               "where is the sign"
               "what can be read"
               "read the folded sign with huw"
               "finish the small sign with inez"))
   "slide-end"
   (+ common #("choose the flat sign with inez"
               "where is the sign"
               "what has happened to the edge"
               "ask lena to set out her ruler"
               "where is the ruler"
               "measure the far space with lena"
               "where is the ruler"
               "slide the sign with inez"
               "where is the sign"
               "what can be read"
               "finish the open sign with huw"))})

(setv optional-walkthroughs
  {"fold-end"
   (+ common #("ask inez about her tea"
               "ask huw about his fold"
               "ask lena about the patches"
               "ask lena about her ruler"
               "ask lena what she meant"
               "choose the blank fold with inez"
               "fold the sign with inez"
               "read the folded sign with huw"
               "finish the small sign with inez"))
   "slide-end"
   (+ common #("ask inez about her tea"
               "ask lena about her ruler"
               "choose the flat sign with inez"
               "ask lena to set out her ruler"
               "measure the far space with lena"
               "slide the sign with inez"
               "ask huw about his fold"
               "ask lena about the patches"
               "ask lena what she meant"
               "finish the open sign with huw"))})
