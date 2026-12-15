"A sheet, a brush, and Mae's minute."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "birchfield-basil-brush")
      iona (v.fact "iona-bell")
      basil (v.fact "birchfield-basil")
      lee (v.fact "lee-bell")
      mae (v.fact "mae-cole")
      home (v.fact "birchfield-21-birch-walk")
      walk (v.fact "birch-walk")
      rise (v.fact "kite-rise")
      sheet "basil-minute-sheet"
      tray "basil-minute-tray"
      patch "basil-minute-patch"
      box "basil-minute-box"
      board "basil-minute-board"
      tuft "basil-minute-tuft")

(assert (and (= (brush.one "owner") iona.id)
             (= (brush.one "used-with") basil.id)))
(assert (and (= (brush.attribute "base") "wood")
             (= (brush.attribute "hue") "blue")
             (brush.allowed? "lend" iona.id)))
(assert (and (= (get iona.fields "pronouns") "she")
             (= (get lee.fields "pronouns") "they")
             (= (get mae.fields "pronouns") "she")
             (= (get basil.fields "pronouns") "it")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (walk.attribute "access") "open")
             (in rise.id (walk.targets "joins"))))

(setv entry-room walk.id
      anchor-facts #("birchfield-basil-brush" "iona-bell"
                     "birchfield-basil" "lee-bell" "mae-cole"
                     "birchfield-21-birch-walk" "birch-walk" "kite-rise"))

(defn brush-place [w] (at-item w brush.id))
(defn sheet-place [w] (at-item w sheet))
(defn basil-place [w] (at-item w basil.id))

(defn sheet-history [w]
  (cond
    (in "set-sheet" w.story)
      "Mae read the sheet and set it on her board."
    (in "show-sheet" w.story)
      "You carried the folded sheet to Mae and gave it to her."
    (in "fold-sheet" w.story)
      "You folded the sheet and picked it up for the walk."
    (in "lift-sheet" w.story)
      "Lee's test sent the sheet onto the patch. You lifted it back onto the tray."
    (in "test-sheet" w.story)
      "Lee's test sent the sheet onto the patch."
    True "The sheet is on the tray; Lee has not tested it yet."))

(defn basil-history [w]
  (cond
    (in "groom-basil" w.story)
      "You brushed Basil while Iona steadied the box. Basil stayed in it during the brushing."
    (in "watch-basil" w.story)
      "You watched Basil settle in the box. It has not been brushed yet."
    True "Basil has not been brushed during this visit."))

(defn waiting-state [w]
  (cond
    (in "brush-end" w.story)
      "Mae's minute passed before she received the sheet. It will need a later delivery."
    (in "set-sheet" w.story)
      "Mae has the sheet in time. Basil's brushing is still waiting."
    (in "show-sheet" w.story)
      "Mae has received the sheet. Basil's brushing is still waiting."
    (in "choose-paper" w.story)
      "You chose the sheet first. Basil's brushing must wait."
    (in "choose-brush" w.story)
      "You chose the brushing first. The sheet must wait."
    True "The brushing and the delivery both need your help before Mae's minute is up."))

(defn plan-state [w]
  (cond
    (in "brush-end" w.story)
      "Basil has had the brushing. Lee will arrange a later delivery."
    (in "paper-end" w.story)
      "Mae can take the sheet on her errand. Iona will wait for help with Basil."
    (in "choose-brush" w.story)
      "You chose to help Iona with Basil before taking care of the sheet."
    (in "choose-paper" w.story)
      "You chose to carry the sheet to Mae before helping with Basil."
    (in "compare" w.story)
      "You can choose the brush or the sheet first. Neither has moved because of that choice."
    True "Iona and Lee have not yet settled which errand comes first."))

