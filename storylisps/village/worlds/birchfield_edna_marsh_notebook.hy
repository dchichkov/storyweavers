"Edna's Nine in the Wind"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "edna-marsh-notebook")
      edna (v.fact "edna-marsh")
      tess (v.fact "tess-lark")
      home (v.fact "birchfield-31-kite-rise")
      road (v.fact "kite-rise")
      loan (v.fact "birch-tool-loan"))

(assert (and (= (notebook.one "owner") edna.id)
             (notebook.allowed? "lend" edna.id)
             (= (notebook.attribute "base") "paper")))
(assert (and (= (get edna.fields "pronouns") "she")
             (= (get tess.fields "pronouns") "she")
             (= (get tess.fields "role") "tailor")))
(assert (and (= (home.one "street") road.id)
             (= (get home.fields "access") "family")))
(assert (and (= (road.attribute "access") "open")
             (= (loan.one "street") road.id)
             (loan.allowed? "manage" tess.id)))

(setv entry-room road.id
      anchor-facts #("edna-marsh-notebook" "edna-marsh" "tess-lark"
                     "birchfield-31-kite-rise" "kite-rise" "birch-tool-loan")
      patch "nine-wind-patch"
      card "nine-wind-card"
      arrow "nine-wind-arrow"
      stand "nine-wind-stand"
      tray "nine-wind-tray"
      strip "nine-wind-strip")

(defn notebook-place [w]
  (at-item w notebook.id))

(defn card-state [w]
  (cond
    (in "fold-card" w.story)
      "Tess folded the card and has it. The arrow is hidden inside; you saw that it pointed toward nine."
    (in "read-arrow" w.story)
      "The arrow is visible on the card. It points toward the nine."
    (in "turn-card" w.story)
      "The card is turned toward the light, and its ink arrow is visible."
    (in "catch-card" w.story)
      "The card is on the patch. Its mark is not yet clear."
    True
      "The card is slipping from Tess's hand."))

(defn number-state [w]
  (cond
    (in "fold-card" w.story)
      "Edna crossed out the six and wrote nine in her notebook."
    (in "read-arrow" w.story)
      "You saw nine on the card, but Edna has not corrected her six yet."
    True
      "Tess said six, and Edna wrote it. They have not checked the card."))

(defn order-state [w]
  (cond
    (in "copy-first" w.story)
      (if (in "write-after-copy" w.story)
        "Tess copied first; Edna has now written her afternoon time."
        (if (in "copy-nine" w.story)
          "Tess has copied the nine. Edna's afternoon time is still to be written."
          "Tess is to copy first; she has not copied yet."))
    (in "write-first" w.story)
      (if (in "copy-after-write" w.story)
        "Edna wrote first; Tess has now copied the nine."
        (if (in "write-time" w.story)
          "Edna wrote her afternoon time. Tess has not copied yet."
          "Edna is to write first; she has not written the time yet."))
    (in "make-plan" w.story)
      "Both need the notebook, but neither has been chosen to use it first."
    True
      "Edna and Tess have not settled their order."))

(defn strip-state [w]
  (if (or (in "copy-nine" w.story) (in "copy-after-write" w.story))
    (at-item w strip)
    "Tess has not put a copied strip on the tray."))

(defn time-state [w]
  (if (or (in "write-time" w.story) (in "write-after-copy" w.story))
    "Edna has written the afternoon walk time in her notebook."
    "Edna has not yet written the afternoon walk time."))

(defn plan-state [w]
  (+ (notebook-place w) " " (card-state w) " " (order-state w)))

