"A small wooden marker helps Lee welcome Danny home."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "birchfield-reading-room-reading-steps-location-marker")
      reading-room (v.fact "birchfield-reading-room")
      steps (v.fact "birchfield-reading-room-reading-steps")
      road (v.fact "birch-walk")
      iona (v.fact "iona-bell")
      lee (v.fact "lee-bell")
      danny (v.fact "danny-bell")
      path "welcome-path"
      side "welcome-side-table"
      counter "welcome-steps-counter"
      shelf "welcome-high-shelf"
      cloth "welcome-cloth"
      books "welcome-books"
      corner "welcome-far-corner")

(assert (and (= (marker.one "owner") reading-room.id)
             (= (marker.one "kept-at") steps.id)))
(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "mark") "none")
             (marker.allowed? "shift" iona.id)
             (marker.allowed? "lend" iona.id)))
(assert (and (= (get steps.fields "setting") "outside")
             (= (get steps.fields "access") "public")
             (= (steps.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in "kite-rise" (road.targets "joins"))))
(assert (and (= (get iona.fields "pronouns") "she")
             (= (get lee.fields "pronouns") "they")
             (= (get danny.fields "pronouns") "he")
             (in iona.id (reading-room.targets "stewards"))))

(setv entry-room road.id
      anchor-facts #("birchfield-reading-room-reading-steps-location-marker"
                     "birchfield-reading-room"
                     "birchfield-reading-room-reading-steps"
                     "birch-walk"
                     "iona-bell"
                     "lee-bell"
                     "danny-bell"))

(defn marker-place [w]
  (setv place (.get w.positions marker.id))
  (+ (at-item w marker.id)
     (if (and (= place counter) (= (.get w.positions books) counter))
       " The books hide it from view."
       "")))

(defn cloth-place [w] (at-item w cloth))
(defn books-place [w] (at-item w books))

(defn danny-arrival [w]
  (if (in "danny-arrives" w.story)
    "Danny has come around the bend and is on Birch Walk."
    "Danny has not come around the bend yet."))

(defn welcome-plan [w]
  (cond
    (in "choose-counter" w.story)
      "Iona chose the counter for the marker."
    (in "choose-hand" w.story)
      "Iona chose to lend the marker to Lee for the welcome."
    (in "danny-arrives" w.story)
      "Danny is here. Iona has not chosen where to show the marker."
    True
      "Iona has not chosen where to show the marker."))

(defn view-state [w]
  (cond
    (in "shift-books" w.story)
      "Danny saw the books move aside; the marker is clear on the counter."
    (in "test-counter" w.story)
      "Danny found that the books hid the marker on the counter."
    (in "set-counter" w.story)
      "The marker is on the counter behind the books; Danny has not tested the view."
    (in "turn-marker" w.story)
      "Lee turned the marker toward Danny; he saw its pale face."
    (in "lend-marker" w.story)
      "Lee has the marker, but has not turned it toward Danny yet."
    (in "danny-arrives" w.story)
      "Danny has arrived, but he has not yet tested either view."
    True
      "Danny has not arrived to test the view."))

(defn path-state [w]
  (cond
    (in "clear-cloth" w.story)
      "You and Lee moved the cloth off the path. It is on the side table."
    (in "try-welcome" w.story)
      "Lee tried the welcome, but the cloth lay across the path."
    True
      "The cloth lies across the path."))

