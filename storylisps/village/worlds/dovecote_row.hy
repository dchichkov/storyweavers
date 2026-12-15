"The Two Ends of Pear Tree Row"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      row (village.fact "pear-tree-row") spinney (village.fact "church-spinney") arch (village.fact "stone-arch")
      shop (village.fact "stone-arch-florist") em (village.one shop.id "stewards")
      anna (village.fact "anna-yu") cora (village.fact "cora-yu") home (village.one anna.id "home"))
(assert (= "paved" (get row.fields "surface")))
(assert (= "grass" (row.attribute "verge" "baseline")))
(assert (in spinney.id (row.targets "joins")))
(assert (in arch.id (row.targets "joins")))
(assert (= row.id (shop.one "street") (home.one "street")))
(assert (= "public" (get shop.fields "access")))
(assert (= "44 Pear Tree Row" (get shop.fields "address")))
(assert (shop.allowed? "manage" em.id))
(assert (= anna.id (cora.one "parent")))
(defn guide-answer [w]
  (cond (in "finish-spinney" w.story) "Anna has directions checked from Church Spinney; the Stone Arch approach remains blank." (in "finish-arch" w.story) "Anna has directions checked from Stone Arch; the Church Spinney approach remains blank." (in "choose-spinney" w.story) "The group chose to check the Church Spinney approach." (in "choose-arch" w.story) "The group chose to check the Stone Arch approach." True "The group has not chosen which approach to check."))
(defn address-answer [w]
  (cond (in "ask-address" w.story) "The florist is at 44 Pear Tree Row; Stone Arch is a different street." True "The florist’s address has not been checked together."))
(defn grass-answer [w]
  (cond (in "ask-grass" w.story) "The grass edge is a check along the row, not a turn into another street." True "The grass edge has not been discussed."))
(defn other-answer [w]
  (cond (in "ask-other" w.story) "Cora will leave the untested approach blank for a later walk." True "The group has not discussed the other approach."))

