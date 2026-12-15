"An oval disappears around a bend, and a sentence goes farther."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "ada-firth-rain-hat")
      ada (v.fact "ada-firth")
      jules (v.fact "jules-penn")
      morgan (v.fact "morgan-dill")
      home (v.fact "alderbank-25-wren-lane")
      lane (v.fact "wren-lane")
      close (v.fact "alder-close"))

(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.attribute "hue") "green")
             (= (hat.attribute "trim") "gray")))
(assert (and (= (hat.one "owner") ada.id)
             (hat.allowed? "shift" ada.id)
             (= (hat.one "kept-at") home.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") lane.id)))
(assert (and (= (get ada.fields "pronouns") "she")
             (= (get jules.fields "pronouns") "he")
             (= (get morgan.fields "pronouns") "they")
             (in morgan.id (ada.targets "neighbor"))))
(assert (and (= (lane.attribute "access") "open")
             (in close.id (lane.targets "joins"))))

(setv entry-room lane.id
      anchor-facts #("ada-firth-rain-hat" "ada-firth" "jules-penn"
                     "morgan-dill" "alderbank-25-wren-lane"
                     "wren-lane" "alder-close")
      card "hat-bend-rumor-card"
      card-rest "hat-bend-card-rest"
      tray "hat-bend-tray"
      display "hat-bend-display"
      strip "hat-bend-correction-strip"
      sample "hat-bend-green-sample"
      sample-rest "hat-bend-sample-rest"
      screen "hat-bend-screen")

(defn hat-place [w] (at-item w hat.id))
(defn strip-place [w] (at-item w strip))
(defn card-place [w] (at-item w card))

(defn rumor-state [w]
  (cond
    (in "write-show" w.story)
      "Jules's first card still says Ada's hat is lost. The correction beside it says that was a mistake."
    (in "write-hand" w.story)
      "Jules's first card still says Ada's hat is lost. The correction beside it says that was a mistake."
    (in "jules-corrects" w.story)
      "Jules knows he was wrong, but the card still says the hat is lost."
    (in "catch-card" w.story)
      "Jules wrote that Ada's hat is lost. He has not yet put a correction beside it."
    True
      "Jules is trying to write that Ada's hat is lost. He has not set the card out yet."))

(defn witness-state [w]
  (cond
    (in "morgan-thinks" w.story)
      "Morgan saw a green oval go out of sight at the bend. They did not see a hat lost; the little test showed how much the bend can hide."
    (in "restore-sample" w.story)
      "Morgan saw a green oval go out of sight. The sample has come back into view, but Morgan has not yet said what the test showed them."
    (in "slide-sample" w.story)
      "Morgan saw a green oval go out of sight. In the test, the sample is now behind the screen."
    (in "hear-morgan" w.story)
      "Morgan saw a green oval go out of sight at the bend, not a hat being lost."
    True
      "You have not yet heard Morgan's own account of the green shape."))

(defn choice-state [w]
  (cond
    (in "show-end" w.story)
      "Ada left her hat on the display. The correction is beside Jules's first card."
    (in "hand-end" w.story)
      "Ada has her hat. The correction is beside Jules's first card."
    (in "shift-display" w.story)
      "Ada chose to show her hat and shifted it to the display."
    (in "lift-hat" w.story)
      "Ada chose to hold her hat and lifted it from the tray."
    (in "choose-show" w.story)
      "Ada chose to show her hat. It is still on the tray."
    (in "choose-hand" w.story)
      "Ada chose to hold her hat. It is still on the tray."
    (in "offer-choice" w.story)
      "Ada has two ideas for her hat and has not chosen between them."
    True
      "Ada has not yet chosen what to do with her hat after the talk."))

(defn jules-state [w]
  (cond
    (in "jules-corrects" w.story)
      "Jules said the hat was lost after hearing Morgan say it had gone around the bend. He now knows those were not the same words."
    (in "hear-jules" w.story)
      "Jules said the hat was lost after hearing Morgan say it had gone around the bend. He has not yet heard the whole account."
    (in "catch-card" w.story)
      "Jules wrote that Ada's hat was lost. You have not yet asked where he got the idea."
    True
      "Jules is trying to write that Ada's hat is lost."))

(setv story-type
 (connected-story
  "The Green Shape Around the Bend"
  lane.id
  "Jules is trying to pin a card to a little rest on Wren Lane. ‘Ada's hat is lost,’ he says, as his pencil makes a dark line. Ada stops beside him with something tucked under her arm. ‘Wait. Who said that?’ Across the bend, Morgan is standing by a small screen. A breeze lifts one corner of Jules's card."
  "Find out what Morgan actually saw, then help Ada and Jules answer the card."
  {"hand-end" #("hat-in-hand" "Ada holds her hat while the correction stays beside the first card.")
   "show-end" #("hat-on-display" "Ada's hat and the correction remain in view on their separate supports.")}
  #(
   (Beat "catch-card" "catch-card" jules.id
    "You catch the corner before the breeze folds it over Jules's pencil. He finishes the line and sets the card on the rest: ‘Ada's hat is lost.’ Ada reads it and gives a short laugh, then stops. ‘That could send someone looking all afternoon,’ she says. Jules holds his pencil still. The card is out where a passer can read it."
    "Jules set out his mistaken card."
    :reveal #(#(card card-rest))
    :pattern "catch the card with ?thing")

   (Beat "hear-jules" "hear-jules" jules.id
    "Jules rubs a dark mark from his thumb. ‘Morgan said Ada's hat had gone around the bend. I thought that meant it was gone. I wanted to help find it.’ His voice is soft, but he points firmly at the word he wrote. ‘I didn't see anyone lose it. I added that part myself.’ Ada looks toward Alder Close."
    "Jules identified Morgan's words and his own mistake."
    :after #("catch-card")
    :pattern "trace the words with ?thing")

   (Beat "hear-ada" "hear-ada" ada.id
    "‘I know where my hat is,’ Ada says, keeping her arm against her side. ‘But I'd like to hear Morgan's words before we change the card. They might have meant something quite different.’ She smiles at Jules. ‘I'm not cross that you wanted to help. I am a little worried about that word “lost”.’ The breeze taps the card against its rest."
    "Ada asked to hear Morgan before changing the card."
    :after #("hear-jules")
    :pattern "hear the worry from ?thing")

   (Beat "hear-morgan" "hear-morgan" morgan.id
    "Morgan adjusts their glasses and looks back toward Wren Lane. ‘I saw a green oval go around the bend. Ada was walking that way. I said, “Ada's hat has gone around the bend.” I meant it had gone out of my sight.’ They pause. ‘I didn't see it fall, and I didn't follow. I thought the green shape was her hat.’"
    "Morgan distinguished the green shape from a thing seen being lost."
    :after #("hear-ada")
    :pattern "retrace the bend with ?thing")

   (Beat "slide-sample" "slide-sample" morgan.id
    "Morgan points to a green oval of card resting beside a small screen. ‘Try it from here.’ You slide the oval behind the screen. From Morgan's place it vanishes, although your hand has only moved it a short way. ‘There,’ they say. ‘That's the kind of gap I had in my view.’ The sample remains behind the screen, out of sight."
    "The visitor slid the sample behind the screen."
    :after #("hear-morgan")
    :reveal #(#(sample screen))
    :pattern "slide the sample with ?thing")

   (Beat "restore-sample" "restore-sample" morgan.id
    "You bring the green oval back to its rest. The dull surface catches a little light, and Morgan leans to see its edge. ‘It didn't have to be lost to leave my sight,’ they say. They take a step to one side and can see behind the screen. ‘From there, the same gap looks quite different.’ The sample stays in view."
    "The visitor returned the sample to view."
    :after #("slide-sample")
    :reveal #(#(sample sample-rest))
    :pattern "restore the sample with ?thing")

   (Beat "morgan-thinks" "morgan-thinks" morgan.id
    "Morgan taps the rim of their glasses. ‘I was too sure of what the green shape was. I know Ada has a green hat, but I saw only a shape for a moment.’ They ask you to tell Jules exactly that, not to turn the guess into another fact. ‘And tell Ada I'm sorry my short sentence left so much room.’"
    "Morgan separated their sighting from their guess."
    :after #("restore-sample")
    :pattern "weigh the sighting with ?thing")

   (Beat "show-hat" "show-hat" ada.id
    "Ada listens to Morgan's account. Then she draws her small green rain hat from under her arm and sets it on the tray. Its gray trim makes a quiet line around the edge. ‘Here it is. I had it all the way,’ she says. Jules bends close without touching it. His pencil rolls against the card rest and stops."
    "Ada put her own hat on the tray."
    :after #("morgan-thinks")
    :reveal #(#(hat.id tray))
    :pattern "invite the hat into view with ?thing")

   (Beat "ada-route" "ada-route" ada.id
    "‘I came around the bend with the hat under my arm,’ Ada says. ‘I saw Morgan there, but I didn't hear what they said afterward.’ She turns the tray a little so Jules can see the round edge. ‘The hat went out of their sight. It didn't go out of mine.’ Jules gives a small, shy nod."
    "Ada described carrying the hat around the bend."
    :after #("show-hat")
    :pattern "follow the hat with ?thing")

   (Beat "jules-corrects" "jules-corrects" jules.id
    "You give Jules Morgan's exact words and Ada's account. He reads his card again, then covers the word ‘lost’ with one finger. ‘I made that jump,’ he says. ‘Morgan didn't tell me the hat had fallen. I should put my mistake right where I put the card.’ He lifts his finger; the wrong word is still there for anyone to read."
    "Jules recognized the part he had added."
    :after #("ada-route")
    :pattern "give the account to ?thing")

   (Beat "offer-choice" "offer-choice" ada.id
    "Ada looks from the tray to the card. ‘I'd like the correction beside it,’ she says. ‘As for my hat, I could hold it, or I could leave it on that little display while we talk. Either way, the words need changing too.’ Jules offers his pencil to you. Ada waits, her hand near the tray, without moving the hat."
    "Ada offered two ways to keep her hat while the card is corrected."
    :after #("jules-corrects")
    :pattern "consider the hat with ?thing")

   (Beat "choose-hand" "choose-hand" ada.id
    "‘I'll hold it,’ Ada decides. ‘I'd rather have it with me when I walk on.’ She points to the edge of the tray but leaves the hat where it is for the moment. Jules turns the pencil in his fingers. ‘I'll make room beside my card for what I should have said,’ he tells you, and moves his hand away from the rest."
    "Ada chose to hold her hat; it remains on the tray."
    :after #("offer-choice") :group "hat-plan"
    :pattern "choose the hand with ?thing")

   (Beat "lift-hat" "lift-hat" ada.id
    "Ada lifts her rain hat from the tray by its round edge and holds it against her coat. The tray is bare now. ‘That feels more like mine,’ she says. Jules looks at the empty tray, then at the card. ‘Someone who comes by now won't see the hat on the tray. They'll need the correction even more.’"
    "Ada lifted and holds her hat."
    :after #("choose-hand")
    :reveal #(#(hat.id ada.id))
    :pattern "ask for the hat back with ?thing")

   (Beat "write-hand" "write-hand" jules.id
    "You take Jules's offered pencil and write on a fresh strip: ‘Ada has her hat. Jules was mistaken.’ He reads it over your shoulder. ‘Yes. Please leave my name there.’ You set the strip on the rest beside his first card, without covering the wrong words. Jules puts his pencil away, and Ada keeps the hat against her coat."
    "The visitor placed a correction beside the card."
    :after #("lift-hat")
    :reveal #(#(strip card-rest))
    :pattern "write the hand correction with ?thing")

   (Beat "hand-end" "hand-end" jules.id
    "Jules reads both lines aloud, slowly enough to hear the difference. ‘That's what I meant to do: help, not send people after a hat Ada already has.’ Ada gives the brim a light tap. ‘Come with me as far as the bend,’ she says. For a moment Jules smiles at the card instead of hiding his face from it."
    "Jules read the correction while Ada held her hat."
    :after #("write-hand")
    :pattern "read the hand correction with ?thing")

   (Beat "choose-show" "choose-show" ada.id
    "‘I'll leave it where people can see it for a little while,’ Ada decides. She points to the display beside the tray. ‘Not as proof of everything Morgan saw. Just so nobody needs to go looking for my hat now.’ She has not moved it yet. Jules brings his pencil over to the card rest and waits for your help with the words."
    "Ada chose to display her hat; it remains on the tray."
    :after #("offer-choice") :group "hat-plan"
    :pattern "choose the display with ?thing")

   (Beat "shift-display" "shift-display" ada.id
    "Ada picks up her hat and shifts it from the tray onto the little display. The green nylon sits flat, its gray edge clear against the pale surface. ‘There. I can see it from here,’ she says. Jules steps aside so he is not in the way of the view. The tray is empty, and the hat is visible on the display."
    "Ada shifted her hat from the tray to the display."
    :after #("choose-show")
    :reveal #(#(hat.id display))
    :pattern "set the display with ?thing")

   (Beat "write-show" "write-show" jules.id
    "You use Jules's offered pencil to write a fresh strip: ‘Ada has her hat. Jules was mistaken.’ He checks the words, then asks you to put it beside the first card. You set it on the rest, leaving both lines visible. ‘The hat can be seen,’ he says, ‘but the words should stand on their own too.’"
    "The visitor placed a correction beside the card."
    :after #("shift-display")
    :reveal #(#(strip card-rest))
    :pattern "write the display correction with ?thing")

   (Beat "show-end" "show-end" jules.id
    "Jules reads the two lines, then looks across at the hat on the display. Ada stands beside it with one hand on the edge of the support. ‘I'll take it with me when I go,’ she says. For now she leaves it in view. Jules puts his pencil away and asks whether he can walk with her to the bend afterward."
    "Jules read the correction while Ada left her hat on display."
    :after #("write-show")
    :pattern "read the display correction with ?thing")

   (Beat "morgan-detail" "morgan-detail" morgan.id
    "‘The bend did the hiding,’ Morgan says. ‘I didn't see a hand drop anything, or see the hat left behind. I saw green, then I couldn't see it.’ They glance at the screen and its small oval. ‘Our test isn't what happened earlier. It just helped me notice how quickly a shape can leave one person's view.’"
    "Morgan explained the limit of their earlier view."
    :after #("morgan-thinks")
    :pattern "question the gap with ?thing")

   (Beat "ada-detail" "ada-detail" ada.id
    "Ada describes the hat with the quick attention of a gardener to things she uses. ‘It's light nylon, green with gray trim. I can wipe it when it needs it, and I keep it on a hook at home.’ She touches her sleeve. ‘A green shape alone wouldn't tell you all that. Morgan was quite right to say it was only a guess.’"
    "Ada described her hat and where she keeps it."
    :after #("show-hat")
    :pattern "ask about the material from ?thing")

   (Beat "jules-detail" "jules-detail" jules.id
    "Jules makes a small space between his hands. ‘Morgan said “around the bend”. I kept “gone” and let the rest go.’ He speaks so softly that you have to lean closer. ‘I never saw the hat fall, and Morgan didn't say it had. I wanted a short sentence for the card. I made the wrong one short.’"
    "Jules recalled how he shortened Morgan's words."
    :after #("hear-jules")
    :pattern "ask about the short sentence from ?thing")
   )
  :rooms [lane.id close.id home.id]
  :closed [home.id]
  :cast {ada.id lane.id jules.id lane.id morgan.id close.id}
  :props {hat.id ada.id
          card jules.id card-rest lane.id tray lane.id display lane.id
          strip None sample sample-rest sample-rest close.id screen close.id}
  :local
   {card (Entity "feature" "Jules's card" #("card")
          "A card with Jules's first words about Ada's hat.")
    card-rest (Entity "feature" "the card rest" #("card rest" "rest")
               "A small rest with room for a card and a strip beside it.")
    tray (Entity "feature" "the hat tray" #("tray")
          "A shallow tray beside the card rest.")
    display (Entity "feature" "the hat display" #("display")
             "A pale support beside the tray.")
    strip (Entity "feature" "the correction strip" #("strip" "correction")
           "A strip of paper with a correction in the visitor's writing.")
    sample (Entity "feature" "the green sample" #("sample" "green oval")
            "A green oval of card, small enough to slide behind the screen.")
    sample-rest (Entity "feature" "the sample rest" #("sample rest")
                 "A small support beside the screen.")
    screen (Entity "feature" "the screen" #("screen")
            "A small screen that can hide the green sample from Morgan's place.")}
  :fixtures [hat.id card card-rest tray display strip sample sample-rest screen]
  :open-holders {card-rest "on" tray "on" display "on" sample-rest "on"}
  :aliases {ada.id #("ada") jules.id #("jules") morgan.id #("morgan")
            hat.id #("hat" "rain hat")}
  :answers {"where is adas hat" hat-place
            "where is the correction" strip-place
            "where is jules card" card-place
            "what does the card say" rumor-state
            "what did morgan see" witness-state
            "what did jules say" jules-state
            "what did ada choose" choice-state}
  :village v))

(setv common
 #("catch the card with jules"
   "what does the card say"
   "trace the words with jules"
   "hear the worry from ada"
   "go to alder close"
   "retrace the bend with morgan"
   "what did morgan see"
   "slide the sample with morgan"
   "what did morgan see"
   "restore the sample with morgan"
   "weigh the sighting with morgan"
   "go to wren lane"
   "invite the hat into view with ada"
   "where is adas hat"
   "follow the hat with ada"
   "give the account to jules"
   "consider the hat with ada"))

(setv walkthroughs
 {"hand-end"
  (+ common
     #("choose the hand with ada"
       "what did ada choose"
       "ask for the hat back with ada"
       "where is adas hat"
       "write the hand correction with jules"
       "where is the correction"
       "read the hand correction with jules"))
  "show-end"
  (+ common
     #("choose the display with ada"
       "what did ada choose"
       "set the display with ada"
       "where is adas hat"
       "write the display correction with jules"
       "where is the correction"
       "read the display correction with jules"))})

(setv optional-common
 #("catch the card with jules"
   "trace the words with jules"
   "ask about the short sentence from jules"
   "hear the worry from ada"
   "go to alder close"
   "retrace the bend with morgan"
   "slide the sample with morgan"
   "restore the sample with morgan"
   "weigh the sighting with morgan"
   "question the gap with morgan"
   "go to wren lane"
   "invite the hat into view with ada"
   "ask about the material from ada"
   "follow the hat with ada"
   "give the account to jules"
   "consider the hat with ada"))

(setv optional-walkthroughs
 {"hand-end"
  (+ optional-common
     #("choose the hand with ada"
       "ask for the hat back with ada"
       "what does the card say"
       "write the hand correction with jules"
       "read the hand correction with jules"))
  "show-end"
  (+ optional-common
     #("choose the display with ada"
       "set the display with ada"
       "what does the card say"
       "write the display correction with jules"
       "read the display correction with jules"))})
