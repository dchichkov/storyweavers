"A wet card and two sounds on Dove Street."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      jo (v.fact "jo-reed")
      em (v.fact "em-daw")
      nell (v.fact "nell-reed")
      street (v.fact "dove-street")
      home (v.fact "dovecote-21-dove-street")
      hall (v.fact "dove-parish-hall")
      crate "jo-card-crate"
      stand "jo-card-stand"
      card "jo-card-card"
      cup "jo-card-cup"
      stain "jo-card-stain"
      writing "jo-card-writing"
      slip "jo-card-slip")

(assert (and (= (get jo.fields "pronouns") "they")
             (= (get em.fields "pronouns") "they")
             (= (get nell.fields "pronouns") "she")))
(assert (= (street.attribute "access") "open"))
(assert (= (get home.fields "access") "family"))
(assert (in nell.id (jo.targets "parent")))
(assert (hall.allowed? "manage" nell.id))

(setv entry-room street.id
      anchor-facts #("jo-reed" "em-daw" "nell-reed" "dove-street"
                     "dovecote-21-dove-street" "dove-parish-hall"))

(defn card-place [w] (at-item w card))
(defn cup-place [w] (at-item w cup))
(defn slip-place [w] (at-item w slip))

(defn nell-view [w]
  (cond
    (in "show-card" w.story)
      "Nell can see the open card on the stand, including the wet mark and the writing Jo showed her."
    (in "write-slip" w.story)
      "Nell can see the slip on the stand. Jo's card is folded on the crate."
    (in "fold-card" w.story)
      "Jo's card is folded on the crate. There isn't a slip on the stand yet."
    (in "read-card" w.story)
      "The card is open toward Jo and you. Its writing hasn't been shown to Nell."
    True
      "Nell can see the folded card, but not the writing inside it."))

(defn writing-state [w]
  (cond
    (in "fold-card" w.story)
      "Jo's writing is folded inside the card. The wet mark is still on it."
    (in "read-card" w.story)
      "Jo's writing says rain came before a word beginning with b; the rest is under a wet mark."
    (in "spill-tea" w.story)
      "Tea reached the folded card. You haven't read the writing inside."
    True
      "The card is folded, and you haven't read Jo's writing inside."))

(defn em-sound [w]
  (cond
    (in "recall-tap" w.story)
      "Em remembered one earlier tap as well as the later ringing. They aren't sure which sound they first called the bell."
    (in "em-memory" w.story)
      "Em said they remembered the bell before the rain. They haven't yet named an earlier tap."
    True
      "Em hasn't told you which sound they remember."))

(defn promise-state [w]
  (cond
    (in "choose-rain" w.story)
      "Jo agreed that you may show Nell the open card. They chose that after you had read it with their permission."
    (in "choose-tap" w.story)
      "Jo agreed to share the one tap, but not to show Nell the writing inside the card."
    (in "permission" w.story)
      "Jo said you may read the inside with them. Showing it to Nell is still Jo's choice."
    True
      "Jo hasn't yet explained the promise about the inside of the card."))

(defn telling-state [w]
  (cond
    (in "rain-report" w.story)
      "You told Nell about Jo's mark for rain and the partly covered word. She has seen the open card."
    (in "tap-report" w.story)
      "You told Nell about the one earlier tap. She has the slip to read, not Jo's writing."
    (in "choose-rain" w.story)
      "Jo chose to show the card, but you haven't told Nell what the mark means yet."
    (in "choose-tap" w.story)
      "Jo chose to share the earlier tap, but you haven't told Nell about it yet."
    True
      "You haven't chosen which part to tell Nell."))

