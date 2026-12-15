"Femi's hidden picture needs a place off the ground."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "hazelcross-29-hazel-crescent-doormat")
      home (v.fact "hazelcross-29-hazel-crescent")
      street (v.fact "hazel-crescent")
      cross (v.fact "cross-piece")
      femi (v.fact "femi-blake")
      deniz (v.fact "deniz-lowe")
      oded (v.fact "oded-lowe"))

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "owner") home.id)
             (= (get mat.fields "portable") False)))
(assert (= (get home.fields "access") "family"))
(assert (and (= (street.attribute "access") "open")
             (in cross.id (street.targets "joins"))))
(assert (and (= (get femi.fields "pronouns") "he")
             (= (get deniz.fields "pronouns") "they")
             (= (get oded.fields "pronouns") "he")))
(assert (and (in deniz.id (femi.targets "neighbor"))
             (in oded.id (deniz.targets "child"))))

(setv entry-room street.id
      anchor-facts #("hazelcross-29-hazel-crescent-doormat"
                     "hazelcross-29-hazel-crescent"
                     "hazel-crescent"
                     "cross-piece"
                     "femi-blake"
                     "deniz-lowe"
                     "oded-lowe")
      panel "crescent-surprise-panel"
      patch "crescent-surprise-patch"
      stand "crescent-surprise-stand"
      rack "crescent-surprise-rack"
      scratch "crescent-surprise-scratch"
      mark "crescent-surprise-mark"
      strip "crescent-surprise-strip"
      paint "crescent-surprise-paint"
      brush "crescent-surprise-brush"
      blue "crescent-surprise-blue")

(defn panel-place [w]
  (at-item w panel))

(defn mat-place [w]
  (+ (at-item w mat.id)
     " Femi says it is the coir mat he saw inside before he came out."))

(defn scratch-state [w]
  (cond
    (in "brush-blue" w.story)
      "The short scratch is still visible through the blue on the plain face of the panel."
    (in "wrong-edge" w.story)
      "Deniz's mistaken rub left a short scratch on the plain face of the panel."
    True
      "There is no scratch from Deniz's rub yet."))

(defn choice-state [w]
  (cond
    (in "finish-stand" w.story)
      "The panel rests on the low stand, with the marked strip fitted beside it."
    (in "fit-strip" w.story)
      "The panel is on the low stand and the marked strip is fitted beside it."
    (in "mark-stand" w.story)
      "The panel is on the low stand; Femi has marked the place for the strip."
    (in "raise-panel" w.story)
      "The panel is on the low stand; the strip has not been fitted."
    (in "choose-stand" w.story)
      "Femi chose to make the stand ready. The panel has not been moved onto it yet."
    (in "finish-paint" w.story)
      "The blue panel rests on the drying rack; Deniz has the brush."
    (in "brush-blue" w.story)
      "The panel is blue on its plain face and rests on the drying rack."
    (in "set-paint" w.story)
      "The panel is on the drying rack and the paint pot is on the patch."
    (in "rack-panel" w.story)
      "The panel is on the drying rack; the paint pot is still with Deniz."
    (in "choose-paint" w.story)
      "Deniz chose to paint the plain face. The panel has not been moved onto the rack yet."
    True
      "No one has chosen a way to prepare the panel yet."))

(defn secret-state [w]
  (if (in "offer-ways" w.story)
    "Femi has told Deniz the size and which face must stay down, but not what the picture is. It is a surprise for Oded."
    "Femi wants a picture to be a surprise for Oded. He has not told Deniz what the picture is."))

(defn paint-place [w]
  (at-item w paint))

(defn stand-state [w]
  (cond
    (in "fit-strip" w.story)
      "The short strip is fitted on the stand beside the panel."
    (in "mark-stand" w.story)
      "There is a pencil mark on the stand, but the strip is still with Femi."
    True
      "The strip is still with Femi; it has not been fitted to the stand."))

