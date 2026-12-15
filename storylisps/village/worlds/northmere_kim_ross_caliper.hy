"A small wheel, a very large reading, and two ways to keep the joke."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      caliper (v.fact "kim-ross-caliper")
      kim (v.fact "kim-ross")
      aled (v.fact "aled-pond")
      luka (v.fact "luka-pond")
      home (v.fact "northmere-29-northmere-lane")
      lane (v.fact "northmere-lane"))

(assert (and (= (caliper.attribute "base") "steel")
             (= (caliper.one "owner") kim.id)))
(assert (and (caliper.allowed? "lend" kim.id)
             (caliper.allowed? "shift" kim.id)))
(assert (and (= (get kim.fields "pronouns") "they")
             (= (get aled.fields "pronouns") "he")
             (= (get luka.fields "pronouns") "he")
             (in luka.id (aled.targets "child"))))
(assert (= (get home.fields "access") "family"))
(assert (in "mirror-turn" (lane.targets "joins")))

(setv entry-room lane.id
      anchor-facts #("kim-ross-caliper" "kim-ross" "aled-pond" "luka-pond"
                     "northmere-29-northmere-lane" "northmere-lane")
      tray "ross-joke-tray"
      board "ross-joke-board"
      wheel "ross-joke-wheel"
      strip "ross-joke-strip"
      reference "ross-joke-reference"
      card "ross-joke-card"
      scissors "ross-joke-scissors"
      notch "ross-joke-notch"
      scrap "ross-joke-scrap")

(defn wheel-place [w]
  (at-item w wheel))

(defn caliper-place [w]
  (at-item w caliper.id))

(defn card-place [w]
  (at-item w card))

(defn strip-place [w]
  (at-item w strip))

(defn reading-state [w]
  (cond
    (in "measure-again" w.story)
      "You matched the wheel with Kim's caliper and checked the gap against the reference for twenty millimetres. The joke strip's twenty centimetres was not a real measurement."
    (in "compare-reference" w.story)
      "The wheel matches the twenty millimetre reference. Aled's twenty centimetres came from the joke strip, not from a change in the wheel."
    (in "repeat-reading" w.story)
      "You repeated Aled's reading: the little wheel appears to be twenty centimetres across on the joke strip."
    True
      "Aled has just called the little wheel twenty centimetres across. Nobody has checked his reading yet."))

(defn making-state [w]
  (cond
    (in "mount-strip" w.story)
      "The joke strip is on the card on the board. The small wheel and the big number can be compared."
    (in "slide-card" w.story)
      "The card is on the board. The joke strip has not been placed on it yet."
    (in "cut-notch" w.story)
      "The card has a notch cut for the wheel. The cut piece is on the tray."
    (in "choose-gauge" w.story)
      "You chose a useful notch, but the card has not been cut yet."
    (in "choose-display" w.story)
      "You chose a joke display, but the card has not been moved yet."
    True
      "The card is still plain. No one has chosen what to make with it."))

(defn joke-state [w]
  (cond
    (in "confess" w.story)
      "Luka made the joke strip. Its marks are much too close together for the centimetres written beside them."
    (in "repeat-reading" w.story)
      "The same little wheel gives the same enormous reading on the strip. Luka has not yet explained the marks."
    True
      "Luka is waiting to see what you make of Aled's reading."))