(setv story-type
  (connected-story
    "Edna's Nine in the Wind"
    road.id
    "A card slips from the fingers of Tess Lark on Kite Rise. Edna Marsh has just written six in her small brown notebook because that is what Tess thought the card said. Tess needs the number for a piece of cloth; Edna wants the same notebook for an afternoon walk time. A low stand and a tray wait beside them. The card is turning in the breeze."
    "Save the card long enough to check the number, then keep a promise to both of them without taking Edna's notebook away."
    {"write-after-copy" #("notebook-with-edna"
                          "Edna closes her notebook in her hands. Tess's copied strip stays on the tray.")
     "tray-end" #("notebook-on-tray"
                  "The notebook and Tess's copied strip remain on the tray while Edna stands beside them.")}
    #(
      (Beat "catch-card" "catch-card" tess.id
        "You catch the card against your palm before it can go into the road. Tess gives a low laugh that ends in a sharp breath. ‘I thought I had it.’ You lay the card on a clear patch of paving, where both of you can reach it. Edna keeps her notebook in her hands. The mark on the card is turned away from the light."
        "The card is on the patch."
        :reveal #(#(card patch))
        :pattern "catch the paper with ?thing")

      (Beat "turn-card" "turn-card" card
        "You turn the card on the paving. A small ink arrow comes into view beside the number, its point aimed at the top of the card. Tess bends down, her curls falling forward. ‘I had the other end up,’ she says. The arrow and the number are clear for the moment; the breeze lifts one edge whenever you let go."
        "The arrow is visible on the card."
        :after #("catch-card")
        :reveal #(#(arrow card))
        :pattern "turn ?thing toward the light")

      (Beat "read-arrow" "read-arrow" arrow
        "You hold the card still and read it in the arrow's direction. The number is nine, not six. Tess looks again, then presses a finger beside the mark without covering it. ‘Oh. I gave Edna the wrong number.’ Edna opens the notebook in her hands and finds the six she wrote. She waits for you to tell Tess what you saw."
        "The arrow showed that the number is nine."
        :after #("turn-card")
        :pattern "read ?thing closely")

      (Beat "fold-card" "fold-card" tess.id
        "‘Nine,’ you tell Tess, pointing in the arrow's direction. She nods and folds the card around the ink, keeping it from the breeze. Edna crosses out her six and writes nine beside it. ‘That is much better,’ Tess says, though her face is warm. She keeps the folded card in her hand; the arrow is no longer visible."
        "Tess folded the card; Edna corrected six to nine."
        :after #("read-arrow")
        :reveal #(#(arrow None) #(card tess.id))
        :pattern "tell ?thing about the nine")

      (Beat "set-notebook" "set-notebook" edna.id
        "Edna sets her notebook on the low stand and turns it so that the page can be read. Its brown cover has a gray edge. ‘You may slide it between my stand and that tray,’ she says. ‘Please leave it with us.’ Tess has a pencil and a strip ready. Edna taps a blank place on the page for her own note."
        "Edna placed her notebook on the stand and allowed it to be slid to the tray."
        :after #("fold-card")
        :reveal #(#(notebook.id stand))
        :pattern "ask ?thing to set out the notebook")

      (Beat "make-plan" "make-plan" edna.id
        "Tess wants to copy the nine from the corrected page onto her strip for the cloth. Edna wants to write the time of an afternoon walk before she forgets it. ‘We can take turns,’ Edna says. Tess points at the tray. ‘I can copy there.’ You promise each woman a turn, and Edna asks you who should have the notebook first."
        "The visitor promised both of them a turn and must choose an order."
        :after #("set-notebook")
        :pattern "settle the turns with ?thing")

      (Beat "copy-first" "copy-first" tess.id
        "‘Tess first,’ you say. She puts her pencil beside the tray, ready to copy the corrected number. Edna keeps a finger near the blank place where she plans to write the walk time. ‘Then I will have my turn,’ she says. The notebook stays on the stand for now; choosing the order has not moved it."
        "Tess was chosen to copy first."
        :after #("make-plan")
        :group "turn-order"
        :pattern "offer the first turn to ?thing")

      (Beat "slide-to-tess" "slide-to-tess" notebook.id
        "You slide the notebook from the stand onto the tray Edna showed you. The paper makes a soft sound against the wood. Tess steadies the tray with one hand and sets her strip beside the page with the other. Edna can still see the crossed-out six and the nine. ‘There it is,’ Tess says, bringing her pencil close."
        "The notebook moved from the stand to the tray."
        :after #("copy-first")
        :reveal #(#(notebook.id tray))
        :pattern "slide ?thing toward tess")

      (Beat "copy-nine" "copy-nine" tess.id
        "Tess copies the nine onto her strip, then turns the strip right way up beside the notebook. This time she checks the top before she reads. ‘Nine,’ she says, in her low voice. The pencil leaves a dark mark on the pale paper. She sets the finished strip on the tray and lifts her hand away from Edna's page."
        "Tess copied nine onto her strip."
        :after #("slide-to-tess")
        :reveal #(#(strip tray))
        :pattern "copy the number with ?thing")

      (Beat "slide-back" "slide-back" notebook.id
        "You slide the notebook back from the tray to Edna's stand, leaving Tess's strip where it is. Edna places her hand beside the blank part of the page. The corrected nine is still visible above it. ‘My turn,’ she says, with a quick smile. Tess holds the tray steady until the notebook has cleared its edge."
        "The notebook returned to the stand for Edna."
        :after #("copy-nine")
        :reveal #(#(notebook.id stand))
        :pattern "slide ?thing back to the stand")

      (Beat "write-after-copy" "write-after-copy" edna.id
        "Edna writes the afternoon walk time in the blank place, then lifts the notebook from the stand and closes it in her hands. Tess picks up her pencil but leaves the strip on the tray. ‘I nearly cut the cloth for six,’ she says. Edna smiles. ‘And I nearly kept six in my book. I'm glad you turned the card.’"
        "Edna wrote the walk time and took her notebook in hand."
        :after #("slide-back")
        :reveal #(#(notebook.id edna.id))
        :pattern "write the walk with ?thing")

      (Beat "write-first" "write-first" edna.id
        "‘Edna first,’ you say. She rests her pencil above the blank place on the page, but does not write yet. Tess shifts her own pencil to the side of the tray. ‘I'll wait for the book,’ she says. The notebook remains on the stand. Edna looks at you to make sure you will help Tess have her turn afterward."
        "Edna was chosen to write first."
        :after #("make-plan")
        :group "turn-order"
        :pattern "give the first turn to ?thing")

      (Beat "write-time" "write-time" edna.id
        "Edna writes the afternoon walk time beneath the corrected number. She pauses over the last word, then makes it a little darker. ‘Now I can stop trying to hold it in my head,’ she says. The notebook stays open on the stand. Tess watches Edna lift the pencil and waits for the page to be free."
        "Edna wrote her afternoon walk time."
        :after #("write-first")
        :pattern "record the afternoon with ?thing")

      (Beat "slide-after-write" "slide-after-write" notebook.id
        "You slide the open notebook from the stand onto the tray. Edna keeps her pencil clear, and Tess catches the tray before it can shift on the paving. The new walk time and the corrected nine are both on the page. ‘My turn now,’ Tess says. She places her strip alongside the notebook, ready to copy."
        "The notebook moved from the stand to the tray after Edna wrote."
        :after #("write-time")
        :reveal #(#(notebook.id tray))
        :pattern "slide ?thing onto the tray")

      (Beat "copy-after-write" "copy-after-write" tess.id
        "Tess copies nine from the notebook onto her strip. She turns the strip to check which way is up, then gives a small, pleased nod. ‘That will save me cutting the cloth for six.’ She leaves the strip beside the notebook on the tray. Edna looks at the two marks, one in the book and one on the strip."
        "Tess copied nine after Edna wrote."
        :after #("slide-after-write")
        :reveal #(#(strip tray))
        :pattern "copy from the page with ?thing")

      (Beat "tray-end" "tray-end" edna.id
        "Edna rests her hand on the edge of the tray, beside her open notebook. ‘I'll close it in a moment,’ she says. Tess draws her pencil back and looks at the strip once more. The notebook has not gone back to the stand or into anyone's hand. Edna can see her walk time; Tess can see the nine she copied."
        "Edna left the notebook open on the tray beside Tess's strip."
        :after #("copy-after-write")
        :pattern "leave the tray ready with ?thing")

      (Beat "ask-mistake" "ask-mistake" tess.id
        "Tess rolls the folded card between her fingers. ‘I saw the number the wrong way up and said six before I checked the arrow. Edna wrote what I told her.’ She gives you a quick smile. ‘You did not have to guess what I meant. Turning the card showed us what was actually there.’ Her voice is low but quite firm."
        "Tess described how she gave Edna the wrong number."
        :after #("fold-card")
        :pattern "ask ?thing about the wrong number")

      (Beat "ask-book" "ask-book" edna.id
        "Edna strokes the gray edge of her notebook with one finger. ‘I keep it at my desk, and I brought it out because Tess and I both had something to record.’ She smiles at Tess. ‘It is my book, but I am glad to share the page today.’ She points out that the crossed-out six can still be read beside the nine."
        "Edna explained why she brought her notebook outside."
        :after #("set-notebook")
        :pattern "ask ?thing about her book")

      (Beat "feel-patch" "feel-patch" patch
        "You touch the paving beside the place where the card came to rest. Fine grit presses against your fingertips, and a pale line crosses the stone. Tess says the card might have slid farther if you had not caught it. She tests the breeze with an open hand; it is light, but enough to lift a loose edge of paper."
        "The visitor felt the grit where the card landed."
        :after #("catch-card")
        :pattern "feel ?thing for the grit")

      (Beat "ask-strip" "ask-strip" tess.id
        "‘I want the number on a strip I can keep with the cloth,’ Tess says. She holds her hands apart as if measuring a length. ‘A number in Edna's notebook helps us both see what we agreed, but I need one beside my work too.’ She taps her pencil against her thumb. ‘One clear nine is enough for the strip.’"
        "Tess explained why she wants her own strip."
        :after #("fold-card")
        :pattern "ask ?thing about the strip")

      (Beat "ask-afternoon" "ask-afternoon" edna.id
        "Edna looks along Kite Rise, where the light falls across the paving. ‘I am planning a walk this afternoon,’ she says. ‘I wanted the time in my notebook rather than trying to remember it while we sorted out Tess's number.’ Her voice is quiet, and she waits while a step sounds farther along the street before she speaks again."
        "Edna explained why the walk time matters to her."
        :after #("make-plan")
        :pattern "ask ?thing about the afternoon")
      )
    :rooms [road.id home.id loan.id]
    :closed [home.id loan.id]
    :cast {edna.id road.id tess.id road.id}
    :props {notebook.id edna.id
            patch road.id
            card tess.id
            arrow None
            stand road.id
            tray road.id
            strip None}
    :local {patch (Entity "feature" "clear patch" #("patch")
                         "A patch of paving with a pale line and a little grit.")
            card (Entity "feature" "small card" #("card")
                        "A small paper card with a dark mark near one edge.")
            arrow (Entity "feature" "ink arrow" #("arrow")
                         "An ink arrow points toward the top of the card, where the number reads nine.")
            stand (Entity "feature" "low stand" #("stand")
                         "A low stand beside the public path.")
            tray (Entity "feature" "wooden tray" #("tray")
                        "A wooden tray with room for the notebook and a strip of paper.")
            strip (Entity "feature" "paper strip" #("strip")
                         "A pale strip with a pencilled nine.")}
    :fixtures [notebook.id patch card arrow stand tray strip]
    :open-holders {patch "on" card "on" stand "on" tray "on"}
    :aliases {edna.id #("edna") tess.id #("tess") notebook.id #("notebook")}
    :answers {"where is ednas notebook" notebook-place
              "what happened to the card" card-state
              "what is the right number" number-state
              "whose turn is it" order-state
              "where is the strip" strip-state
              "has edna written the walk time" time-state
              "how is the notebook plan going" plan-state}
    :village v))

