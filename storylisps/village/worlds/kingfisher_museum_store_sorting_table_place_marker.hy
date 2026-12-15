"An afternoon place for a cream tile."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "kingfisher-museum-store-sorting-table-place-marker")
      store (v.fact "kingfisher-museum-store")
      table (v.fact "kingfisher-museum-store-sorting-table")
      road (v.fact "leat-road")
      niall (v.fact "niall-price")
      sue (v.fact "sue-hale")
      board "cream-tile-board"
      sheet "cream-tile-sheet"
      tray "cream-tile-tray"
      card "cream-tile-card")

(assert (and (= (marker.one "owner") store.id)
             (= (marker.one "kept-at") table.id)
             (= (marker.attribute "base") "clay")))
(assert (and (marker.allowed? "lend" niall.id)
             (marker.allowed? "shift" niall.id)
             (= (marker.attribute "loan") "ask")))
(assert (and (= (get store.fields "access") "staff")
             (= (get table.fields "access") "staff")
             (= (road.attribute "access") "open")))
(assert (and (= (get niall.fields "pronouns") "he")
             (= (get sue.fields "pronouns") "she")
             (in sue.id (niall.targets "neighbor"))))
(assert (and (= (store.one "street") road.id)
             (= (table.one "building") store.id)
             (= (marker.attribute "form") "tile")))

(setv entry-room road.id
      anchor-facts #("kingfisher-museum-store-sorting-table-place-marker"
                     "kingfisher-museum-store"
                     "kingfisher-museum-store-sorting-table"
                     "leat-road"
                     "niall-price"
                     "sue-hale"))

