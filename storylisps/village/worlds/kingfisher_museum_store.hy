"Zora Finds a Place for Sue's Pattern."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      store (v.fact "kingfisher-museum-store")
      road (v.fact "leat-road")
      niall (v.fact "niall-price")
      zora (v.fact "zora-fay")
      sue (v.fact "sue-hale")
      sorting (v.fact "kingfisher-museum-store-sorting-table")
      way (v.fact "kingfisher-way")
      patch "pattern-porch-patch"
      porch "pattern-porch-shelter"
      board "pattern-porch-board"
      paper "pattern-porch-pattern"
      sleeve "pattern-porch-sleeve"
      cover "pattern-porch-flap"
      tracing "pattern-porch-tracing")

(assert (= (get store.fields "access") "staff"))
(assert (and (store.allowed? "manage" niall.id)
             (= (store.one "street") road.id)))
(assert (and (in sorting.id (store.targets "places"))
             (= (get sorting.fields "access") "staff")
             (= (sorting.one "building") store.id)))
(assert (and (in zora.id (niall.targets "neighbor"))
             (in sue.id (niall.targets "neighbor"))
             (= (get niall.fields "pronouns") "he")
             (= (get zora.fields "pronouns") "she")
             (= (get sue.fields "pronouns") "she")
             (< (get zora.fields "age") (get niall.fields "age"))
             (< (get zora.fields "age") (get sue.fields "age"))))
