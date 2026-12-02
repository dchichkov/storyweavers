"The Label That Travels. Tao loses the link between two samples and their labels."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      ruler (village.fact "sami-park-pocket-ruler")
      sami-satchel (village.fact "sami-park-satchel")
      sami-bag (village.fact "sami-park-cloth-bag")
      pencil (village.fact "sami-park-pencil")
      labels (village.fact "tao-park-plant-labels")
      tao-bag (village.fact "tao-park-cloth-bag")
      bottle (village.fact "tao-park-water-bottle")
      tao-satchel (village.fact "tao-park-satchel")
      cat (village.fact "maplefold-cobweb")
      brush (village.fact "maplefold-cobweb-brush")
      sami (village.one ruler.id "owner")
      tao (village.one labels.id "owner")
      erin (village.one cat.id "owner")
      home (village.one tao.id "home")
      erin-home (village.one erin.id "home")
      elm (village.one home.id "street")
      maple (village.one erin-home.id "street")
      period "spring-afternoon"
      hook "elm-turn-plant-visit-hook"
      shelf "elm-turn-plant-visit-shelf"
      desk "samis-drawing-desk"
      brush-hook "cobwebs-brush-hook"
      cushion "cobwebs-quiet-cushion"
      worktop "erins-sorting-surface"
      sun-pot "front-box-sunny-pot"
      shade-pot "front-box-shady-pot"
      source-note "samis-source-pot-sketch"
      old-left "unmatched-leaf-one"
      old-right "unmatched-leaf-two"
      sun-label "label-for-sunny-pot"
      shade-label "label-for-shady-pot"
      fresh-sun "verified-sunny-leaf"
      fresh-shade "verified-shady-leaf"
      fresh-page "taos-two-attached-samples"
      record "erins-unmatched-sample-card"
      disputed-packet "unmatched-leaves-envelope")

