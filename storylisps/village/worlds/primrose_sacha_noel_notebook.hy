"An unmarked notebook and a promise on Primrose Road."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "sacha-noel-notebook")
      sacha (v.fact "sacha-noel")
      arno (v.fact "arno-noel")
      home (v.fact "primrose-21-primrose-road")
      road (v.fact "primrose-road")
      meadow (v.fact "low-meadow")
      patch "notebook-scene-patch"
      tray "notebook-scene-tray"
      ledge "notebook-scene-ledge"
      card "notebook-scene-card")

(assert (and (= (notebook.one "owner") sacha.id)
             (notebook.allowed? "shift" sacha.id)
             (notebook.allowed? "lend" sacha.id)))
(assert (and (= (notebook.attribute "base") "paper")
             (= (notebook.attribute "hue") "green")
             (= (notebook.attribute "mark") "none")))
(assert (and (= (get sacha.fields "pronouns") "they")
             (= (get arno.fields "pronouns") "he")
             (in arno.id (sacha.targets "child"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (notebook.one "kept-at") home.id)))
(assert (and (= (road.attribute "access") "open")
             (in meadow.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("sacha-noel-notebook" "sacha-noel" "arno-noel"
                     "primrose-21-primrose-road" "primrose-road" "low-meadow"))

(defn notebook-place [w]
  (at-item w notebook.id))

(defn claim-state [w]
  (cond
    (in "test-page" w.story)
    "Arno thought the notebook was his. The first page did not show the boat he expected; Sacha found the words they had remembered."
    (in "cover-test" w.story)
    "Arno thought the notebook was his, but the cover did not give him the answer he expected."
    (in "hear-claim" w.story)
    "Arno thinks the notebook might be his. A green cover alone has not settled it."
    True
    "Arno has not yet said whose notebook he thinks it is."))

(defn promise-state [w]
  (cond
    (in "agree-page" w.story)
    "Sacha promised to ask before looking inside a notebook that might be Arno's. Arno agreed to a look at the first page only."
    (in "remember-promise" w.story)
    "Sacha promised to ask before looking inside a notebook that might be Arno's. Arno has not agreed to a look yet."
    True
    "Sacha has not yet spoken about their promise."))

(defn page-state [w]
  (cond
    (in "test-page" w.story)
    "Sacha looked at the first page with Arno's agreement. They found the words they had named, not the boat Arno expected."
    (in "agree-page" w.story)
    "Arno has agreed to the first-page test, but Sacha has not looked yet."
    (in "offer-test" w.story)
    "Sacha has offered a first-page test; Arno has not yet agreed."
    True
    "Nobody has looked inside the found notebook."))

(defn plan-state [w]
  (cond
    (in "set-ledge" w.story)
    "The notebook is on the Low Meadow ledge for Sacha to collect."
    (in "lift-book" w.story)
    "Sacha lent you the notebook for the walk to Low Meadow."
    (in "choose-walk" w.story)
    "Sacha has agreed to lend you the notebook for the walk, but it has not been lifted."
    (in "set-tray" w.story)
    "The notebook is on the tray on Primrose Road."
    (in "choose-tray" w.story)
    "Sacha chose the tray, but the notebook has not been moved there."
    (in "discuss-place" w.story)
    "Sacha is thinking about the tray and the Low Meadow ledge."
    True
    "There is no plan for moving the notebook yet."))

(defn arno-book-state [w]
  (if (in "test-page" w.story)
    "Arno still needs to find his own notebook. The first page of this one was not what he expected."
    "Arno's own notebook has not been found in this scene."))

(setv story-type
  (connected-story
    "Sacha and Arno's Unmarked Green"
    road.id
    "A small green notebook lies on the paving outside 21 Primrose Road. A breeze turns its cover, and Arno reaches toward it. ‘That's mine,’ he says. Sacha catches his sleeve before he touches it. ‘I thought it might be mine,’ they say softly. Neither name is on the cover. Beside them, a shallow tray waits on a low table; the street is dry and bright."
    "Help Sacha and Arno test the claim, then carry out a choice about where the notebook should wait."
    {"walk-end" #("notebook-on-ledge" "The notebook waits on the Low Meadow ledge; Sacha is there to collect it.")
     "tray-end" #("notebook-on-tray" "The notebook waits on the Primrose Road tray, with Arno's card beside it.")}
    #(
      (Beat "notice-book" "notice-book" arno.id
        "You point to the green cover before the breeze can turn it again. Arno stops reaching and crouches beside the clear patch. ‘I had a notebook like that,’ he says. ‘I don't want it to get kicked into the road.’ Sacha holds the cover closed with one finger, then takes their hand away. The notebook remains where it landed."
        "Arno noticed the notebook and stopped reaching for it."
        :pattern "point out the notebook to ?thing")

      (Beat "hear-claim" "hear-claim" arno.id
        "Arno squints at the cover. ‘Mine is small enough for my hand. I remember green, too.’ He sounds sure for a moment, then looks at Sacha. ‘You have one, don't you?’ Sacha nods. The two stand on either side of the patch, leaving the notebook between them. Neither has yet said anything about the pages."
        "Arno claimed the notebook on the strength of its size and color."
        :after #("notice-book")
        :pattern "hear the claim from ?thing")

      (Beat "remember-promise" "remember-promise" sacha.id
        "Sacha rubs a thumb over their sleeve. ‘I promised Arno I'd ask before I looked inside anything that might be his notebook,’ they say. ‘I nearly forgot when I saw it on the ground.’ Arno lets out a breath. Sacha could turn a page, but their promise means they will ask him first, while its owner is still in doubt."
        "Sacha remembered their promise to ask Arno before looking inside."
        :after #("hear-claim")
        :pattern "ask ?thing about the promise")

      (Beat "cover-test" "cover-test" arno.id
        "You ask Arno what he can tell from the outside. He points without touching. ‘Mine had a bent corner. I thought that was it.’ He leans closer and sees that the edge is round, not folded. ‘Oh. I was looking at the shadow.’ The green cover is plain and has no mark. Arno's face grows warm; he no longer sounds so certain."
        "Arno found that the supposed bent corner was a shadow."
        :after #("remember-promise")
        :pattern "test the cover with ?thing")

      (Beat "offer-test" "offer-test" sacha.id
        "Sacha studies the notebook from the patch. ‘I remember what I wrote at the top of my first page,’ they say. ‘I could tell you first, then look there if Arno says yes.’ They name the words quietly to both of you: ‘Milk on Friday.’ Arno thinks his own first page has a drawing of a boat. Neither has opened this book."
        "Sacha offered a first-page test and named the words they expected."
        :after #("cover-test")
        :pattern "ask ?thing for a test")

      (Beat "agree-page" "agree-page" arno.id
        "Arno considers the closed cover. ‘Just the first page,’ he says. ‘You can tell us if it has the boat or those words. Please don't read the rest.’ Sacha repeats his limit and waits for his nod. The breeze lifts the edge again, and Arno puts his hands in his pockets rather than reaching across the notebook."
        "Arno agreed that Sacha could look at the first page only."
        :after #("offer-test")
        :pattern "ask ?thing about the first page")

      (Beat "test-page" "test-page" sacha.id
        "Sacha opens the cover just enough to see the first page. ‘Milk on Friday,’ they read. There is no boat on that page. They close the notebook at once. Arno gives a short laugh. ‘I was ready to carry it away because it was green.’ The words Sacha named before looking give them both a reason to recognize it as Sacha's."
        "The first-page test supported Sacha's claim, not Arno's."
        :after #("agree-page")
        :pattern "ask ?thing to read the first page")

      (Beat "discuss-place" "discuss-place" sacha.id
        "Sacha looks from the notebook to the shallow tray. ‘I could leave it there while Arno and I look for his. Or you could carry it to the dry ledge on Low Meadow; I need to go that way, and I can collect it there.’ Arno wants to start searching soon. Sacha waits for your suggestion; the notebook is still on the paving."
        "Sacha offered a tray on Primrose Road or a ledge on Low Meadow."
        :after #("test-page")
        :pattern "weigh the places with ?thing")

      (Beat "choose-walk" "choose-walk" sacha.id
        "You suggest the Low Meadow ledge. Sacha smiles. ‘All right. I'll lend you my notebook for the short walk. Please set it on the dry ledge, and I'll collect it there.’ Arno points out the turn at the end of Primrose Road. Sacha's agreement lets you carry the book, but neither of you has lifted it yet."
        "Sacha chose the Low Meadow ledge and agreed to lend the notebook."
        :after #("discuss-place") :group "notebook-place-choice"
        :pattern "choose the walk with ?thing")

      (Beat "lift-book" "lift-book" sacha.id
        "With Sacha's agreement, you lift the notebook from the paving. Its paper cover is light and smooth against your hand. Sacha watches the loose edge settle and says, ‘Thank you. I can meet you at the ledge.’ Arno checks that your way along the pavement is clear. The patch where the notebook lay is empty."
        "The visitor lifted Sacha's notebook for the agreed walk."
        :after #("choose-walk") :reveal #(#(notebook.id "pack"))
        :pattern "lift the notebook with ?thing")

      (Beat "lead-to-meadow" "lead-to-meadow" sacha.id
        "Sacha points along the road and then toward Low Meadow. ‘The ledge is just there, by the turn. I'll go ahead and wait beside it.’ They walk off at an easy pace, leaving you with the notebook. Arno stays on Primrose Road to begin looking for his own. You can follow Sacha by the adjoining street."
        "Sacha went ahead to the ledge on Low Meadow."
        :after #("lift-book") :carry #(notebook.id)
        :reveal #(#(sacha.id meadow.id))
        :pattern "send ?thing ahead to the ledge")

      (Beat "set-ledge" "set-ledge" sacha.id
        "You reach Low Meadow and find Sacha beside the dry ledge. At their nod, you set the notebook flat on it. The green cover stays closed, and the breeze doesn't reach this side of the wall. Sacha keeps a hand near the book while you step back. They have not picked it up; it is plainly visible on the ledge."
        "The visitor set Sacha's notebook on the Low Meadow ledge."
        :after #("lead-to-meadow") :carry #(notebook.id)
        :reveal #(#(notebook.id ledge))
        :pattern "set the notebook by ?thing")

      (Beat "walk-end" "walk-end" sacha.id
        "Sacha glances back toward Primrose Road. ‘Arno will want to tell me where he finds his,’ they say. They have a moment here before they collect the book and return. A few leaves move along the curb, but the notebook lies still on the ledge. Sacha thanks you for bringing it without opening it again."
        "Sacha is beside the notebook on the Low Meadow ledge."
        :after #("set-ledge")
        :pattern "finish the meadow visit with ?thing")

      (Beat "choose-tray" "choose-tray" sacha.id
        "You suggest the tray, close enough for Sacha to return to while they help Arno search. ‘Yes,’ Sacha says. ‘You may move my notebook onto it for me.’ Arno checks the tray and finds it dry. He offers to make a small card so Sacha can spot the book on the way back. Nothing has been moved yet."
        "Sacha chose the tray and agreed to the visitor moving the notebook."
        :after #("discuss-place") :group "notebook-place-choice"
        :pattern "choose the tray with ?thing")

      (Beat "set-tray" "set-tray" sacha.id
        "You lift the notebook with Sacha's permission and lay it flat in the shallow tray. Its cover catches a little sunlight; the tray's edge keeps it from sliding onto the paving. Sacha taps the empty patch with a boot. ‘Much easier to see there,’ they say. Arno is already taking a small card from his pocket."
        "The visitor moved Sacha's notebook from the paving to the tray."
        :after #("choose-tray")
        :reveal #(#(notebook.id tray))
        :pattern "set the notebook near ?thing")

      (Beat "mark-tray" "mark-tray" arno.id
        "Arno writes ‘Back soon’ on his card and lays it beside the notebook, not on top of it. ‘That doesn't say whose book it is,’ he says. ‘It's just for us to see on the way back.’ Sacha can still see the whole green cover. A breeze lifts one corner of the card, then lets it settle in the tray."
        "Arno placed his card beside the visible notebook."
        :after #("set-tray") :reveal #(#(card tray))
        :pattern "make a tray card with ?thing")

      (Beat "tray-end" "tray-end" sacha.id
        "Sacha and Arno turn toward home to begin looking for his notebook. ‘I'll come back for mine,’ Sacha says, pointing to the tray. Arno gives the card a last glance and grins. ‘Next time I'll check the corner before I say it's mine.’ The book and card remain side by side on the tray as the two start away."
        "The notebook and Arno's card remain on the Primrose Road tray."
        :after #("mark-tray")
        :pattern "finish the search plan with ?thing")

      (Beat "ask-shadow" "ask-shadow" arno.id
        "Arno holds up a finger and makes its shadow cross the paving. ‘From where I was standing, that looked like a fold,’ he says. He shifts his hand and the dark shape changes. ‘I wanted it to be mine, too. I was thinking about the boat I drew.’ He puts his hand down and gives you an awkward smile."
        "Arno explained how the shadow led him to the wrong idea."
        :after #("cover-test")
        :pattern "ask ?thing about the shadow")

      (Beat "ask-promise" "ask-promise" sacha.id
        "‘Arno showed me a page once and asked me not to look through the rest,’ Sacha says. ‘I said I'd ask first if I ever wasn't sure a notebook was mine.’ Their voice is soft but firm. ‘A cover can look familiar to both of us. That was why I wanted his answer before turning a page.’"
        "Sacha explained the promise they remembered."
        :after #("remember-promise")
        :pattern "hear the promise from ?thing")

      (Beat "ask-boat" "ask-boat" arno.id
        "Arno describes the boat with both hands: a long side, a little sail and a line under it for water. ‘I drew it on the first page so I'd find it quickly,’ he says. ‘I haven't found that notebook here.’ He looks toward the house, then adds, ‘I might have left it somewhere else. I'll have to search.’"
        "Arno described the drawing he expected in his own notebook."
        :after #("offer-test")
        :pattern "hear about the boat from ?thing")

      (Beat "ask-words" "ask-words" sacha.id
        "Sacha smiles at the words they remembered. ‘I wrote them down because I kept mistaking Friday for the day before that week. I didn't want to miss the milk.’ They don't offer to show another page. ‘I said what I expected before looking, so Arno could hear the test as well. One green cover wasn't enough for either of us.’"
        "Sacha explained why they remembered the first words."
        :after #("test-page")
        :pattern "hear about the words from ?thing")
    )
    :rooms [road.id meadow.id home.id]
    :closed [home.id]
    :cast {sacha.id road.id arno.id road.id}
    :props {notebook.id patch patch road.id tray road.id ledge meadow.id card None}
    :local {patch (Entity "feature" "clear patch" #("patch")
                    "A dry patch of paving beside the public path.")
            tray (Entity "feature" "shallow tray" #("tray")
                   "A shallow tray on a low table beside the path.")
            ledge (Entity "feature" "dry ledge" #("ledge")
                    "A low dry ledge beside the turn on Low Meadow.")
            card (Entity "feature" "small card" #("card")
                   "A small card with Arno's writing on it.")}
    :details {notebook.id "A small green paper notebook with a plain, dull cover and a round edge. There is no mark on the cover."
              road.id "Primrose Road curves past the blue trim of number 21. The paved path is dry, and Low Meadow joins the road nearby."
              meadow.id "Low Meadow meets Primrose Road at a quiet turn. A low ledge stands on the dry side of a wall."
              home.id "The family home at 21 Primrose Road has a wood door and blue trim."}
    :aliases {sacha.id #("sacha") arno.id #("arno") notebook.id #("notebook")}
    :fixtures [notebook.id patch tray ledge card]
    :open-holders {patch "on" tray "on" ledge "on"}
    :answers {"where is sachas notebook" notebook-place
              "what did arno think" claim-state
              "what did sacha promise" promise-state
              "what did the page show" page-state
              "what is the plan" plan-state
              "where is arnos notebook" arno-book-state}
    :village v))

(setv common
  #("point out the notebook to arno"
    "where is sachas notebook"
    "hear the claim from arno"
    "what did arno think"
    "ask sacha about the promise"
    "test the cover with arno"
    "ask sacha for a test"
    "what did the page show"
    "ask arno about the first page"
    "ask sacha to read the first page"
    "what did the page show"
    "weigh the places with sacha"))

(setv walk-route
  #("choose the walk with sacha"
    "what is the plan"
    "where is sachas notebook"
    "lift the notebook with sacha"
    "where is sachas notebook"
    "send sacha ahead to the ledge"
    "go to low meadow"
    "where is sachas notebook"
    "set the notebook by sacha"
    "where is sachas notebook"
    "finish the meadow visit with sacha"))

(setv tray-route
  #("choose the tray with sacha"
    "what is the plan"
    "where is sachas notebook"
    "set the notebook near sacha"
    "where is sachas notebook"
    "make a tray card with arno"
    "where is sachas notebook"
    "finish the search plan with sacha"))

(setv extra
  #("ask arno about the shadow"
    "hear the promise from sacha"
    "hear about the boat from arno"
    "hear about the words from sacha"
    "where is arnos notebook"))

(setv walkthroughs
  {"walk-end" (+ common walk-route)
   "tray-end" (+ common tray-route)})

(setv optional-walkthroughs
  {"walk-end" (+ common extra walk-route)
   "tray-end" (+ common extra tray-route)})
