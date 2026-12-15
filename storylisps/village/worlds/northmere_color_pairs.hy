"Two thread colors remain matched through a move."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) shop (v.fact "mirror-embroidery-shop") road (v.one shop.id "street") place (v.fact "mirror-embroidery-shop-color-tray") scoop (v.fact "mirror-embroidery-shop-color-tray-sorting-scoop") bryn (v.fact "bryn-lake") gita (v.fact "gita-sen") kim (v.fact "kim-ross")
 tray "color-pairs-tray" pale "color-pairs-pale" dark "color-pairs-dark" pale-card "color-pairs-pale-card" dark-card "color-pairs-dark-card" left "color-pairs-left" right "color-pairs-right" pale-tin "color-pairs-pale-tin" dark-tin "color-pairs-dark-tin" pale-tie "color-pairs-pale-tie" dark-tie "color-pairs-dark-tie" tins-note "color-pairs-tins-note" ties-note "color-pairs-ties-note" divider-note "color-pairs-divider-note" start-place "color-pairs-start-place" wait-place "color-pairs-wait-place")
(assert (= "staff" (get shop.fields "access")))
(assert (= "staff" (get place.fields "access")))
(assert (shop.allowed? "manage" bryn.id))
(assert (= shop.id (scoop.one "owner")))
(assert (= place.id (scoop.one "kept-at")))
(assert (scoop.allowed? "shift" bryn.id))
(assert (not (scoop.allowed? "take" gita.id)))
(assert (in gita.id (kim.targets "neighbor")))
(defn match-answer [w] (cond (in "match-dark" w.story) "The pale thread matches the pale card and the dark thread matches the dark card in the checked light." (in "match-pale" w.story) "The pale thread matches the pale card; the dark pair has not yet been checked." True "The two thread and card pairs have not yet been checked."))
(defn plan-answer [w]
 (cond
  (in "finish-divider" w.story) "The checked pairs remain on opposite sides of Orla's tested divider in the moved tray."
  (in "finish-tins" w.story) "The pale pair is in its tin and the dark pair is in its separate tin."
  (in "finish-ties" w.story) "Each checked thread is tied to its own matching card."
  (in "choose-divider" w.story) "The two pairs and Orla's divider are on the tray at the waiting place; Gita has yet to make the final check."
  (in "choose-tins" w.story) "The separate tins hold the pairs at the waiting place; the final reading remains."
  (in "choose-ties" w.story) "The tied pairs are on their tray at the waiting place; the final reading remains."
  True "Gita has not yet chosen how the pairs will stay together."))
