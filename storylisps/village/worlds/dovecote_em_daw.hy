"Em Daw and the flower sheet on Church Spinney."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      em (v.fact "em-daw")
      ivo (v.fact "ivo-daw")
      nell (v.fact "nell-reed")
      home (v.fact "dovecote-23-church-spinney")
      florist (v.fact "stone-arch-florist")
      road (v.fact "church-spinney"))

(assert (= (get em.fields "pronouns") "they"))
(assert (= (get ivo.fields "pronouns") "he"))
(assert (and (= (get nell.fields "pronouns") "she")
             (= (get nell.fields "role") "florist")
             (in nell.id (em.targets "neighbor"))))
(assert (in florist.id (em.targets "visits")))
(assert (and (= (road.attribute "access") "open")
             (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("em-daw" "ivo-daw" "nell-reed"
                     "church-spinney" "stone-arch-florist"
                     "dovecote-23-church-spinney")
      box "daw-sheet-box"
      curb "daw-sheet-curb"
      sheet "daw-sheet-flowers"
      ribbon "daw-sheet-ribbon"
      card "daw-sheet-card")

(defn sheet-place [w]
  (at-item w sheet))

(defn ribbon-place [w]
  (at-item w ribbon))

(defn card-place [w]
  (at-item w card))

(defn plan-state [w]
  (cond
    (in "turn-choice" w.story)
    "Em chose to take turns holding the sheet while the ribbon is fitted."
    (in "card-choice" w.story)
    "Ivo chose to make a card support for the sheet while the ribbon is fitted."
    (in "ways" w.story)
    "Em has offered two ways: take turns holding the sheet, or make a card support. No one has chosen yet."
    True
    "No plan has been chosen yet."))

(defn ribbon-state [w]
  (cond
    (in "turn-tie" w.story)
    "The ribbon has been threaded and tied through the sheet. Nell accepted the sheet after Em tied it."
    (in "card-thread" w.story)
    "The ribbon has been threaded through the sheet on the card support."
    (in "turn-thread" w.story)
    "The ribbon has been threaded through the sheet Em held."
    True
    "The ribbon has not been threaded. It is still on the box."))

(defn slip-state [w]
  (if (in "slip" w.story)
    "Ivo pulled before the sheet was held. Its edge slid off the box and onto the curb; he saw where it fell."
    "Ivo has not yet pulled the ribbon. The sheet is on the box."))

(defn support-state [w]
  (cond
    (in "card-test" w.story)
    "Em tested the folded card with the sheet on it. The card stayed on the box."
    (in "card-seat" w.story)
    "The sheet is on the folded card, and the card is on the box."
    (in "card-stand" w.story)
    "The folded card is on the box, but the sheet has not been set on it."
    (in "card-choice" w.story)
    "Ivo chose the card, but it has not been folded or set on the box."
    True
    "Nell has the flat card. It has not been made into a support."))

(setv story-type
  (connected-story
    "The Flower Sheet and the Second Hand"
    road.id
    "A flower sheet tips on a box outside 23 Church Spinney. Ivo has one end of a ribbon, and a breeze lifts the paper before he can pull. Em reaches out, but the slit in the sheet needs a second pair of hands. Their neighbor Nell, the florist, wants the ribbon fitted before she takes the sheet to Stone Arch Florist."
    "Help fit Nell's ribbon by taking turns or making a support."
    {"turn-end" #("sheet-in-nells-hands"
                  "Nell holds the finished sheet; the folded support was not needed.")
     "card-end" #("sheet-on-card"
                  "The finished sheet rests on its card support on the box.")}
    #(
      (Beat "notice" "notice-ribbon" em.id
        "You point to the ribbon before Ivo pulls. Em catches the corner of the box, not the sheet. ‘That slit is small,’ they say in a bright voice. ‘One of us needs to hold the paper while another works the ribbon.’ Ivo has already taken the end between his fingers. Nell watches the lifted corner and says, ‘Just a moment.’"
        "Em noticed that the paper needs holding."
        :pattern "notice the ribbon with ?thing")
      (Beat "slip" "try-ribbon" ivo.id
        "Ivo thinks the ribbon will slide through if he pulls gently. It catches instead. The flower sheet slides off the box, and one edge lands on the curb with a dry clap. ‘Oh,’ he says. Nell catches the ribbon before it follows, then lays it back on the box. The sheet is still there on the curb, flowers facing up."
        "Ivo's early pull moved the sheet onto the curb."
        :after #("notice")
        :reveal #(#(sheet curb))
        :pattern "try the ribbon with ?thing")
      (Beat "ways" "compare-ways" em.id
        "Em crouches beside the sheet without lifting it. ‘We can take turns holding it,’ they say, ‘or fold Nell's spare card into a stand.’ Ivo likes the idea of a stand; he wants both hands free to work the ribbon. Nell would rather carry the sheet herself afterward. Em leaves the choice to you, and the paper stays on the curb."
        "Em offered two ways to hold the sheet."
        :after #("slip")
        :pattern "compare the ways with ?thing")

      (Beat "turn-choice" "choose-turns" em.id
        "You suggest taking turns. Em nods and offers to hold the sheet first, leaving you and Ivo free to guide the ribbon. ‘Then Ivo can hold it while I tie,’ they say. Nell opens her hands, ready to receive it when they are done. For now nobody lifts the paper: the corner still rests against the curb."
        "Em chose to take turns; the sheet has not moved."
        :after #("ways") :group "holding-choice"
        :pattern "choose turns with ?thing")
      (Beat "turn-lift" "raise-sheet" em.id
        "You lift one corner and Em takes the other. Together you raise the sheet from the curb; then Em holds it with both hands, flowers facing you and Ivo. A little grit falls from the lower edge. ‘Ready when you are,’ Em says. Ivo brings the loose ribbon close to the slit without pulling on the paper."
        "Em took the sheet from the curb."
        :after #("turn-choice")
        :reveal #(#(sheet em.id))
        :pattern "raise the sheet with ?thing")
      (Beat "turn-thread" "thread-turns" ivo.id
        "You pinch the ribbon end into a narrow point while Ivo guides it through the slit. Em holds the sheet steady, adjusting their grip when the paper bends. This time the ribbon comes through without dragging the flowers sideways. Ivo gives a small, pleased laugh. The ribbon is in the sheet, but its ends are still loose."
        "The ribbon was threaded through the held sheet."
        :after #("turn-lift")
        :reveal #(#(ribbon sheet))
        :pattern "thread the ribbon with ?thing")
      (Beat "turn-change" "change-hands" ivo.id
        "Ivo puts one hand at each edge, and Em lets him take the sheet. He holds it close enough to see the slit but leaves the ribbon ends clear. ‘I thought holding it would be the easy part,’ he says, watching a corner bend. Em puts a finger beside the bend and shows him a wider grip."
        "Ivo took the sheet from Em."
        :after #("turn-thread")
        :reveal #(#(sheet ivo.id))
        :pattern "change hands with ?thing")
      (Beat "turn-tie" "tie-turns" em.id
        "With Ivo holding the sheet, you keep the ribbon ends apart while Em ties them in a bow. The loops come out uneven. Nell likes them that way and takes the sheet from Ivo, holding it carefully by the edges. Em gives their hands a shake. Ivo looks at the bow rather than trying to make both loops match."
        "Em tied the ribbon, and Nell took the sheet."
        :after #("turn-change")
        :reveal #(#(sheet nell.id))
        :pattern "tie the ribbon with ?thing")
      (Beat "turn-end" "finish-turns" nell.id
        "Nell holds the sheet up just long enough for the others to see the bow. She plans to take it to the florist, with the flowers facing her coat so the breeze cannot catch an edge. Ivo offers to carry the box. Nell smiles at the long ribbon and says quietly, ‘The flowers have learned to wear a hat.’"
        "Nell kept the finished sheet in her hands."
        :after #("turn-tie")
        :pattern "finish the turns with ?thing")

      (Beat "card-choice" "choose-card" ivo.id
        "You choose Ivo's idea. He asks Nell for the spare card, and she agrees that it can be folded into a support. Em points out that the fold needs a broad base, not a tall, narrow point. Ivo traces a fold in the air with one finger. Nell still holds the card, and the sheet remains on the curb."
        "Ivo chose a card support; nothing has moved yet."
        :after #("ways") :group "holding-choice"
        :pattern "choose the card with ?thing")
      (Beat "card-stand" "fold-support" ivo.id
        "Nell hands you the card. You and Ivo fold it into a low tent with a broad base, then set it on the box. Ivo presses the fold with the side of his hand. It opens a little and stays standing. ‘It looks like a small roof,’ he says. The sheet is still on the curb, waiting to be lifted."
        "The folded card now stands on the box."
        :after #("card-choice")
        :reveal #(#(card box))
        :pattern "fold the support with ?thing")
      (Beat "card-seat" "seat-sheet" em.id
        "You lift the sheet from the curb with Em and settle it across the folded card. The card holds the middle clear of the box, and the flower side faces up. One corner hangs low, so Em slides that corner farther onto the card. Ivo reaches for the ribbon but waits until you have both let go."
        "The sheet was moved from the curb onto the card."
        :after #("card-stand")
        :reveal #(#(sheet card))
        :pattern "seat the sheet with ?thing")
      (Beat "card-thread" "thread-support" ivo.id
        "You narrow the ribbon end between your fingers. Ivo pushes it through the slit while you hold the card lightly at its base. The sheet shifts a little, but the folded card stays upright. Ivo draws the end through and makes a loose bow. ‘Both hands,’ he says, holding them up for Nell to see."
        "The ribbon was threaded and tied on the supported sheet."
        :after #("card-seat")
        :reveal #(#(ribbon sheet))
        :pattern "weave the ribbon with ?thing")
      (Beat "card-test" "test-support" em.id
        "Em taps the box beside the card. The sheet shakes, then settles; the card remains standing. Ivo tries a smaller tap and watches the same corner. Nell says she can leave the sheet there for a moment while she collects the box. Em agrees, keeping a hand close but not touching the paper or the support."
        "Em tested the support; the sheet stayed on it."
        :after #("card-thread")
        :pattern "test the support with ?thing")
      (Beat "card-end" "finish-support" nell.id
        "Nell leans close to see the bow without lifting the sheet. The card holds it open on the box, and the flowers make a bright patch against the plain fold. Ivo says the roof has done its job. Nell gives him a quiet smile. ‘Good,’ she says. ‘Now the flowers have somewhere to sleep.’"
        "The finished sheet remained on the card."
        :after #("card-test")
        :pattern "finish the support with ?thing")

      (Beat "flower-detail" "hear-flowers" nell.id
        "Nell tells you she drew the flowers for the florist. ‘The red one is meant to be an apple blossom,’ she says. ‘Ivo says it looks like a star with a cold.’ Ivo says a star with a cold is still worth looking at. Nell agrees and adds that she left the outer parts of the flowers large so they can be seen from a little way off."
        "Nell described her flower drawing."
        :pattern "ask ?thing about the flowers")
      (Beat "time-detail" "hear-time" em.id
        "Em glances toward the street and says they have work later, but there is time to finish this first. ‘I would rather give it a proper minute than hurry Ivo through it,’ they say. Their bright voice drops as they add, ‘And I would rather not have Nell's flowers go down the street without Nell.’ Ivo grins at the thought."
        "Em explained why they are not hurrying Ivo."
        :pattern "ask ?thing about the time")
      (Beat "slip-detail" "hear-slip" ivo.id
        "Ivo shows you how he held the ribbon between his thumb and finger. ‘I thought the little end would go straight through,’ he says. ‘I didn't think the rest would catch.’ He remembers the sheet sliding off the box and the sound of its edge on the curb. He makes the sound again with his palm against his trouser leg."
        "Ivo described his mistaken pull."
        :after #("slip")
        :pattern "ask ?thing about the slip")
      (Beat "ribbon-detail" "hear-ribbon" nell.id
        "Nell spreads two fingers to show the width of the ribbon. She wants a bow through the slit, not a tight knot that pulls the paper out of shape. ‘A long loop and a short loop are fine,’ she says. ‘The flowers aren't all the same size either.’ Ivo asks whether a very long loop would count as another flower."
        "Nell described the bow she wants."
        :pattern "ask ?thing about the bow")
      (Beat "hands-detail" "hear-hands" em.id
        "Em holds their hands apart to show how a person can support both edges of the sheet. ‘If the middle bends, move your hands a little farther out,’ they say. Ivo tries the grip in the air and makes his fingers into a pair of very wide beaks. Em gives him a quick smile but keeps their own hands steady."
        "Em showed a grip for the sheet."
        :pattern "ask ?thing about holding paper")
      (Beat "card-detail" "hear-card" ivo.id
        "Ivo folds an imaginary card in the air. ‘A roof,’ he says, ‘but low enough that it won't fall over.’ He makes the sides too upright at first, then widens them when Em gives him a look. ‘A roof for a very small, very wide house.’ Nell says the imaginary house would be an excellent home for a ribbon."
        "Ivo described the shape he wants to make."
        :pattern "ask ?thing about the card")
      (Beat "street-detail" "hear-street" nell.id
        "Nell points along Church Spinney. She was passing Em's home with the flower sheet when Ivo noticed the empty slit. ‘I thought I could fit the ribbon as I walked,’ she says. ‘Then I saw how much the paper moved.’ She laughs softly at her own idea. Em says the breeze has a way of joining in."
        "Nell recalled stopping on Church Spinney."
        :pattern "ask ?thing about stopping")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {em.id road.id ivo.id road.id nell.id road.id}
    :props {box road.id curb road.id sheet box ribbon box card nell.id}
    :local {
      box (Entity "feature" "the flower box" #("box")
            "A low box with a flat top, brought outside with the flower sheet.")
      curb (Entity "feature" "the curb" #("curb")
             "The low curb at the edge of Church Spinney.")
      sheet (Entity "feature" "the flower sheet" #("sheet" "flower sheet")
              "A paper sheet with large drawn flowers and a small slit for a ribbon.")
      ribbon (Entity "feature" "the flower ribbon" #("ribbon" "flower ribbon")
               "A length of ribbon for the slit in Nell's flower sheet.")
      card (Entity "feature" "the spare card" #("card" "spare card")
             "A piece of plain card, broad enough to fold into a low support.")}
    :fixtures [box curb sheet ribbon card]
    :open-holders {box "on" curb "on" card "on" sheet "in"}
    :aliases {em.id #("em") ivo.id #("ivo") nell.id #("nell")}
    :answers {
      "where is the flower sheet" sheet-place
      "where is the flower ribbon" ribbon-place
      "where is the spare card" card-place
      "what is the plan" plan-state
      "what happened to the ribbon" ribbon-state
      "what happened when ivo pulled" slip-state
      "what happened to the support" support-state}
    :village v))

(setv common
  #("notice the ribbon with em"
    "where is the flower sheet"
    "try the ribbon with ivo"
    "where is the flower sheet"
    "compare the ways with em"))

