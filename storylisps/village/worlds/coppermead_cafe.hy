"A sorting question at Bell Green Cafe."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) cafe (v.fact "bell-green-cafe") street (v.one cafe.id "street")
      ravi (v.one cafe.id "stewards") zaki (v.fact "zaki-ames")
      table (v.fact "bell-green-cafe-high-table") door (v.fact "bell-green-cafe-tray-door")
      scoop (v.fact "bell-green-cafe-tray-door-sorting-scoop")
      tray (v.fact "bell-green-cafe-kit-tray")
      awning (v.fact "bell-green-cafe-side-awning") awning-marker (v.fact "bell-green-cafe-side-awning-location-marker")
      spike (v.fact "bell-green-cafe-receipt-spike") spike-marker (v.fact "bell-green-cafe-receipt-spike-location-marker")
      mat "cafe-sort-mat" marks "cafe-sort-marks" bowl "cafe-sort-bowl" slip "cafe-sort-slip")
(assert (= (get cafe.fields "access") "public"))
(assert (cafe.allowed? "manage" ravi.id))
(assert (in zaki.id (cafe.targets "workers")))
(assert (= (table.one "building") cafe.id))
(assert (= (door.one "building") cafe.id))
(assert (= (scoop.one "owner") cafe.id))
(assert (= (v.initial-placement scoop.id) #(door.id "shelf")))
(assert (scoop.allowed? "shift" ravi.id))
(assert (not (scoop.allowed? "take" zaki.id)))
(assert (= (tray.one "owner") cafe.id))
(for [x [awning-marker spike-marker]]
  (assert (= (x.one "owner") cafe.id))
  (assert (x.allowed? "shift" ravi.id))
  (assert (not (x.allowed? "take" zaki.id))))

(defn sort-answer [w]
 (cond (in "shared-tray" w.story) "Ravi and Zaki take the covered button tray to the awning together for a short supervised session; the receipt spike stays clear."
       (in "sort-together" w.story) "Ravi and Zaki sorted the buttons into three groups on the high table, then put each group in a marked fold."
       (in "sort-by-touch" w.story) "Zaki made a touch guide: one button from each group is fixed to the card, and the rest are in a bowl."
       True "The buttons are still mixed while Ravi and Zaki decide how to sort them."))
(defn next-answer [w]
 (cond (in "shared-tray" w.story) "A visitor at the awning can ask Zaki to hold the tray while they compare buttons."
       (in "sort-together" w.story) "A visitor can open a marked fold and choose a button from that group."
       (in "sort-by-touch" w.story) "A visitor can feel the three buttons on the guide before choosing from the bowl."
       True "Ravi is waiting for a sorting plan."))
(setv story-type
 (connected-story "The Buttons on the Tray" street.id
  (+ "At " (get cafe.fields "address") ", Ravi is setting out a small mending table for cafe visitors. Zaki has brought a handful of spare buttons, but the little paper packets opened together on the way. Three sorts now lie mixed on a tray. Ravi wants people to find a useful button without taking the whole pile away from the next person.")
  "Help Ravi and Zaki compare the buttons and make a useful way to choose one."
  {"shared-tray" #("buttons-under-the-awning" "Zaki steadies the tray while the first visitor compares two buttons. Ravi keeps the paper cover under his hand. When the door opens, nothing blows away; the visitor has time to choose.")
   "sort-together" #("three-paper-folds" "The first visitor opens a fold, finds two matching buttons, and leaves the others in their place. Ravi draws the folds closer together so there is still room for a cup.")
   "sort-by-touch" #("a-guide-for-the-hand" "A visitor closes their eyes and finds the ridged button on the guide. Zaki turns the bowl so they can search for its match. ‘That one,’ they say, before opening their eyes.")}
  #((Beat "hear-problem" "ask-about-buttons" ravi.id
      "‘They were sorted when I left home,’ Zaki says. Ravi tips the tray just enough for the buttons to slide together. ‘Now they're having a meeting.’ You ask how visitors will use them. ‘Some need a pair,’ Ravi says. ‘Others just need one that feels right. I want both to have a fair chance.’"
      "Ravi wants visitors to find either a pair or a button with a useful feel." :pattern "ask ?thing about the buttons")
    (Beat "see-groups" "compare-buttons" table.id
      "At the high table you spread the buttons on a clean mat. There are three kinds: smooth, ridged, and ones with a raised rim. Zaki shuts his eyes and finds a ridge with his thumb. ‘I can tell that one without looking,’ he says, then mistakes a smooth edge for a rim. ‘I would need to feel the whole face.’"
      "The buttons fall into smooth, ridged, and raised-rim groups." :after #("hear-problem") :reveal #(#(mat table.id)) :pattern "compare the buttons at ?thing")
    (Beat "check-scoop" "inspect-scoop" scoop.id
      (+ "The " (scoop.attribute "base" "spring-morning") " sorting scoop rests on its shelf at the tray door. It belongs to the cafe. Ravi says, ‘I can shift it if we need to move the pile. Please leave it here when we finish; the people clearing trays look for it in this spot.’ Zaki tries moving a few buttons with the edge and finds that they stay together.")
      "Ravi may shift the cafe's scoop; it must return to its shelf." :after #("see-groups") :pattern "ask about ?thing")
    (Beat "test-pairs" "test-button-pairs" zaki.id
      "You ask Zaki to find two alike. He takes a ridged button, then turns a second between his fingers. ‘Same face, different size,’ he says. Ravi sets them beside each other. The difference is clear against the straight edge of the mat. You agree that a group can contain different sizes and a visitor should check the pair."
      "A group can contain different sizes; a pair still needs a size check." :after #("see-groups") :pattern "test a pair with ?thing")
    (Beat "ask-about-space" "ask-about-space" ravi.id
      "‘Could the buttons go outside?’ you ask. Ravi looks toward the side awning. ‘There is room for someone to stop there, and the table inside gets busy at lunch. But a little paper fold could blow away when the door opens.’ Zaki offers to test the space before either of you makes a plan. Ravi asks you to leave the markers where they are; people use them to find their way through the cafe."
      "Ravi suggests testing the side awning, while leaving the cafe's markers in place." :after #("see-groups") :pattern "ask ?thing about space")
    (Beat "test-awning" "test-awning" awning-marker.id
      (+ "You stand by the " (awning-marker.attribute "hue" "spring-morning") " marker under the side awning. Zaki opens the cafe door and a little gust pushes your empty paper across your palm. You hold it flat; when the door closes it stays put. ‘A bowl would stay,’ Zaki says. You turn the paper over and find a damp spot from the edge of the awning. ‘But the guide needs a dry place too.’")
      "The awning has stopping room, but the door gust moves loose paper and the edge is damp." :after #("ask-about-space") :pattern "test the space at ?thing")
    (Beat "check-spike" "check-receipts" spike-marker.id
      "Back inside, Ravi points to the receipt spike and its marker. A customer has left a receipt there to collect after paying. ‘This is a useful place for a receipt,’ he says, ‘because it belongs to one person. The button guide is for everyone, so I would rather keep it by the buttons.’ Zaki asks whether the spike could hold the guide. Ravi shakes his head. ‘Then someone looking for a receipt would have to move it.’"
      "The receipt area already has a job; the shared guide belongs with the buttons." :after #("test-awning") :pattern "check the receipts by ?thing")
    (Beat "try-tray" "try-tray" tray.id
      (+ "Ravi lifts the cafe tray from its hook and asks you to hold one end while Zaki places an empty bowl on it. The tray is " (tray.attribute "hue" "spring-morning") ". You walk a few steps toward the door, then stop. The bowl slides when you turn. Ravi steadies it. ‘We could carry it together,’ he says, ‘but I don't want a visitor to have to catch it while choosing a button.’ He returns the tray to its hook.")
      "The cafe tray can carry the bowl with care, but the bowl slides on a turn." :after #("check-spike") :pattern "try carrying ?thing")
    (Beat "report-space" "report-space-test" ravi.id
      "You tell Ravi what you found: the awning gives people room, but wind moves paper; the tray carries a bowl, but needs two careful hands. ‘And the receipt place should stay for receipts,’ Zaki says. Ravi clears a cup from the high table. ‘Then let's start here, where the guide and buttons can stay together. If it gets crowded later, we can move the whole setup with help.’ Zaki puts a hand on the mat to hold it steady."
      "Ravi chooses the high table for the first setup after testing the awning and tray." :after #("try-tray") :pattern "report the space test to ?thing")
    (Beat "shared-tray" "run-awning-session" ravi.id
      "‘Could we take the tray out just while someone is there to hold it?’ you ask. Ravi sets the bowl in the middle and puts the paper guide under the rim. Zaki holds the other end. They carry it slowly to the side awning, keeping the bowl level at the turn you tested. Ravi folds the paper under his hand against the gust from the door. Zaki invites you to choose two buttons while he holds the tray steady. You check their faces and sizes, then put them back. ‘I'll stay for the next half hour,’ he says. ‘After that we'll bring everything in together.’ Ravi agrees and leaves the receipt spike free for its usual work."
      "Ravi and Zaki run a short, attended button session at the awning, then plan to return the tray indoors." :after #("report-space") :group "sort-choice" :reveal #(#(tray.id awning.id) #(bowl awning.id) #(marks awning.id) #(zaki.id awning.id) #(ravi.id awning.id)) :pattern "run a session at the awning with ?thing")
    (Beat "choose-plan" "ask-about-next-visitor" ravi.id
      "‘We could put the groups in paper folds,’ you suggest. ‘Then someone looking for a pair can compare a few at once.’ Zaki holds a ridged button flat. ‘Or fix one of each to a card, so someone can feel the difference before they search the bowl.’ Ravi looks at the little table. ‘Let's make one well, and leave room for the cups.’"
      "Ravi offers three sorted folds or a tactile guide with a shared bowl." :after #("test-pairs") :pattern "ask ?thing about the next visitor")
    (Beat "sort-together" "make-paper-folds" ravi.id
      "Ravi brings the scoop from the tray door and shifts the buttons onto the mat. You and Zaki separate smooth, ridged, and rimmed buttons, checking both sides when you disagree. Ravi folds three scraps of paper and writes a large name on each. Zaki puts a different-sized pair beside one fold as a reminder to compare. Ravi returns the scoop to its shelf. ‘Now the table has room for tea again,’ he says."
      "Three labeled folds hold the sorted buttons; the scoop is back at the tray door." :after #("choose-plan") :group "sort-choice" :reveal #(#(marks table.id) #(slip table.id)) :pattern "make three folds with ?thing")
    (Beat "sort-by-touch" "make-touch-guide" zaki.id
      "Zaki selects one button of each kind. You fix them in a row on a card, with space for a finger between them. He checks the card without looking: ‘Smooth, ridges, rim.’ Ravi shifts the remaining buttons into a bowl with the cafe scoop, then returns the scoop to its shelf. Zaki puts the guide beside the bowl. ‘Now someone can learn the shapes before choosing,’ he says."
      "Three sample buttons make a touch guide; the rest are in a bowl and the scoop is back." :after #("choose-plan") :group "sort-choice" :reveal #(#(marks table.id) #(bowl table.id)) :pattern "make a touch guide with ?thing"))
  :rooms [street.id cafe.id table.id door.id awning.id spike.id] :cast {ravi.id table.id zaki.id table.id}
  :props {scoop.id None tray.id None awning-marker.id None spike-marker.id None mat None marks None bowl None slip None}
  :local {mat (Entity "feature" "the clean mat" #("mat") "A straight edge helps compare button sizes.")
          marks (Entity "feature" "the button guide" #("guide") "The guide shows the three kinds of button.")
          bowl (Entity "feature" "the button bowl" #("bowl") "The remaining buttons sit together in the bowl.")
          slip (Entity "feature" "the size reminder" #("reminder") "Two buttons of different sizes remind visitors to compare.")}
  :fixtures [scoop.id tray.id awning-marker.id spike-marker.id] :open-holders {mat "on"}
  :aliases {ravi.id #("ravi") zaki.id #("zaki") scoop.id #("scoop") tray.id #("tray") table.id #("table") awning-marker.id #("awning marker") spike-marker.id #("receipt marker")}
  :details {street.id (+ street.name " passes the public cafe at " (get cafe.fields "address") ".") cafe.id "The cafe has a clear space for visitors to bring their cups." table.id "There is room for the buttons and, just, a cup." door.id "The sorting scoop rests on its shelf by the tray door."}
  :answers {"how are the buttons sorted" sort-answer "what can the next visitor do" next-answer
            "where is the sorting scoop" (fn [w] (at-item w scoop.id))
            "where is zaki" (fn [w] (at-item w zaki.id))
            "what did the space test show" (fn [w] (if (in "report-space" w.story) "The awning has room but wind moves paper; a bowl can slide on the tray. Ravi chose the high table for the first setup." "Ravi has not heard the space test yet."))} :village v))
(setv entry-room street.id anchor-facts #("bell-green-cafe" "bell-green-cafe-high-table" "bell-green-cafe-tray-door" "bell-green-cafe-tray-door-sorting-scoop" "bell-green-cafe-side-awning-location-marker" "bell-green-cafe-receipt-spike-location-marker" "bell-green-cafe-kit-tray" "ravi-kaur" "zaki-ames"))
(setv walkthroughs {"shared-tray" #("Go to Bell Green Cafe." "Go to High Table." "Ask Ravi Kaur about the buttons." "Compare the buttons at High Table." "Ask Ravi Kaur about space." "Go to Bell Green Cafe." "Go to Side Awning." "Test the space at Side Awning location marker." "Go to Bell Green Cafe." "Go to Receipt Spike." "Check the receipts by Receipt Spike location marker." "Go to Bell Green Cafe." "Try carrying Bell Green Cafe tray." "Go to High Table." "Report the space test to Ravi Kaur." "Run a session at the awning with Ravi Kaur.")
                    "sort-together" #("Go to Bell Green Cafe." "Go to High Table." "Ask Ravi Kaur about the buttons." "Compare the buttons at High Table." "Test a pair with Zaki Ames." "Ask Ravi Kaur about the next visitor." "Make three folds with Ravi Kaur.")
                    "sort-by-touch" #("Go to Bell Green Cafe." "Go to High Table." "Ask Ravi Kaur about the buttons." "Compare the buttons at High Table." "Test a pair with Zaki Ames." "Ask Ravi Kaur about the next visitor." "Make a touch guide with Zaki Ames.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