(setv story-type
  (connected-story
    "The Picture Under Femi's Hand"
    street.id
    "A wooden panel slides across Hazel Crescent toward the drain. Femi runs after it, one hand over its turned-down face. ‘Catch that end, please! Don't turn it over!’ Deniz is already reaching for the other end. A low stand and a drying rack wait beside the path. Femi wants to make a picture for Oded without giving the surprise away."
    "Help Femi and Deniz prepare the panel without showing its hidden picture."
    {"finish-stand" #("stand-ready" "The panel rests on the low stand, ready for Femi's next piece of work.")
     "finish-paint" #("blue-back" "The panel rests on the drying rack with its plain face blue.")}

    #((Beat "catch-panel" "catch-panel" femi.id
       "You put your boot in front of the moving end. The panel taps it and stops short of the drain. Femi catches the other end, and together you slide it onto a clear patch of paving. Its plain face is up. ‘Thank you,’ he says, with a quick, rather shaky smile. Deniz crouches beside it, looking for a way to help."
       "You and Femi stopped the panel on the patch."
       :reveal #(#(panel patch))
       :pattern "catch the panel with ?thing")

      (Beat "wrong-edge" "wrong-edge" deniz.id
       "Deniz sees a little grit on the plain face and rubs at it with a sleeve. The grit draws a short scratch across the wood. ‘Oh. I thought it was dust,’ they say. Femi crouches to see. He takes a breath, then brushes the remaining grit away with his hand. ‘The picture is on the other side,’ he says. ‘Please don't turn it over.’"
       "Deniz's rub left a short scratch on the plain face."
       :after #("catch-panel")
       :reveal #(#(scratch panel))
       :pattern "check the dusty edge with ?thing")

      (Beat "mat-story" "mat-story" femi.id
       "Femi points toward his home. ‘I nearly left the panel on my doormat while I fetched the stand. Then I saw how much of the mat it would cover. My boots still needed wiping, and the picture might have been seen when I opened the door.’ He brought the panel outside instead. He says the plain coir mat was dry when he saw it."
       "Femi explained why he brought the panel outside."
       :after #("catch-panel")
       :pattern "ask ?thing about the doormat")

      (Beat "share-size" "share-size" femi.id
       "Femi holds his hands apart over the panel. ‘About this wide. The picture is underneath, and I want Oded to see it first.’ Deniz looks at him with a question in their eyes. ‘Then tell me what I can touch, not what it is.’ Femi points to the plain upper face and the edges. He says they can work there without turning the panel over."
       "Femi gave Deniz the size and identified the plain working face."
       :after #("wrong-edge" "mat-story")
       :pattern "settle the size with ?thing")

      (Beat "test-space" "test-space" deniz.id
       "You and Deniz measure the clear space with your hands. The panel will fit across either the low stand or the drying rack without its ends reaching the path. Deniz looks from one to the other. ‘I can work with that,’ they say. They keep their hands clear of the scratch. The panel stays where you and Femi stopped it."
       "You and Deniz checked the space beside both supports."
       :after #("share-size")
       :pattern "measure the space with ?thing")

      (Beat "offer-ways" "offer-ways" femi.id
       "Femi rests a hand on the low stand. ‘I could fit a strip here, so the panel has a place to rest while I work on it later.’ Deniz points to the rack. ‘Or I could paint this plain face blue now and leave it to dry.’ Femi likes both ideas. He asks you to help choose one; neither has moved the panel yet."
       "Femi and Deniz offered a stand or a painted back."
       :after #("test-space")
       :pattern "weigh the two ways with ?thing")

      (Beat "choose-stand" "choose-stand" femi.id
       "You choose the stand with Femi. He takes a short wooden strip from his hand and holds it up beside the stand. ‘I can mark the fit before I fasten it,’ he says. Deniz steps back to give you room, though they keep watching the face with the scratch. The panel remains on the patch; the strip is still in Femi's hand."
       "You chose the stand; the panel has not moved."
       :after #("offer-ways") :group "panel-way"
       :pattern "choose the stand with ?thing")

      (Beat "raise-panel" "raise-panel" femi.id
       "You take one end and Femi takes the other. At his count you lift the panel just above the paving and slide it flat onto the low stand, plain face still up. Its ends lie across the supports instead of touching the ground. Deniz watches the far end clear the edge. ‘That fits,’ they say. Femi keeps the short strip in his hand."
       "You and Femi moved the panel onto the stand."
       :after #("choose-stand")
       :reveal #(#(panel stand))
       :pattern "raise the panel with ?thing")

      (Beat "mark-stand" "mark-stand" femi.id
       "Femi lays the strip against the edge of the stand while you hold its far end steady. With a pencil he makes a short mark where the strip should fit. He lifts the strip again to show you the line. ‘A little space here,’ he says. ‘I don't want the wood pressing against the picture.’ The panel stays flat on the stand."
       "Femi marked the stand for the strip."
       :after #("raise-panel")
       :reveal #(#(mark stand))
       :pattern "mark the fit with ?thing")

      (Beat "fit-strip" "fit-strip" femi.id
       "You hold the stand while Femi sets the strip at the pencil mark. He presses it into the waiting slot, then lets go. The strip stays beside the panel without touching its hidden face. He runs a finger along the edge and gives a small nod. Deniz leans in from the path. ‘Now I can see why you wanted that space,’ they say."
       "Femi fitted the strip beside the panel."
       :after #("mark-stand")
       :reveal #(#(strip stand))
       :pattern "fit the strip with ?thing")

      (Beat "finish-stand" "finish-stand" femi.id
       "Femi asks you to press lightly on the stand while he checks the strip. It holds. He leaves the panel flat, with the plain face and its short scratch visible. ‘I'll finish the picture later,’ he says. Deniz smiles at him. ‘And I still don't know what it is.’ Femi's quick smile returns; he keeps his hand clear of the hidden face."
       "The panel rests on the stand beside the fitted strip."
       :after #("fit-strip")
       :pattern "steady the stand with ?thing")

      (Beat "choose-paint" "choose-paint" deniz.id
       "You choose Deniz's idea. They hold up a small pot of blue paint. ‘Only this face,’ they say, pointing rather than touching the wood. Femi agrees; the picture underneath can stay a surprise while the back gets a coat. The panel remains on the patch. Deniz keeps the pot in their hand until the panel has a place to dry."
       "You chose paint; the panel has not moved."
       :after #("offer-ways") :group "panel-way"
       :pattern "choose blue paint with ?thing")

      (Beat "rack-panel" "rack-panel" deniz.id
       "You lift one end of the panel and Deniz lifts the other. Together you carry it a short step and lay it flat on the drying rack, plain face up. Femi watches from the side, ready to catch an end, but neither end slips. There is space beneath the wood and room to reach its edges. The paint pot is still with Deniz."
       "You and Deniz moved the panel onto the drying rack."
       :after #("choose-paint")
       :reveal #(#(panel rack))
       :pattern "lift to the rack with ?thing")

      (Beat "set-paint" "set-paint" deniz.id
       "Deniz sets the pot on the clear patch and opens it. Blue shows beneath the lid. They offer you the brush handle and point out the edge of the plain face. ‘Long strokes, please. We can leave a little space at the sides.’ Femi holds the rack steady. The brush is not yet on the panel, and the hidden picture stays underneath."
       "Deniz set the paint pot on the patch."
       :after #("rack-panel")
       :reveal #(#(paint patch))
       :pattern "open the blue with ?thing")

      (Beat "brush-blue" "brush-blue" deniz.id
       "You brush blue along the plain face while Deniz turns the pot so you can reach it. The first stroke is a little thick; Deniz shows you how to draw the brush back along it. Soon the face is blue from end to end, with the short scratch still showing through. You rest the brush on the rack. Femi has not turned the panel over."
       "You painted the plain face blue and rested the brush on the rack."
       :after #("set-paint")
       :reveal #(#(blue panel) #(brush rack))
       :pattern "brush the plain face with ?thing")

      (Beat "finish-paint" "finish-paint" deniz.id
       "Deniz picks up the brush from the rack and holds it clear of the wet face. ‘That can stay here to dry,’ they say. Femi bends to look at the blue without lifting the panel. He grins. ‘Oded will see the picture before you do.’ Deniz laughs. ‘All right. But I get to see his face when he sees it.’"
       "The blue panel remains on the rack; Deniz holds the brush."
       :after #("brush-blue")
       :reveal #(#(brush deniz.id))
       :pattern "leave the blue to dry with ?thing")

      (Beat "ask-secret" "ask-secret" femi.id
       "Femi lowers his voice. ‘Oded has been drawing things for everyone else. I wanted to make him a picture of his own.’ He looks toward Deniz and stops there with a smile. ‘If I say what it is, I'll want to show it as well.’ He asks you to keep the turned-down face out of sight until Oded can see it."
       "Femi explained who the surprise is for without naming the picture."
       :after #("catch-panel")
       :pattern "ask ?thing about the surprise")

      (Beat "discuss-scratch" "discuss-scratch" deniz.id
       "Deniz touches a fingertip to their sleeve, not to the panel. ‘I was trying to clean it, and I made that line instead. I should have brushed the grit away first.’ They glance at Femi. He says the scratch is on the back, not the picture, and he can live with it. Deniz nods, though their smile takes a moment to return."
       "Deniz acknowledged the scratch they made."
       :after #("wrong-edge")
       :pattern "talk about the scratch with ?thing")

      (Beat "ask-blue" "ask-blue" deniz.id
       "‘Blue is what I brought,’ Deniz says. ‘It would make a good back for a picture, even without knowing what's on the front.’ They hold a hand over the plain face to show the direction of the strokes they would use. ‘Not across the edges. I don't want paint finding its way underneath.’ Femi watches the gesture and agrees."
       "Deniz described how they would paint the plain face."
       :after #("share-size")
       :pattern "ask ?thing about blue")

      (Beat "ask-stand" "ask-stand" femi.id
       "Femi shows you the edge of the low stand. ‘The strip fits here. It gives me a place to rest the panel while I work, with a little space beside it.’ He makes a narrow gap between finger and thumb. ‘I can finish the picture another day. Today I want it off the paving above all, without giving it away.’"
       "Femi explained the purpose of the strip and stand."
       :after #("offer-ways")
       :pattern "ask ?thing about the stand")

      (Beat "ask-help" "ask-help" deniz.id
       "Deniz looks at Femi. ‘You can keep a surprise without making me guess which end to hold.’ Femi laughs, a little shy. ‘Fair enough. Ask me for the part you need.’ Deniz turns to you. ‘A size, an edge, a place to work. That tells me more than “don't look” does.’ Femi nods and keeps one hand near the panel."
       "Deniz asked for useful details without asking to see the picture."
       :after #("catch-panel")
       :pattern "ask ?thing how to help"))

    :rooms [street.id cross.id home.id]
    :closed [home.id]
    :cast {femi.id street.id deniz.id street.id}
    :props {mat.id home.id
            panel street.id
            patch street.id
            stand street.id
            rack street.id
            scratch None
            mark None
            strip femi.id
            paint deniz.id
            brush deniz.id
            blue None}
    :local {panel (Entity "feature" "wooden panel" #("panel")
                    "A light wooden panel with a plain working face and a picture on its turned-down face.")
            patch (Entity "feature" "clear patch" #("patch")
                    "A clear patch of paving beside the path.")
            stand (Entity "feature" "low stand" #("stand")
                    "A low wooden stand with room for a panel and a short strip.")
            rack (Entity "feature" "drying rack" #("rack")
                    "A low rack that lets air pass beneath a panel.")
            scratch (Entity "feature" "short scratch" #("scratch")
                    "A short line on the plain face of the panel.")
            mark (Entity "feature" "pencil mark" #("mark")
                    "A short pencil line showing where the strip fits.")
            strip (Entity "feature" "wooden strip" #("strip")
                    "A short strip shaped to fit the stand.")
            paint (Entity "feature" "blue paint pot" #("paint pot" "pot")
                    "A small pot of blue paint.")
            brush (Entity "feature" "paint brush" #("brush")
                    "A brush for the plain face of the panel.")
            blue (Entity "feature" "blue coat" #("blue coat")
                    "A coat of blue on the plain face of the panel.")}
    :fixtures [mat.id panel patch stand rack scratch mark strip paint brush blue]
    :open-holders {patch "on" stand "on" rack "on" panel "on"}
    :aliases {femi.id #("femi") deniz.id #("deniz") mat.id #("doormat" "mat")}
    :answers {"where is the panel" panel-place
              "where is the doormat" mat-place
              "what happened to the scratch" scratch-state
              "what have they chosen" choice-state
              "what is the surprise" secret-state
              "where is the paint pot" paint-place
              "what happened to the strip" stand-state}
    :village v))

