"Mika decides what to share from a personal receipt folder."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) folder (v.fact "mika-north-receipt-folder") mika (v.one folder.id "owner")
 jay (v.fact "jay-north") home (v.one mika.id "home") street (v.one home.id "street")
 wash (v.fact "nettle-washhouse") rail (v.fact "nettle-washhouse-clothes-rail") clip (v.fact "nettle-washhouse-clothes-rail-spring-clip")
 shelf (v.fact "nettle-washhouse-loose-sock-shelf") slip (v.fact "nettle-washhouse-loose-sock-shelf-stock-slip")
 yard (v.fact "nettle-washhouse-drying-yard") marker (v.fact "nettle-washhouse-drying-yard-location-marker")
 basket (v.fact "nettle-washhouse-kit-peg-basket")
 card "mika-folder-card" envelope "mika-folder-envelope" board "mika-folder-board" sheet "mika-folder-sheet" mat "mika-folder-mat")
(assert (= (folder.one "owner") mika.id)) (assert (folder.allowed? "shift" mika.id))
(assert (not (folder.allowed? "take" jay.id)))
(assert (= (v.initial-placement folder.id) #(home.id "hook")))
(assert (= (jay.one "parent") mika.id))
(assert (= (get wash.fields "access") "public")) (assert (wash.allowed? "manage" mika.id))
(for [item [clip slip marker basket]] (assert (= (item.one "owner") wash.id))
 (assert (item.allowed? "shift" mika.id)) (assert (not (item.allowed? "take" jay.id))))

(defn report-answer [w]
 (cond (in "share-total" w.story) "Mika posts a separate total and what it counts; the personal receipts stay in Mika's folder."
       (in "show-receipt" w.story) "Mika shows the named receipt to Jay for one check, then returns it to the folder."
       (in "check-later" w.story) "Mika keeps the folder closed and arranges a later check before making a total public."
       True "Mika has not yet decided how to check or share the count."))
(defn count-answer [w]
 (if (in "compare-counts" w.story) "The two notes count different things: three visits and two paid items. Adding them would count different events." "Mika and Jay have not compared what the two notes count."))
(defn privacy-answer [w]
 (cond (in "choose-private" w.story) "Mika chose to read the receipts privately and share only an agreed total."
       (in "choose-together" w.story) "Mika chose to show Jay one named receipt for a specific check, then take it back."
       True "Mika has not yet chosen who will see the receipt."))
(setv story-type
 (connected-story "The Folder Mika Keeps" street.id
  (str "Mika has two notes about the washhouse and one personal receipt folder. One note says three visits; the other says two paid items. Jay suggests adding them to make five, but Mika stops. ‘Before we post a count, we need to know what we are counting.’ The folder came from Mika's home, and the receipts inside include names. Jay can help check a total without seeing every page.")
  "Help Mika compare the counts and decide what to share from the personal folder."
  {"share-total" #("a-total-with-its-meaning" "The separate card says three visits and two paid items, each under its own heading. A visitor can read the numbers without seeing a person's receipt. Jay stops trying to add them together.")
   "show-receipt" #("one-receipt-one-check" "Jay checks the named line Mika chose to show, then gives it back. Mika returns it to the folder and closes the cover. Their agreement covered one check, not every page in the folder.")
   "check-later" #("a-question-kept-open" "The public card says the count is being checked, not that the two numbers make five. Mika takes the closed folder home and agrees a time with Jay to look at the separate notes again.")}
  #((Beat "ask-mika" "ask-about-folder" mika.id
     (+ "Mika's " (folder.attribute "hue" "spring-morning") " receipt folder came from its hook at home. It belongs to Mika. Jay asks to look inside, and Mika says, ‘Please wait. Some pages have names. I can choose one page to show, or read it myself and tell you the count.’ Jay agrees that helping with the notice does not give permission to turn every page.")
     "Mika controls the personal folder and offers a specific page or a private check." :pattern "ask ?thing about the folder")
    (Beat "ask-jay" "ask-about-the-count" jay.id
     "Jay points to the two notes. ‘Three and two make five,’ they say. Mika agrees with the addition but asks what each number represents. Jay can see that one note says VISITS and the other says PAID ITEMS. ‘I don't know whether those are the same people,’ Jay says. Mika answers, ‘And even if they were, a visit is not an item. Let's check each label before we decide what to post.’"
     "Jay recognizes that visits and paid items are different counts." :after #("ask-mika") :pattern "ask ?thing about the count")
    (Beat "ask-space" "ask-about-washhouse" mika.id
     (+ "Mika manages the public washhouse at " (get wash.fields "address") ". ‘We can work by Clothes Rail if the route to Drying Yard stays clear. The sock list and peg basket have their own jobs, so our notes need a separate place.’ Jay offers a small board rather than spreading receipts across the counter. Mika brings the closed folder and the two public notes, leaving the private home closed to the visitor.")
     "Mika offers a separate board at the public washhouse while preserving its working route." :after #("ask-jay") :reveal #(#(mika.id rail.id) #(jay.id rail.id) #(folder.id rail.id) #(board rail.id) #(sheet rail.id)) :pattern "ask ?thing about the washhouse")
    (Beat "read-notes" "read-the-two-notes" jay.id
     "Jay reads the first note aloud: THREE VISITS. The second says TWO PAID ITEMS. Mika asks whether a visitor can come without paying for an item; Jay says yes, someone might ask a question. Mika asks whether one visit could include more than one paid item; Jay says yes again. They put the notes in separate spaces on the board so no one mistakes an addition for a checked total."
     "A visit and a paid item are different things; either may occur without a one-to-one match." :after #("ask-space") :pattern "read the two notes with ?thing")
    (Beat "compare-counts" "compare-what-is-counted" mika.id
     "Mika and Jay make a small example: one person visits and pays for two items. That makes one visit and two paid items, not three visits. Another person may visit and pay for nothing. Jay writes VISITS and ITEMS above separate columns. ‘Five would be a number,’ they say, ‘but not an answer to either question.’ Mika agrees and keeps the real receipt pages closed while they decide how much to check."
     "Three visits and two paid items must not be added as if they were the same unit." :after #("read-notes") :pattern "compare what is counted with ?thing")
    (Beat "choose-private" "choose-a-private-check" mika.id
     "Mika chooses to read the receipt privately and tell Jay only the number needed for the notice. Jay accepts that the pages stay in the folder. ‘I can still check whether the words beside the number are clear,’ they say. Mika agrees. They set aside the one-page shared check for this round; either way, the public card will need to say what is counted."
     "Mika chooses a private receipt check and will share only an agreed number." :after #("compare-counts") :group "first-choice" :pattern "choose a private check with ?thing")
    (Beat "choose-together" "choose-one-page" mika.id
     "Mika chooses one named receipt for Jay to check, rather than opening the whole folder. ‘You may read this line with me and then give it back,’ Mika says. Jay repeats the agreement and leaves the other pages covered. Mika sets aside the private-only check for this round. A separate card can carry the count if they later decide it belongs on the public notice."
     "Mika agrees to show Jay one named line for a specific check, then receive the receipt back." :after #("compare-counts") :group "first-choice" :pattern "choose one page with ?thing")
    (Beat "check-rail" "check-rail-route" clip.id
     (+ "The " (clip.attribute "hue" "spring-morning") " Clothes Rail spring clip belongs to the washhouse and stays on its shelf while they work. Mika moves their separate board to the side when someone carries a sheet through. Jay follows the edge of the cloth with a finger without touching it. There is room if the board stays outside the lane. Mika says a public total must never be posted where a person has to step into the washing path to read it.")
     "The washhouse lane stays clear for a sheet; its clip is not moved during the check." :after #("compare-counts") :pattern "check the rail route by ?thing")
    (Beat "check-socks" "read-the-sock-list" slip.id
     (+ "The " (slip.attribute "hue" "spring-morning") " stock slip lists " (str (get slip.fields "count")) " loose socks at Loose Sock Shelf. Mika leaves it on the shelf for people looking for a match. Jay asks whether the socks belong in the visit count. ‘They are another kind of count,’ Mika says. ‘A sock can wait here through several visits.’ Jay leaves the sock count off the two-note total.")
     "The separate sock list stays visible and is not added to either count." :after #("compare-counts") :pattern "read ?thing")
    (Beat "check-yard" "check-the-yard" marker.id
     "The Drying Yard location marker belongs to the washhouse and stays on its shelf. Mika follows the route from Clothes Rail to the marker carrying an empty basket. Jay stands with the board at the side, leaving enough room for the basket to pass. ‘A person reading the card can stop here without standing in the lane,’ Jay says. Mika agrees, but notes that any posted card must also leave the peg basket accessible."
     "The separate board can be read beside the yard marker while the laundry lane stays open." :after #("check-rail") :pattern "check the yard by ?thing")
    (Beat "check-basket" "ask-about-peg-basket" mika.id
     (+ "Mika lifts the " (basket.attribute "base" "spring-morning") " peg basket from its hook, takes one peg, and returns it. The basket belongs to the washhouse; Jay cannot take it. ‘People need this even when they aren't looking at a count,’ Mika says. Jay places the separate board far enough away for a hand to reach the basket. They do not use a peg to fasten any personal receipt.")
     "The peg basket stays accessible and is not used to display a personal receipt." :after #("compare-counts") :pattern "ask ?thing about the peg basket")
    (Beat "private-read" "read-privately" mika.id
     "Mika turns away from the public path and reads the line they need inside the folder. Jay waits with the two notes rather than looking over a shoulder. Mika closes the cover and says, ‘The receipt confirms two paid items. It doesn't turn them into visits.’ Jay writes TWO PAID ITEMS on a separate card, without a name. Mika checks the wording before anything is posted."
     "Mika privately confirms two paid items and shares the number without a name." :after #("choose-private") :reveal #(#(card rail.id)) :pattern "check the private line with ?thing")
    (Beat "one-page-read" "check-one-line" jay.id
     "Mika opens the folder to the chosen receipt and covers the other pages. Jay reads the agreed line: two paid items. Jay asks before pointing to a name; Mika says the name is not needed for the count. Jay leaves it off the separate note and gives the receipt back. Mika closes the folder. Both can now explain the number without treating the whole folder as a shared thing."
     "Jay checks only the agreed line and returns the receipt; the name is omitted from the note." :after #("choose-together") :reveal #(#(envelope rail.id)) :pattern "check one line with ?thing")
    (Beat "write-card" "write-separate-card" jay.id
     "Jay writes THREE VISITS on one line and TWO PAID ITEMS on another, with no plus sign between them. Mika reads it and asks for the word ITEMS to stay beside the two. They check it from the side of the lane, where a visitor can read without blocking washing. Mika keeps the folder closed; the card contains no personal receipt or name."
     "A separate public card gives each number its own label and leaves out names." :after #("private-read" "check-yard") :reveal #(#(card yard.id)) :pattern "write a separate card with ?thing")
    (Beat "arrange-check" "arrange-a-later-check" jay.id
     "Jay asks whether the two can check the figures again when the washhouse is quieter. Mika agrees on a time and keeps the folder closed for now. They write COUNT BEING CHECKED on a separate card, without posting a number that neither has confirmed. Jay offers to bring the two public notes; Mika will decide then whether any receipt page is needed. The agreement has a time and a limited purpose."
     "Mika and Jay arrange a later limited check without publishing an unchecked total." :after #("choose-private") :reveal #(#(card rail.id)) :pattern "arrange a later check with ?thing")
    (Beat "share-total" "post-the-separate-total" mika.id
     "Mika moves the washhouse clip from Clothes Rail to the yard marker and fastens the separate card outside the laundry lane. THREE VISITS and TWO PAID ITEMS stay on different lines. Jay reads both from the side without blocking the peg basket. Mika keeps the personal folder closed and later returns the clip to its shelf when the notice comes down. The public account has numbers and units, not names."
     "Mika posts separate counts and units; personal receipts remain private in the folder." :after #("write-card") :group "folder-result" :reveal #(#(clip.id marker.id) #(card clip.id) #(folder.id mika.id)) :pattern "post the separate total with ?thing")
    (Beat "show-receipt" "finish-the-page-check" mika.id
     "Jay gives the one receipt back after confirming the two paid items. Mika returns it to the folder and closes the cover. They agree that the number may be used with its unit, but the name will not appear on the public notes. Mika keeps the folder, and Jay keeps the separate two-column explanation. The washhouse clip, sock list, and peg basket remain where people expect them."
     "Mika retrieves the one shown receipt and keeps the closed personal folder." :after #("one-page-read") :group "folder-result" :reveal #(#(folder.id mika.id) #(envelope mika.id) #(sheet jay.id)) :pattern "finish the page check with ?thing")
    (Beat "check-later" "leave-a-checking-note" mika.id
     "Mika puts COUNT BEING CHECKED on the separate board at the side of the rail. The note contains neither a personal name nor an invented sum. Jay keeps the two public notes ready for the agreed later time. Mika takes the closed receipt folder home, without lending it, and leaves the washhouse clip and peg basket in place. The uncertainty is visible rather than silently filled with five."
     "Mika keeps the folder and posts only that the count is being checked." :after #("arrange-check") :group "folder-result" :reveal #(#(card board) #(folder.id mika.id) #(sheet jay.id)) :pattern "leave a checking note with ?thing"))
  :rooms [street.id home.id wash.id rail.id shelf.id yard.id] :closed [home.id] :cast {mika.id street.id jay.id street.id}
  :props {folder.id street.id clip.id None slip.id None marker.id None basket.id None card None envelope None board None sheet None mat None}
  :local {card (Entity "item" "the separate count card" #("count card") "A public card can name units without showing a receipt.") envelope (Entity "item" "the checked receipt" #("receipt") "The one line Mika explicitly chose to show Jay.") board (Entity "feature" "the count board" #("board") "A separate board can hold the two public notes.") sheet (Entity "item" "the two public notes" #("notes") "One counts visits and the other counts paid items.") mat (Entity "feature" "the clear lane" #("lane") "Space remains for people carrying washing.")}
  :fixtures [folder.id clip.id slip.id marker.id basket.id card envelope sheet] :open-holders {clip.id "on" board "on"}
  :aliases {mika.id #("mika") jay.id #("jay") folder.id #("receipt folder") clip.id #("spring clip") slip.id #("sock slip") marker.id #("yard marker") basket.id #("peg basket")}
  :answers {"what is being shared" report-answer "what do the two notes count" count-answer "who can see the receipt" privacy-answer "where is mika's receipt folder" (fn [w] (at-item w folder.id)) "where is the sock slip" (fn [w] (at-item w slip.id))}
  :village v))
(setv entry-room street.id anchor-facts #("mika-north-receipt-folder" "mika-north" "jay-north" "nettle-washhouse" "nettle-washhouse-clothes-rail-spring-clip" "nettle-washhouse-loose-sock-shelf-stock-slip" "nettle-washhouse-drying-yard-location-marker" "nettle-washhouse-kit-peg-basket"))
(setv walkthroughs {"share-total" #("Ask Mika North about the folder." "Ask Jay North about the count." "Ask Mika North about the washhouse." "Go to Nettle Washhouse." "Go to Clothes Rail." "Read the two notes with Jay North." "Compare what is counted with Mika North." "Choose a private check with Mika North." "Check the private line with Mika North." "Check the rail route by Clothes Rail spring clip." "Go to Nettle Washhouse." "Go to Drying Yard." "Check the yard by Drying Yard location marker." "Go to Nettle Washhouse." "Go to Clothes Rail." "Write a separate card with Jay North." "Post the separate total with Mika North.")
 "show-receipt" #("Ask Mika North about the folder." "Ask Jay North about the count." "Ask Mika North about the washhouse." "Go to Nettle Washhouse." "Go to Clothes Rail." "Read the two notes with Jay North." "Compare what is counted with Mika North." "Choose one page with Mika North." "Check one line with Jay North." "Finish the page check with Mika North.")
 "check-later" #("Ask Mika North about the folder." "Ask Jay North about the count." "Ask Mika North about the washhouse." "Go to Nettle Washhouse." "Go to Clothes Rail." "Read the two notes with Jay North." "Compare what is counted with Mika North." "Choose a private check with Mika North." "Arrange a later check with Jay North." "Leave a checking note with Mika North.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
