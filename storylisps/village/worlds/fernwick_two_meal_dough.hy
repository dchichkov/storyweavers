"Dough for Two Times"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) card (v.fact "miles-knox-dough-card") miles (v.one card.id "owner") home (v.one card.id "kept-at") street (v.one home.id "street") ewan (v.fact "ewan-knox") beth (v.fact "beth-knox") bowl "meal-dough-bowl" bowl-inside "meal-bowl-inside" bowl-rim "meal-bowl-rim" early-cover "meal-early-cover" late-cover "meal-late-cover" board "meal-dough-board" dough "meal-dough-first" later "meal-dough-later" early-tray "meal-dough-early-tray" late-tray "meal-dough-late-tray" cover "meal-dough-cover" note "meal-dough-note")
(assert (= "scrape" (get card.fields "use")))
(assert (= home.id (get (v.initial-placement card.id) 0)))
(assert (card.allowed? "shift" miles.id))
(assert (card.allowed? "lend" miles.id))
(assert (in miles.id (ewan.targets "parent")))
(assert (in beth.id (ewan.targets "parent")))
(assert (= "family" (get home.fields "access")))
(defn result-answer [w] (cond (in "finish-shape" w.story) "Miles shaped both dough portions now: the early portion is on its tray and the later portion is on its own tray." (in "finish-hold" w.story) "Miles shaped the early dough portion and covered the later portion that is not yet shaped in the bowl for the later meal." True "The group has not finished its plan for the two dough portions."))
(defn count-answer [w] (if (in "divide-dough" w.story) "Miles used his dough card to divide the actual dough into two portions, one for each meal time." "The actual dough has not yet been divided."))
(defn card-answer [w] "The dough card belongs to Miles. He brought it from the family home and handles it himself during this work.")
(setv story-type (connected-story "Dough for Two Times" street.id
 "Miles is making one batch of dough outside his family home on Bracken Hill. Ewan and Beth are planning one shared loaf for an early meal and another for a later meal the same day. Miles can make the dough, use his own card to divide it, and either shape both portions now or shape the first and cover the second until later."
 "Make and divide the actual dough, then choose how many shapes to make now for the two meal times."
 {"finish-shape" #("finish-shape" "Both dough portions are shaped and placed on separate meal trays.") "finish-hold" #("finish-hold" "The early portion is shaped and the later one remains covered and not yet shaped.")}
 #((Beat "ask-miles" "ask-miles" miles.id
   "Miles is a baker. He brings his own dough card and a clean bowl outside his family home. ‘We have one batch to make for two meal times,’ he says. ‘I can divide the dough with my card once it is made. We still need to decide whether to shape the later portion now or wait.’ The visitor stays on the public street."
   "Miles offered to make and divide one batch for two meal times." :pattern "ask ?thing about the dough" :reveal #(#(card.id miles.id) #(bowl street.id) #(board street.id) #(early-tray street.id) #(late-tray street.id) #(cover street.id) #(note street.id)))
   (Beat "ask-ewan" "ask-ewan" ewan.id
   "Ewan says the early meal group and the later meal group will each share a loaf. He would like a way to tell the two dough portions apart. He does not expect either group to receive a baked loaf before Miles has actually baked it. Beth offers a separate note for the two times."
   "Ewan wants the dough for each meal identified without claiming it is already baked." :pattern "ask ?thing about the meal times" :after #("ask-miles"))
   (Beat "ask-beth" "ask-beth" beth.id
   "Beth says the two meal times are separated today. They can prepare both shapes now, leaving each on its own covered tray, or keep the later portion not yet shaped in the covered bowl until it is needed. She asks Miles to make the actual dough and divide it before they choose."
   "Beth compared making both shapes now with holding the later portion not yet shaped." :pattern "ask ?thing about the two times" :after #("ask-ewan"))
   (Beat "check-place" "check-place" miles.id
   "Miles sets a clean low work place beside Bracken Hill, away from the public walking path. The bowl, board and two separate meal trays are ready. His dough card belongs to him and stays in his hand. The family home is private; they can do this small preparation outside without the visitor entering it."
   "Miles prepared a clean outside work place and kept his own card." :pattern "check the dough work place with ?thing" :after #("ask-beth"))
   (Beat "mix-dough" "mix-dough" miles.id
   "Miles puts flour and water into the clean bowl and works them together into one piece of dough. Ewan watches the dry flour become part of the soft batch. Miles has not yet divided it or baked anything. Beth places the two meal trays beside the board, still empty."
   "Miles mixed flour and water into one actual dough batch." :pattern "make the dough with ?thing" :after #("check-place") :reveal #(#(dough bowl-inside)))
   (Beat "scrape-dough" "scrape-dough" miles.id
   "Miles uses his own dough card against the inside of the bowl to gather the soft dough together. He turns the card along the bowl rather than offering it to anyone else. Ewan sees the dough collect into one batch. The card remains Miles's tool; the dough has not been split yet."
   "Miles used his own card to gather the actual dough in the bowl." :pattern "gather the dough with ?thing" :after #("mix-dough"))
   (Beat "move-to-board" "move-to-board" miles.id
   "Miles uses the card to lift the gathered dough from the bowl onto the clean board. The bowl is now free to hold a later portion if they choose. Ewan points to the two meal trays and says one batch is still on the board. Beth asks Miles to divide the dough before they label any portion."
   "Miles moved the single dough batch from the bowl to the board." :pattern "move the dough to the board with ?thing" :after #("scrape-dough") :reveal #(#(dough board)))
   (Beat "divide-dough" "divide-dough" miles.id
   "Miles uses the straight edge of his own card to divide the actual dough into two portions on the board. Ewan points to one for the early meal and one for the later meal. Beth checks there really are two separate portions; they have not been weighed, shaped or baked. Miles keeps the card."
   "Miles divided the actual dough into two portions for the two meal times." :pattern "divide the dough with ?thing" :after #("move-to-board") :reveal #(#(later board)))
   (Beat "compare-plans" "compare-plans" beth.id
   "Beth compares the two plans. Miles can shape both portions now and put each on its own covered meal tray. Or he can shape the early portion now and put the later portion that is not yet shaped in the covered bowl until later. Both plans keep a portion for each meal; neither means a loaf has already been baked."
   "Beth compared making both shapes now with holding the later portion not yet shaped." :pattern "compare the dough plans with ?thing" :after #("divide-dough"))
   (Beat "choose-shape" "choose-shape" ewan.id
   "Ewan chooses to shape both portions now. Miles agrees to make one shape for the early meal and a different shape for the later meal, so they can be told apart as well as labeled. Beth prepares the two clean covered trays. The two actual dough portions are still on the board."
   "Ewan chose to shape both actual portions now." :pattern "choose both shapes with ?thing" :after #("compare-plans") :group "plan")
   (Beat "shape-early" "shape-early" miles.id
   "Miles shapes the first dough portion into a round and sets it on the early meal tray. Ewan points to the separate label for that tray. The later portion remains on the board without a shape yet. Miles has made a dough shape, not a baked loaf."
   "Miles shaped the early dough portion and placed it on its tray." :pattern "shape the early portion with ?thing" :after #("choose-shape") :reveal #(#(dough early-tray)))
   (Beat "shape-later" "shape-later" miles.id
   "Miles shapes the later dough portion into a long shape and sets it on the later meal tray. Beth checks that the round early portion is still on its own tray and that neither portion has been mixed back into the other. Ewan reads the two meal labels."
   "Miles shaped the later portion separately and placed it on its own tray." :pattern "shape the later portion with ?thing" :after #("shape-early") :reveal #(#(later late-tray)))
   (Beat "check-shapes" "check-shapes" beth.id
   "Beth points to the round early portion and the long later portion, each on its own tray. She covers both trays with their own clean covers and writes ‘two shapes, not baked’ on the note. Miles says the two meal times remain separate even though both shapes were prepared now."
   "Beth checked and covered both meal shapes that are not yet baked." :pattern "check both meal shapes with ?thing" :after #("shape-later") :reveal #(#(note street.id) #(early-cover early-tray) #(late-cover late-tray)))
   (Beat "finish-shape" "finish-shape" ewan.id
   "Ewan leaves the note beside the work place while Miles keeps the two covered trays at the work place. The early tray holds the round dough portion; the later tray holds the long one. Both still need their later baking. Miles retains his dough card, and the group has not claimed that either loaf is already baked."
   "The two shaped dough portions remain on their own meal trays." :pattern "finish both meal shapes with ?thing" :after #("check-shapes") :group "ending")
   (Beat "choose-hold" "choose-hold" ewan.id
   "Ewan chooses to shape only the early portion now and leave the later one without a shape. Miles agrees to put the later portion in the clean bowl under its cover, then shape the early portion on its tray. Beth will note the later work still due."
   "Ewan chose to hold the later dough portion without a shape." :pattern "choose the later hold with ?thing" :after #("compare-plans") :group "plan")
   (Beat "cover-later" "cover-later" miles.id
   "Miles lifts the later dough portion from the board into the clean bowl and puts the separate cover on it. Ewan checks the later portion is still a single piece not yet shaped. The early portion remains on the board for its next step. The later tray is empty."
   "Miles covered the later portion that is not yet shaped in the bowl." :pattern "cover the later portion with ?thing" :after #("choose-hold") :reveal #(#(later bowl-inside) #(cover bowl-rim)))
   (Beat "shape-first" "shape-first" miles.id
   "Miles shapes the early dough portion into a round and sets it on the early meal tray. Beth checks that the covered bowl still holds the separate later portion and that the later tray remains empty. The early round is dough, not a baked loaf."
   "Miles shaped the early portion while the later one remained covered." :pattern "shape only the early portion with ?thing" :after #("cover-later") :reveal #(#(dough early-tray)))
   (Beat "check-hold" "check-hold" beth.id
   "Beth points to the round early portion on its tray and the covered later portion in the bowl. She writes ‘early shaped; later still needs a shape’ on the separate note. Miles says both need baking later; the note does not call the covered portion a finished loaf."
   "Beth recorded the different conditions of the early and later portions." :pattern "check the later hold with ?thing" :after #("shape-first") :reveal #(#(note street.id)))
   (Beat "finish-hold" "finish-hold" ewan.id
   "Ewan leaves the note beside the work place while Miles keeps the early tray and covered bowl at the work place. The early portion is shaped; the later portion has not yet been shaped in the bowl, and its separate tray is empty. Miles retains his dough card. Making the later shape and baking remain to do."
   "The early dough is shaped and the later portion remains covered in the bowl." :pattern "finish the later dough hold with ?thing" :after #("check-hold") :group "ending")
   (Beat "ask-card" "ask-card" miles.id
   "Miles owns the dough card and brought it from the family home. Its edge can scrape the bowl and divide the dough; he will handle it himself for these steps. Ewan may ask to see the edge but has not been given the card. The visitor does not need to enter the home to watch."
   "Miles retained his own dough card for scraping and dividing." :pattern "ask ?thing about the dough card" :after #("ask-miles"))
   (Beat "ask-home" "ask-home" miles.id
   "Miles and his family live at the nearby home, which is for family. They brought a clean small work setup outside. The visitor can watch from the public street and does not need to enter the house. Miles will be responsible for taking his tools and dough back when the work moves inside."
   "Miles kept the visitor outside the family home." :pattern "ask ?thing about the home" :after #("ask-miles"))
   (Beat "ask-two" "ask-two" ewan.id
   "Ewan says the two meal groups need a portion each, but he is not weighing the dough. He asks Miles to divide the actual batch into two and keep the portions identified. Beth says the plan is about the two times, not proof that both portions have equal weight."
   "Ewan requested two identified portions without claiming a weight measurement." :pattern "ask ?thing about two portions" :after #("ask-ewan"))
   (Beat "ask-bowl" "ask-bowl" beth.id
   "Beth points to the clean bowl. At first it will hold the flour, water and dough; after Miles moves the dough to the board it is free again. If the group holds the later portion, the bowl and separate cover can keep that portion apart from the shaped early one."
   "Beth explained the changing role of the bowl in the two plans." :pattern "ask ?thing about the bowl" :after #("check-place"))
   (Beat "ask-real" "ask-real" ewan.id
   "Ewan points to the actual dough in the bowl. This is not a paper guide or a mark standing for food. Miles will gather and divide this batch with his card; the group can inspect the portions after the split before deciding which ones to shape."
   "Ewan identified the actual dough batch before the split." :pattern "ask ?thing about the real dough" :after #("mix-dough"))
   (Beat "ask-trays" "ask-trays" beth.id
   "Beth points to the early meal tray and the later meal tray. Their separate labels name when each portion is intended to be used. A label does not do the baking or shape dough. If the later portion stays in the bowl, its tray will remain empty for now."
   "Beth distinguished the two meal trays from the dough work itself." :pattern "ask ?thing about the meal trays" :after #("divide-dough"))
   (Beat "ask-bake" "ask-bake" miles.id
   "Miles says making dough and giving it a shape are not the same as baking a loaf. They are preparing the two portions now; he will handle baking for the two meal times later. He will not call either portion baked before that happens or claim a time for a future step they have not done."
   "Miles distinguished dough preparation from later baking." :pattern "ask ?thing about baking" :after #("compare-plans"))
   (Beat "ask-note" "ask-note" ewan.id
   "Ewan wants the note to say what was actually shaped and where the later portion is. If both are shaped, it should name both trays. If the later portion stays in the bowl, the note must say it still needs a shape. Beth agrees to write the note after the chosen work."
   "Ewan asked for a note matching the actual later-portion state." :pattern "ask ?thing about the note" :after #("compare-plans")))
 :rooms [street.id home.id] :cast {miles.id street.id ewan.id street.id beth.id street.id}
 :props {card.id None bowl None bowl-inside bowl bowl-rim bowl early-cover None late-cover None board None dough None later None early-tray None late-tray None cover None note None}
 :local {bowl-inside (Entity "feature" "the bowl inside" #("bowl inside") "The inside of the dough bowl.") bowl-rim (Entity "feature" "the bowl rim" #("bowl rim") "The rim where the separate cover rests.") early-cover (Entity "feature" "the early tray cover" #("early cover") "A clean cover for the early meal tray.") late-cover (Entity "feature" "the later tray cover" #("later cover") "A clean cover for the later meal tray.") bowl (Entity "feature" "the clean dough bowl" #("bowl") "A bowl for making the batch or holding the later portion.") board (Entity "feature" "the clean dough board" #("board") "A clean work board for the actual dough.") dough (Entity "feature" "the dough" #("dough" "early portion") "The dough batch, or its early portion after Miles divides it.") later (Entity "feature" "the later dough portion" #("later portion") "The second portion cut from the actual batch for the later meal.") early-tray (Entity "feature" "the early meal tray" #("early tray") "A separate tray for the early meal portion.") late-tray (Entity "feature" "the later meal tray" #("later tray") "A separate tray for the later meal portion if shaped now.") cover (Entity "feature" "the bowl cover" #("cover") "A separate cover for the bowl when the later portion is held.") note (Entity "feature" "Beth's meal dough note" #("note") "A note of the actual condition of the two meal portions.")}
 :fixtures [card.id bowl bowl-inside bowl-rim early-cover late-cover board dough later early-tray late-tray cover note] :closed [home.id] :open-holders {bowl "on" bowl-inside "in" bowl-rim "on" board "on" early-tray "on" late-tray "on"} :aliases {miles.id #("miles") ewan.id #("ewan") beth.id #("beth")}
 :answers {"what happened to the meal dough" result-answer "how was the dough divided" count-answer "who owns the dough card" card-answer} :village v))
(defclass TwoMealDough [story-type]
 (defn description [self item]
  (cond (and (= item note) (in "check-shapes" self.story)) "The note says both meal portions are shaped on separate trays and neither has been baked."
        (and (= item note) (in "check-hold" self.story)) "The note says the early portion is shaped and the later portion still needs a shape in its covered bowl."
         (and (= item dough) (in "shape-early" self.story)) "The round early-meal dough portion on its tray; it has not been baked."
        (and (= item dough) (in "shape-first" self.story)) "The round early-meal dough portion on its tray; it has not been baked."
        (and (= item dough) (in "divide-dough" self.story)) "The early portion of the dough after Miles divided the batch."
        (and (= item later) (in "shape-later" self.story)) "The long later-meal dough portion on its tray; it has not been baked."
        (and (= item later) (in "cover-later" self.story)) "The later-meal dough portion that is not yet shaped in the covered bowl."
        True (.description (super) item))))
(setv story-type TwoMealDough entry-room street.id anchor-facts #("miles-knox-dough-card" "miles-knox" "fernwick-27-bracken-hill" "bracken-hill" "ewan-knox" "beth-knox")
 walkthroughs {"finish-shape" #("ask miles about the dough" "ask ewan about the meal times" "ask beth about the two times" "check the dough work place with miles" "make the dough with miles" "gather the dough with miles" "move the dough to the board with miles" "divide the dough with miles" "compare the dough plans with beth" "choose both shapes with ewan" "shape the early portion with miles" "shape the later portion with miles" "check both meal shapes with beth" "finish both meal shapes with ewan") "finish-hold" #("ask miles about the dough" "ask ewan about the meal times" "ask beth about the two times" "check the dough work place with miles" "make the dough with miles" "gather the dough with miles" "move the dough to the board with miles" "divide the dough with miles" "compare the dough plans with beth" "choose the later hold with ewan" "cover the later portion with miles" "shape only the early portion with miles" "check the later hold with beth" "finish the later dough hold with ewan")})
(setv optional-walkthroughs {"finish-shape" #("ask miles about the dough" "ask miles about the dough card" "ask miles about the home" "ask ewan about the meal times" "ask ewan about two portions" "ask beth about the two times" "check the dough work place with miles" "ask beth about the bowl" "make the dough with miles" "ask ewan about the real dough" "gather the dough with miles" "move the dough to the board with miles" "divide the dough with miles" "ask beth about the meal trays" "compare the dough plans with beth" "ask miles about baking" "ask ewan about the note" "choose both shapes with ewan" "shape the early portion with miles" "shape the later portion with miles" "check both meal shapes with beth" "finish both meal shapes with ewan")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