(setv story-type
 (connected-story
  "Basil and the Borrowed Minute" walk.id
  "A blue sheet jumps off a tray as Lee reaches for it. A corner catches the breeze, then settles again. Beside the tray, Basil sits in a box, watching the paper with bright brown eyes. Iona has brought Basil's blue brush from its hook at home. Up on Kite Rise, Mae is waiting for the sheet, and she cannot wait long."
  "Help Iona and Lee decide which errand to do before Mae leaves."
  {"brush-end" #("brushing-first"
                  "Basil has been brushed. The sheet is still here for a later delivery.")
   "paper-end" #("sheet-first"
                  "Mae has the sheet in time. Basil's brushing will happen later.")}
  #(
    (Beat "test-sheet" "test-sheet" lee.id
      "Lee taps the tray with one finger. ‘It settled, see? I thought it would stay there.’ The sheet lifts at the corner, slides over the edge and lands on the clear patch by their shoe. Basil's ears turn toward the soft scrape. Lee goes red. ‘Oh. It was the tray I should have held, not the air above it.’"
      "Lee's test sent the sheet onto the patch."
      :reveal #(#(sheet patch))
      :pattern "watch ?thing test the sheet")

    (Beat "hear-slip" "hear-slip" lee.id
      "Lee crouches without stepping on the sheet. ‘The words are still on the top. I saw the corner lift first, but I thought it would drop back.’ They hold their hands apart to show the little distance between the tray and the patch. ‘Can you lift it by two corners? I don't want my shoe to add a mark.’"
      "Lee described the slip and asked for help."
      :after #("test-sheet")
      :pattern "ask ?thing about the slip")

    (Beat "lift-sheet" "lift-sheet" lee.id
      "You lift two corners, and Lee steadies the tray while you lay the sheet flat again. The paper makes a dry little sound against the wood. The large arrow and the words ‘Reading Room’ are still easy to see. Lee presses the near edge with a fingertip. ‘It wasn't lost, then. But it does need a better fold for the walk.’"
      "You lifted the sheet back onto the tray."
      :after #("hear-slip")
      :reveal #(#(sheet tray))
      :pattern "lift the sheet with ?thing")

    (Beat "hear-minute" "hear-minute" iona.id
      "Iona keeps one hand near Basil's box. ‘Mae is on Kite Rise. She agreed to wait one minute for the sheet, then she has to take it to someone farther along.’ Iona speaks softly, but her next words come quickly. ‘I also promised Basil a brush before I go. The box needs to be held steady, so I need another pair of hands.’"
      "Iona explained why both errands need help now."
      :after #("lift-sheet")
      :pattern "ask ?thing about the minute")

    (Beat "compare" "compare" lee.id
      "Lee looks from the sheet to the blue brush in Iona's hand. ‘I can hold the tray, but I can't be up at Kite Rise at the same time as I help here.’ Iona nods. ‘Choose which job gets this minute. The other can still be done later.’ Lee points toward the joining road, then folds their arms to keep from tapping again."
      "Lee and Iona made the choice clear."
      :after #("hear-minute")
      :pattern "weigh the errands with ?thing")

    (Beat "choose-brush" "choose-brush" iona.id
      "‘Let's give Basil the minute,’ you say. Iona's quick smile returns. ‘All right. I'll steady the box and watch Basil. You can handle the brush if I lend it to you.’ Lee looks toward Kite Rise, then at the sheet. ‘I'll have to arrange another delivery for that.’ The brush is still in Iona's hand; the sheet stays on the tray."
      "You chose to help with Basil first."
      :after #("compare") :group "minute-choice"
      :pattern "choose brushing with ?thing")

    (Beat "lend-brush" "lend-brush" iona.id
      "Iona turns the brush so its round edge faces your hand. The blue back is smooth and the wooden base feels light. ‘It's Basil's brush, and it's mine to lend. Please give it back when you've wiped it.’ She passes it to you and puts both hands on the box. Basil watches the movement without leaving its place."
      "Iona lent you the brush."
      :after #("choose-brush")
      :reveal #(#(brush.id "pack"))
      :pattern "borrow the brush from ?thing")

    (Beat "watch-basil" "watch-basil" iona.id
      "You wait with the brush still in your hand. Iona says Basil's name, very softly. The cat turns toward her voice and settles its front feet against the bottom of the box. ‘There,’ she says. ‘It can move away if it wants to. Try one gentle stroke, and we'll see what it does rather than guessing for it.’"
      "You watched Basil settle before brushing."
      :after #("lend-brush") :carry #(brush.id)
      :pattern "watch basil settle with ?thing")

    (Beat "groom-basil" "groom-basil" iona.id
      "You draw the brush gently along Basil's short gray back. Iona steadies the box and watches the cat. Basil turns its head, then stays where it is; a low sound comes from the box as Basil purrs. You make another short stroke and stop. A small gray clump clings to the brush. ‘That will do,’ Iona says. ‘Thank you for watching its face.’"
      "You brushed Basil while Iona steadied the box."
      :after #("watch-basil") :carry #(brush.id)
      :reveal #(#(tuft brush.id))
      :pattern "brush basil with ?thing")

    (Beat "wipe-brush" "wipe-brush" iona.id
      "Iona offers a little cloth, and you wipe the gray clump from the brush onto the tray. You set the brush beside it, where Iona can pick it up. The sheet is still on the other side of the tray. ‘The wood is dry,’ she says, looking at the blue back. Basil blinks from the box while she takes the cloth again."
      "You wiped the brush and set it on the tray."
      :after #("groom-basil") :carry #(brush.id)
      :reveal #(#(tuft tray) #(brush.id tray))
      :pattern "wipe the brush with ?thing")

    (Beat "brush-end" "brush-end" lee.id
      "Lee looks toward the joining road. The agreed minute is over, and Mae goes on without the sheet. ‘I'll take it later,’ they say, ‘but the person she's meeting won't have it from her now.’ They hold the tray steady as a corner moves slightly again. Iona reaches for the brush, then pauses to let Basil sniff her hand."
      "Mae left without the sheet; Lee plans a later delivery."
      :after #("wipe-brush")
      :reveal #(#(mae.id None))
      :pattern "finish the brushing with ?thing")

    (Beat "choose-paper" "choose-paper" lee.id
      "‘I'll take the sheet first,’ you say. Lee lets out a breath. ‘Mae can still get it to the person she's meeting.’ Iona rests a hand on the edge of Basil's box. ‘Then the brushing can wait until you come back to help me.’ The sheet is still flat on the tray; nobody has folded or picked it up yet."
      "You chose to carry the sheet first."
      :after #("compare") :group "minute-choice"
      :pattern "choose the sheet with ?thing")

    (Beat "fold-sheet" "fold-sheet" lee.id
      "Lee holds one edge while you fold the sheet around the large arrow. The words stay inside rather than rubbing against your hand. You press the crease with a thumb and pick up the folded paper. ‘That should be easier than carrying it open,’ Lee says. They keep the tray steady until the sheet is clear, then point you toward Kite Rise."
      "You folded and picked up the sheet."
      :after #("choose-paper")
      :reveal #(#(sheet "pack"))
      :pattern "fold the sheet with ?thing")

    (Beat "show-sheet" "show-sheet" mae.id
      "Mae is waiting beside a small board on Kite Rise. Her boots are already turned toward the road ahead. You bring out the folded sheet and give it to her. ‘You made it,’ she says, warm and quick. ‘I was about to go.’ She opens it carefully, keeping one hand on the paper as the breeze touches the edge."
      "You delivered the sheet to Mae in time."
      :after #("fold-sheet") :carry #(sheet)
      :reveal #(#(sheet mae.id))
      :pattern "deliver the sheet to ?thing")

    (Beat "read-arrow" "read-arrow" mae.id
      "Mae follows the arrow with a finger. ‘Good. The words are large enough, and the arrow points the way I need.’ She had expected a smaller sign and gives a little laugh. ‘I was going to explain it all myself. This will let the person I'm meeting see it too.’ She keeps the open sheet in her hands while you look."
      "Mae read the arrow and found it useful."
      :after #("show-sheet")
      :pattern "read the arrow with ?thing")

    (Beat "set-sheet" "set-sheet" mae.id
      "Mae lays the sheet open on her board and presses the fold flat. The arrow and the words face up. ‘I can show it from here before I carry it on,’ she says. The board holds the paper clear of the ground, and one corner lifts only a little. Mae keeps a fingertip near that corner while she talks."
      "Mae placed the open sheet on her board."
      :after #("read-arrow")
      :reveal #(#(sheet board))
      :pattern "set the sheet out with ?thing")

    (Beat "paper-end" "paper-end" mae.id
      "Mae smiles toward Birch Walk. ‘Tell Iona I got it in time. And tell Basil I didn't forget the brushing; I just needed the paper first.’ She leaves the sheet on the board for the moment, ready to show it. Back on Birch Walk, Iona is still waiting with the box and the brush. Basil has not had its turn yet."
      "Mae received the sheet; Basil's brushing waits."
      :after #("set-sheet")
      :pattern "finish the delivery with ?thing")

    (Beat "brush-detail" "brush-detail" iona.id
      "Iona describes the brush she brought from home: a blue back, a wooden base and a round edge. ‘It is light in my hand. I keep it on a hook when I'm not using it.’ She smiles at Basil. ‘I can lend it, but I want it wiped afterward.’ She does not ask you to move it during this conversation."
      "Iona described her brush and its care."
      :pattern "ask ?thing about the brush")

    (Beat "slip-detail" "slip-detail" lee.id
      "Lee shows you the small tap they used earlier, this time keeping their hand clear of the tray. ‘I thought the corner had stopped moving. I didn't see the edge begin to slide until it was too late.’ They make a face. ‘Next time I'll hold the tray instead of trying to prove I don't need to.’"
      "Lee described the mistake made during the test."
      :after #("test-sheet")
      :pattern "ask ?thing what they saw")

    (Beat "fold-detail" "fold-detail" lee.id
      "Lee traces an imaginary line across their palm. ‘A fold can keep the words on the inside while someone carries the sheet. It doesn't change which way the arrow points when it's opened again.’ They pause, then add, ‘I wanted Mae to be able to show it, not have to remember all my words.’ Their finger stops at the edge of their hand."
      "Lee explained the fold and the arrow."
      :after #("lift-sheet")
      :pattern "ask ?thing about the fold")

    (Beat "mae-detail" "mae-detail" mae.id
      "Mae points back toward Birch Walk. ‘Iona told me about the sheet earlier. I wanted something I could show, because pointing down a road isn't always enough.’ She gives you a quick smile. ‘A big arrow is a good start. I like words I can read without holding the paper right up to my nose, too.’"
      "Mae described what she wanted from the sheet."
      :pattern "ask ?thing about the arrow")
   )
  :rooms [walk.id rise.id home.id]
  :closed [home.id]
  :cast {iona.id walk.id lee.id walk.id mae.id rise.id basil.id box}
  :props {brush.id iona.id sheet tray tray walk.id patch walk.id
          box walk.id board rise.id tuft None}
  :local {
    sheet (Entity "item" "the blue sheet" #("sheet")
            "A blue sheet with a large arrow and the words Reading Room.")
    tray (Entity "feature" "the wooden tray" #("tray")
           "A small wooden tray brought out beside the path.")
    patch (Entity "feature" "the clear patch" #("patch")
            "A clear patch beside the paved walk.")
    box (Entity "feature" "Basil's box" #("box")
          "A small box with room for Basil.")
    board (Entity "feature" "Mae's board" #("board")
            "A small flat board beside Mae.")
    tuft (Entity "feature" "the gray tuft" #("tuft")
           "A small clump of gray hair.")
  }
  :details {
    basil.id "Basil is a small cat with a gray back and a white front."
    iona.id "Iona has a soft voice and a quick smile."
    lee.id "Lee has bright eyes behind wire glasses."
    mae.id "Mae speaks with warmth and moves quickly."
    brush.id "A light blue brush with a wooden base and a round edge."
    walk.id "A paved walk runs past the houses and the Reading Room. Kite Rise joins it."
    rise.id "Kite Rise joins Birch Walk. Mae has brought a small board with her."
  }
  :aliases {iona.id #("iona") lee.id #("lee") mae.id #("mae")
            basil.id #("basil") brush.id #("brush")
            walk.id #("birch walk") rise.id #("kite rise")}
  :fixtures [brush.id basil.id sheet tray patch box board tuft]
  :open-holders {tray "on" patch "on" box "in" board "on" brush.id "on"}
  :answers {
    "where is basils brush" brush-place
    "where is the sheet" sheet-place
    "where is basil" basil-place
    "what happened to the sheet" sheet-history
    "what has basil done" basil-history
    "what is waiting" waiting-state
    "what is the plan" plan-state
  }
  :village v))