(setv common
  #("catch the paper with tess"
    "how is the notebook plan going"
    "turn card toward the light"
    "how is the notebook plan going"
    "read arrow closely"
    "how is the notebook plan going"
    "tell tess about the nine"
    "how is the notebook plan going"
    "ask edna to set out the notebook"
    "how is the notebook plan going"
    "settle the turns with edna"
    "how is the notebook plan going"))

(setv walkthroughs
  {"write-after-copy"
   (+ common
      #("offer the first turn to tess"
        "how is the notebook plan going"
        "slide notebook toward tess"
        "how is the notebook plan going"
        "copy the number with tess"
        "how is the notebook plan going"
        "slide notebook back to the stand"
        "how is the notebook plan going"
        "write the walk with edna"
        "how is the notebook plan going"))
   "tray-end"
   (+ common
      #("give the first turn to edna"
        "how is the notebook plan going"
        "record the afternoon with edna"
        "how is the notebook plan going"
        "slide notebook onto the tray"
        "how is the notebook plan going"
        "copy from the page with tess"
        "how is the notebook plan going"
        "leave the tray ready with edna"
        "how is the notebook plan going"))})

(setv optional-walkthroughs
  {"tray-end"
   (+ common
      #("feel patch for the grit"
        "how is the notebook plan going"
        "ask tess about the wrong number"
        "how is the notebook plan going"
        "ask edna about her book"
        "how is the notebook plan going"
        "ask tess about the strip"
        "how is the notebook plan going"
        "ask edna about the afternoon"
        "how is the notebook plan going"
        "give the first turn to edna"
        "how is the notebook plan going"
        "record the afternoon with edna"
        "how is the notebook plan going"
        "slide notebook onto the tray"
        "how is the notebook plan going"
        "copy from the page with tess"
        "how is the notebook plan going"
        "leave the tray ready with edna"
        "how is the notebook plan going"))})