(assert (and (= (road.attribute "access") "open")
             (in way.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("kingfisher-museum-store"
                     "leat-road"
                     "niall-price"
                     "zora-fay"
                     "sue-hale"
                     "kingfisher-museum-store-sorting-table"
                     "kingfisher-way"))

(defn pattern-place [w]
  (at-item w paper))

(defn board-place [w]
  (at-item w board))

(defn sleeve-place [w]
  (at-item w sleeve))

(defn sue-plan [w]
  (cond
    (in "carry-sleeve" w.story)
    "Sue has the closed sleeve with her folded pattern inside."
    (in "close-sleeve" w.story)
    "The folded pattern is in the closed sleeve. Sue has not picked the sleeve up yet."
    (in "sleeve-pattern" w.story)
    "The folded pattern is in the sleeve, but the flap is still open."
    (in "fold-pattern" w.story)
    "Sue has folded the pattern on the board. It is not in the sleeve yet."
    (in "choose-fold" w.story)
    "Sue wants to fold the pattern for the sleeve, but she is still holding it."
    (in "lift-tracing" w.story)
    "Sue has the tracing. Her pattern remains spread on the board."
    (in "trace-pattern" w.story)
    "The tracing and the pattern are on the board."
    (in "spread-pattern" w.story)
    "Sue's pattern is spread on the board; the tracing is not made yet."
    (in "choose-flat" w.story)
    "Sue wants a tracing, but she is still holding the pattern."
    (in "hold-pattern" w.story)
    "Sue is holding her pattern while she considers how to use the shelter."
    True
    "Sue wants to keep the pattern from blowing away and make it useful again."))

(defn niall-plan [w]
  (cond
    (in "shelter-board" w.story)
    "Niall moved his board into the store's deep porch. The store itself stays shut."
    (in "try-board" w.story)
    "Niall tried his board on the patch; its tilted edge let the pattern slide."
    True
    "Niall has a board, but he has not set it out yet."))

(defn zora-notice [w]
  (if (in "notice-slide" w.story)
    "Zora saw the pattern slide toward the low edge of the board. She pointed out the sheltered porch."
    "Zora has not yet had a chance to show Niall what she noticed about the board."))

(defn tracing-state [w]
  (if (in "trace-pattern" w.story)
    (at-item w tracing)
    "There is no tracing yet."))

(setv story-type
  (connected-story
    "Zora Finds a Place for Sue's Pattern"
    road.id
    "A large paper pattern slides across Leat Road and catches against Sue's boot. She bends over it, one hand full of thread, while another corner lifts. Niall has a folding board under his arm. Zora comes up beside them and points at the corner. The museum store's deep porch is close, but its wooden door is shut."
    "Help Sue keep her pattern and make it useful under the store's shelter."
    {"flat-end" #("pattern-flat" "Sue has a tracing to use, and Niall stays beside the original on the board.")
     "carry-sleeve" #("pattern-packed" "Sue carries her folded pattern in the closed sleeve.")}
    #(
      (Beat "catch-corner" "catch-corner" sue.id
        "You catch the lifting corner with Sue before it can turn over. The paper makes a dry crackle under your fingers. ‘That's the shape for my cover,’ she says. ‘I need the long line, not a handful of bits.’ She presses the other corner against the paving with her boot and asks whether Niall's board might give it a flat place."
        "Sue and the visitor held the pattern against the paving."
        :pattern "catch the corner with ?thing")

      (Beat "try-board" "try-board" niall.id
        "Niall sets his folding board on the clear patch and helps Sue lay the pattern on it. ‘There. That should do,’ he says in his quiet voice. But one edge of the board rests on the curb. The paper slides toward the lower edge, and Sue catches it before it falls off. Niall's quick smile disappears as he sees the line move."
        "Niall placed the board and pattern on the patch; the tilted board let the paper slide."
        :after #("catch-corner")
        :reveal #(#(board patch) #(paper board))
        :pattern "try the board with ?thing")

      (Beat "notice-slide" "notice-slide" zora.id
        "‘It isn't flat, Niall,’ Zora says. She is younger than the other two, and she crouches to show him the gap under the board. ‘See? The curb lifts this end.’ Niall bends and looks along it. ‘I missed that,’ he admits. Zora points to the deep porch of the store. ‘There's room to work there, out of the breeze.’"
        "Zora showed Niall why the board tilted and suggested the porch."
        :after #("try-board")
        :pattern "show the tilt to ?thing")

      (Beat "hold-pattern" "hold-pattern" sue.id
        "Sue gathers the pattern carefully, keeping the long line on the outside where she can find it again. You lift the near corner into her hand. ‘I've got it,’ she says, holding the paper against her coat. The board is clear for Niall to move. Sue looks toward the porch, then at the paper in her arms, as if measuring the walk between them."
        "Sue took and holds the pattern."
        :after #("notice-slide")
        :reveal #(#(paper sue.id))
        :pattern "gather the pattern with ?thing")

      (Beat "shelter-board" "shelter-board" niall.id
        "Niall carries the board into the deep porch and sets it flat on the dry paving. You press a corner; this time it doesn't wobble. The store's wooden door stays shut behind him. ‘The porch can be a work place for a few minutes,’ he says. Sue steps close enough to see the board without letting go of her pattern."
        "Niall moved the board to the dry porch outside the shut store."
        :after #("hold-pattern")
        :reveal #(#(board porch))
        :pattern "make a sheltered place with ?thing")

      (Beat "bring-sleeve" "bring-sleeve" zora.id
        "Zora brings out a large paper sleeve she has with her and sets it beside the board. Its flap is still tucked back. ‘I use this for sheets I don't want loose on the road,’ she says. Sue holds the pattern up to it. The sheet is too large to go in flat, but the sleeve would take it folded."
        "Zora placed her open sleeve in the porch."
        :after #("shelter-board")
        :reveal #(#(sleeve porch))
        :pattern "offer the sleeve with ?thing")

      (Beat "compare-plans" "compare-plans" sue.id
        "Sue looks from the board to the sleeve. ‘I could leave the pattern open here long enough to trace the line,’ she says. ‘Then I'd have a small sheet to use. Or I could fold the whole thing and carry it in Zora's sleeve.’ Niall offers to stay with the open pattern if she wants a tracing. Sue still holds the original."
        "Sue compared making a tracing with folding the pattern for the sleeve."
        :after #("bring-sleeve")
        :pattern "weigh the two plans with ?thing")

      (Beat "choose-flat" "choose-flat" sue.id
        "‘A tracing, please,’ Sue says. ‘I want the long line where I can see it while I work.’ She asks you to draw it on a smaller sheet, and Niall offers to watch the original while she uses the tracing. Zora holds out a pencil. Sue has not put the pattern down; she waits for you to make room on the board."
        "Sue chose a tracing; she still holds the pattern."
        :after #("compare-plans") :group "pattern-choice"
        :pattern "choose a tracing with ?thing")

      (Beat "spread-pattern" "spread-pattern" sue.id
        "You and Sue lower the pattern onto Niall's board. She smooths the long line with the side of her hand, and you keep the far edge from curling back. In the porch the sheet stays where you place it. ‘That's the line I want,’ she says, pointing from one end to the other. There is room beside it for a small sheet."
        "The visitor and Sue spread the original pattern on the sheltered board."
        :after #("choose-flat")
        :reveal #(#(paper board))
        :pattern "spread the pattern with ?thing")

      (Beat "trace-pattern" "trace-pattern" paper
        "Zora gives you a small sheet and her pencil. You follow Sue's long line, slowly enough to keep the edge in view, while she holds the paper still. The pencil makes a soft scratch. When you lift the tracing, the whole line is there, with a short mark at each end. You set it beside the original on the board."
        "The visitor made a tracing of the long line on a smaller sheet."
        :after #("spread-pattern")
        :reveal #(#(tracing board))
        :pattern "trace the line on ?thing")

      (Beat "lift-tracing" "lift-tracing" sue.id
        "Sue picks up the small tracing and holds it beside the long line on the original. ‘Those end marks are just what I need,’ she says. She turns the little sheet toward Zora, who can see the line without reaching across the board. The original remains spread out; Niall puts his hand near its edge, ready to keep watch."
        "Sue took the tracing; the original remains on the board."
        :after #("trace-pattern")
        :reveal #(#(tracing sue.id))
        :pattern "give the tracing to ?thing")

      (Beat "flat-end" "flat-end" niall.id
        "Niall settles beside the board, where he can keep the original flat while Sue takes her tracing away to use. ‘I can stay a little,’ he says. Sue lifts the tracing in thanks. Zora taps the board's level edge and smiles at him. ‘Yes,’ he says, and smiles back. ‘I will look at the edge first next time.’"
        "Niall stays with the open original while Sue has the tracing."
        :after #("lift-tracing")
        :pattern "leave the board with ?thing")

      (Beat "choose-fold" "choose-fold" sue.id
        "‘I'll take the whole pattern,’ Sue says. ‘I can open it again when I need the other lines.’ Zora offers her the sleeve for the walk, and Niall clears his hands from the board. Sue keeps hold of the sheet while you make room. She has chosen to fold it, but the paper has not been folded or put into the sleeve yet."
        "Sue chose to fold and carry the pattern; she still holds it."
        :after #("compare-plans") :group "pattern-choice"
        :pattern "choose the sleeve with ?thing")

      (Beat "fold-pattern" "fold-pattern" sue.id
        "You and Sue lay the pattern on the board and bring its short ends together. Sue runs her hand along the fold, then folds it once more, keeping the long line inside. The paper is now small enough for the sleeve. ‘Not too sharp at the corners,’ she says, and you ease one corner straight before she lets go."
        "The visitor and Sue folded the pattern on the board."
        :after #("choose-fold")
        :reveal #(#(paper board))
        :pattern "fold the pattern with ?thing")

      (Beat "sleeve-pattern" "sleeve-pattern" sleeve
        "You open the sleeve while Sue lifts the folded pattern from the board. Together you slide it inside, long edge first. The paper catches for a moment at the mouth; Sue eases it back and turns it a little, and it goes in without tearing. The flap is still open. The board is clear, and the sleeve rests beside it."
        "The folded pattern is inside the open sleeve."
        :after #("fold-pattern")
        :reveal #(#(paper sleeve))
        :pattern "slip the pattern into ?thing")

      (Beat "close-sleeve" "close-sleeve" zora.id
        "Zora brings the flap over the mouth of the sleeve and tucks its end down. The folded pattern is covered, rather than showing through the opening. She gives the sleeve a light turn on the paving; the flap stays down. ‘It is yours for the walk,’ she tells Sue. Sue reaches toward it but has not picked it up yet."
        "Zora closed the sleeve over Sue's folded pattern."
        :after #("sleeve-pattern")
        :reveal #(#(cover sleeve))
        :pattern "close the sleeve with ?thing")

      (Beat "carry-sleeve" "carry-sleeve" sue.id
        "Sue picks up the closed sleeve and holds it under her arm. ‘Now I can carry the whole thing without chasing a corner,’ she says. Zora asks her to keep the sleeve as long as she needs it. Niall lifts one hand and salutes from beside his board. Sue takes a step, the pattern covered and close to her."
        "Sue took the closed sleeve with the folded pattern inside."
        :after #("close-sleeve")
        :reveal #(#(sleeve sue.id))
        :pattern "carry the sleeve with ?thing")

      (Beat "ask-pattern" "ask-pattern" sue.id
        "Sue describes the pattern with a finger in the air. ‘The long line is for the edge of a cover. The short marks show me where to start and stop.’ She likes to keep the whole sheet because the other lines may be useful later. ‘A small tracing would be easier to handle for this one edge, though,’ she adds."
        "Sue explained the long line and why she values the whole pattern."
        :after #("catch-corner")
        :pattern "ask ?thing about the long line")

      (Beat "ask-table" "ask-table" niall.id
        "Niall says there is a sorting table inside the museum store, where staff can mark things. He glances at the shut door. ‘I was thinking of a flat work place like that, but we don't need to go inside to make one.’ His own board is ordinary and light enough to move. The porch gives it a dry place outside."
        "Niall described the staff sorting table and his idea for an outside work place."
        :after #("shelter-board")
        :pattern "ask ?thing about the sorting table")

      (Beat "ask-slide" "ask-slide" zora.id
        "Zora holds one hand at an angle to show what she saw earlier. ‘The curb lifted the board at this end. The sheet moved down toward Sue's boot.’ She taps the edge of her hand. ‘I thought Niall might not see the gap from where he was standing.’ Niall says she was right; from above, he had seen only the broad surface."
        "Zora explained the tilt she saw on the patch."
        :after #("notice-slide")
        :pattern "ask ?thing about the tilted edge")

      (Beat "ask-porch" "ask-porch" niall.id
        "Niall looks up at the deep porch. ‘I usually think of this as the way to the door,’ he says. ‘Today it gives Sue a dry place for the board as well.’ He likes that they can work outside without needing the room within. Zora points out the level paving again, and he gives her a nod and a smile."
        "Niall described using the store porch as an outside work place."
        :after #("shelter-board")
        :pattern "ask ?thing about the porch")
      )
    :rooms [road.id way.id store.id]
    :closed [store.id]
    :cast {niall.id road.id zora.id road.id sue.id road.id}
    :props {patch road.id porch road.id board niall.id paper patch
            sleeve zora.id cover None tracing None}
    :local {
      patch (Entity "feature" "the clear patch" #("patch")
              "A clear patch of paving beside the curb.")
      porch (Entity "feature" "the store porch" #("porch")
              "The deep porch outside the museum store's wooden door.")
      board (Entity "feature" "the folding board" #("board")
              "Niall's folding board has a broad, smooth surface.")
      paper (Entity "feature" "the paper pattern" #("pattern")
              "Sue's paper pattern has a long line and short end marks.")
      sleeve (Entity "feature" "the paper sleeve" #("sleeve")
              "Zora's large paper sleeve has a flap at its mouth.")
      cover (Entity "feature" "the sleeve flap" #("flap")
              "The flap fits over the mouth of the sleeve.")
      tracing (Entity "feature" "the small tracing" #("tracing")
              "A smaller sheet with the long line and end marks of the pattern.")}
    :fixtures [patch porch board paper sleeve cover tracing]
    :open-holders {patch "on" porch "on" board "on" sleeve "in"}
    :holder-covers {sleeve cover}
    :aliases {niall.id #("niall") zora.id #("zora") sue.id #("sue")
              store.id #("museum store" "store")
              road.id #("leat road") way.id #("kingfisher way")}
    :answers {"where is the pattern" pattern-place
              "where is the board" board-place
              "where is the sleeve" sleeve-place
              "what is sue planning" sue-plan
              "what has niall done" niall-plan
              "what did zora notice" zora-notice
              "where is the tracing" tracing-state}
    :village v))

(setv opening-commands
  #("catch the corner with sue"
    "where is the pattern"
    "where is the board"
    "try the board with niall"
    "where is the pattern"
    "where is the board"
    "show the tilt to zora"
    "what did zora notice"
    "where is the pattern"
    "gather the pattern with sue"
    "where is the pattern"
    "where is the board"
    "make a sheltered place with niall"
    "where is the board"
    "where is the sleeve"
    "offer the sleeve with zora"
    "where is the sleeve"
    "weigh the two plans with sue"))

(setv flat-tail
  #("where is the pattern"
    "choose a tracing with sue"
    "where is the pattern"
    "spread the pattern with sue"
    "where is the pattern"
    "where is the tracing"
    "trace the line on pattern"
    "where is the tracing"
    "give the tracing to sue"
    "where is the tracing"
    "what is sue planning"
    "leave the board with niall"))

(setv fold-tail
  #("where is the pattern"
    "choose the sleeve with sue"
    "where is the pattern"
    "fold the pattern with sue"
    "where is the pattern"
    "slip the pattern into sleeve"
    "where is the pattern"
    "close the sleeve with zora"
    "where is the pattern"
    "what is sue planning"
    "carry the sleeve with sue"))

(setv walkthroughs
  {"flat-end" (+ opening-commands flat-tail)
   "carry-sleeve" (+ opening-commands fold-tail)})

(setv optional-walkthroughs
  {"flat-end"
   (+ opening-commands
      #("go to kingfisher way"
        "go to leat road"
        "ask sue about the long line"
        "ask niall about the sorting table"
        "ask zora about the tilted edge"
        "ask niall about the porch")
      flat-tail)
   "carry-sleeve"
   (+ opening-commands
      #("ask sue about the long line"
        "ask niall about the sorting table"
        "ask zora about the tilted edge"
        "ask niall about the porch")
      fold-tail)})