(defn marker-place [w]
  (at-item w marker.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn promise-state [w]
  (cond
    (in "inside-sort" w.story)
      "Sue has finished with the sheet. Niall has taken the marker to the Sorting Table for his work."
    (in "outside-sort" w.story)
      "Sue has finished with the sheet. Niall has used the marker for his sorting on the tray."
    (in "lift-marker" w.story)
      "Sue has finished with the marker. Niall can use it for his sorting now."
    (in "read-sheet" w.story)
      "Sue has read to her fold. The marker still needs to be freed for Niall."
    (in "promise-both" w.story)
      "You promised Sue a turn with the marker, then promised Niall a turn for his sorting."
    True
      "You haven't made a promise to both Sue and Niall yet."))

(defn sue-state [w]
  (cond
    (in "fold-detail" w.story)
      "Sue read to the fold and made a small notch there. She can find that place again."
    (in "read-sheet" w.story)
      "Sue read to the fold. She knows where she stopped, though she hasn't made a notch."
    (in "anchor-sheet" w.story)
      "The marker is holding the sheet while Sue gets ready to read."
    (in "recover-sheet" w.story)
      "Sue has brought the sheet back to the board. She still wants to read it without losing her place."
    (in "try-pin" w.story)
      "Sue wants to read her sheet, but the first attempt to hold it failed."
    True
      "Sue wants to read her sheet and keep her place when she stops."))

(defn niall-state [w]
  (cond
    (in "inside-sort" w.story)
      "Niall chose his place at the Sorting Table and set the marker there."
    (in "outside-sort" w.story)
      "Niall set out his sorting card beside the marker on the tray."
    (in "choose-inside" w.story)
      "Niall plans to work at the Sorting Table. The choice alone hasn't moved the marker."
    (in "choose-outside" w.story)
      "Niall plans to work at the tray. The choice alone hasn't moved the marker."
    (in "lend-marker" w.story)
      "Niall lent the marker for the work outside; he still wants it for his sorting afterward."
    (in "fetch-marker" w.story)
      "Niall brought the marker outside. He hasn't lent it yet."
    True
      "Niall wants the marker for his sorting after Sue has used it."))

(defn attempt-state [w]
  (if (in "try-pin" w.story)
      "The edge of the board didn't hold the sheet. Sue saw it slide onto the road."
      "The board hasn't yet been tried as a weight for the sheet."))

(setv story-type
  (connected-story
    "Sue and Niall's Afternoon Place"
    road.id
    "A sheet of paper snaps in the breeze on Leat Road. Sue catches one corner against a small board, but the other keeps lifting. Niall stands nearby with a sorting card in his hand. Sue wants a weight while she reads; Niall knows of a cream tile at the museum store, and needs it for his own sorting later."
    "Help Sue read her sheet, then make the same marker available for Niall's sorting."
    {"outside-end" #("sorting-outside"
                      "The cream marker stays beside Niall's card on the tray.")
     "inside-end" #("sorting-inside"
                     "The cream marker stays at the Sorting Table while Niall works there.")}
    #(
      (Beat "suggest-keep" "suggest-keep" sue.id
        "You suggest that Sue borrow the tile and keep it all day. She shakes her head. ‘That would be easy for me, but Niall wants it too. I only need it while I read to this fold.’ Niall smiles at her. ‘And I need it when I start sorting. Perhaps we can give it two short jobs.’"
        "Sue rejected keeping the marker all day."
        :pattern "suggest a long loan to ?thing")

      (Beat "try-pin" "try-pin" sue.id
        "You try to trap the sheet under the edge of Sue's board. For a moment it seems to hold. Then the board tips, the paper slips free, and the breeze sends it sliding onto the paving. ‘Oh, I thought that would do,’ you say. Sue catches the board before it follows. ‘Not quite,’ she says, watching the sheet."
        "The first attempt failed and the sheet fell onto the road."
        :after #("suggest-keep")
        :reveal #(#(sheet road.id))
        :pattern "try the board with ?thing")

      (Beat "make-plan" "make-plan" niall.id
        "Niall looks from the fallen sheet to the store door. ‘There is one small place marker at the Sorting Table,’ he says. ‘I can lend it for Sue's reading, but I need it to mark where I stop sorting afterward.’ He taps the card he is holding. ‘First her place, then mine. Does that sound fair?’"
        "Niall offered two successive uses for the marker."
        :after #("try-pin")
        :pattern "discuss two places with ?thing")

      (Beat "promise-both" "promise-both" sue.id
        "You promise Sue that she can use the marker until she reaches her fold. You also promise Niall that it will be free for his sorting afterward. Sue lets out a breath. ‘Good. I don't want to rush the words just because the paper is lively.’ Niall nods. Neither person has the marker outside yet."
        "The visitor promised Sue a turn and then Niall a turn."
        :after #("make-plan")
        :pattern "promise both turns to ?thing")

      (Beat "recover-sheet" "recover-sheet" sue.id
        "Sue walks to the sheet and picks it up by a corner. There is a gray streak where it touched the paving, but the words are still clear. She lays it back on the board and holds it flat with her palm. ‘That mark wasn't in the letter before,’ she says. ‘I won't mistake this side now.’"
        "Sue returned the fallen sheet to the board."
        :after #("promise-both")
        :reveal #(#(sheet board))
        :pattern "recover the sheet with ?thing")

      (Beat "fetch-marker" "fetch-marker" niall.id
        "Niall goes into the store and returns with the small tile in his hand. Its cream face is plain, and its round edge rests against his fingers. ‘It was on the high shelf at the Sorting Table,’ he says. ‘The store keeps it there for marking a place.’ He holds it while Sue keeps her palm on the sheet."
        "Niall brought the marker outside from the Sorting Table."
        :after #("recover-sheet")
        :reveal #(#(marker.id niall.id))
        :pattern "ask ?thing to bring the marker")

      (Beat "lend-marker" "lend-marker" niall.id
        "Niall sets the tile on the board beside the sheet. ‘I'll lend it for this. Slide it onto Sue's paper, then back here when she's done. After that, let's use it for the sorting.’ The tile gives a soft click against the board. Sue lifts her palm a little, ready for you to take over."
        "Niall lent the marker and set it on the board."
        :after #("fetch-marker")
        :reveal #(#(marker.id board))
        :pattern "accept the loan from ?thing")

      (Beat "anchor-sheet" "anchor-sheet" sue.id
        "You slide the cream tile onto the edge of Sue's sheet. She lifts her hand away. The paper moves, then settles; the tile stays in place without covering the line she wants to read. ‘There,’ she says, leaning close. ‘Now the words can stay still long enough for me to follow them.’ Niall gives her room."
        "The visitor slid the marker onto Sue's sheet."
        :after #("lend-marker")
        :reveal #(#(marker.id sheet))
        :pattern "anchor the sheet for ?thing")

      (Beat "read-sheet" "read-sheet" sue.id
        "Sue reads slowly, moving one finger down the page. At the fold she stops and smiles. ‘That's the part I wanted to find again. I can read the rest later.’ She traces the fold once more, then takes her hand away. The tile still holds the paper. Niall waits with his card, saying nothing until she looks up."
        "Sue read as far as the fold."
        :after #("anchor-sheet")
        :pattern "wait for the fold with ?thing")

      (Beat "lift-marker" "lift-marker" sue.id
        "Sue puts her palm back on the sheet. You lift the tile clear and set it on the bare part of the board. The paper moves under her hand but doesn't escape. ‘I have my place,’ she says. Niall brings his card forward. The marker is free for his turn, just as you promised."
        "The visitor moved the marker off Sue's sheet."
        :after #("read-sheet")
        :reveal #(#(marker.id board))
        :pattern "free the marker with ?thing")

      (Beat "choose-outside" "choose-outside" niall.id
        "You point to the small tray beside Niall. ‘Could you sort here, where Sue can see what the tile does next?’ He studies the space, then nods. ‘For this card, yes. The tray is flat enough.’ Sue is curious, but keeps her hand on her sheet. The marker remains on the board while Niall makes room."
        "Niall chose to sort outside on the tray."
        :after #("lift-marker")
        :group "sorting-place"
        :pattern "choose the tray with ?thing")

      (Beat "place-outside" "place-outside" niall.id
        "Niall holds the tray steady while you move the marker from the board to its near edge. It makes a small, dry sound as it touches down. ‘I can use that space beside it,’ he says. He still has his card in his hand; he hasn't begun sorting. Sue watches from the other side of the board."
        "The visitor moved the marker onto the tray."
        :after #("choose-outside")
        :reveal #(#(marker.id tray))
        :pattern "set the marker on the tray for ?thing")

      (Beat "outside-sort" "outside-sort" niall.id
        "Niall lays his sorting card on the tray beside the tile. He slides the card along until its edge meets the marker. ‘This is the place I need to return to,’ he says. The plain tile gives him a clear point without writing on the card. Sue leans over for a better view, still holding her sheet."
        "Niall set his sorting card beside the marker on the tray."
        :after #("place-outside")
        :reveal #(#(card tray))
        :pattern "start sorting outside with ?thing")

      (Beat "outside-end" "outside-end" sue.id
        "Sue looks at the card and tile, then at the fold in her own sheet. ‘One little thing, two places,’ she says. She picks up her sheet and keeps the fold between her fingers. Niall leaves his card and the marker on the tray, ready for his next piece of sorting. The breeze lifts Sue's free corner again."
        "Sue finished her turn while Niall's marker stayed on the tray."
        :after #("outside-sort")
        :reveal #(#(sheet sue.id))
        :pattern "finish beside the tray with ?thing")

      (Beat "choose-inside" "choose-inside" niall.id
        "You ask whether Niall would rather use his usual place inside. He looks at the card in his hand and the store door. ‘I would. The rest of my sorting is at the table, and I don't need to bring it all out.’ Sue nods over her sheet. The marker is still on the board; Niall hasn't picked it up yet."
        "Niall chose to sort at the Sorting Table."
        :after #("lift-marker")
        :group "sorting-place"
        :pattern "choose the table with ?thing")

      (Beat "hand-marker" "hand-marker" niall.id
        "You slide the tile across the board to Niall. He picks it up, holding the sorting card in his other hand. ‘Thank you. I can take both in together.’ Sue keeps her palm on the sheet as the board becomes lighter. Niall turns the tile once between his fingers, then starts toward the store door."
        "Niall took the marker from the board."
        :after #("choose-inside")
        :reveal #(#(marker.id niall.id))
        :pattern "return the marker to ?thing")

      (Beat "inside-sort" "inside-sort" niall.id
        "Niall takes the marker and his card into the store. After a short while he comes back to the door. ‘I've set them at the Sorting Table,’ he tells you. ‘The tile marks where I need to continue.’ You can't see the table from here, but he points back toward it before joining Sue outside again."
        "Niall set the marker and card at the Sorting Table."
        :after #("hand-marker")
        :reveal #(#(marker.id table.id) #(card table.id))
        :pattern "wait for the table with ?thing")

      (Beat "inside-end" "inside-end" sue.id
        "Sue takes her hand from the sheet and picks it up, keeping one finger at the fold. ‘I'll finish this at home,’ she says. Niall holds the store door for a moment before it closes behind him. He has his place inside; Sue has hers in the sheet. She gives the folded edge a careful press."
        "Sue took her sheet while Niall's marker stayed at the table."
        :after #("inside-sort")
        :reveal #(#(sheet sue.id))
        :pattern "finish by the store with ?thing")

      (Beat "wind-detail" "wind-detail" sue.id
        "Sue looks toward the paving where the sheet fell earlier. ‘I thought the board would hold it too,’ she says. ‘The edge was too small, and when the board tipped, the sheet had nothing over it.’ She smiles at you. ‘Still, we found out before I tried to read the whole thing standing up.’"
        "Sue described why the first attempt failed."
        :after #("try-pin")
        :pattern "recall the slipping sheet with ?thing")

      (Beat "tile-detail" "tile-detail" niall.id
        "Niall holds his finger and thumb a little way apart. ‘The tile is light, but it has a good flat face. Both sides are plain, so I don't have to turn a picture the right way up.’ He pauses. ‘It isn't mine to give away. I can lend it, and I can shift it for the store's work.’"
        "Niall described the tile and his part in its use."
        :after #("fetch-marker")
        :pattern "ask ?thing about the tile")

      (Beat "fold-detail" "fold-detail" sue.id
        "Sue shows you the fold she reached. ‘These words come just before it,’ she says, and repeats a few softly to herself. She makes a tiny notch at the edge of the fold with her fingernail. ‘There. Even if the sheet opens out, I can find the place by touch as well as sight.’"
        "Sue made a small notch at her reading place."
        :after #("read-sheet")
        :pattern "ask ?thing about her fold")
     )
    :rooms [road.id store.id table.id]
    :closed [store.id table.id]
    :cast {niall.id road.id sue.id road.id}
    :props {marker.id table.id
            board road.id
            sheet board
            tray road.id
            card niall.id}
    :local {board (Entity "feature" "reading board" #("board")
                    "A small flat board beside Sue.")
            sheet (Entity "feature" "reading sheet" #("sheet" "paper")
                    "Sue's sheet has a fold across it.")
            tray (Entity "feature" "sorting tray" #("tray")
                   "A small flat tray with room for a card and a tile.")
            card (Entity "feature" "sorting card" #("card")
                   "Niall's card for his sorting work.")}
    :fixtures [board sheet tray card]
    :open-holders {board "on" sheet "on" tray "on"}
    :aliases {niall.id #("niall")
              sue.id #("sue")
              marker.id #("marker" "tile")}
    :answers {"where is the marker" marker-place
              "where is the sheet" sheet-place
              "what did i promise" promise-state
              "what does sue need" sue-state
              "what is niall doing" niall-state
              "what happened to the sheet" attempt-state}
    :village v))