(assert (= (tao.one "parent") sami.id))
(assert (= (cat.one "home") erin-home.id))
(assert (= (brush.one "used-with") cat.id))
(assert (in maple.id (elm.targets "joins")))
(for [[item owner building slot] [[ruler sami home "hook"] [sami-satchel sami home "hook"]
                                  [sami-bag sami home "hook"] [pencil sami home "desk"]
                                  [labels tao home "shelf"] [tao-bag tao home "hook"]
                                  [bottle tao home "shelf"] [tao-satchel tao home "hook"]
                                  [brush erin erin-home "hook"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(building.id slot)))
  (when (!= owner.id tao.id) (assert (not (item.allowed? "take" tao.id)))))

(defn sample-answer [world]
  (cond
    (and (= (.get world.positions sun-label) fresh-sun) (= (.get world.positions shade-label) fresh-shade)
         (= (.get world.positions fresh-page) erin.id))
      "Tao checked both pots in person and attached each label beside a new leaf before leaving the pot."
    (and (= (.get world.positions sun-label) record) (= (.get world.positions shade-label) record)
         (= (.get world.positions old-left) (.get world.positions old-right) disputed-packet)
         (= (.get world.positions record) worktop))
      "The record marks both source pots and says the two old leaves are unidentified."
    (in "notice-the-labels-separate" world.story)
      "The loose labels don't show which of the two leaves came from which pot."
    True "You haven't opened the sample bag yet."))

(setv LabelThatTravels
  (connected-story
    "The Label That Travels" home.id
    "You're Tao Park. Erin asked for a leaf from each of your two pots, so she could draw the difference with her class. You put two leaves in your satchel and both labels in the other bag. Just before you go you look at the words and think how easy it'll be to put them back with the right leaf. The leaves look almost alike from this side."
    "Bring Erin a sample she can trust, or leave a clear record of what still needs checking."
    {"deliver-the-verified-page" #("the-labels-stay-with-the-leaves" "You lift the page by the corner. Both leaves come up and both names come up with them. This time you don't have to remember which bag you opened first.")
     "file-the-unmatched-samples" #("a-record-you-can-check-later" "Erin reads the last line out loud. Tomorrow, check the two pots. She stops there, without putting either of the loose leaves next to a name.")}
    #((Beat "pack-separate-bags" "bring-the-leaves-and-labels" tao-satchel.id
        (+ "You close the " (tao-satchel.attribute "hue" period) " satchel on the two folded leaf papers. "
           "You keep your " (tao-bag.attribute "hue" period) " cloth bag for the wooden labels, which won't get bent that way. "
           "You take your water bottle with you, well away from the papers.")
        "Tao packed the leaves and their labels separately."
        :reveal #(#(tao-satchel.id "pack") #(tao-bag.id "pack") #(bottle.id "pack")
                  #(old-left tao-satchel.id) #(old-right tao-satchel.id) #(labels.id tao-bag.id))
        :pattern "pack both sample bags beside ?thing")
      (Beat "get-the-pot-sketch" "ask-sami-for-a-reference" sami.id
        (+ "Dad comes in with his " (sami-bag.attribute "hue" period) " bag and takes the wooden pocket ruler out of his satchel. "
           "He uses his pencil to draw the two pots from the door. He marks their widths and puts a dot by the one at the sunny end. "
           "He gives you the paper, then puts the ruler back on its hook.")
        "Sami drew the positions of the two pots and gave Tao a reference sketch."
        :after #("pack-separate-bags")
        :reveal #(#(source-note "pack") #(sami-satchel.id desk) #(sami-bag.id hook)
                  #(ruler.id hook) #(pencil.id desk)) :pattern "ask ?thing for a sketch of the two pots")
      (Beat "wait-for-cobweb" "wait-for-the-cat-to-settle" erin.id
        (+ "Cobweb looks into your cloth bag before you can put it down. Erin brings her "
           (brush.attribute "base" period) " brush and waits for the cat to go back to its cushion. "
           "She brushes it there, hangs the brush up, and clears a space for both bags where you won't have to unwrap them near Cobweb.")
        "Erin settled Cobweb on its own cushion and gave Tao a clear surface for the samples."
        :after #("get-the-pot-sketch") :carry #(tao-bag.id tao-satchel.id)
        :reveal #(#(cat.id cushion) #(brush.id brush-hook)) :pattern "ask ?thing for a clear sample space")
      (Beat "notice-the-labels-separate" "show-the-blank-papers" worktop
        "The two leaves turn out of their papers without a name on either fold. You try putting the labels beside them in the order you remember opening the bags. Then you remember you shook the satchel after the first one went in. Erin says she can use your sketch to show where the pots are. It doesn't tell her which leaf is which."
        "Tao and Erin found that the pot sketch couldn't re-identify the loose leaves."
        :after #("wait-for-cobweb") :reveal #(#(old-left worktop) #(old-right worktop))
        :pattern "compare the loose leaves at ?thing")
      (Beat "choose-a-fresh-pair" "agree-to-check-the-sources" erin.id
        "You want Erin to be able to look at two real leaves tomorrow. She gives you a folded page that will take them and their labels together. You leave today's loose ones in a plain envelope with no names. Before you set off, you check you still have the right labels in your bag."
        "Tao left the uncertain leaves unassigned and took a page to identify new samples at the source."
        :after #("notice-the-labels-separate") :group "sample-method"
        :reveal #(#(disputed-packet worktop) #(old-left disputed-packet) #(old-right disputed-packet) #(fresh-page "pack"))
        :pattern "ask ?thing for a page for fresh samples")
      (Beat "check-the-sunny-pot" "attach-the-first-name-at-the-pot" sun-pot
        "Back at Elm Turn, you put Dad's sketch beside the two pots. The front pot is where he put the dot. You take one leaf directly from the plant and fasten it beside the wooden label before you lift the page from the rim."
        "Tao took a fresh sunny-pot sample and attached the matching label at its source."
        :after #("choose-a-fresh-pair") :carry #(source-note fresh-page)
        :reveal #(#(fresh-sun fresh-page) #(sun-label fresh-sun)) :pattern "attach the first label at ?thing")
      (Beat "attach-both-fresh-labels" "keep-the-second-name-with-the-leaf" shade-pot
        "You check the shady pot the same way. You take one leaf from that plant and fasten its label beside it while the page is still in front of the pot. Both names and both leaves fit into your satchel on the same page. You keep the bottle separate when you put the page away for Erin."
        "Tao attached the second verified label and packed both samples on a single page."
        :after #("check-the-sunny-pot") :carry #(fresh-page tao-satchel.id)
        :reveal #(#(fresh-shade fresh-page) #(shade-label fresh-shade) #(fresh-page tao-satchel.id))
        :pattern "attach the second label at ?thing")
      (Beat "deliver-the-verified-page" "show-the-label-links" erin.id
        "You go back to Erin with the satchel. She takes the whole page by its edges. You point to the place where each label is fixed and tell her where your hands were when you fastened it. She says she can show the class exactly that."
        "Erin received a verified page with both samples and their attached labels."
        :after #("attach-both-fresh-labels") :carry #(tao-satchel.id)
        :reveal #(#(fresh-page erin.id)) :pattern "show the verified samples to ?thing")
      (Beat "make-a-record-for-later" "write-what-is-known" erin.id
        "You ask Erin if she can use a record the class could check later. She asks where the pots are before she asks which leaf is which. You hand her the sketch and dictate the two places while she copies your words. You put both labels beside their pot drawings, above an empty place for a verified leaf."
        "Erin and Tao made a checkable source record instead of guessing a name for either leaf."
        :after #("notice-the-labels-separate") :group "sample-method" :carry #(source-note)
        :reveal #(#(record worktop) #(sun-label record) #(shade-label record))
        :pattern "make a source record with ?thing")
      (Beat "file-the-unmatched-samples" "mark-the-old-envelope-unmatched" worktop
        "You fold today's leaves into a separate envelope and write unmatched on it. Erin puts it below the record so it can't be taken for either named sample. She asks what the class can do next. You point to the empty spaces and tell her where to check before somebody chooses a leaf."
        "Tao preserved the uncertain specimens and left Erin a clear plan for collecting verified ones."
        :after #("make-a-record-for-later")
        :reveal #(#(disputed-packet worktop) #(old-left disputed-packet) #(old-right disputed-packet))
        :pattern "file the unmatched leaves at ?thing"))
    :rooms [home.id elm.id maple.id erin-home.id]
    :cast {sami.id home.id erin.id erin-home.id cat.id erin-home.id}
    :props {ruler.id hook sami-satchel.id hook sami-bag.id hook pencil.id desk labels.id shelf tao-bag.id hook
            bottle.id shelf tao-satchel.id hook brush.id brush-hook hook home.id desk home.id shelf home.id
            brush-hook erin-home.id cushion erin-home.id worktop erin-home.id sun-pot home.id shade-pot home.id
            source-note None old-left None old-right None sun-label labels.id shade-label labels.id
            fresh-sun None fresh-shade None fresh-page None record None disputed-packet None}
    :local {hook (Entity "feature" "the Park hall hook" #() "The family keeps its bags and ruler here.")
            shelf (Entity "feature" "the label shelf" #() "The labels are next to the water bottle.")
            desk (Entity "feature" "Sami's desk" #("desk") "There is room to draw a view of the two pots.")
            brush-hook (Entity "feature" "Erin's brush hook" #() "Cobweb's brush belongs here.")
            cushion (Entity "feature" "Cobweb's quiet cushion" #("cushion") "The cat can settle away from both bags.")
            worktop (Entity "feature" "Erin's sorting surface" #("surface") "Two leaf papers can open without touching.")
            sun-pot (Entity "feature" "the sunny pot" #("front pot") "The pot by the step has its mark in Sami's drawing.")
            shade-pot (Entity "feature" "the shaded pot" #("shady pot") "This pot always stands by the darker side of the door.")
            source-note (Entity "item" "the sketch of both pots" #("sketch") "The sunny pot is by the step. The shaded one is by the wall.")
            old-left (Entity "item" "the first loose leaf" #() "The paper around it has no label.")
            old-right (Entity "item" "the second loose leaf" #() "The paper around it has no label.")
            sun-label (Entity "item" "the sunny-pot label" #() "Front pot, by the step.")
            shade-label (Entity "item" "the shade-pot label" #() "Back pot, by the wall.")
            fresh-sun (Entity "item" "the verified sunny-pot leaf" #() "Tao attached its label while at the front pot.")
            fresh-shade (Entity "item" "the verified shade-pot leaf" #() "Tao attached its label while at the back pot.")
            fresh-page (Entity "item" "the joint sample page" #("sample page") "There is room to fasten each label alongside its leaf.")
            record (Entity "item" "the source record" #("record") "Check both pots. Today's loose leaves can't be identified.")
            disputed-packet (Entity "item" "the unmatched envelope" #("envelope") "Two leaves with no certain label.")}
    :aliases {sami.id #("dad" "sami") erin.id #("erin")}
    :details {erin-home.id "Erin has invited Tao to the front room at 29 Maple Drive."}
    :fixtures [ruler.id sami-satchel.id sami-bag.id pencil.id labels.id tao-bag.id bottle.id tao-satchel.id
               brush.id source-note old-left old-right sun-label shade-label fresh-sun fresh-shade fresh-page record disputed-packet]
    :open-holders {hook "on" shelf "on" desk "on" brush-hook "on" cushion "on" worktop "on"
                   labels.id "in" tao-bag.id "in" tao-satchel.id "in" fresh-page "on" fresh-sun "on"
                   fresh-shade "on" record "on" disputed-packet "in"}
    :answers {"which samples can we name" sample-answer
              "where is cobweb" (fn [world] (at-item world cat.id))
              "where are the old leaves" (fn [world] (at-item world old-left))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check LabelThatTravels
    {"deliver-the-verified-page" [["Which samples can we name?" "Tao checked both pots in person"]
                                 ["Where is Cobweb?" "on Cobweb's quiet cushion"]
                                 ["Where are the old leaves?" "in the unmatched envelope"]]
     "file-the-unmatched-samples" [["Which samples can we name?" "the two old leaves are unidentified"]
                                   ["Where is Cobweb?" "on Cobweb's quiet cushion"]
                                   ["Where are the old leaves?" "in the unmatched envelope"]]}))