(setv story-type
  (connected-story
    "Jo's Card and the Two Bell Sounds"
    street.id
    "A card slides across Dove Street, stopping just short of a cup of tea. Jo reaches for it, but a breath of wind lifts one corner. Em says, ‘The bell came first. I'm sure it did.’ Jo shakes their head. Nell is waiting beside a little stand with a blank space for a note about that afternoon. The card is folded."
    "Help Jo and Em work out what their memories and the card can tell Nell."
    {"rain-end" #("card-on-stand"
                  "The open card stays on the stand, where Nell can see Jo's mark and the wet patch.")
     "tap-end" #("slip-on-stand"
                 "The slip stays on the stand. Jo's card remains folded on the crate.")}

    #((Beat "em-memory" "hear-em" em.id
       "Em holds a hand out against the wind. ‘I remember the bell, then rain on my face. I was by the hall and I turned at the sound.’ They want Nell to have that part for her note. Jo opens their mouth, then looks down at the card instead. The corner lifts again, close to the tea."
       "Em remembered a bell before the rain."
       :pattern "ask ?thing what they heard")

      (Beat "catch-card" "catch-card" jo.id
       "You catch the card by its dry corner and lay it on the little crate beside Jo. The folded edge stops lifting. Jo gives you a quick smile. ‘Thank you. Please leave it folded for now.’ Em moves the cup away from the edge of the crate, making a small clear space between the cup and the card."
       "You moved the folded card from the street to the crate."
       :after #("em-memory")
       :reveal #(#(card crate))
       :pattern "catch the card for ?thing")

      (Beat "jo-memory" "hear-jo" jo.id
       "Jo rubs a thumb along the fold without opening it. ‘I remember rain first. I made a little drawing that afternoon, before I forgot.’ Their voice is warm but quiet. ‘Em was there too. We agreed I could decide who reads the inside, because I wrote something else there as well.’ Em nods at the fold."
       "Jo remembered rain first and mentioned an agreement about the card."
       :after #("catch-card")
       :pattern "ask ?thing what they remember")

      (Beat "spill-tea" "watch-spill" em.id
       "Em reaches for the cup, meaning to give Jo more room. The bottom catches on the crate, and the cup tips onto the card. Tea runs along the fold. ‘Oh, I thought I'd moved it far enough,’ Em says. Jo catches their breath. The cup rests against the wet paper, and a brown mark begins to spread."
       "Em's cup tipped onto the card and left a wet mark."
       :after #("jo-memory")
       :reveal #(#(cup card) #(stain card))
       :pattern "watch the cup with ?thing")

      (Beat "lift-cup" "lift-cup" em.id
       "You lift the cup off the paper and set it back on a dry corner of the crate. A little tea remains in it. Em takes a cloth from their pocket and pats the crate, keeping clear of the card. ‘I made it worse by trying to help,’ they say. Jo watches the wet fold without pulling it open."
       "You moved the cup off the card and back onto the crate."
       :after #("spill-tea")
       :reveal #(#(cup crate))
       :pattern "lift the cup for ?thing")

      (Beat "permission" "ask-permission" jo.id
       "Jo turns the card so its fold faces them. ‘Em and I promised that I would choose who reads this side. You can read the little drawing with me.’ They look across at Nell. ‘That doesn't mean I want the whole side shown to her. Let's see what the tea has done first.’ Em waits with their hands away from the paper."
       "Jo allowed you to read the drawing, but reserved the choice of showing Nell."
       :after #("lift-cup")
       :pattern "ask ?thing about the promise")

      (Beat "read-card" "read-card" card
       "With Jo beside you, you open the card toward the two of you. A small clock and the word ‘rain’ are clear. Below them is ‘before b’, with the rest under the brown mark. Jo points to the order of the words. ‘I meant rain before the bell. I can't read all of it now, but I remember making that mark.’"
       "You opened the card; Jo identified the partly covered mark."
       :after #("permission")
       :reveal #(#(writing card))
       :pattern "read the inside of ?thing")

      (Beat "recall-tap" "recall-tap" em.id
       "Em looks at the clock drawing from beside Jo. ‘Wait. There was one tap before the rain. Then the bell rang properly after we got wet.’ They close their eyes for a moment. ‘I called both sounds the bell when I told Nell. I don't know which one I was remembering first.’ Jo traces the dry edge of the drawing."
       "Em remembered an earlier tap and a later ringing."
       :after #("read-card")
       :pattern "ask ?thing about the two sounds")

      (Beat "choose-rain" "choose-rain" jo.id
       "Jo studies the card, then points toward Nell's little stand. ‘Show her this side. I want her to see why I said rain first, even with the word covered.’ They smooth one corner but leave the card on the crate. Em says the earlier tap may still belong in the story; Jo agrees that Nell can hear about that another time."
       "Jo chose to show Nell the card; it is still on the crate."
       :after #("recall-tap") :group "telling-choice"
       :pattern "choose the rain mark with ?thing")

      (Beat "show-card" "show-card" jo.id
       "You lift the open card by its dry edges and set it on the stand, facing Nell. The clock, the word ‘rain’ and the brown mark are visible. Jo steadies the stand while you let go. ‘That's the side I meant,’ they say. Em leans close enough to see the partly covered word without touching the paper."
       "You moved Jo's open card from the crate to the stand."
       :after #("choose-rain")
       :reveal #(#(card stand))
       :pattern "show the card beside ?thing")

      (Beat "rain-report" "tell-rain" nell.id
       "You tell Nell that Jo's mark puts rain before the bell, though tea now covers part of the word. Nell bends toward the card. ‘I can see the order, but I can't read the end,’ she says. Jo tells her they remember writing it. Nell leaves a space beside the card rather than filling in the wet letters herself."
       "You told Nell about Jo's rain mark and the covered word."
       :after #("show-card")
       :pattern "tell ?thing about the rain mark")

      (Beat "rain-end" "finish-rain" nell.id
       "Nell moves the stand a little so its face is out of the breeze; the card stays on it. ‘I'll leave Jo's own mark here while we talk,’ she says. Jo watches the wet patch, then smiles at Em. Em lifts the cup with both hands this time. The clock drawing is still visible beside Nell's blank space."
       "Nell kept Jo's open card visible on the stand."
       :after #("rain-report")
       :pattern "leave the rain mark with ?thing")

      (Beat "choose-tap" "choose-tap" jo.id
       "Jo looks at the inside of the card for another moment. ‘I'd rather keep this side folded. Tell Nell about the one tap Em remembered instead.’ Em nods. ‘One tap, not a whole ringing. I can say that much.’ The card remains open on the crate; Jo has not folded it yet, and the stand is still blank."
       "Jo chose to share the earlier tap without showing Nell the card."
       :after #("recall-tap") :group "telling-choice"
       :pattern "choose the single tap with ?thing")

      (Beat "fold-card" "fold-card" jo.id
       "Jo folds the card along its old line, leaving the writing inside. The wet mark shows near the edge. They set a dry finger on the fold until it stays closed. ‘The other thing I wrote can stay mine,’ they say. Em turns the cup handle away from the card, leaving room on the crate."
       "Jo folded the card and covered the writing."
       :after #("choose-tap")
       :reveal #(#(writing None))
       :pattern "fold the card with ?thing")

      (Beat "write-slip" "write-slip" jo.id
       "Jo writes ‘one tap before rain’ on a fresh slip and gives it to you. You place it on Nell's stand, with the words facing her. Em reads it over your shoulder. ‘That's the small sound I nearly forgot,’ they say. The folded card stays on the crate, with no writing from its inside copied onto the slip."
       "You placed Jo's new slip about the tap on the stand."
       :after #("fold-card")
       :reveal #(#(slip stand))
       :pattern "set the tap slip with ?thing")

      (Beat "tap-report" "tell-tap" nell.id
       "You tell Nell that Em remembers one tap before the rain, and point out Jo's slip. Em adds, ‘There was more ringing later. I don't know which sound I meant at first.’ Nell reads the short line twice. ‘Then I'll call it a tap,’ she says, ‘and leave room for the other sound when we talk.’"
       "You told Nell about the earlier tap and Em's uncertainty."
       :after #("write-slip")
       :pattern "tell ?thing about the single tap")

      (Beat "tap-end" "finish-tap" nell.id
       "Nell leaves the slip on the stand and turns it a little against the breeze. ‘One tap is enough to start us talking,’ she says. Jo rests a hand beside their folded card on the crate. Em takes a careful drink, then grins at Jo. The wet edge of the card is visible, but its writing stays inside."
       "Nell kept the tap slip visible while Jo's card stayed folded."
       :after #("tap-report")
       :pattern "leave the tap slip with ?thing")

      (Beat "em-afternoon" "ask-afternoon" em.id
       "‘I was looking toward the hall that afternoon,’ Em says. ‘Jo was beside me, but I had my back partly turned when the first sound came. I remember looking up because I thought there might be more.’ They make one small tap on the crate with a fingertip, then lift their hand away. ‘That sound was shorter than the ringing I remember.’"
       "Em described where they were and the short sound they recalled."
       :after #("recall-tap")
       :pattern "ask ?thing about that afternoon")

      (Beat "jo-drawing" "ask-drawing" jo.id
       "Jo draws a little circle in the air with one finger. ‘I made the clock small because there wasn't much room. I wasn't reading the exact time. I wanted to remember the order, so I put one word above the other.’ They laugh softly. ‘It seemed clear to me when I made it. The tea didn't ask what I meant.’"
       "Jo explained that the clock drawing marked order, not an exact time."
       :after #("read-card")
       :pattern "ask ?thing about the clock drawing")

      (Beat "nell-stand" "ask-stand" nell.id
       "Nell rests her hand on the stand. ‘I help look after the hall, and I want something here to start a conversation about that afternoon. It doesn't have to be a whole account.’ She looks at Jo and Em. ‘A small true part will do. You can both tell me more when you're ready.’ The blank space faces the street."
       "Nell explained why she wanted a short note on the stand."
       :after #("em-memory")
       :pattern "ask ?thing about the stand")

      (Beat "em-apology" "hear-apology" em.id
       "Em looks at Jo rather than at the cup. ‘I'm sorry I tipped it. I thought I was clearing the space, and I didn't notice the bottom catch.’ Jo gives them a quick smile. ‘I saw it catch. You didn't mean to wet it.’ Em lets out a breath. ‘Next time I'll move the cup before I reach across.’"
       "Em said sorry for the tea and Jo answered."
       :after #("lift-cup")
       :pattern "listen to ?thing about the tea"))

    :rooms [street.id home.id hall.id]
    :closed [home.id]
    :cast {jo.id street.id em.id street.id nell.id street.id}
    :props {crate street.id stand street.id card street.id cup crate
            stain None writing None slip None}
    :local {crate (Entity "feature" "the little crate" #("crate")
                    "A little crate stands beside Jo, with room on top for a card and a cup.")
            stand (Entity "feature" "the little stand" #("stand")
                    "A little stand faces the street, with space for a note.")
            card (Entity "feature" "the card" #("card")
                   "Jo's card has an old fold and a small drawing inside.")
            cup (Entity "feature" "the tea cup" #("cup" "tea")
                  "A cup with a handle and some tea in it.")
            stain (Entity "feature" "the wet mark" #("wet mark" "mark")
                    "A brown mark where tea reached the card.")
            writing (Entity "feature" "the clock drawing" #("drawing" "clock drawing")
                      "Jo's little clock and words mark an order, not an exact time.")
            slip (Entity "feature" "the tap slip" #("slip" "tap slip")
                   "A fresh slip with the words one tap before rain.")}
    :fixtures [crate stand card cup stain writing slip]
    :open-holders {crate "on" stand "on" card "on"}
    :aliases {jo.id #("jo") em.id #("em") nell.id #("nell")}
    :answers {"where is the card" card-place
              "where is the cup" cup-place
              "where is the slip" slip-place
              "what can nell see" nell-view
              "what happened to the writing" writing-state
              "what did em hear" em-sound
              "what was the promise" promise-state
              "what will they tell nell" telling-state}
    :village v))