(setv questions #("where is basils brush" "where is the sheet"
                  "where is basil" "what happened to the sheet"
                  "what has basil done" "what is waiting" "what is the plan")
      common (+ #("watch lee test the sheet") questions
                #("ask lee about the slip") questions
                #("lift the sheet with lee") questions
                #("ask iona about the minute") questions
                #("weigh the errands with lee") questions))

(setv walkthroughs
 {"brush-end"
   (+ common
      #("choose brushing with iona") questions
      #("borrow the brush from iona") questions
      #("watch basil settle with iona") questions
      #("brush basil with iona") questions
      #("wipe the brush with iona") questions
      #("finish the brushing with lee") questions)
  "paper-end"
   (+ common
      #("choose the sheet with lee") questions
      #("fold the sheet with lee") questions
      #("go to kite rise") questions
      #("deliver the sheet to mae") questions
      #("read the arrow with mae") questions
      #("set the sheet out with mae") questions
      #("finish the delivery with mae") questions)})

(setv optional-walkthroughs
 {"paper-end"
   (+ common
      #("ask iona about the brush"
        "ask lee what they saw"
        "ask lee about the fold"
        "choose the sheet with lee"
        "fold the sheet with lee"
        "go to kite rise"
        "ask mae about the arrow"
        "deliver the sheet to mae"
        "read the arrow with mae"
        "set the sheet out with mae"
        "finish the delivery with mae"))})