(setv story-type
  (connected-story
    "Lee's Welcome at the Bend"
    road.id
    "A cream cloth slips from Lee's arms and spreads across the path on Birch Walk. Lee catches one end too late. ‘Danny will be here soon,’ they say, ‘and I wanted him to have a surprise.’ Iona looks toward the bend. A stack of books waits on the outside counter; a small side table stands clear of the path."
    "Help Lee and Iona make a welcome for Danny without leaving the path blocked."
    {"counter-end" #("marker-on-counter" "Danny has a clear view of the marker on the counter.")
     "hand-end" #("marker-with-lee" "Lee holds the borrowed marker for Danny to see.")}
    #(
      (Beat "try-welcome" "try-welcome" lee.id
        "Lee lifts the end of the cloth and calls, ‘Welcome!’ The other end stays across the path. Iona tries to walk past and has to stop short; there isn't room between the cloth and the curb. Lee's smile goes small. ‘I thought it would make a lovely line,’ they say. ‘I didn't think about feet.’ The welcome cannot work like this."
        "Lee's first welcome failed because the cloth blocked the path."
        :pattern "try the welcome with ?thing")

      (Beat "clear-cloth" "clear-cloth" lee.id
        "You take one end of the cloth while Lee gathers the other. Together you lift it off the path and fold it onto the side table. The cloth is soft and smells a little of soap. Iona walks through the space where it lay. ‘That's better,’ she says. Lee presses the last corner flat. The path is clear, and the folded cloth remains in sight."
        "You and Lee moved the cloth from the path to the side table."
        :after #("try-welcome")
        :reveal #(#(cloth side))
        :pattern "clear the cloth with ?thing")

      (Beat "watch-bend" "watch-bend" lee.id
        "Lee goes a few steps toward the bend, then returns. ‘I can't see Danny yet. If he comes from that way, the books will be between him and the counter.’ They hold a hand up as if measuring the view, then let it fall. Iona glances at the Reading Steps. ‘There is a small marker we could use to show him where to come,’ she says."
        "Lee noticed that the books stand between the bend and the counter."
        :after #("try-welcome" "clear-cloth")
        :pattern "watch the bend with ?thing")

      (Beat "fetch-marker" "fetch-marker" iona.id
        "Iona goes to the Reading Steps and brings back the small marker from its high shelf. The wooden oval is cream, with a gray edge and a plain face. She holds it in her left hand. ‘It belongs to the Reading Room,’ she says. ‘I can shift it or lend it for a little while. We don't need to write anything on it.’"
        "Iona brought the Reading Steps marker from its shelf."
        :after #("try-welcome" "clear-cloth" "watch-bend")
        :reveal #(#(marker.id iona.id))
        :pattern "fetch the marker with ?thing")

      (Beat "danny-arrives" "danny-arrives" iona.id
        "Iona looks up at a sound of boots. Danny comes around the bend at last, later than Lee expected. ‘I stopped at the pavilion,’ he says. ‘Did I miss something?’ Lee nearly answers, then puts both hands over their mouth. Danny stops beside you rather than walking into the gathering. He can see the people, but not the marker in Iona's hand."
        "Danny arrived from the bend before the welcome was ready."
        :after #("try-welcome" "clear-cloth" "watch-bend" "fetch-marker")
        :reveal #(#(danny.id road.id))
        :pattern "watch for danny with ?thing")

      (Beat "choose-counter" "choose-counter" iona.id
        "Iona considers the outside counter. ‘We could set the marker there and have Danny find the place from the bend.’ Lee likes the idea of a small search. Danny smiles, though he says he would rather not have to walk into the road to see it. Iona agrees to try the counter. She still holds the marker; choosing has not moved it."
        "Iona chose the counter while still holding the marker."
        :after #("try-welcome" "clear-cloth" "watch-bend" "fetch-marker" "danny-arrives")
        :group "welcome-choice"
        :pattern "choose the counter with ?thing")

      (Beat "set-counter" "set-counter" iona.id
        "Iona places the marker on the outside counter, behind the stack of books. Its pale face is turned toward the bend. ‘Now let Danny try from where he came in,’ she says. Lee starts to point, then stops; pointing would give the place away. The marker is no longer in Iona's hand. The books have not been moved."
        "Iona placed the marker on the counter behind the books."
        :after #("try-welcome" "clear-cloth" "watch-bend" "fetch-marker" "danny-arrives" "choose-counter")
        :reveal #(#(marker.id counter))
        :pattern "set the marker with ?thing")

      (Beat "test-counter" "test-counter" danny.id
        "Danny steps back toward the bend and looks along the path. ‘I can see Lee. I can see the books. I can't see the little thing.’ He comes close enough to find the marker behind the stack. Iona looks at the counter from his side and laughs softly. She put the face the right way but forgot how high the books were."
        "Danny found that the books hid the marker from the bend."
        :after #("try-welcome" "clear-cloth" "watch-bend" "fetch-marker" "danny-arrives" "choose-counter" "set-counter")
        :pattern "test the counter view with ?thing")

      (Beat "shift-books" "shift-books" danny.id
        "Danny holds the cloth out of the way while you lift the stack of books from the counter to the side table. The cloth stays folded underneath. Now the cream oval stands clear against the counter, and the path remains open. Danny goes back a few steps. ‘There it is,’ he says. Lee gives a little clap, then waits for him to come closer."
        "You moved the books to the side table, leaving the marker uncovered."
        :after #("try-welcome" "clear-cloth" "watch-bend" "fetch-marker" "danny-arrives" "choose-counter" "set-counter" "test-counter")
        :reveal #(#(books side))
        :pattern "shift the books with ?thing")

      (Beat "counter-end" "finish-counter" danny.id
        "Danny follows the pale oval with his eyes and comes to the counter. Lee jumps out from beside Iona. ‘Welcome, Danny!’ This time he laughs before Lee can cover their mouth. ‘I did find it,’ he says, ‘once the books let me.’ The marker stays on the counter for the moment. Lee leaves Danny room to stand beside it."
        "Danny found the uncovered marker and received Lee's welcome."
        :after #("try-welcome" "clear-cloth" "watch-bend" "fetch-marker" "danny-arrives" "choose-counter" "set-counter" "test-counter" "shift-books")
        :pattern "finish the counter welcome with ?thing")

      (Beat "choose-hand" "choose-hand" iona.id
        "Lee holds out an empty hand. ‘Could I show Danny? I could stand where he can see me.’ Iona looks at the plain marker and agrees to lend it to Lee for the welcome. Danny says a person waving sounds easier to find than a small thing on a counter. Iona has not handed the marker over yet."
        "Iona chose to lend the marker, but still holds it."
        :after #("try-welcome" "clear-cloth" "watch-bend" "fetch-marker" "danny-arrives")
        :group "welcome-choice"
        :pattern "choose the hand welcome with ?thing")

      (Beat "lend-marker" "lend-marker" iona.id
        "Iona places the marker in Lee's hand. Lee curls their fingers around its rounded edge, careful not to cover all of its face. ‘Just for the welcome,’ Iona says. Lee nods. The marker has left Iona's hand, and Lee holds it close while deciding how to show it. The stack of books remains on the counter."
        "Iona lent the marker to Lee for the welcome."
        :after #("try-welcome" "clear-cloth" "watch-bend" "fetch-marker" "danny-arrives" "choose-hand")
        :reveal #(#(marker.id lee.id))
        :pattern "lend the marker with ?thing")

      (Beat "turn-marker" "turn-marker" lee.id
        "Lee stands beside the path, lifts the marker to their chest, and turns its cream face toward Danny. He steps back a little to try the view. ‘I can see you, and I can see that pale oval,’ he says. Lee does not need to stretch the cloth across anything. The books can stay where they are."
        "Lee showed Danny the marker while holding it beside the path."
        :after #("try-welcome" "clear-cloth" "watch-bend" "fetch-marker" "danny-arrives" "choose-hand" "lend-marker")
        :pattern "turn the marker with ?thing")

      (Beat "answer-signal" "answer-signal" danny.id
        "Danny raises one hand in answer to Lee. ‘Is this the place?’ he asks, with a very stern face. Lee tries to be stern too. Iona turns away, but her quick smile gives her away. Danny walks along the clear path toward Lee instead of going around the books. Lee keeps hold of the marker and watches him come."
        "Danny answered Lee's signal and approached along the path."
        :after #("try-welcome" "clear-cloth" "watch-bend" "fetch-marker" "danny-arrives" "choose-hand" "lend-marker" "turn-marker")
        :pattern "answer the signal with ?thing")

      (Beat "hand-end" "finish-hand" lee.id
        "‘Welcome!’ Lee says, and this time Danny is close enough to hear the word without a shout. He gives Lee a small bow. ‘I nearly missed my own surprise.’ Lee laughs and keeps the marker in their hand for Iona to have back afterward. The cloth stays folded on the side table, and the books stay on the counter."
        "Danny received Lee's welcome while Lee held the borrowed marker."
        :after #("try-welcome" "clear-cloth" "watch-bend" "fetch-marker" "danny-arrives" "choose-hand" "lend-marker" "turn-marker" "answer-signal")
        :pattern "finish the hand welcome with ?thing")

      (Beat "iona-purpose" "ask-purpose" iona.id
        "Iona speaks quietly, so Danny will not hear if he is near the bend. ‘Lee wanted a welcome, not a crowd. Danny has been at the pavilion and may be tired.’ She looks at the cloth, thinking. ‘Something he can notice without having to stop anyone else would be nice.’ Her voice is soft, but she smiles at Lee's excitement."
        "Iona wanted a small welcome that left room for others."
        :pattern "ask ?thing about the surprise")

      (Beat "lee-idea" "hear-idea" lee.id
        "‘I wanted a line of cream all the way across,’ Lee says. They spread their hands to show how wide they imagined it. ‘Danny would know he had arrived before we said a word.’ They make a face. ‘It looked better in my head.’ Iona asks what else could catch his eye. Lee studies the counter, thinking hard."
        "Lee explained the idea behind the cloth."
        :after #("try-welcome")
        :pattern "hear the first idea from ?thing")

      (Beat "iona-marker" "ask-marker" iona.id
        "Iona describes the little oval from its shelf: plain on both sides, smooth at the edge, and light enough for one hand. ‘It is a location marker, not a card,’ she says. ‘We can use where it is to help Danny find the welcome.’ She likes that Lee's surprise need not leave a new mark on the wood."
        "Iona explained how the unmarked marker could show a place."
        :pattern "ask ?thing about the small marker")

      (Beat "lee-cloth" "hear-cloth" lee.id
        "Lee rubs a fold of their sleeve. ‘When I called welcome, Iona couldn't get past the cloth. I saw her stop.’ They take a breath. ‘I wanted her to be surprised too, but not like that.’ They ask you to remember the sound of her boot stopping on the path. ‘That was when I knew my line was in the way.’"
        "Lee remembered Iona stopping at the cloth."
        :after #("try-welcome")
        :pattern "hear what stopped from ?thing")

      (Beat "danny-wish" "ask-danny-wish" danny.id
        "Danny says he likes a surprise best when there is time to understand it. ‘Lee can make one small thing feel like a whole show,’ he says. ‘I don't need everyone to shout.’ He looks pleased rather than cross about being late. He had stopped at the pavilion, and the walk back gave him time to enjoy the afternoon."
        "Danny said he likes a small surprise he has time to understand."
        :after #("danny-arrives")
        :pattern "ask ?thing about surprises")

      (Beat "danny-bend" "hear-bend" danny.id
        "Danny describes his walk around the bend. ‘First I saw the counter and the books. Then I saw the three of you looking as if you knew something I didn't.’ He had not been close enough then to see what Iona held. ‘I thought perhaps I'd come at the wrong time. Lee's face told me I hadn't.’"
        "Danny described what he saw when he came around the bend."
        :after #("danny-arrives")
        :pattern "hear about the bend from ?thing")
    )
    :rooms [road.id steps.id "kite-rise"]
    :cast {iona.id road.id lee.id road.id danny.id corner}
    :props {marker.id shelf
            path road.id
            side road.id
            counter road.id
            shelf steps.id
            cloth path
            books counter
            corner "kite-rise"}
    :local {path (Entity "feature" "the path" #("path")
                   "The paved public path runs past the Reading Steps.")
            side (Entity "feature" "the side table" #("side table")
                   "A small table stands beside the path.")
            counter (Entity "feature" "the outside counter" #("counter")
                      "The Reading Steps have a counter outside, beside Birch Walk.")
            shelf (Entity "feature" "the high shelf" #("high shelf" "shelf")
                    "The Reading Steps have a high keeper's shelf.")
            cloth (Entity "feature" "the cream cloth" #("cloth")
                    "A soft cream cloth, brought for Lee's welcome.")
            books (Entity "feature" "the stack of books" #("books" "stack")
                    "A stack of books with tall, plain covers.")
            corner (Entity "feature" "the far corner" #("far corner")
                     "The corner is beyond the bend in Birch Walk.")}
    :details {marker.id "A small, light, cream wooden oval with gray trim and a plain face."
              road.id "Birch Walk is paved. The Reading Steps are beside the public path."
              steps.id "The Reading Steps are outside the Reading Room. The path is firm and wide."
              iona.id "Iona Bell speaks softly and has a quick smile."
              lee.id "Lee Bell has a bright voice and a quick smile."
              danny.id "Danny Bell has a quiet voice and a quick smile."}
    :aliases {iona.id #("iona")
              lee.id #("lee")
              danny.id #("danny")
              marker.id #("marker" "reading steps marker")}
    :fixtures [marker.id path side counter shelf cloth books corner]
    :open-holders {path "on" side "on" counter "on"}
    :holder-covers {counter books}
    :answers {"where is the marker" marker-place
              "where is the cloth" cloth-place
              "where are the books" books-place
              "has danny arrived" danny-arrival
              "what is the welcome plan" welcome-plan
              "what can danny see" view-state
              "what happened on the path" path-state}
    :village v))

(setv common
  #("try the welcome with lee"
    "what happened on the path"
    "where is the cloth"
    "clear the cloth with lee"
    "what happened on the path"
    "where is the cloth"
    "watch the bend with lee"
    "where is the marker"
    "fetch the marker with iona"
    "where is the marker"
    "has danny arrived"
    "watch for danny with iona"
    "has danny arrived"
    "what is the welcome plan"))

(setv counter-route
  #("choose the counter with iona"
    "what is the welcome plan"
    "where is the marker"
    "set the marker with iona"
    "where is the marker"
    "what can danny see"
    "test the counter view with danny"
    "what can danny see"
    "where are the books"
    "shift the books with danny"
    "where are the books"
    "where is the marker"
    "what can danny see"
    "finish the counter welcome with danny"))

(setv hand-route
  #("choose the hand welcome with iona"
    "what is the welcome plan"
    "where is the marker"
    "lend the marker with iona"
    "where is the marker"
    "what can danny see"
    "turn the marker with lee"
    "what can danny see"
    "answer the signal with danny"
    "finish the hand welcome with lee"))

(setv walkthroughs
  {"counter-end" (+ common counter-route)
   "hand-end" (+ common hand-route)})

(setv extra
  #("ask iona about the surprise"
    "hear the first idea from lee"
    "ask iona about the small marker"
    "hear what stopped from lee"
    "ask danny about surprises"
    "hear about the bend from danny"))

(setv optional-walkthroughs
  {"counter-end" (+ common extra counter-route)
   "hand-end" (+ common extra hand-route)})