(setv common
  #("ask em what they heard"
    "where is the card"
    "catch the card for jo"
    "where is the card"
    "ask jo what they remember"
    "where is the cup"
    "watch the cup with em"
    "where is the cup"
    "what happened to the writing"
    "lift the cup for em"
    "where is the cup"
    "ask jo about the promise"
    "what was the promise"
    "read the inside of card"
    "what happened to the writing"
    "ask em about the two sounds"
    "what did em hear"))

(setv rain-route
  #("choose the rain mark with jo"
    "where is the card"
    "show the card beside jo"
    "where is the card"
    "what can nell see"
    "tell nell about the rain mark"
    "leave the rain mark with nell"))

(setv tap-route
  #("choose the single tap with jo"
    "what can nell see"
    "fold the card with jo"
    "what can nell see"
    "where is the slip"
    "set the tap slip with jo"
    "where is the slip"
    "tell nell about the single tap"
    "leave the tap slip with nell"))

(setv walkthroughs
  {"rain-end" (+ common rain-route)
   "tap-end" (+ common tap-route)})

(setv optional-walkthroughs
  {"rain-end" (+ common
                 #("ask em about that afternoon"
                   "ask jo about the clock drawing"
                   "ask nell about the stand"
                   "listen to em about the tea")
                 rain-route)
   "tap-end" (+ common
                #("ask nell about the stand"
                  "listen to em about the tea"
                  "ask jo about the clock drawing"
                  "ask em about that afternoon")
                tap-route)})