(defn divider-answer [w] (if (in "test-spare" w.story) "Orla's spare fit this tray and kept the actual thread pairs apart in the short movement test." "The spare divider has not yet been tested on this tray and these thread pairs."))
(setv base (connected-story "Keep the Colors Paired" road.id
 "Gita has two small thread lengths and two matching color cards for Bryn to keep at the embroidery shop. Kim asks how the pairs can be moved without mixing them. Bryn can bring the work outside the staff Color Tray, and Gita will choose whether to keep each pair in a separate tin or tie each thread to its card."
 "Check the actual matches, test a safe move, and let Gita choose how to keep the pairs together."
 {"finish-tins" #("finish-tins" "The two checked pairs wait in separate tins.") "finish-ties" #("finish-ties" "Each checked thread is tied to its matching card.")}
 #(
 (Beat "ask-bryn" "ask-bryn" bryn.id
 (+ "Bryn manages the embroidery shop at " (get shop.fields "address") ". The Color Tray and shop are staff places. Bryn can bring a separate small tray outside and leave the shop's sorting scoop on its shelf. ‘Gita can show us her threads and decide how they wait,’ Bryn says. Kim offers to help move the tray after the pairs have been checked.")
 "Bryn will bring separate work outside and leave the staff scoop in place." :pattern "ask ?thing about the colors")
 (Beat "ask-gita" "ask-gita" gita.id
 "Gita shows a pale thread and a dark thread, each meant to stay with a matching color card. She wants Bryn to keep both pairs for her until her next visit. ‘Please do not sew with either or choose a new match for me,’ she says. Bryn agrees; the present job is to keep each checked pair recognizable, not to begin a repair."
 "Gita wants her two thread-and-card pairs kept recognizable without sewing." :after #("ask-bryn") :pattern "ask ?thing about the pairs")
 (Beat "ask-kim" "ask-kim" kim.id
 "Kim says they can carry the small tray a short distance once Gita has checked the matches. They ask whether the two lengths can simply lie loose together. Gita says she wants to see what happens before deciding. Kim agrees not to rearrange either pair or take a thread without asking her. The group will use the same actual pieces for every check."
 "Kim will move the tray only after Gita checks the actual pairs." :after #("ask-gita") :pattern "ask ?thing about the move")
 (Beat "bring-tray" "bring-tray" bryn.id
 "Bryn brings a separate tray outside the closed staff shop and sets two color cards and two thread lengths on it. The shop's sorting scoop stays on its Color Tray shelf. Gita points to the place where the light lets her see both colors, and Kim checks the tray is clear of the walking route. The two card places are marked left and right for the test."
 "The actual cards and thread lengths are on an outside tray in checked light." :after #("ask-kim") :pattern "bring the color tray with ?thing" :reveal #(#(start-place road.id) #(wait-place road.id) #(tray start-place) #(left tray) #(right tray) #(pale left) #(pale-card left) #(dark right) #(dark-card right)))
 (Beat "check-light" "check-light" gita.id
 "Gita looks at both pairs in the same clear light. Bryn turns the tray toward her without swapping its contents; Kim checks that the new angle still leaves the route open. Gita says she can distinguish the pale and dark samples from here. She will compare one thread against each actual card before calling either pair ready."
 "Gita can see the two colors in the checked light and will compare each pair." :after #("bring-tray") :pattern "check the light with ?thing")
 (Beat "match-pale" "match-pale" gita.id
 "Gita lays the pale thread beside the pale card in the left place and looks along their edges. She says this is the pair she wants kept together. Kim reads PALE on a small mark on the card and repeats it back. The dark pair remains at the right place and has not yet been checked. Bryn does not put either pair into storage yet."
 "Gita confirms the actual pale thread and pale card match." :after #("check-light") :pattern "check the pale pair with ?thing")
 (Beat "match-dark" "match-dark" gita.id
 "Gita lays the dark thread beside the dark card in the right place. She confirms that this is the second pair she wants kept together. Kim reads DARK on the card and points back to the pale pair without moving it. Both matches have now been checked in the same light; neither thread has been sewn or given to someone else."
 "Gita confirms the actual dark thread and dark card match." :after #("match-pale") :pattern "check the dark pair with ?thing")
 (Beat "try-loose" "try-loose" kim.id
 "With Gita's agreement, Kim moves the tray a short distance across the table and stops. One loose thread slides toward the middle, while both cards remain at their places. Kim returns that thread to its checked card with Gita watching. ‘I do not want to guess the match after a longer move,’ Gita says. The two pairs are restored before they try any holding method."
 "A loose thread moved toward the middle during the short tray test; Gita restored its match." :after #("match-dark") :pattern "test the loose pairs with ?thing")
 (Beat "try-tins" "try-tins" bryn.id
 "Bryn offers two clean small tins. Gita puts the pale thread and its card in one, and the dark thread and its card in the other. Kim moves the tins a short distance; each pair remains together and Gita can open each tin to check. She returns both pairs to their marked places while the group tries the other local plan. The tins are available if she chooses them."
 "Separate tins keep each actual pair together during a short move." :after #("try-loose") :pattern "test the separate tins with ?thing" :reveal #(#(pale-tin start-place) #(dark-tin start-place)))
 (Beat "try-ties" "try-ties" gita.id
 "Gita loops a soft tie around the pale thread and its own card, then does the same for the dark pair. Kim lifts each pair gently; the thread stays with its card. Gita opens both ties and returns the pairs to the tray so neither local method has been chosen yet. She says the ties hold these pieces for this move, not every kind of thread or card."
 "Soft ties hold the actual thread lengths to their matching cards in a short lift." :after #("try-tins") :pattern "test the card ties with ?thing" :reveal #(#(pale-tie road.id) #(dark-tie road.id)))
 (Beat "discuss-plan" "discuss-plan" gita.id
 "Gita compares the two tested local plans. Separate tins protect each pair in its own place; ties keep each thread attached to its card while leaving both visible. Kim says they can carry either arrangement a short distance. Bryn agrees to keep the chosen arrangement for Gita without sewing or changing the matches. Gita may choose after seeing both results."
 "Gita can choose separate tins or visible tied pairs." :after #("try-ties") :pattern "discuss the pair plan with ?thing")
 (Beat "choose-tins" "choose-tins" gita.id
 "Gita chooses the separate tins. She puts the pale thread and pale card in one tin, the dark thread and dark card in the other, and closes both. Bryn writes PALE TIN, DARK TIN on a note. Kim carries the two tins to the marked waiting place and puts them down without opening them. The soft ties remain unused beside the tray."
 "The pale pair and dark pair are in their own closed tins." :after #("discuss-plan") :group "choice" :pattern "choose the separate tins with ?thing" :reveal #(#(pale pale-tin) #(pale-card pale-tin) #(dark dark-tin) #(dark-card dark-tin) #(pale-tin wait-place) #(dark-tin wait-place) #(tins-note road.id)))
 (Beat "finish-tins" "finish-tins" bryn.id
 "Bryn opens the pale tin for Gita to see her pale thread and card, then closes it. Gita checks the dark pair in the second tin the same way. Kim confirms the tins reached the waiting place without being mixed. Bryn will keep both for Gita's later visit; no sewing has happened. The ties remain separate, and the staff scoop stays on its shelf."
 "Gita checked each pair in its own tin after the move." :after #("choose-tins") :group "ending" :pattern "finish the separate tins with ?thing")
 (Beat "choose-ties" "choose-ties" gita.id
 "Gita chooses the soft ties. She fastens the pale thread to its own pale card and the dark thread to its own dark card. Bryn writes PALE PAIR, DARK PAIR on a note. Kim carries both tied pairs on the tray to the marked waiting place. The empty tins remain separate, and the chosen pairs stay visible for Gita's final check."
 "Each actual thread is tied to its own matching card." :after #("discuss-plan") :group "choice" :pattern "choose the card ties with ?thing" :reveal #(#(pale pale-card) #(dark dark-card) #(pale-tie pale-card) #(dark-tie dark-card) #(tray wait-place) #(ties-note road.id)))
 (Beat "finish-ties" "finish-ties" bryn.id
 "Bryn points to the pale card with its tied pale thread and the dark card with its tied dark thread. Gita confirms both matches after Kim's short carry. The pairs remain visible on their separate tray places, and Bryn will keep them for Gita's later visit. No sewing has happened; the unused tins and the staff scoop remain separate."
 "Gita checked both tied pairs after the move." :after #("choose-ties") :group "ending" :pattern "finish the card ties with ?thing")
 (Beat "ask-access" "ask-access" bryn.id
 "Bryn explains that the shop and Color Tray are staff spaces. Their agreement to look after Gita's own threads does not let a visitor take the shop sorting scoop or enter the workroom. Bryn brings the separate tray outside for the comparison and leaves the scoop at its shelf. Gita keeps the decision about her threads throughout the visit."
 "The staff shop stays closed; Bryn uses a separate outside tray." :after #("ask-bryn") :pattern "ask ?thing about access")
 (Beat "ask-scoop" "ask-scoop" bryn.id
 "Bryn points out that the Color Tray sorting scoop belongs to the shop. They may shift it for work, but Gita cannot take it. The current task uses Gita's own thread and cards on a separate tray, so the scoop stays on its shelf. Kim agrees not to use the shop item as a divider or assume it belongs to the visitor."
 "The staff sorting scoop remains on its own shelf." :after #("ask-bryn") :pattern "ask ?thing about the scoop")
 (Beat "ask-pale" "ask-pale" gita.id
 "Gita describes the pale pair she checked in the clear light: a pale thread and the card marked PALE. The match belongs to these actual pieces and her present choice. Bryn says no thread needs to be sewn to prove the match. Kim can compare it with the dark pair without touching either one."
 "Gita confirmed the pale pair without sewing it." :after #("match-pale") :pattern "ask ?thing about the pale pair")
 (Beat "ask-dark" "ask-dark" gita.id
 "Gita describes the second checked pair: a dark thread and the card marked DARK. She wants that thread to stay with its card even if the tray moves. Kim agrees to let Gita restore any piece that shifts during a test, rather than guessing where it belongs. Bryn keeps the work in the same light for the comparison."
 "Gita confirmed the dark pair and wants the match preserved." :after #("match-dark") :pattern "ask ?thing about the dark pair")
 (Beat "ask-loose" "ask-loose" kim.id
 "Kim describes the loose-pair test: one thread moved toward the middle during a short tray move, then Gita returned it to its checked card. The result shows a risk for this arrangement, not that the thread is broken. Kim asks permission before moving the pairs in another test. Gita says yes for the two proposed short checks."
 "The loose test shifted one thread; Gita restored the pair." :after #("try-loose") :pattern "ask ?thing about the loose test")
 (Beat "ask-choice" "ask-choice" gita.id
 "Gita says either local method can keep the checked pairs together: two separate tins or a soft tie around each thread and its own card. The tins cover the pairs; the ties leave them visible. Bryn agrees to keep whichever arrangement she selects, and Kim will perform only the short move she permits. Neither option changes the colors or starts a repair."
 "The local methods differ in whether the pairs are inside tins or visible on cards." :after #("discuss-plan") :pattern "ask ?thing about the choice")
 ) :rooms [road.id shop.id place.id] :closed [shop.id place.id] :cast {bryn.id road.id gita.id road.id kim.id road.id} :props {scoop.id place.id tray None pale None dark None pale-card None dark-card None left None right None pale-tin None dark-tin None pale-tie None dark-tie None tins-note None ties-note None divider-note None start-place None wait-place None}
 :local {tray (Entity "feature" "outside color tray" #("tray") "A separate tray for Gita's two checked color pairs.") pale (Entity "item" "pale thread" #("pale thread") "Gita's pale thread, matched to her pale card.") dark (Entity "item" "dark thread" #("dark thread") "Gita's dark thread, matched to her dark card.") pale-card (Entity "feature" "pale color card" #("pale card") "Gita's card marked PALE.") dark-card (Entity "feature" "dark color card" #("dark card") "Gita's card marked DARK.") left (Entity "feature" "pale pair place" #("pale place") "The left place for the checked pale pair.") right (Entity "feature" "dark pair place" #("dark place") "The right place for the checked dark pair.") pale-tin (Entity "feature" "pale pair tin" #("pale tin") "A clean tin for the pale thread and card.") dark-tin (Entity "feature" "dark pair tin" #("dark tin") "A clean tin for the dark thread and card.") pale-tie (Entity "item" "pale pair tie" #("pale tie") "A soft tie that can hold the pale thread to its card.") dark-tie (Entity "item" "dark pair tie" #("dark tie") "A soft tie that can hold the dark thread to its card.") tins-note (Entity "item" "tin plan note" #("tin note") "PALE TIN, DARK TIN: the pairs stay separate.") ties-note (Entity "item" "tie plan note" #("tie note") "PALE PAIR, DARK PAIR: each thread is tied to its own card.") start-place (Entity "feature" "starting place" #("starting place") "The checked place where Bryn begins with the color tray.") wait-place (Entity "feature" "waiting place" #("waiting place") "The marked destination for the chosen pairs after Kim's short move.") divider-note (Entity "item" "divider plan note" #("divider note") "The tested spare divider keeps the two checked pairs on separate sides.")}
 :fixtures [scoop.id tray pale dark pale-card dark-card left right pale-tin dark-tin pale-tie dark-tie tins-note ties-note divider-note start-place wait-place] :open-holders {tray "on" left "on" right "on" pale-tin "in" dark-tin "in" pale-card "on" dark-card "on" start-place "on" wait-place "on"} :aliases {bryn.id #("bryn") gita.id #("gita") kim.id #("kim") scoop.id #("scoop")} :answers {"matches" match-answer "plan" plan-answer "divider test" divider-answer "where is the color tray" (fn [w] (at-item w tray)) "where is the pale thread" (fn [w] (at-item w pale)) "where is the dark thread" (fn [w] (at-item w dark)) "where is the scoop" (fn [w] (at-item w scoop.id))} :village v))
(defclass ColorPairs [base]
 (setv open-holders (| base.open-holders {"orla-divider-here" "on"})
 import-views {#("northmere-scale-separate" "orla-spare-tray-divider") (ItemView "orla-divider-here" (Entity "item" "Orla's spare tray divider" #("spare divider") "A separate folded card divider tested with sealed bags at the food store; a new tray and items need their own check."))}
 linked-outcomes {"story" {"finish-divider" #("finish-divider" "The two checked thread pairs remain separated by Orla's divider tested on this tray.")}}
 beats (+ base.beats #(
 (Beat "test-spare" "test-spare" gita.id
 "You offer Orla's spare card divider. Gita fits it across the actual color tray between her pale and dark pairs; the divider stands without covering either card. With her agreement Kim moves the tray the same short distance used in the loose test. Both thread lengths and cards remain on their own sides, and Gita confirms the matches again. Bryn lifts out the divider and returns it to you while Gita chooses."
 "Orla's divider fit the actual color tray and kept these checked pairs apart during the short move." :after #("try-ties") :carry #("orla-divider-here") :pattern "test the spare divider with ?thing" :reveal #(#("orla-divider-here" "pack")))
 (Beat "choose-divider" "choose-divider" gita.id
 "Gita chooses the tested spare divider and asks to keep both pairs visible on the tray. You lend the divider for this wait. Bryn sets it between the actual pale and dark pairs, and Kim moves the tray to the marked waiting place. The tins and ties remain unused. Bryn notes that the borrowed divider will be returned when Gita collects her pieces; that return has not happened yet."
 "The two checked pairs wait visibly on opposite sides of the borrowed divider." :after #("discuss-plan" "test-spare") :carry #("orla-divider-here") :group "choice" :pattern "lend the spare divider to ?thing" :reveal #(#("orla-divider-here" tray) #(tray wait-place) #(divider-note tray)))
 (Beat "finish-divider" "finish-divider" bryn.id
 "Bryn points to each visible pair on its own side of Orla's divider. Gita checks the pale thread with the pale card and the dark thread with the dark card after Kim's short move. The pairs and divider remain in the tray for the agreed wait. Bryn will return the borrowed divider when Gita collects her work; no return or sewing is claimed now."
 "Gita checks both visible pairs on opposite sides of the borrowed divider." :after #("choose-divider") :group "ending" :pattern "finish the divider plan with ?thing"))))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
      (when (and (= beat.id "test-spare") (or (in "choose-tins" self.story) (in "choose-ties" self.story) (in "choose-divider" self.story))) "The pair plan is already chosen; test the spare divider first."))))
(setv story-type ColorPairs entry-room road.id anchor-facts #("mirror-embroidery-shop" "mirror-embroidery-shop-color-tray" "mirror-embroidery-shop-color-tray-sorting-scoop" "bryn-lake" "gita-sen" "kim-ross" "dock-leaf"))
(setv walkthroughs {"finish-tins" #("ask bryn about the colors" "ask gita about the pairs" "ask kim about the move" "bring the color tray with bryn" "check the light with gita" "check the pale pair with gita" "check the dark pair with gita" "test the loose pairs with kim" "test the separate tins with bryn" "test the card ties with gita" "discuss the pair plan with gita" "choose the separate tins with gita" "finish the separate tins with bryn") "finish-ties" #("ask bryn about the colors" "ask gita about the pairs" "ask kim about the move" "bring the color tray with bryn" "check the light with gita" "check the pale pair with gita" "check the dark pair with gita" "test the loose pairs with kim" "test the separate tins with bryn" "test the card ties with gita" "discuss the pair plan with gita" "choose the card ties with gita" "finish the card ties with bryn")})
(setv optional-walkthroughs {"finish-ties" #("ask bryn about the colors" "ask bryn about access" "ask bryn about the scoop" "ask gita about the pairs" "ask kim about the move" "bring the color tray with bryn" "check the light with gita" "check the pale pair with gita" "ask gita about the pale pair" "check the dark pair with gita" "ask gita about the dark pair" "test the loose pairs with kim" "ask kim about the loose test" "test the separate tins with bryn" "test the card ties with gita" "discuss the pair plan with gita" "ask gita about the choice" "choose the card ties with gita" "finish the card ties with bryn")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