(setv q "where is the marker"
      common #("suggest a long loan to sue"
               "where is the marker"
               "try the board with sue"
               "where is the marker"
               "discuss two places with niall"
               "promise both turns to sue"
               "recover the sheet with sue"
               "where is the marker"
               "ask niall to bring the marker"
               "where is the marker"
               "accept the loan from niall"
               "where is the marker"
               "anchor the sheet for sue"
               "where is the marker"
               "wait for the fold with sue"
               "free the marker with sue"
               "where is the marker"))

(setv walkthroughs
  {"outside-end"
    (+ common #("choose the tray with niall"
                "where is the marker"
                "set the marker on the tray for niall"
                "where is the marker"
                "start sorting outside with niall"
                "where is the marker"
                "finish beside the tray with sue"
                "where is the marker"))
   "inside-end"
    (+ common #("choose the table with niall"
                "where is the marker"
                "return the marker to niall"
                "where is the marker"
                "wait for the table with niall"
                "where is the marker"
                "finish by the store with sue"
                "where is the marker"))})

(setv optional-walkthroughs
  {"outside-end"
    #("suggest a long loan to sue"
      "where is the marker"
      "try the board with sue"
      "what happened to the sheet"
      "recall the slipping sheet with sue"
      "discuss two places with niall"
      "promise both turns to sue"
      "what did i promise"
      "recover the sheet with sue"
      "where is the marker"
      "ask niall to bring the marker"
      "where is the marker"
      "ask niall about the tile"
      "accept the loan from niall"
      "where is the marker"
      "anchor the sheet for sue"
      "where is the marker"
      "wait for the fold with sue"
      "ask sue about her fold"
      "what does sue need"
      "free the marker with sue"
      "where is the marker"
      "choose the tray with niall"
      "what is niall doing"
      "set the marker on the tray for niall"
      "where is the marker"
      "start sorting outside with niall"
      "what did i promise"
      "finish beside the tray with sue"
      "where is the marker")})