(setv story-type
  (connected-story
    "Kim and the Twenty Centimetre Wheel"
    lane.id
    "‘Twenty centimetres!’ Aled says, looking at a wooden wheel small enough to hide in his hand. Luka presses his lips together. Kim holds their blue steel caliper over a tray on Northmere Lane, while a narrow paper ruler lies beside the wheel. Aled looks from the paper to you. ‘I haven't grown smaller since breakfast, have I?’"
    "Find out why the wheel seems so large, then help make either a useful gauge or a display of the joke."
    {"gauge-end" #("wheel-gauge" "The card with the notch stays on the tray, ready to help Kim compare another small wheel.")
     "display-end" #("wheel-joke" "The joke strip and its little wheel stay together on the board.")}

    #(
      (Beat "notice" "notice-surprise" luka.id
        "Luka makes a small sound behind his hand. ‘Don't tell him yet,’ he says, then notices that Aled is looking straight at him. Aled gives him a questioning look. The wooden wheel rests on a tray in the soft light, with a paper ruler beside it. Kim keeps the caliper in their hand and waits for you to have a closer look."
        "Luka wants the surprising reading to have a little more time."
        :pattern "notice the surprise with ?thing")

      (Beat "repeat-reading" "repeat-reading" kim.id
        "You ask Kim to hold the caliper against the wheel again. They set its rounded ends against the two sides, then carry the gap to the paper ruler without changing it. You read the number at the far end: twenty centimetres. The wheel still fits in your palm. Kim's quick smile appears. ‘Well, we can get the same answer twice.’"
        "The same gap gives the same absurd reading on the paper strip."
        :after #("notice") :pattern "repeat the reading with ?thing")

      (Beat "admit-reading" "admit-reading" aled.id
        "Aled leans close to the strip. ‘I saw the twenty and said it out loud. I didn't stop to think how far twenty centimetres ought to reach.’ He spreads his hands much farther apart than the wheel. ‘That's my mistake.’ Luka's shoulders rise as he tries not to laugh. Aled gives him a quiet look, more curious than cross."
        "Aled admits that he trusted the number before thinking about its size."
        :after #("repeat-reading") :pattern "hear the mistake from ?thing")

      (Beat "confess" "confess-joke" luka.id
        "Luka can hold it in no longer. ‘I made the ruler! I wanted Dad to say a big number for a little thing.’ The marks on his paper are close together, one for each of the millimetres on it, but he has written centimetres beside them. Aled laughs at last. ‘You got me. Now let's see what a proper comparison tells us.’"
        "Luka explains how he made the false centimetre marks."
        :after #("admit-reading") :pattern "hear the secret from ?thing")

      (Beat "compare-reference" "compare-reference" aled.id
        "You lift the little wheel from the tray and set it on the reference card. Its two sides meet the card's marks for twenty millimetres. Aled brings a finger close to each edge without covering either mark. ‘There. Two centimetres, not twenty.’ Luka bends down beside him. His smile remains, but now he studies the distance between the marks."
        "The wheel was placed on the reference for twenty millimetres."
        :after #("confess") :reveal #(#(wheel reference))
        :pattern "compare the wheel with ?thing")

      (Beat "lend-caliper" "lend-caliper" kim.id
        "Kim offers you the caliper, handles first. ‘It's mine, and you may use it for this,’ they say. The small steel pair feels cool and light in your hand. ‘Keep the ends against opposite sides of the wheel, then bring the gap to the reference. You don't need to press hard.’ Kim lets go so you can try it yourself."
        "Kim lent their caliper to the visitor."
        :after #("compare-reference") :reveal #(#(caliper.id "pack"))
        :pattern "borrow the caliper from ?thing")

      (Beat "measure-again" "measure-again" kim.id
        "You set the caliper against the wheel, lift it carefully, and lay its gap beside the reference marks. The ends reach from zero to twenty millimetres. Kim watches your hands. ‘That's the same gap I had,’ they say. Luka looks back at his own closely spaced marks. ‘My ruler didn't make the wheel bigger. It made the number bigger.’"
        "The visitor checked the caliper gap against the reference."
        :after #("lend-caliper") :carry #(caliper.id)
        :pattern "measure the gap with ?thing")

      (Beat "discuss-making" "discuss-making" luka.id
        "Luka turns a plain card over on the tray. ‘Can the joke stay out where people can see it?’ Kim has another idea: cut a small notch in the card to compare the width of a wheel. Aled likes both. ‘One would make me laugh again. The other might save Kim a measurement.’ He leaves the decision to you; nothing has been moved."
        "Luka wants a display; Kim would also use a gauge with a notch."
        :after #("measure-again") :pattern "weigh the two ideas with ?thing")

      (Beat "return-caliper" "return-caliper" kim.id
        "You pass the caliper back to Kim. They close its two arms and hold it by the firm grip. ‘Thank you. I can put it back on its hook at home later.’ The wheel remains on the reference card, and the plain card is still on the tray. Luka points first at the board, then at the card, waiting for your decision."
        "The visitor returned the caliper to Kim."
        :after #("discuss-making") :carry #(caliper.id)
        :reveal #(#(caliper.id kim.id))
        :pattern "return the caliper to ?thing")

      (Beat "choose-gauge" "choose-gauge" kim.id
        "‘Let's make the notch,’ you say. Kim nods and points to the edge of the plain card. ‘A small opening there could show whether another wheel is about the same width.’ Luka asks whether the joke strip can stay nearby. ‘Of course,’ says Kim. The card is still uncut; your choice has not moved the wheel or the strip."
        "The visitor chose a gauge with a notch, without moving anything."
        :after #("return-caliper") :group "card-choice"
        :pattern "choose the gauge with ?thing")

      (Beat "cut-notch" "cut-notch" kim.id
        "You take the scissors from the tray and cut a small notch in the edge of the card, using the reference marks to judge its width. A little piece of card drops onto the tray. Kim steadies the card while you cut, then takes their hand away. The wheel remains on the reference; the new opening is visible in the card."
        "The visitor cut a notch and left the small scrap on the tray."
        :after #("choose-gauge") :reveal #(#(notch card) #(scrap tray))
        :pattern "cut the notch with ?thing")

      (Beat "fit-wheel" "fit-wheel" kim.id
        "You lift the wheel from the reference and set it against the notch in the card. The opening is just wide enough for the wheel to meet both sides. Kim crouches for a better view. ‘That will do for a quick comparison,’ they say. Aled watches the small wheel fit and keeps his hands well apart in a silent twenty centimetres."
        "The wheel was set against the notch on the card."
        :after #("cut-notch") :reveal #(#(wheel card))
        :pattern "fit the wheel with ?thing")

      (Beat "clear-notch" "clear-notch" luka.id
        "Luka asks to see the cut without the wheel in front of it. You lift the wheel back onto the tray. He traces the air beside the empty notch with one finger, then holds his finger beside a mark on his joke ruler. ‘Mine are so close that a lot of them fit in there.’ Kim smiles at his comparison."
        "The wheel was returned to the tray, leaving the notch visible."
        :after #("fit-wheel") :reveal #(#(wheel tray))
        :pattern "show the empty notch to ?thing")

      (Beat "gauge-end" "finish-gauge" kim.id
        "Kim picks up another small piece of wood from beside the tray and holds it near the notch without claiming it is a wheel. ‘I can use this as a quick check before I measure properly,’ they say. Luka holds up the joke ruler for Aled, who makes his hands very, very wide again. The card with the notch remains on the tray."
        "The card with the notch remains available as a quick gauge."
        :after #("clear-notch") :pattern "finish the gauge with ?thing")

      (Beat "choose-display" "choose-display" luka.id
        "‘Let's show the joke,’ you say. Luka's face lights up. He points to the board and suggests putting the paper ruler where everyone can see its tiny marks. Kim agrees to leave the card plain for the display. Aled asks for the little wheel beside it, so the enormous number has something to be enormous about. Nothing has moved yet."
        "The visitor chose a display, without moving anything."
        :after #("return-caliper") :group "card-choice"
        :pattern "choose the display with ?thing")

      (Beat "slide-card" "slide-card" luka.id
        "You lift the plain card from the tray and set it on the board. Luka holds one corner until it lies flat, then lets go. The board gives the pale card a dark edge, and there is room beside it for the wheel. The joke strip remains on the tray for now. ‘It looks ready for a very important number,’ Aled says."
        "The plain card was moved from the tray to the board."
        :after #("choose-display") :reveal #(#(card board))
        :pattern "set the display card with ?thing")

      (Beat "mount-strip" "mount-strip" luka.id
        "You place Luka's joke ruler across the card on the board. He presses it flat and points to the twenty centimetre mark, only two centimetres from zero. ‘There! Now the number can stay big.’ The strip rests on the card without hiding the space beside it. Kim looks from the close marks to Luka and gives a quick smile."
        "The joke strip was placed on the display card."
        :after #("slide-card") :reveal #(#(strip card))
        :pattern "mount the joke with ?thing")

      (Beat "place-wheel" "place-wheel" aled.id
        "You move the little wheel from the reference card to the board, beside the display. Aled holds his hands far apart on either side of it. ‘This is how large I thought it was, for about a second.’ Luka laughs so hard that he has to lean on the tray. The wheel and the misleading strip can now be seen together."
        "The wheel was moved beside the joke strip on the card."
        :after #("mount-strip") :reveal #(#(wheel board))
        :pattern "set the little wheel beside ?thing")

      (Beat "display-end" "finish-display" luka.id
        "Luka points at the wheel and invites Aled to read the strip one more time. ‘Twenty centimetres,’ Aled says in his quietest voice, then adds, ‘on Luka's ruler.’ Kim stands beside the board with their caliper in hand. The little wheel stays beside the card, and the joke strip stays across it for someone else to puzzle over."
        "The wheel and joke strip remain together on the board."
        :after #("place-wheel") :pattern "finish the display with ?thing")

      (Beat "steel-story" "tell-steel" kim.id
        "Kim turns the caliper so the soft light falls on its blue steel. ‘It's small enough for my hand, and the ends are round,’ they say. ‘I use it to compare a gap, then check that gap against a measure. At home I keep it on a hook.’ They sound pleased to have an audience for a tool they know well."
        "Kim explained the caliper and its usual place at home."
        :pattern "ask ?thing about the caliper")

      (Beat "aled-memory" "tell-memory" aled.id
        "‘I saw the twenty before I looked properly at the wheel,’ Aled says. He makes a small circle with his fingers. ‘Then I heard myself say centimetres and still didn't stop. Luka had arranged the marks to catch exactly that sort of hurry.’ He smiles at his son. ‘I think I'll give his next ruler a longer look.’"
        "Aled describes the order in which he noticed the number and the wheel."
        :after #("confess") :pattern "ask ?thing what he noticed")

      (Beat "luka-marks" "tell-marks" luka.id
        "Luka shows you the space between his finger and thumb. ‘I put the marks close together and wrote the big name beside them. I thought Dad would see it at once.’ He looks at Aled and adds, ‘I'm glad you had a laugh.’ Aled says he is glad too, though he intends to read the next strip more carefully."
        "Luka explains what he intended and how Aled reacted."
        :after #("confess") :pattern "ask ?thing about the marks")
      )

    :rooms [lane.id home.id]
    :closed [home.id]
    :cast {kim.id lane.id aled.id lane.id luka.id lane.id}
    :props {caliper.id kim.id
            tray lane.id board lane.id
            wheel tray strip tray reference tray card tray scissors tray
            notch None scrap None}
    :local {tray (Entity "feature" "the small tray" #("tray")
                         "A small tray with room for the wheel and cards.")
            board (Entity "feature" "the dark board" #("board")
                          "A dark board beside the tray.")
            wheel (Entity "feature" "the wooden wheel" #("wheel")
                          "A little wooden wheel, about the width of a finger.")
            strip (Entity "feature" "the joke ruler" #("joke ruler" "paper ruler")
                          "A paper strip with closely spaced marks and centimetre numbers.")
            reference (Entity "feature" "the reference card" #("reference card" "reference")
                              "A card with a clearly marked distance of twenty millimetres.")
            card (Entity "feature" "the plain card" #("plain card" "card")
                         "A small card for a gauge or a display.")
            scissors (Entity "feature" "the scissors" #("scissors")
                             "A pair of scissors for cutting card.")
            notch (Entity "feature" "the card notch" #("notch")
                          "A small notch cut in the edge of the card.")
            scrap (Entity "feature" "the card scrap" #("scrap")
                          "The small piece cut from the card.")}
    :fixtures [tray board wheel strip reference card scissors notch scrap]
    :open-holders {tray "on" board "on" reference "on" card "on"}
    :aliases {kim.id #("kim") aled.id #("aled") luka.id #("luka")
              caliper.id #("caliper")}
    :answers {"where is the wheel" wheel-place
              "where is the caliper" caliper-place
              "where is the card" card-place
              "where is the joke ruler" strip-place
              "what did aled read" reading-state
              "what has been made" making-state
              "what did luka do" joke-state}
    :village v))

(setv common
  #("notice the surprise with luka"
    "repeat the reading with kim"
    "hear the mistake from aled"
    "hear the secret from luka"
    "compare the wheel with aled"
    "borrow the caliper from kim"
    "measure the gap with kim"
    "weigh the two ideas with luka"
    "return the caliper to kim"))

(setv walkthroughs
  {"gauge-end"
    (+ common #("choose the gauge with kim"
                "cut the notch with kim"
                "fit the wheel with kim"
                "show the empty notch to luka"
                "finish the gauge with kim"))
   "display-end"
    (+ common #("choose the display with luka"
                "set the display card with luka"
                "mount the joke with luka"
                "set the little wheel beside aled"
                "finish the display with luka"))})

(setv optional-common
  #("notice the surprise with luka"
    "ask kim about the caliper"
    "repeat the reading with kim"
    "hear the mistake from aled"
    "hear the secret from luka"
    "ask aled what he noticed"
    "ask luka about the marks"
    "compare the wheel with aled"
    "borrow the caliper from kim"
    "measure the gap with kim"
    "weigh the two ideas with luka"
    "return the caliper to kim"))

(setv optional-walkthroughs
  {"gauge-end"
    (+ optional-common #("choose the gauge with kim"
                         "cut the notch with kim"
                         "fit the wheel with kim"
                         "show the empty notch to luka"
                         "finish the gauge with kim"))
   "display-end"
    (+ optional-common #("choose the display with luka"
                         "set the display card with luka"
                         "mount the joke with luka"
                         "set the little wheel beside aled"
                         "finish the display with luka"))})