(setv turns
  #("choose turns with em"
    "where is the flower sheet"
    "raise the sheet with em"
    "where is the flower sheet"
    "thread the ribbon with ivo"
    "where is the flower sheet"
    "change hands with ivo"
    "where is the flower sheet"
    "tie the ribbon with em"
    "where is the flower sheet"
    "finish the turns with nell"))

(setv support
  #("choose the card with ivo"
    "where is the flower sheet"
    "fold the support with ivo"
    "where is the flower sheet"
    "seat the sheet with em"
    "where is the flower sheet"
    "weave the ribbon with ivo"
    "where is the flower sheet"
    "test the support with em"
    "finish the support with nell"))

(setv walkthroughs
  {"turn-end" (+ common turns)
   "card-end" (+ common support)})

(setv optional-walkthroughs
  {"turn-end"
   (+ common
      #("ask nell about the flowers"
        "ask em about the time"
        "ask ivo about the slip"
        "ask nell about the bow"
        "ask em about holding paper"
        "ask ivo about the card"
        "ask nell about stopping")
      turns)
   "card-end"
   (+ common
      #("ask nell about stopping"
        "ask ivo about the slip"
        "ask ivo about the card"
        "ask nell about the bow"
        "ask em about holding paper"
        "ask nell about the flowers"
        "ask em about the time")
      support)})
