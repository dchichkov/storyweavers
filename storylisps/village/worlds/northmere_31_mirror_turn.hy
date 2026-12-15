"An uncovered slip on Mirror Turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "northmere-31-mirror-turn")
      street (v.fact "mirror-turn")
      gita (v.fact "gita-sen")
      kim (v.fact "kim-ross")
      celia (v.fact "celia-cruz")
      hut (v.fact "basin-sports-hut")
      table "mirror-incident-table"
      slip "mirror-incident-slip"
      parcel "mirror-incident-parcel"
      card "mirror-incident-card")

(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (in kim.id (gita.targets "neighbor")))
(assert (and (= (get gita.fields "pronouns") "she")
             (= (get kim.fields "pronouns") "they")))
(assert (hut.allowed? "manage" celia.id))

(setv entry-room street.id
      anchor-facts #("northmere-31-mirror-turn" "mirror-turn" "gita-sen"
                     "kim-ross" "celia-cruz" "basin-sports-hut"))

(defn slip-place [w]
  (cond
    (in "cover-slip" w.story)
      "Gita has the slip in her hand. Its writing is no longer visible."
    (in "loose-slip" w.story)
      "The slip is open on the street table. Its writing is visible for the moment."
    True
      "Gita has a folded slip, but its writing is not visible."))

(defn parcel-place [w] (at-item w parcel))

(defn parcel-plan [w]
  (cond
    (in "hand-parcel" w.story)
      "Gita handed the parcel to Celia, who has it now."
    (in "table-parcel" w.story)
      "Gita placed the parcel on the street table for Celia to collect."
    (in "choose-hand" w.story)
      "Gita chose to hand the parcel to Celia, but has not handed it over yet."
    (in "choose-table" w.story)
      "Gita chose the street table, but has not put the parcel there yet."
    True
      "Gita has not yet chosen how Celia will receive the parcel."))

(defn card-state [w]
  (if (in "write-card" w.story)
    "A card on the street table says for Celia. It does not name the present or its receiver."
    "There is no message card on the table."))

(defn kim-state [w]
  (cond
    (in "quiet-call" w.story)
      "Kim tried a call without the private detail. They know Celia is wanted, not what is in the parcel."
    (in "loose-slip" w.story)
      "Kim called for Celia and set the slip down without reading its open side. They do not know what is in the parcel."
    True
      "Kim wants to help Gita reach Celia. They do not know what is in the parcel."))

(defn clue-state [w]
  (cond
    (in "read-slip" w.story)
      "You saw Gita's writing: a blue scarf is a present for Kim. The slip was open briefly."
    (in "cover-slip" w.story)
      "The writing was covered before you read it. Gita has kept the detail to herself."
    (in "loose-slip" w.story)
      "The slip is open on the table. You can read it before Gita takes it back."
    True
      "The slip is folded. You have not seen its writing."))