(setv common
  #("catch the panel with femi"
    "check the dusty edge with deniz"
    "ask femi about the doormat"
    "settle the size with femi"
    "measure the space with deniz"
    "weigh the two ways with femi"))

(setv walkthroughs
  {"finish-stand"
   (+ common
      #("choose the stand with femi"
        "raise the panel with femi"
        "mark the fit with femi"
        "fit the strip with femi"
        "steady the stand with femi"))
   "finish-paint"
   (+ common
      #("choose blue paint with deniz"
        "lift to the rack with deniz"
        "open the blue with deniz"
        "brush the plain face with deniz"
        "leave the blue to dry with deniz"))})

(setv optional-walkthroughs
  {"finish-stand"
   (+ common
      #("ask femi about the surprise"
        "talk about the scratch with deniz"
        "ask deniz about blue"
        "ask femi about the stand"
        "ask deniz how to help"
        "choose the stand with femi"
        "raise the panel with femi"
        "mark the fit with femi"
        "fit the strip with femi"
        "steady the stand with femi"))
   "finish-paint"
   (+ common
      #("ask femi about the surprise"
        "talk about the scratch with deniz"
        "ask deniz about blue"
        "ask femi about the stand"
        "ask deniz how to help"
        "choose blue paint with deniz"
        "lift to the rack with deniz"
        "open the blue with deniz"
        "brush the plain face with deniz"
        "leave the blue to dry with deniz"))})