(setv story-type
 (connected-story "The Two Ends of Pear Tree Row" row.id
 "Anna and Cora are outside the florist on Pear Tree Row. A visitor needs directions, but Cora's page has an arrow from each end and does not say which way the visitor is coming. The row joins both Church Spinney and Stone Arch. They have time to walk and check one approach today."
 "Choose one approach and make a guide that says where it begins."
 {"finish-spinney" #("finish-spinney" "The Church Spinney approach is checked; the other remains blank.") "finish-arch" #("finish-arch" "The Stone Arch approach is checked; the other remains blank.")}
 #(
  (Beat "ask-anna" "ask-anna" anna.id
   "Anna is waiting on Pear Tree Row with Cora. ‘A visitor is coming to the florist,’ she says. ‘We told them to look for the turn, but there are two ways into this row. Cora wants to make a guide that starts where the visitor actually starts.’ Cora points first toward Church Spinney and then toward Stone Arch. ‘The shop doesn't move, but what you see first does,’ she says. Anna asks you to choose one approach to walk before making the guide."
   "Anna and Cora need a guide that begins at the visitor’s chosen approach." :pattern "ask ?thing about the visitor")
  (Beat "ask-cora" "ask-cora" cora.id
   "Cora explains that she has drawn the shop in the middle of a page with arrows at both ends. ‘I thought an arrow was enough,’ she says. ‘Then I couldn't tell which side of the paper someone was holding.’ Anna suggests walking one approach and naming a landmark before the shop. Cora offers to accompany you from Church Spinney or wait at Stone Arch for that approach. The choice will determine which set of directions you can check today."
   "Cora offers to test an approach from Church Spinney or Stone Arch." :pattern "ask ?thing about the two arrows" :after #("ask-anna"))
  (Beat "check-row" "check-row" row.id
   "You look along Pear Tree Row from outside the florist. The street is paved, and the grass edge lies beside part of the walk. The two ends join different streets: Church Spinney and Stone Arch. A direction that says only ‘turn into the row’ does not say which way the visitor is facing after the turn. Cora adds a small dot for the shop and leaves the approach blank until you have walked it."
   "Pear Tree Row joins Church Spinney and Stone Arch, and its walk has a grass edge." :pattern "check the row at ?thing" :after #("ask-cora"))
  (Beat "test-title" "test-title" cora.id
   "Cora hands you the page without telling you which end is the top. You read PEAR TREE ROW, then find the shop dot. When you reach an unnamed arrow, you cannot say whether it begins at Church Spinney or Stone Arch. Cora writes FROM beside each arrow and leaves a space for the street name. ‘The title tells you where you're going. FROM tells you where to begin,’ she says. The change makes the empty parts visible instead of hiding them in a neat drawing."
   "Cora separated the destination title from the starting street for each arrow." :pattern "test the page title with ?thing" :after #("check-row"))
  (Beat "test-finish" "test-finish" anna.id
   "Anna asks you to say the last line of a guide before either approach has been chosen. You say ‘find number 44.’ She asks, ‘On which street?’ You add Pear Tree Row. Anna points to the door and confirms the whole address. Cora puts the number and street beside the shop dot, where both versions can end. The shared ending does not fill in either approach; it gives the visitor a way to check the destination after following one."
   "The common destination is the florist at 44 Pear Tree Row." :pattern "test the last line with ?thing" :after #("check-row"))
  (Beat "ask-clear" "ask-clear" anna.id
   "You ask where the group can stop to read the page without standing in the way. Anna chooses a place beside the florist, leaving the door and the paved walk clear. Cora can hold the paper there while another person passes. She tries turning it toward you without stepping backward into the path. ‘The guide is supposed to help someone get here, so we should not block the way while we make it,’ she says. They keep the page in hand rather than attaching it to the shop."
   "Anna and Cora chose a clear place to read the guide beside the florist." :pattern "ask ?thing where to read the page" :after #("check-row"))
  (Beat "choose-spinney" "choose-spinney" anna.id
   "You choose the Church Spinney approach. Anna and Cora walk with you to the junction and face into Pear Tree Row. Anna says she will wait for you to name what you see, rather than pointing immediately at the shop. Cora carries the page with the blank approach. This choice means today's guide can give an honest first clue from Church Spinney; it will not claim that the same clue is first from Stone Arch."
   "The group chose to check the approach from Church Spinney." :pattern "choose the spinney approach with ?thing" :after #("check-row") :group "approach" :reveal #(#(anna.id spinney.id) #(cora.id spinney.id)))
  (Beat "choose-arch" "choose-arch" anna.id
   "You choose the Stone Arch approach. Anna and Cora walk with you to the junction and face into Pear Tree Row. Cora keeps her page turned so its arrows cannot tell you the answer. ‘Let's see what comes before the shop from this side,’ she says. This choice means today's guide can name the Stone Arch approach; the other arrow will remain a blank until someone walks it separately."
   "The group chose to check the approach from Stone Arch." :pattern "choose the arch approach with ?thing" :after #("check-row") :group "approach" :reveal #(#(anna.id arch.id) #(cora.id arch.id)))
  (Beat "test-spinney" "test-spinney" cora.id
   "At Church Spinney, Cora asks you to turn into Pear Tree Row before looking for the florist. You notice the paved walk and grass edge, then follow the row toward the shop. Cora writes CHURCH SPINNEY, TURN INTO PEAR TREE ROW, then adds GRASS EDGE as a check rather than a separate turn. ‘If I wrote turn at the grass, someone might leave the row too soon,’ she says. You return to the shop together to see where the directions end."
   "From Church Spinney, Cora recorded the row turn and used the grass edge as a check." :pattern "test the spinney approach with ?thing" :after #("choose-spinney") :reveal #(#(anna.id row.id) #(cora.id row.id)))
  (Beat "test-arch" "test-arch" cora.id
   "At Stone Arch, Cora asks you to say the street name before walking. You turn into Pear Tree Row and keep going along its paved walk toward the florist. Cora writes STONE ARCH, TURN INTO PEAR TREE ROW, then adds KEEP ALONG THE ROW. ‘I nearly wrote the shop name as if it were the next street,’ she says. Anna points out that Stone Arch is both the approach name and part of the florist's name, so the guide must distinguish the street from the shop."
   "From Stone Arch, Cora distinguished the approach street from the florist’s name." :pattern "test the arch approach with ?thing" :after #("choose-arch") :reveal #(#(anna.id row.id) #(cora.id row.id)))
  (Beat "finish-spinney" "finish-spinney" anna.id
   "Outside the florist, Cora reads the Church Spinney directions aloud. Anna follows each word with her finger and stops at the shop dot. The guide names the turn into Pear Tree Row, uses the grass edge as confirmation, and ends at the florist. The Stone Arch side stays blank rather than borrowing a clue seen from the other direction. Cora gives the checked guide to Anna for the visitor and writes where the walk began on its back."
   "Anna has a checked Church Spinney guide; the Stone Arch side remains blank." :pattern "finish the spinney guide with ?thing" :after #("test-spinney") :group "ending")
  (Beat "finish-arch" "finish-arch" anna.id
   "Outside the florist, Cora reads the Stone Arch directions aloud. Anna follows each word and stops at the shop dot. The guide separates Stone Arch the street from Stone Arch Florist and says to stay on Pear Tree Row after the turn. The Church Spinney side stays blank until someone checks that approach. Cora gives Anna the checked guide and writes the starting street on its back so the visitor can tell which direction it describes."
   "Anna has a checked Stone Arch guide; the Church Spinney side remains blank." :pattern "finish the arch guide with ?thing" :after #("test-arch") :group "ending")
  (Beat "ask-name" "ask-name" cora.id
   "You ask Cora why the florist's name made the drawing harder. ‘If I write Stone Arch twice, I know one is the street and one is the shop, but somebody else might think the shop is on that street,’ she says. Anna shows the address above the florist: 44 Pear Tree Row. Cora writes the full address beside the shop dot. She has not chosen an approach yet, but she has separated the destination from the similarly named street."
   "Cora used the florist’s real Pear Tree Row address to distinguish it from Stone Arch." :pattern "ask ?thing about the shop name" :after #("ask-cora"))
  (Beat "ask-dot" "ask-dot" anna.id
   "Anna asks you to point to the shop on Cora's page. You point to an arrow instead of the dot. Cora turns the page so that its title faces you, then gives the dot a square border. ‘A dot says where, and an arrow says which way,’ she says. You try again and point to the square. Anna says the change is useful regardless of which end the visitor starts from; the arrow still needs a street name before it can guide a person."
   "Cora made the shop dot distinct from the two approach arrows." :pattern "ask ?thing about the shop dot" :after #("ask-cora"))
  (Beat "ask-grass" "ask-grass" cora.id
   "Cora points to the grass edge and asks whether it should be an instruction or a check. You both walk a few steps beside it. The edge continues along the row; it is not itself a street to turn into. ‘Then I can say you are still on the right street when you see it,’ she says. Anna agrees, and Cora leaves the exact position of that check blank until the chosen approach has been walked."
   "Cora treated the grass edge as a check, not a turn." :pattern "ask ?thing about the grass edge" :after #("check-row"))
  (Beat "ask-visitor" "ask-visitor" anna.id
   "You ask what the visitor can do if the guide does not match what they see. ‘Stop somewhere clear and ask at the florist or ask me,’ Anna says. ‘The paper is meant to help them choose a path, not make them keep going when it seems wrong.’ Cora adds a blank space for a question beside the shop dot. She wants the visitor to be able to say which part did not work, so the guide can change after a real walk."
   "Anna wants the visitor to stop and ask if the directions do not match the street." :pattern "ask ?thing about a wrong turn" :after #("check-row"))
  (Beat "ask-orient" "ask-orient" cora.id
   "Cora turns her page around and asks you to follow one of the arrows. It points toward you now, though the shop has not moved. You turn the title so it can be read and see the dot between the two approaches. ‘I should write the starting street in words, not make the direction depend on which way someone holds the paper,’ she says. You agree, and she leaves space for CHURCH SPINNEY or STONE ARCH beside the chosen arrow."
   "Cora decided to name the starting street instead of relying on page orientation." :pattern "ask ?thing to turn the page" :after #("ask-cora"))
  (Beat "ask-address" "ask-address" anna.id
   "Anna reads the address from the florist door: 44 Pear Tree Row. Cora repeats it without adding Stone Arch as a street. You ask whether a number alone would be enough. ‘Not if a visitor has turned onto a different road,’ Anna says. ‘The street name tells them where to look for the number.’ Cora places the complete address at the end of the guide and saves the beginning for the approach the group will actually check."
   "Anna confirmed that 44 Pear Tree Row is the destination, not a direction to a different street." :pattern "ask ?thing to read the address" :after #("check-row"))
  (Beat "ask-other" "ask-other" cora.id
   "You ask what will happen to the approach you do not walk. Cora covers one arrow with her hand. ‘I'll leave it blank. Someone coming from that side can help me check it another day.’ Anna says a blank is more useful than a line that looks finished but has never been tested. Cora writes CHECK LATER at the unchosen end only after the group makes its selection, so she does not accidentally label the route she is about to walk."
   "Cora will leave the untested approach blank for a later walk." :pattern "ask ?thing about the other approach" :after #("check-row")))
 :rooms [row.id spinney.id arch.id shop.id]
 :cast {anna.id row.id cora.id row.id}
 :props {}
 :local {}
 :fixtures []
 :aliases {anna.id #("anna") cora.id #("cora") row.id #("pear tree row")}
 :answers {"guide" guide-answer "address" address-answer "grass" grass-answer "other" other-answer}
 :village village))
(setv entry-room row.id anchor-facts #("pear-tree-row" "church-spinney" "stone-arch" "stone-arch-florist" "anna-yu" "cora-yu" "dovecote-25-pear-tree-row" "em-daw")
 walkthroughs {"finish-spinney" #("ask anna about the visitor" "ask cora about the two arrows" "check the row at pear tree row" "choose the spinney approach with anna" "go to church spinney" "test the spinney approach with cora" "go to pear tree row" "finish the spinney guide with anna") "finish-arch" #("ask anna about the visitor" "ask cora about the two arrows" "check the row at pear tree row" "choose the arch approach with anna" "go to stone arch" "test the arch approach with cora" "go to pear tree row" "finish the arch guide with anna")})
(setv optional-walkthroughs {"finish-arch" #("ask anna about the visitor" "ask cora about the two arrows" "ask cora about the shop name" "ask anna about the shop dot" "ask cora to turn the page" "check the row at pear tree row" "ask cora about the grass edge" "ask anna about a wrong turn" "ask anna to read the address" "ask cora about the other approach" "test the page title with cora" "test the last line with anna" "ask anna where to read the page" "choose the arch approach with anna" "go to stone arch" "test the arch approach with cora" "go to pear tree row" "finish the arch guide with anna")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