(setv story-type
  (connected-story
    "The Slip at Gita's Gate"
    street.id
    "A folded slip slides across the street table outside 31 Mirror Turn. Gita catches one corner with her finger. ‘Kim, wait! Don't call that out!’ Kim has already drawn a breath. Celia stands a few steps away, ready to walk toward the sports hut. Gita holds a cloth parcel and looks from the slip to Kim with a quick, worried smile."
    "Help Gita get her parcel to Celia without making its private detail a public call."
    {"hand-end" #("parcel-with-celia" "Celia carries the parcel toward the hut; Gita's slip stays in her hand.")
     "table-end" #("parcel-on-table" "The parcel and its short message remain on the street table for Celia.")}
    #(
      (Beat "catch-gita" "catch-gita" gita.id
        "You catch Gita's eye before Kim calls. She keeps one finger on the folded slip and lowers her voice. ‘Celia said she'd take a parcel to the hut for me. Kim wants to help, but the words on this slip aren't for the street.’ The cloth parcel is tucked under Gita's arm. Kim waits, mouth still open, while Celia turns back."
        "Gita stopped the call and explained that the slip is private."
        :pattern "catch ?thing before the call")

      (Beat "hear-kim" "hear-kim" kim.id
        "‘I thought Celia hadn't heard,’ Kim says. ‘I can call louder than this clock can tick.’ They smile at Gita, then see her face. Celia is near enough to hear an ordinary voice, but a cart is coming round the bend. Kim offers to hold the folded slip while Gita gets a better grip on the parcel. Gita lets them take it."
        "Kim offered to hold the folded slip while Gita adjusted her grip."
        :after #("catch-gita")
        :pattern "hear ?thing out")

      (Beat "loose-slip" "loose-slip" kim.id
        "The cart rattles past. Kim calls, ‘Celia, Gita wants you!’ and puts the slip on the table so it won't blow away. They turn toward Celia before noticing that the fold has opened. Writing faces up. Gita reaches for it, but the cart has made enough noise that she doesn't hear Kim's quick apology. The parcel remains under her arm."
        "Kim's mistake left the private slip open on the table."
        :after #("hear-kim")
        :reveal #(#(slip table))
        :pattern "watch the call with ?thing")

      (Beat "read-slip" "read-slip" slip
        "You bend close enough to read Gita's small hand. The slip says that the cloth parcel holds a blue scarf, a present for Kim. A second line asks Celia to keep it at the hut until Gita comes for it. Kim is still looking toward Celia. Gita reaches across the table; there is only a moment before she takes the slip back."
        "You read the private writing while the slip was open."
        :after #("loose-slip")
        :pattern "read the writing on ?thing")

      (Beat "cover-slip" "cover-slip" gita.id
        "You point to the open fold rather than reading it aloud. ‘Oh!’ Gita catches the slip, folds it with the writing inside and keeps it in her hand. Kim looks back just as the paper disappears. ‘I thought it was shut,’ they say. Gita lets out a breath. ‘I know. Let's find a way that doesn't need a call across the street.’"
        "Gita folded the slip and took it back."
        :after #("loose-slip")
        :reveal #(#(slip gita.id))
        :pattern "point out the slip to ?thing")

      (Beat "ask-celia" "ask-celia" celia.id
        "Celia comes the last few steps to the table. ‘I heard my name,’ she says softly. Gita asks whether she can still take a parcel to the sports hut. Celia says yes; she is going that way and can keep it there for Gita. She does not ask what is inside. Kim moves aside to give the cart room at the bend."
        "Celia agreed to take a parcel to the hut for Gita."
        :after #("cover-slip")
        :pattern "ask ?thing about the hut")

      (Beat "quiet-call" "quiet-call" kim.id
        "Kim tries the words again, this time at the volume they would use beside a table. ‘Celia, Gita has something for you to take.’ Celia hears every word and raises a hand. Kim laughs at the little test. ‘No need to tell the whole street, then.’ Gita smiles too, though she keeps the folded slip in her hand."
        "Kim found that a quiet call reached Celia without naming the present."
        :after #("ask-celia")
        :pattern "try a quiet call with ?thing")

      (Beat "discuss-route" "discuss-route" gita.id
        "Gita weighs the parcel in one hand. ‘I can hand it to Celia now. Or I can leave it on this table with a short card, and she can collect it when she's ready to go.’ Celia has a few things to settle before she leaves. Kim offers to keep the table clear. Gita looks to you. ‘Which would you rather help me do?’"
        "Gita offered a handover or a table pickup."
        :after #("quiet-call")
        :pattern "weigh the two plans with ?thing")

      (Beat "choose-hand" "choose-hand" gita.id
        "You suggest handing the parcel straight to Celia. ‘That would be quick,’ Gita says. Celia comes closer and makes room in her arms. Kim turns the table a little so nobody has to reach across it. Gita still holds the parcel; she waits for Celia to say she is ready before passing anything over. The folded slip stays in her other hand."
        "Gita chose a handover; the parcel is still with her."
        :after #("discuss-route")
        :group "parcel-choice"
        :pattern "choose the handover with ?thing")

      (Beat "hand-parcel" "hand-parcel" celia.id
        "‘Ready,’ Celia says. You steady the near edge of the table as Gita passes the cloth parcel into Celia's arms. The parcel makes a soft sound against Celia's coat. She holds it close, without opening it. ‘I'll take it in with me,’ she says. Gita keeps the slip folded. Kim sees a parcel change hands, but hears no name for what is inside."
        "Gita handed the parcel to Celia."
        :after #("choose-hand")
        :reveal #(#(parcel celia.id))
        :pattern "ask ?thing to carry the parcel")

      (Beat "settle-hand" "settle-hand" celia.id
        "Celia shifts the parcel against her arm and tries the latch of her satchel with her free hand. ‘I'll carry it as it is,’ she says. ‘There's no room in here without pressing it.’ Gita asks her to keep it at the hut until she comes. Celia nods. The table is clear, and Kim has stopped trying to make a louder call."
        "Celia arranged to carry the parcel without opening it."
        :after #("hand-parcel")
        :pattern "settle the carry with ?thing")

      (Beat "hand-end" "hand-end" gita.id
        "Gita steps back to let Celia pass the table. ‘I'll come for it later,’ she says. Celia starts toward the hut with the parcel in her arms, and Kim falls into step beside her. Gita watches them go, then tucks the folded slip into her pocket. Her quick smile is back. ‘That was nearly a very different surprise.’"
        "Celia left with the parcel while Gita kept the slip."
        :after #("settle-hand")
        :pattern "finish the handover with ?thing")

      (Beat "choose-table" "choose-table" gita.id
        "You suggest leaving the parcel on the table for Celia. Gita considers the clear space. ‘Then she can collect it when she's ready, and I don't have to keep her standing here.’ Celia agrees to come back to the table before she goes to the hut. Gita points to the place she has in mind. The parcel remains under her arm for now."
        "Gita chose a table pickup; she still holds the parcel."
        :after #("discuss-route")
        :group "parcel-choice"
        :pattern "choose the table pickup with ?thing")

      (Beat "table-parcel" "table-parcel" gita.id
        "You hold the table steady while Gita sets the cloth parcel in the middle. She turns it so the fold in the cloth is underneath, then takes her hands away. ‘It won't roll off there,’ she says. Celia can collect it when she is ready. Kim sees the parcel on the table, but the cloth gives them no view of its contents."
        "Gita placed the parcel on the street table."
        :after #("choose-table")
        :reveal #(#(parcel table))
        :pattern "set the parcel on the table with ?thing")

      (Beat "write-card" "write-card" celia.id
        "Celia finds a blank card and writes two words: ‘For Celia.’ You hold the card while she checks that the writing can be read from the other side of the table. She lays it beside the parcel, not on top of the folded cloth. ‘That's enough for me to know which thing to take,’ she says. The card says nothing about the present."
        "Celia placed a short, plain card beside the parcel."
        :after #("table-parcel")
        :reveal #(#(card table))
        :pattern "make a short card with ?thing")

      (Beat "table-end" "table-end" celia.id
        "Celia steps away to finish what she was doing before her walk to the hut. ‘I'll come back for it,’ she tells Gita. The parcel and card remain on the table, where Kim can see them without learning what is wrapped inside. Gita folds the slip once more and puts it in her pocket. ‘Two words did the work,’ she says."
        "The parcel and plain card remain on the table for Celia."
        :after #("write-card")
        :pattern "finish the table pickup with ?thing")

      (Beat "private-wish" "private-wish" gita.id
        "Gita speaks quietly enough that Kim cannot hear the words. ‘The parcel is a present for Kim. I'd like to give it to them myself, when I'm ready.’ She taps the folded slip without opening it. ‘Celia only needs to know where to keep the parcel for me.’ Gita's voice is warm again, but she does not offer to show you the writing."
        "Gita explained why she wants to give Kim the present herself."
        :after #("cover-slip")
        :pattern "ask ?thing about the surprise")

      (Beat "kim-mistake" "kim-mistake" kim.id
        "‘I put the slip down with the fold open,’ Kim says. ‘I was looking at Celia, not the paper. I thought the table would hold it for a moment.’ They rub a thumb along the edge of the table. ‘Next time I'll ask what Gita wants me to say before I call.’ Their voice sounds sorry, but they manage a small smile."
        "Kim described the mistake without claiming to have read the slip."
        :after #("loose-slip")
        :pattern "hear what happened from ?thing")

      (Beat "celia-hut" "celia-hut" celia.id
        "Celia points along Mirror Turn toward the sports hut. ‘I help look after the place,’ she says. ‘Gita can ask me for her parcel there when she wants it back.’ She does not need the writing on the slip to do that. She folds her arms against the mild air and watches a leaf turn slowly beside the curb."
        "Celia explained how Gita can ask for the parcel at the hut."
        :after #("ask-celia")
        :pattern "ask ?thing where gita can collect it")

      (Beat "check-table" "check-table" table
        "You press a hand on the street table. It stands level on the paving, with room in the middle for a small parcel and a card beside it. Kim watches your test. ‘It held the slip too,’ they say, ‘just not folded.’ A leaf catches against one leg. There is no need to move anything to see that the surface is steady."
        "You tested the table without moving anything on it."
        :pattern "test the surface of ?thing")

      (Beat "kim-words" "kim-words" kim.id
        "Kim repeats the quiet call under their breath, counting its words on their fingers. ‘Celia, Gita has something for you to take.’ They stop at the end and nod. ‘That tells her enough to come over. It doesn't say what the something is.’ A smile pulls at one corner of their mouth. ‘And I didn't have to shout it at the cart.’"
        "Kim picked out the useful words in the quiet call."
        :after #("quiet-call")
        :pattern "count the useful words with ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {gita.id street.id kim.id street.id celia.id street.id}
    :props {table street.id slip None parcel gita.id card None}
    :local {
      table (Entity "feature" "street table" #("table")
        "A small table stands on the paving. Its top is level.")
      slip (Entity "feature" "folded slip" #("slip")
        "Gita's small writing says that a blue scarf is a present for Kim. Celia is to keep the parcel at the hut until Gita comes for it.")
      parcel (Entity "feature" "cloth parcel" #("parcel")
        "A small parcel wrapped in folded cloth.")
      card (Entity "feature" "message card" #("card")
        "The card says: For Celia.")}
    :fixtures [table slip parcel card]
    :open-holders {table "on"}
    :aliases {gita.id #("gita") kim.id #("kim") celia.id #("celia")}
    :answers {
      "where is the folded slip" slip-place
      "where is the parcel" parcel-place
      "what is the parcel plan" parcel-plan
      "what is on the card" card-state
      "what does kim know" kim-state
      "what did i learn from the slip" clue-state}
    :village v))

(setv common
  #("catch gita before the call"
    "hear kim out"
    "watch the call with kim"
    "point out the slip to gita"
    "ask celia about the hut"
    "try a quiet call with kim"
    "weigh the two plans with gita"))

(setv walkthroughs
  {"hand-end"
    (+ common #("choose the handover with gita"
                "ask celia to carry the parcel"
                "settle the carry with celia"
                "finish the handover with gita"))
   "table-end"
    (+ common #("choose the table pickup with gita"
                "set the parcel on the table with gita"
                "make a short card with celia"
                "finish the table pickup with celia"))})

(setv optional-walkthroughs
  {"hand-end"
    #("catch gita before the call"
      "test the surface of table"
      "hear kim out"
      "watch the call with kim"
      "read the writing on slip"
      "hear what happened from kim"
      "point out the slip to gita"
      "ask gita about the surprise"
      "ask celia about the hut"
      "ask celia where gita can collect it"
      "try a quiet call with kim"
      "count the useful words with kim"
      "weigh the two plans with gita"
      "choose the handover with gita"
      "ask celia to carry the parcel"
      "settle the carry with celia"
      "finish the handover with gita")
   "table-end"
    #("catch gita before the call"
      "test the surface of table"
      "hear kim out"
      "watch the call with kim"
      "read the writing on slip"
      "point out the slip to gita"
      "ask celia about the hut"
      "try a quiet call with kim"
      "weigh the two plans with gita"
      "choose the table pickup with gita"
      "set the parcel on the table with gita"
      "make a short card with celia"
      "hear what happened from kim"
      "ask gita about the surprise"
      "ask celia where gita can collect it"
      "count the useful words with kim"
      "finish the table pickup with celia")})
