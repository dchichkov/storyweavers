"Elin tests a direction at the public footbridge."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) bridge (village.fact "brook-footbridge") waymark (village.fact "brook-footbridge-waymark")
      brook (village.one bridge.id "street") elin (village.fact "elin-venn") mara (village.fact "mara-venn")
      jules (village.fact "jules-penn") card "bridge-direction-card" sketch "bridge-waymark-sketch" point "bridge-wait-point")
(assert (= (get bridge.fields "access") "public"))
(assert (= (waymark.one "owner") brook.id))
(assert (= (waymark.one "kept-at") bridge.id))
(assert (not (waymark.allowed? "shift" elin.id)))
(assert (in mara.id (elin.targets "parent")))
(assert (in jules.id (mara.targets "neighbor")))
(setv entry-room brook.id anchor-facts #("brook-footbridge" "brook-footbridge-waymark" "brook-turn" "elin-venn" "mara-venn" "jules-penn"))
(defn outcome [w]
 (cond (in "walk-finished" w.story) "Elin walked with Mara to the bridge and checked the waymark in place. The card stays with Elin."
       (in "sketch-finished" w.story) "Elin and Jules made a sketch from their bridge check; Mara has the sketch to study before a later walk."
       True "The group has not yet completed its direction test."))
(defn evidence [w] (if (in "read-waymark" w.story) "The fixed waymark is at Brook Footbridge. The group checked it in place and did not move it." "The group has not yet checked the waymark at the bridge."))
(setv story-type
 (connected-story "The Mark at the Bridge" brook.id
  "Elin wants to help Mara recognize Brook Footbridge on a later walk. Jules knows there is a fixed waymark at the public bridge, but Mara would rather not rely on a description nobody has checked. The group has time either to walk there together or to make a sketch Elin can bring back while Mara finishes a task."
  "Check the waymark, then choose a shared walk or a sketch that shows where to find it."
  {"walk-finished" #("walked-bridge" "Mara saw the waymark in place with Elin.") "sketch-finished" #("bridge-sketch" "Mara has a sketch to study before a later walk.")}
  #((Beat "heard" "ask-bridge" elin.id
      "Elin says Mara wants to recognize the footbridge without guessing at each turn. Jules points along Brook Turn toward the public bridge. ‘There is a fixed waymark there. It belongs to the street and cannot be moved for a lesson.’ Mara asks whether the group can check it before making a direction card. Elin agrees to look in place."
      "Elin will check the fixed bridge waymark rather than invent a description." :pattern "ask ?thing about the bridge")
    (Beat "move" "walk-bridge" elin.id
      "Elin leads you and Jules from Brook Turn to the public Brook Footbridge. Mara stays at the start while she finishes a short task. The waymark is fixed at the bridge. Elin brings a blank card; nobody needs to move or borrow the mark to examine it. Jules keeps the path clear while Elin looks."
      "Elin and Jules reached the public bridge; Mara remains on Brook Turn." :after #("heard") :reveal #(#(elin.id bridge.id) #(jules.id bridge.id) #(card bridge.id) #(point bridge.id)) :pattern "walk to the bridge with ?thing")
    (Beat "read-waymark" "check-waymark" waymark.id
      "Elin looks at the waymark where it stands. She points out its position beside the bridge rather than naming a color from memory. Jules asks her to step back and find it again. She can. ‘The mark tells us where the bridge is, but it doesn't tell us how someone will feel crossing,’ she says. The waymark remains fixed."
      "Elin found the fixed waymark in place and left it untouched." :after #("move") :pattern "check ?thing")
    (Beat "test-description" "test-words" jules.id
      "Elin describes the waymark's position without pointing. Jules walks a few steps away and comes back to the bridge, then finds the mark. He asks what ‘beside it’ refers to. Elin changes the words to ‘the waymark at Brook Footbridge on Brook Turn’. Jules says that names the place but does not replace seeing it."
      "Elin revised a vague description to name the bridge and street." :after #("read-waymark") :pattern "test the description with ?thing")
    (Beat "ask-owner-detail" "ask-owner-detail" jules.id
      "Jules explains that the waymark is fixed at Brook Footbridge and belongs to Brook Turn. It is not something the group can take, lend, or shift. Elin asks whether a drawing would interfere with it. Jules says they can draw from where they stand, keeping the path clear and leaving the actual mark in place."
      "The fixed waymark belongs to Brook Turn and remains in place." :after #("test-description") :pattern "ask ?thing about the waymark")
    (Beat "ask-view-detail" "ask-view-detail" elin.id
      "Elin steps back and tries to find the waymark without being told where to look. She notices the bridge first and then the mark. Jules asks whether someone approaching from another side will have the same view. She says she cannot promise that without checking the other approach. The card will name the view she actually tested."
      "Elin can describe the approach she checked, not every possible view." :after #("test-description") :pattern "ask ?thing about the first view")
    (Beat "ask-sketch-detail" "ask-sketch-detail" jules.id
      "Jules points to the bridge and the mark beside it. “Put both on the page and write the street here.” Elin asks if the sketch can help Mara. “Yes. Check it against the mark before we go back,” he says."
      "A sketch can show where the mark is beside the bridge." :after #("test-description") :pattern "ask ?thing what a sketch can show")
    (Beat "ask-space-detail" "ask-space-detail" elin.id
      "Elin stands to one side and asks Jules to walk past as if he were using the bridge. He can pass without stepping around the card. They keep the paper off the path and leave the fixed waymark alone. A visitor can stop to look while others go past."
      "The group can pause without blocking the public bridge." :after #("test-description") :pattern "ask ?thing about waiting here")
    (Beat "ask-name-detail" "ask-name-detail" jules.id
      "Jules asks Elin to say the street and bridge names together. She says “Brook Footbridge on Brook Turn” instead of “the mark beside it.” He asks her to use the same names on the card, because a reader may not know what “it” means. Elin writes the names in a clear line."
      "The card names Brook Footbridge and Brook Turn." :after #("test-description") :pattern "ask ?thing about naming the place")
    (Beat "ask-mara-detail" "ask-mara-detail" elin.id
      "Elin says Mara is finishing a task at the start and can choose to leave it briefly or see a sketch first. Jules asks whether a shared walk must happen immediately. Elin says Mara should agree herself; the group cannot volunteer her time. They will describe the delay as well as the benefit of seeing the mark."
      "Mara must agree before leaving her task for a walk." :after #("test-description") :pattern "ask ?thing about the task")
    (Beat "ask-direction-detail" "ask-direction-detail" jules.id
      "Jules points back toward Brook Turn. The group checked the bridge mark, not every turn in a longer journey. Elin asks if the card may say “route checked.” Jules suggests naming just the checked part. She writes “bridge mark checked” and leaves the rest for another walk."
      "The bridge check is not a checked full route." :after #("test-description") :pattern "ask ?thing about a full route")
    (Beat "ask-copy-detail" "ask-copy-detail" elin.id
      "Elin traces the outline in the air, then stops at a mark too small to make out. Jules suggests drawing the bridge, putting a dot beside it for the waymark, and adding its name. The dot gives Mara a place to look."
      "A simple labeled dot can show the mark without invented detail." :after #("test-description") :pattern "ask ?thing about copying")
    (Beat "ask-return-detail" "ask-return-detail" jules.id
      "Jules asks Elin to look back toward Brook Turn before leaving the bridge. She sees where the group came from. He says the return direction should still be checked by anyone taking a longer route; their visit only covers this short connection. Elin agrees not to add unwalked streets to the card."
      "The group checked only the short bridge connection." :after #("test-description") :pattern "ask ?thing about the return")
    (Beat "ask-paper-detail" "ask-paper-detail" elin.id
      "Elin keeps the blank paper in her bag while looking at the mark. If they choose a sketch, she will give Mara a separate drawing and retain the direction card. If they walk together, the drawing is not needed for that visit. Jules asks her not to leave a paper marker on the bridge; she agrees."
      "Elin will carry any sketch rather than leaving paper on the bridge." :after #("test-description") :pattern "ask ?thing where the paper goes")
    (Beat "ask-choice-detail" "ask-choice-detail" elin.id
      "Elin says a shared walk delays Mara’s task but gives her the actual view. A sketch lets Mara finish the task now, but she must still visit later to see the mark herself. Jules asks which outcome is more useful today. Elin wants to offer both honestly rather than calling a sketch the same as a walk."
      "Elin identified the time cost and evidence limit of the two plans." :after #("test-description") :pattern "ask ?thing about the tradeoff")
    (Beat "ask-quiet-detail" "ask-quiet-detail" jules.id
      "Jules suggests letting Mara say whether she wants a walk after hearing both choices. Elin agrees not to announce that Mara is nervous or make a decision for her. A clear question about time and preference is enough. If Mara stays, a sketch can be brought to her without changing the waymark."
      "Mara can choose without having a private reason announced." :after #("test-description") :pattern "ask ?thing about asking mara")
    (Beat "ask-choice" "ask-choice" elin.id
      "Elin can return to Brook Turn and walk with Mara to the bridge, giving Mara the real view. Or she can draw a sketch with Jules and bring it back while Mara finishes her task. The sketch can help Mara prepare, but cannot show every detail or establish that she has walked the bridge. Elin asks you which plan to offer."
      "The group can offer Mara a real view or a sketch before a later walk." :after #("test-description") :pattern "ask ?thing about the two plans")
    (Beat "walk-choice" "choose-walk" elin.id
      "Elin chooses to invite Mara for a shared walk. She leaves the blank sketch paper in her bag and returns to Brook Turn with Jules. Mara agrees to come now; this means her task will take a little longer. Elin says she will let Mara find the waymark herself before pointing it out."
      "Mara joined the bridge walk and put her other task off." :after #("ask-choice") :group "method" :reveal #(#(elin.id brook.id) #(jules.id brook.id)) :pattern "choose the shared walk with ?thing")
    (Beat "walk-return" "invite-mara" mara.id
      "Mara puts down her task and goes with Elin to the public footbridge. Jules stays on Brook Turn. Mara pauses at the bridge and looks for the waymark. She finds it in place without Elin touching or moving it. Elin asks what words helped, and Mara says the bridge and street names were clearer than ‘beside it’."
      "Mara came to the bridge and found the waymark herself." :after #("walk-choice") :reveal #(#(mara.id bridge.id) #(elin.id bridge.id)) :pattern "invite ?thing to walk")
    (Beat "walk-finished" "finish-walk" mara.id
      "Mara checks the fixed waymark from a few steps away and tells Elin she can now describe where she saw it. Elin writes ‘walked to Brook Footbridge with Mara’ on the card. They return toward Brook Turn together. Mara will finish her task later; the benefit is a view she actually saw, not an imagined picture."
      "Mara saw the bridge mark in place and accepted the delayed task." :after #("walk-return") :reveal #(#(card elin.id) #(mara.id brook.id) #(elin.id brook.id)) :pattern "finish the bridge walk with ?thing")
    (Beat "sketch-choice" "choose-sketch" elin.id
      "Elin chooses to sketch the waymark with Jules while Mara finishes her task. The card will travel back to Mara; it cannot give her the feel of being at the bridge. Elin draws a simple bridge outline and a mark beside it, then writes the street name instead of guessing at details she cannot see."
      "Elin chose a sketch that can be carried while Mara finishes her task." :after #("ask-choice") :group "method" :reveal #(#(sketch bridge.id)) :pattern "choose the sketch with ?thing")
    (Beat "sketch-check" "check-sketch" jules.id
      "Jules holds the sketch beside the real bridge view. Elin adds an arrow from the words ‘Brook Footbridge’ to the mark and writes ‘not a full route’. Jules asks whether the drawing proves Mara has seen the place. ‘No,’ Elin says. ‘It only helps us talk about what I saw.’ The fixed waymark stays where it is."
      "Elin checked the sketch against the fixed mark and labeled its limit." :after #("sketch-choice") :pattern "compare the sketch with ?thing")
    (Beat "sketch-finished" "give-sketch" mara.id
      "Elin brings the sketch back to Mara on Brook Turn. Mara points to the bridge and the marked place, then asks Elin what lies beyond the drawing. Elin says they did not check a full route. Mara keeps the sketch to prepare for a later walk and finishes her task now; she has not yet seen the mark herself."
      "Mara kept a checked sketch but has not walked to the bridge." :after #("sketch-check") :reveal #(#(sketch mara.id)) :pattern "give the sketch to ?thing"))
  :rooms [brook.id bridge.id] :cast {elin.id brook.id mara.id brook.id jules.id brook.id}
  :props {waymark.id None card None sketch None point None}
  :local {card (Entity "item" "the direction card" #("card") "A card for the part of the bridge visit actually checked.") sketch (Entity "item" "the bridge sketch" #("sketch") "A small drawing of the bridge and its waymark.") point (Entity "feature" "the bridge waiting place" #("waiting place") "A clear place to pause without blocking the path.")}
  :fixtures [waymark.id card sketch point] :aliases {elin.id #("elin") mara.id #("mara") jules.id #("jules") waymark.id #("waymark")}
  :answers {"how was the bridge explained" outcome "what is known about the waymark" evidence "where is the direction card" (fn [w] (at-item w card)) "where is the bridge sketch" (fn [w] (at-item w sketch))} :village village))
(setv walkthroughs {"walk-finished" #("ask elin about the bridge" "walk to the bridge with elin" "go to brook footbridge" "check waymark" "test the description with jules" "ask elin about the two plans" "choose the shared walk with elin" "go to brook turn" "invite mara to walk" "go to brook footbridge" "finish the bridge walk with mara")
 "sketch-finished" #("ask elin about the bridge" "walk to the bridge with elin" "go to brook footbridge" "check waymark" "test the description with jules" "ask elin about the two plans" "choose the sketch with elin" "compare the sketch with jules" "go to brook turn" "give the sketch to mara")})
(setv optional-walkthroughs {"sketch-finished" #("ask elin about the bridge" "walk to the bridge with elin" "go to brook footbridge" "check waymark" "test the description with jules" "ask jules about the waymark" "ask elin about the first view" "ask jules what a sketch can show" "ask elin about waiting here" "ask jules about naming the place" "ask elin about the task" "ask jules about a full route" "ask elin about copying" "ask jules about the return" "ask elin where the paper goes" "ask elin about the tradeoff" "ask jules about asking mara" "ask elin about the two plans" "choose the sketch with elin" "compare the sketch with jules" "go to brook turn" "give the sketch to mara")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
