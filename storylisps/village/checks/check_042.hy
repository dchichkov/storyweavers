"Keeping a Record, a Coppermead story about whose name belongs on a page."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      period "autumn-afternoon"
      mika (village.fact "mika-north")
      jay (village.one mika.id "child")
      home (village.one jay.id "home")
      lane (village.one home.id "street")
      cedar (village.fact "coppermead-cedar")
      ren (village.one cedar.id "owner")
      ren-home (village.one ren.id "home")
      copper (village.one ren-home.id "street")
      brush (village.fact "coppermead-cedar-brush")
      folder (village.fact "mika-north-receipt-folder")
      gloves (village.fact "mika-north-gloves")
      mika-bag (village.fact "mika-north-cloth-bag")
      press (village.fact "mika-north-pocket-tin")
      labels (village.fact "jay-north-plant-labels")
      satchel (village.fact "jay-north-satchel")
      jay-bag (village.fact "jay-north-cloth-bag")
      tin (village.fact "jay-north-pocket-tin")
      rail "practice-rail" shelf "inside-shelf" desk "check-desk" mat "cedar-cushion"
      blank "blank-record" stencil "corner-mark" cloth "sample-cloth")

(assert (in ren.id (mika.targets "neighbor")))
(assert (= (brush.one "used-with") cedar.id))
(assert (= (cedar.one "home") ren-home.id))
(assert (= (get cedar.fields "species") "cat"))
(for [[object owner slot use] [[folder mika "hook" "file"] [gloves mika "hook" "warm"]
                               [mika-bag mika "hook" "shop"] [press mika "shelf" "keep"]
                               [labels jay "shelf" "name"] [satchel jay "hook" "carry"]
                               [jay-bag jay "hook" "shop"] [tin jay "shelf" "keep"]
                               [brush ren "hook" "groom"]]]
  (assert (= (object.one "owner") owner.id))
  (assert (= (village.initial-placement object.id) #((owner.one "home") slot)))
  (assert (= (get object.fields "use") use))
  (assert (object.allowed? "shift" owner.id)))

(defn record-answer [world]
  (cond
    (= (.get world.positions blank) rail)
      "The blank practice receipt is out on the rail. It uses corner marks and has no names or prices."
    (= (.get world.positions blank) folder.id)
      "Mika filed the example alongside the real receipts. The sample is for Jay and Mika to use at the desk."
    True "Jay is still trying out the record."))

(setv KeepingARecord
  (connected-story
   "Keeping a Record" home.id
   (+ "You are " jay.name ". The day after the old cloth exchange, two neighbors brought the same bag to the door. Both said it was theirs. "
      "They worked it out, but only after Mika found a receipt with a tiny mark in the corner. You want to find a way to leave a clue that people can read next time. "
      "Mika holds the receipt by one clean edge. It has somebody's name and what they paid on it.")
   "Try a way to identify exchanged cloth. Leave an anonymous example outside or keep the worked record at Mika's desk."
   {"shared-method" #("a-guide-without-names"
                     "At the gate someone lifts the corner of the sample cloth. They see how the mark on the practice receipt finds its match and let the cloth drop flat again.")
    "filed-method" #("record-kept-at-the-desk"
                     "Mika can find your example from the folded corner without reading through all the old receipts. They tap that corner and look up. “I think I can make the next one myself now.”")}
   #((Beat "checked-folder" "ask-record-boundary" mika.id
       (+ "“Can we hang this one where people can read it?” you ask. Mika pulls the leaves of the "
          (folder.attribute "hue" period) " folder apart. “They can see how it works. They don't need somebody else's prices or which cloth they had.” "
          "They hand you a clean square of paper and put the real receipt back. “Try a corner mark. Ren can tell you whether it's easy to find.”")
       "Mika lent a blank record and kept the real receipt in the family folder."
       :reveal #(#(blank "pack")) :pattern "ask ?thing about the example")
     (Beat "packed-marks" "gather-record-kit" home.id
       (+ "You put the blank in your " (satchel.attribute "hue" period) " satchel and take the plant labels out of your cloth bag. "
          "The small ones fit inside your tin if you turn them sideways. You leave the larger labels at the bottom of your bag. "
          "When Mika carries their own bag across the room, you can tell the two apart from the straps alone. "
          "“That would be enough if the straps didn't both get wet and go dark,” they say.")
       "Jay packed the short labels in the pocket tin and set aside the bag for a larger example."
       :after #("checked-folder") :carry #(blank)
       :reveal #(#(satchel.id "pack") #(jay-bag.id "pack") #(blank satchel.id) #(tin.id satchel.id) #(labels.id tin.id))
       :pattern "pack the records at ?thing")
     (Beat "showed-corners" "ask-about-cloth" ren.id
       (+ "At " ren-home.name " the papers make a noise against the gate. Cedar turns one ear toward you and rests again. "
          "Ren takes the " (brush.attribute "base" period) " brush off its hook and runs it twice down Cedar's back. "
          "When Cedar settles on its cushion, Ren puts the brush back. “Try a thick piece first,” Ren says, laying out a strip of old cloth. "
          "“If I can find your mark without turning this right over, I can do it while I've got a bag on my wrist.”")
       "Ren helped Jay choose a cloth for the trial and settled Cedar away from the slipping paper."
       :after #("packed-marks") :carry #(satchel.id jay-bag.id)
       :reveal #(#(cedar.id mat) #(cloth jay-bag.id))
       :pattern "ask ?thing to test a corner")
     (Beat "first-match" "try-matching-corners" cloth
       (+ "You turn the cloth halfway, as a neighbor might bring it through the gate. You slip one label into its outer fold. "
          "Ren touches the edge with a finger. “There,” Ren says. “That's a short mark. Try it on your paper.” "
          "You draw one straight line in the blank corner, then slide the plant label back into your tin.")
       "Jay matched a label in the cloth fold to a mark in the same corner of the blank receipt."
       :after #("showed-corners") :carry #(jay-bag.id)
       :reveal #(#(stencil blank))
       :pattern "match the mark on ?thing")
     (Beat "weighed-options" "compare-records" mika.id
       (+ "Back home, Mika pulls on their " (gloves.attribute "base" period) " gloves and takes the wet wrapping out of their cloth bag. "
          "They leave that bag under the lip of the roof to drip. “You could teach somebody with this blank one,” they say. "
          "“Or we could file it with today's work while I can still tell you why we did it. Which job do you want it to do?”")
       "Mika offered to keep the worked record at the desk or leave the blank method outside."
       :after #("first-match") :carry #(satchel.id jay-bag.id)
       :reveal #(#(mika-bag.id shelf) #(gloves.id mika.id)) :pattern "ask ?thing where the example should go")
     (Beat "shared-method" "hang-practice-record" rail
       (+ "You fold the trial cloth over the rail and tuck the blank under Mika's "
          (press.attribute "hue" period) " tin at the dry end. The mark on the paper still shows. "
          "Mika leaves the actual receipts inside. “If they can do that bit by themselves, they'll know what to ask for when something doesn't match.” "
          "You leave your spare plant labels in your own tin, where they belong.")
       "Jay used the rail to share an anonymous method and kept the family receipts indoors."
       :after #("weighed-options") :carry #(satchel.id jay-bag.id) :group "record-purpose"
       :reveal #(#(blank rail) #(cloth rail) #(press.id blank) #(folder.id desk))
       :pattern "set out the blank example at ?thing")
     (Beat "filed-method" "file-practice-record" desk
       (+ "You put the worked paper inside Mika's folder, beside the real receipt. Mika presses a crease into the blank corner where you can find it. "
          "“Now I've got an example for when someone asks,” they say. You put the cloth back in your bag and your short labels stay in your tin. "
          "Mika takes their gloves off to put the folder on the shelf. Outside, the rail is bare.")
       "Jay and Mika kept the worked example in the folder so they could explain the record from the desk."
       :after #("weighed-options") :carry #(satchel.id jay-bag.id) :group "record-purpose"
       :reveal #(#(blank folder.id) #(folder.id shelf) #(gloves.id desk))
       :pattern "file the worked example at ?thing"))
   :rooms [home.id lane.id copper.id ren-home.id]
   :cast {mika.id home.id ren.id ren-home.id}
   :props {folder.id None gloves.id None mika-bag.id None press.id None labels.id None satchel.id None jay-bag.id None tin.id None
           cedar.id ren-home.id brush.id None rail home.id shelf home.id desk home.id mat ren-home.id
           blank None stencil None cloth None}
   :local {rail (Entity "feature" "the practice rail" #("rail") "One dry end can hold a folded cloth and a piece of paper.")
           shelf (Entity "feature" "the inside shelf" #("shelf") "The edge nearest the door is sheltered from rain.")
           desk (Entity "feature" "the record desk" #("desk") "Mika checks the receipts on this desk.")
           mat (Entity "feature" "the cushion" #() "There is just room for Cedar to curl up.")
           blank (Entity "item" "the practice receipt" #("blank" "receipt") "A clear square of paper with a marked corner, no names or prices.")
           stencil (Entity "feature" "the corner mark" #("mark") "A straight line shows which edge of the cloth matched the receipt.")
           cloth (Entity "item" "the trial cloth" #("cloth") "An old cloth for testing a mark without leaving it on a neighbor's things.")}
   :details {home.id "Mika keeps the receipt folder by the dry side of the door. A rail stands under the roof."
             lane.id "Nettle End joins Copper Way beside a low wall."
             copper.id "On Copper Way the paving near Ren's gate shows where the rain has run off."
             ren-home.id "Ren has a shallow step, a clear place to spread paper and a low cushion just inside."
             cedar.id (+ "Cedar is a " (cedar.attribute "species" period) " with pointed ears. It pauses whenever a sheet of paper scrapes.")}
   :fixtures [folder.id gloves.id mika-bag.id press.id brush.id labels.id tin.id]
   :open-holders {satchel.id "in" jay-bag.id "in" desk "on" rail "on" blank "on" shelf "on" mat "on"}
   :answers {"what can people learn from the record" record-answer
             "where is the practice receipt" (fn [world] (at-item world blank))
             "where is mika's folder" (fn [world] (at-item world folder.id))
             "where is the trial cloth" (fn [world] (at-item world cloth))
             "where is cedar" (fn [world] (at-item world cedar.id))
             "where is cedar's brush" (fn [world] (at-item world brush.id))}
   :village village))

(setv questions
  {"shared-method" [["What can people learn from the record?" "no names or prices"]
                    ["Where is the practice receipt?" "on the practice rail"]
                    ["Where is Mika's folder?" "on the record desk"]
                    ["Where is the trial cloth?" "on the practice rail"]
                    ["Where is Cedar?" "on the cushion"]
                    ["Where is Cedar's brush?" "at 29 Copper Way"]]
   "filed-method" [["What can people learn from the record?" "filed the example alongside"]
                   ["Where is the practice receipt?" "with Mika's receipt folder"]
                   ["Where is Mika's folder?" "on the inside shelf"]
                   ["Where is the trial cloth?" "in Jay's cloth bag"]
                   ["Where is Cedar?" "on the cushion"]
                   ["Where is Cedar's brush?" "at 29 Copper Way"]]})

(when (= __name__ "__main__") (run-story-check KeepingARecord questions))
