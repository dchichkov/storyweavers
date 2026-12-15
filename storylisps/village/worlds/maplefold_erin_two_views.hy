"Erin helps two people describe when they arrived."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) erin (v.fact "erin-muir") stamp (v.fact "erin-muir-stamp") sami (v.fact "sami-park") tao (v.fact "tao-park") gallery (v.fact "little-acorn-gallery") road (v.one gallery.id "street") table "erin-views-table" first "erin-views-first-card" later "erin-views-later-card" shared "erin-views-shared-card" strip "erin-views-time-strip" holder-a "erin-views-first-holder" holder-b "erin-views-later-holder" note "erin-views-note" box "erin-views-card-box")
(setv first-place "erin-views-first-place" middle-place "erin-views-middle-place"
      last-place "erin-views-last-place" first-turn "erin-views-first-turn"
      arrival "erin-views-arrival" second-turn "erin-views-second-turn")
(assert (= (get erin.fields "role") "teacher"))
(assert (= (stamp.one "owner") erin.id))
(assert (stamp.allowed? "shift" erin.id))
(setv cobweb (v.fact "maplefold-cobweb"))
(assert (in cobweb.id (erin.targets "pets")))
(assert (in gallery.id (erin.targets "visits")))
(assert (= (get gallery.fields "access") "public"))
(setv entry-room road.id anchor-facts #("erin-muir" "erin-muir-stamp" "maplefold-cobweb" "little-acorn-gallery" "red-sill" "sami-park" "tao-park"))
(defn account [w] (cond (in "together-choice" w.story) "Erin wrote one card: Sami saw both turns; Tao arrived before the second and saw one." (in "separate-choice" w.story) "Erin left two cards: Sami saw both turns and Tao saw the second after arriving." (= (.get w.positions arrival) middle-place) "Sami was there for two turns; Tao arrived between them and saw the second." True "Erin has not yet checked when each person arrived."))
(defn result [w] (cond (in "together-choice" w.story) "The shared card is on the public table; the two first notes are in the box." (in "separate-choice" w.story) "The two first notes are in separate holders on the public table." True "The group has not chosen how to leave the accounts."))
(setv story-type (connected-story "When Tao Arrived" road.id
 "Erin is a teacher who likes asking what people actually saw. On Red Sill, Sami says a small board turned twice; Tao says it turned once. Neither needs to be wrong: Tao arrived after the first turn. Erin helps them lay out the order and choose whether to leave two separate accounts or one card that names both views."
 "Hear both people, check the order of arrival and turns, and leave an account that preserves both observations."
 {"separate-end" #("two-views-kept" "The two separate accounts remain side by side.") "together-end" #("one-view-card" "One card explains both views and their timing.")}
 #((Beat "heard" "ask-views" erin.id
 "On Red Sill, Sami says, 'The board turned twice.' Tao says, 'I saw it turn once.' Erin asks them to pause before saying who is right and tell her when each was there. 'A count can be true for the part you saw,' she says. She sets a small table outside the public Gallery."
 "Erin asked both people about what they saw." :reveal #(#(table road.id) #(holder-a table) #(holder-b table) #(box table)) :pattern "ask ?thing about the two counts")
 (Beat "ask-sami" "ask-sami" sami.id
 "Sami says they were beside the small board before either turn. They saw the first turn, waited, and then saw it turn again. Erin writes 'Sami: saw first and second turns' on one card and sets it on the table. Sami says the card describes their own view, not where Tao stood."
 "Sami described seeing both turns." :after #("heard") :reveal #(#(first table)) :pattern "ask ?thing what he saw")
 (Beat "ask-tao" "ask-tao" tao.id
 "Tao says they came along Red Sill after the first turn and arrived before the next. 'I saw the second one,' Tao says. Erin writes 'Tao: arrived between turns, saw the second' on a separate card. Tao says they did not see the first turn and cannot describe it from memory."
 "Tao described arriving between the two turns." :after #("ask-sami") :reveal #(#(later table)) :pattern "ask ?thing what they saw")
 (Beat "timeline" "check-order" erin.id
 "Erin lays a time strip with three places on the table. Sami sets a card for the first turn at the left. Tao puts their arrival card in the middle. Both put the second turn at the right. Sami saw both turns. Tao saw only the turn after they arrived. Both agree the order fits their accounts."
 "The arrival between turns explains both counts." :after #("ask-tao")
 :reveal #(#(strip table) #(first-place strip) #(middle-place strip) #(last-place strip)
           #(first-turn first-place) #(arrival middle-place) #(second-turn last-place))
 :pattern "check the order with ?thing")
 (Beat "ask-plans" "ask-plans" tao.id
 "Tao says the two separate cards preserve each person's own words. Erin offers another way: one new card can name both views and the arrival between turns, while the first notes stay in a box on the table. Sami agrees to either plan if the timing stays visible and no card says Tao saw the first turn."
 "The group considered two separate accounts or one shared card." :after #("timeline") :pattern "ask ?thing about the account plans")
 (Beat "separate-choice" "choose-separate" erin.id
 "Erin chooses the separate accounts with Sami's and Tao's agreement. She puts Sami's card in the first holder and Tao's in the second, with the time strip between them. Both cards face outward. Tao checks that their card says arrival was between the turns, not before both."
 "Erin placed both accounts in separate holders." :after #("ask-plans") :group "plan" :reveal #(#(first holder-a) #(later holder-b)) :pattern "keep the two accounts with ?thing")
 (Beat "separate-check" "read-separate" sami.id
 "Sami reads the first card and Tao reads the second. Erin points to the time strip between them: first turn, Tao arrives, second turn. Both say their cards are right for what they saw. The two accounts differ in count but no one is asked to claim a view they did not have."
 "Sami and Tao checked the separate accounts." :after #("separate-choice") :pattern "read the two accounts with ?thing")
 (Beat "separate-end" "finish-separate" tao.id
 "Tao writes a note that both accounts were checked against the arrival order. The two cards remain in their own holders with the time strip between them. Erin says a reader can see the distinct views, although they must read both cards to understand why the counts differ."
 "The separate views remain side by side." :after #("separate-check") :reveal #(#(note table)) :pattern "finish the separate accounts with ?thing")
 (Beat "together-choice" "choose-together" erin.id
 "Erin chooses one shared card with Sami's and Tao's agreement. She writes: 'Sami saw both turns. Tao arrived between them and saw the second.' Both read the words and agree. Erin puts their two first notes in the table box and leaves the time strip beside the new card."
 "Erin wrote one card naming both views and the arrival." :after #("ask-plans") :group "plan" :reveal #(#(first box) #(later box) #(shared table)) :pattern "write one account with ?thing")
 (Beat "together-check" "read-together" sami.id
 "Sami reads the shared card aloud. Tao checks the part about arriving between turns and says it does not pretend they saw the first. Erin asks Sami whether the card includes both turns they saw; Sami says yes. The earlier notes remain in the box for anyone who wants the separate accounts."
 "Sami and Tao checked the single account." :after #("together-choice") :pattern "read the shared account with ?thing")
 (Beat "together-end" "finish-together" tao.id
 "Tao writes that both people checked the shared card. The new card and time strip remain on the table, while the two first notes stay in the box. Erin says one sentence now explains the difference, although a reader must open the box to see each person's first note."
 "The shared card explains both checked views." :after #("together-check") :reveal #(#(note table)) :pattern "finish the shared account with ?thing")
 (Beat "detail-erin" "detail-erin" erin.id "Erin says she is a teacher and likes asking what someone actually saw before deciding why two people remember different things. A person can count only the part they saw. She asked Sami and Tao separately, then checked their arrival order with them. She did not need to decide that one person was lying." "Erin described her question." :after #("ask-plans") :pattern "ask ?thing about teaching")
 (Beat "detail-stamp" "detail-stamp" erin.id "Erin owns a stamp kept at her family home. She may shift or lend it, but did not bring it for these cards. The two people checked their own words and do not need her stamp to make their views belong to them. The visitor has not been given the stamp or access to Erin's home." "Erin described her stamp." :after #("ask-plans") :pattern "ask ?thing about the stamp")
 (Beat "detail-cat" "detail-cat" erin.id "Erin says Cobweb is her cat and lives at her home. Cobweb is not here to witness the board turns, and Erin cannot add the cat's view to the cards. Tao laughs, then agrees that only people who were present can describe what they saw during this particular event." "Erin described Cobweb." :after #("ask-plans") :pattern "ask ?thing about cobweb")
 (Beat "detail-first" "detail-first" sami.id "Sami says he was there before the first turn and saw both. He can tell Erin what he saw, but cannot say Tao saw the first turn too. The first card gives Sami's own view. He wants the timing to remain clear whichever way the group decides to display the accounts." "Sami described his first note." :after #("ask-plans") :pattern "ask ?thing about the first card")
 (Beat "detail-later" "detail-later" tao.id "Tao says he arrived between the turns and saw the second one. He did not witness the first. The second card records that boundary instead of saying the first turn did not happen. Tao is happy for the group to use separate cards or one shared account if those words remain clear." "Tao described the later note." :after #("ask-plans") :pattern "ask ?thing about the later card")
 (Beat "detail-strip" "detail-strip" erin.id "Erin points to the time strip: first turn, Tao arrives, second turn. Sami and Tao used it together to check the order. The strip is not a picture of the board and cannot prove who else was there. It helps the two people compare their own accounts of this event." "Erin described the time strip." :after #("ask-plans") :pattern "ask ?thing about the time strip")
 (Beat "detail-holders" "detail-holders" sami.id "Sami shows the two separate holders. Each can show one person's card on the public table, with the time strip between them. A reader can see both names but must read both cards to understand the difference in counts. The holders do not change either person's words." "Sami described the holders." :after #("ask-plans") :pattern "ask ?thing about the holders")
 (Beat "detail-box" "detail-box" tao.id "Tao shows the open table box. If Erin writes one shared card, the two first notes can stay in the box for someone who wants to read them. The new card will not replace either note. If the separate plan is chosen, the box can stay empty beside the holders." "Tao described the box." :after #("ask-plans") :pattern "ask ?thing about the box")
 (Beat "detail-gallery" "detail-gallery" erin.id "Erin visits and tends the public Little Acorn Gallery. Today she sets the small table on Red Sill so the group can talk outside without taking space from a Gallery display. They will keep the street path open. Her invitation to discuss the cards does not require anyone to enter a family home." "Erin described the public place." :after #("ask-plans") :pattern "ask ?thing about the gallery")
 (Beat "detail-agreement" "detail-agreement" sami.id "Sami says Erin should ask both people before putting their accounts together. He is willing to have them on one card if it preserves the order and both counts. Tao agrees to check the part about his arrival. Their agreement is for these words, not permission to invent a different account later." "Sami explained the agreement." :after #("ask-plans") :pattern "ask ?thing about the agreement")
 (Beat "detail-note" "detail-note" tao.id "Tao can add a short note after both people read the chosen display. It can say they checked the accounts against the arrival order. The note should not say they saw the same number of turns or claim another witness. The first and second accounts remain separate pieces even if they are put into the box." "Tao described the check note." :after #("ask-plans") :pattern "ask ?thing about the check note")
 (Beat "detail-choice" "detail-choice" erin.id "Erin compares the plans. Two holders leave each person's first account visible, but a reader must join the views by reading both. One shared card explains the timing in one place, while the original notes wait in the box. Both plans keep the difference between what Sami saw and what Tao saw." "Erin compared the account plans." :after #("ask-plans") :pattern "ask ?thing what the plans change")
 ) :rooms [road.id gallery.id] :cast {erin.id road.id sami.id road.id tao.id road.id}
 :props {table None first None later None shared None strip None holder-a None holder-b None note None box None
         first-place None middle-place None last-place None first-turn None arrival None second-turn None}
 :local {table (Entity "feature" "the public account table" #("account table" "table") "A table on Red Sill for the two accounts.") first (Entity "item" "Sami's first account" #("sami account" "first card") "Sami saw the first and second turns.") later (Entity "item" "Tao's later account" #("tao account" "second card") "Tao arrived between the turns and saw the second.") shared (Entity "item" "the shared account card" #("shared card") "Sami saw both turns; Tao arrived between them and saw the second.") strip (Entity "item" "the arrival time strip" #("time strip" "strip") "Read the three cards from left to right.") holder-a (Entity "feature" "the first account holder" #("first holder") "An open holder for Sami's account.") holder-b (Entity "feature" "the second account holder" #("second holder") "An open holder for Tao's account.") note (Entity "item" "the account check note" #("check note" "note") "Both people checked the account against the arrival order.") box (Entity "feature" "the account box" #("account box" "box") "An open box for the first notes if a shared card is chosen.")
         first-place (Entity "feature" "the left time place" #("left time place") "The first place on the time strip.")
         middle-place (Entity "feature" "the middle time place" #("middle time place") "The place between the left and right ends of the time strip.")
         last-place (Entity "feature" "the right time place" #("right time place") "The last place on the time strip.")
         first-turn (Entity "item" "the first turn marker" #("first turn") "Sami saw the first turn.")
         arrival (Entity "item" "Tao's arrival marker" #("arrival marker") "Tao arrived after the first turn and before the second.")
         second-turn (Entity "item" "the second turn marker" #("second turn") "Sami and Tao both saw the second turn.")}
 :fixtures [table first later shared strip holder-a holder-b note box first-place middle-place last-place first-turn arrival second-turn]
 :open-holders {table "on" holder-a "in" holder-b "in" box "in" strip "on" first-place "on" middle-place "on" last-place "on"}
 :aliases {erin.id #("erin") sami.id #("sami") tao.id #("tao")}
 :answers {"how did the two counts fit" account "how are the accounts displayed" result "where is sami's account" (fn [w] (at-item w first)) "where is tao's account" (fn [w] (at-item w later)) "where is the shared account" (fn [w] (at-item w shared)) "where is the arrival marker" (fn [w] (at-item w arrival))} :village v))
(setv walkthroughs {"separate-end" #("ask erin about the two counts" "ask sami what he saw" "ask tao what they saw" "check the order with erin" "ask tao about the account plans" "keep the two accounts with erin" "read the two accounts with sami" "finish the separate accounts with tao") "together-end" #("ask erin about the two counts" "ask sami what he saw" "ask tao what they saw" "check the order with erin" "ask tao about the account plans" "write one account with erin" "read the shared account with sami" "finish the shared account with tao")})
(setv optional-walkthroughs {"together-end" #("ask erin about the two counts" "ask sami what he saw" "ask tao what they saw" "check the order with erin" "ask tao about the account plans" "ask erin about teaching" "ask erin about the stamp" "ask erin about cobweb" "ask sami about the first card" "ask tao about the later card" "ask erin about the time strip" "ask sami about the holders" "ask tao about the box" "ask erin about the gallery" "ask sami about the agreement" "ask tao about the check note" "ask erin what the plans change" "write one account with erin" "read the shared account with sami" "finish the shared account with tao")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
