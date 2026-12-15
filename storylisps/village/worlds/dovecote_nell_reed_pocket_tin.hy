"A call almost gives away Jo's poem."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "nell-reed-pocket-tin")
      nell (v.fact "nell-reed")
      jo (v.fact "jo-reed")
      ivo (v.fact "ivo-daw")
      home (v.fact "dovecote-21-dove-street")
      road (v.fact "dove-street")
      notice "pocket-call-notice"
      envelope "pocket-call-envelope"
      tray "pocket-call-tray")

(assert (and (= (tin.one "owner") nell.id)
             (tin.allowed? "lend" nell.id)
             (tin.allowed? "shift" nell.id)))
(assert (and (= (tin.attribute "base") "tin")
             (= (tin.attribute "shape") "oval")))
(assert (and (= (get nell.fields "pronouns") "she")
             (= (get jo.fields "pronouns") "they")
             (= (get ivo.fields "pronouns") "he")
             (in nell.id (jo.targets "parent"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("nell-reed-pocket-tin" "nell-reed" "jo-reed"
                     "ivo-daw" "dovecote-21-dove-street" "dove-street"))

(defn notice-place [w] (at-item w notice))
(defn envelope-place [w] (at-item w envelope))
(defn tin-place [w] (at-item w tin.id))

(defn call-state [w]
  (if (.get w.story "call")
    "Ivo called that Jo had a surprise. Nell heard that much; he didn't call out the word on his paper."
    "Ivo hasn't called out about Jo's surprise."))

(defn jo-plan [w]
  (cond
    (.get w.story "jo-end") "Jo chose to carry Nell's tin and decide when to show Nell the poem."
    (.get w.story "visitor-end") "Jo asked the visitor to hold Nell's tin until Jo is ready to ask for it."
    (.get w.story "choose-jo") "Jo chose to carry the tin, but Nell hasn't handed it over yet."
    (.get w.story "choose-visitor") "Jo chose to ask the visitor to hold the tin; the handoff hasn't happened yet."
    (.get w.story "weigh") "Jo is thinking about carrying the tin or asking the visitor to hold it."
    (.get w.story "need") "Jo wants a little time and a place to keep the poem."
    (.get w.story "listen") "Jo wants to decide when Nell hears the poem."
    True "Jo is trying to catch your attention."))

(defn poem-state [w]
  (if (.get w.story "listen")
    "Jo told you quietly that they wrote a poem for Nell. Ivo already knew; Nell heard only that Jo had a surprise."
    "Jo hasn't told you what the surprise is."))

(setv story-type
  (connected-story
    "The Word on Ivo's Paper"
    road.id
    "On Dove Street, Ivo lifts a sheet of paper and takes a great breath. Jo catches your eye and makes a small, urgent sign for you to come closer. A few steps away, Nell is setting a small tray by the path. The wind turns the edge of Ivo's paper toward her."
    "Help Jo keep the poem private until they are ready, and settle who will hold Nell's tin."
    {"jo-end" #("tin-with-jo" "Jo closes their fingers around the tin. Nell turns her face toward the sun, giving Jo time.")
     "visitor-end" #("tin-with-visitor" "The tin rests in your hand. Jo gives you a quick smile, then turns to Nell on their own terms.")}
    #(
      (Beat "listen" "listen-close" jo.id
        "Jo draws you a little way from Nell and speaks close to your ear. ‘I wrote her a poem. I want to give it to her myself, not have it called out in the street.’ Ivo knows about it and has made a notice. Jo points at his raised paper. ‘Please, before he starts.’"
        "Jo privately told you about the poem."
        :pattern "listen close to ?thing")

      (Beat "call" "catch-call" ivo.id
        "You catch Ivo's eye, but he's already taken his breath. ‘Jo has a surprise!’ he calls. Nell looks up. Ivo sets his paper on the tray, ready to read the next word, and sees Jo's face. ‘Oh,’ he says. His bright voice drops. The word on the paper faces up toward the street."
        "Ivo called out the surprise and placed his notice on the tray."
        :after #("listen")
        :reveal #(#(notice tray))
        :pattern "catch the call with ?thing")

      (Beat "wrong" "ask-mistake" jo.id
        "‘She knows there's a surprise now,’ Jo says. They press a hand to their forehead, then look at Ivo's paper. ‘He wrote “poem” on it. I don't want anyone reading that yet.’ Nell is still by the path, watching the three of you rather than leaning over the tray. Jo points to an empty envelope beside the paper."
        "Jo explained what the visible word could give away."
        :after #("call")
        :pattern "ask ?thing what went wrong")

      (Beat "shelter" "shelter-paper" envelope
        "You slide the notice into the envelope, word first, and fold the flap over. The paper makes a dry sound against the envelope. Ivo steadies the tray while you work. ‘I thought a notice would help,’ he says. Jo lets out a breath. The envelope stays on the tray, with the writing out of sight."
        "You sheltered Ivo's notice inside the envelope."
        :after #("wrong")
        :reveal #(#(notice envelope))
        :pattern "shelter the paper in ?thing")

      (Beat "wait" "tell-wait" ivo.id
        "‘Wait for Jo to ask,’ you tell Ivo. He nods, looking at the envelope rather than reaching for it. ‘I wanted Nell to come over. I didn't think she'd hear me before Jo was ready.’ Jo says, ‘You can help by keeping the word to yourself.’ Ivo closes his mouth, then salutes them with a small motion."
        "Ivo understood that Jo wants to choose what Nell hears."
        :after #("shelter")
        :pattern "tell ?thing to wait")

      (Beat "tin-talk" "ask-tin" nell.id
        "Nell comes closer, her voice quiet. ‘I heard surprise. I can wait for the rest.’ She has brought her small brown pocket tin from its shelf at home. ‘I was going to lend this to Jo for their paper. The lid fits, and the wind won't take it. But it's mine, so ask me before shifting it.’"
        "Nell offered to lend her own tin for Jo's paper."
        :after #("wait")
        :pattern "ask ?thing about her tin")

      (Beat "need" "ask-need" jo.id
        "Jo touches the pocket where they have kept the folded poem. ‘I'd like it out of the wind, but I'm not ready to give it to Nell this minute.’ They look at the tin and then at you. ‘I could carry it myself. Or you could hold it for me while I find the words to start.’"
        "Jo named two ways to keep the poem until they are ready."
        :after #("tin-talk")
        :pattern "ask ?thing what they need")

      (Beat "weigh" "weigh-choices" nell.id
        "Nell opens her hand so Jo can see the oval tin. ‘Either way, it's a loan,’ she says. ‘Jo can carry it, or the visitor can hold it until Jo asks.’ Jo nods. Ivo offers to stay quiet for both plans. Nell waits for your suggestion; she hasn't passed the tin to anyone."
        "Nell offered two loans without moving the tin."
        :after #("need")
        :pattern "weigh the choices with ?thing")

      (Beat "choose-jo" "choose-jo" jo.id
        "You suggest that Jo carry the tin. ‘Yes,’ they say. ‘Then I can take the poem out when I want to.’ Nell agrees to lend it to them. Ivo starts to announce something else, catches himself, and grins instead. Nell still has the tin; Jo reaches first for the envelope on the tray."
        "Jo chose to carry the tin; Nell still holds it."
        :after #("weigh") :group "tin-choice"
        :pattern "choose the loan for ?thing")

      (Beat "keep-notice" "keep-notice" jo.id
        "At your suggestion, Jo takes the envelope from the tray, with Ivo's notice still inside. They hold it against their side. ‘I'll give this back to you later,’ they tell Ivo. He nods, glad not to have to explain his writing to Nell. The tray is clear; Nell still holds the tin."
        "Jo took the envelope containing the notice."
        :after #("choose-jo")
        :reveal #(#(envelope jo.id))
        :pattern "ask ?thing to keep the envelope")

      (Beat "jo-ready" "ready-jo" jo.id
        "Jo shifts the envelope to one hand and holds the other out to Nell. ‘I can keep both,’ they say, ‘and I can put the poem in the tin when I'm ready.’ Nell watches the open hand and smiles. Ivo looks down the street, giving Jo a moment without asking to see the poem."
        "Jo made a hand free for the loan."
        :after #("keep-notice")
        :pattern "ready the loan with ?thing")

      (Beat "jo-end" "pass-jo" nell.id
        "You ask Nell to pass the tin to Jo. She sets it in their open hand, and they close their fingers around its rounded edge. ‘Thank you,’ Jo says. ‘I'll bring it back.’ Nell doesn't ask for the poem. Ivo makes a show of keeping his lips shut, and Jo laughs at last."
        "Nell lent the tin directly to Jo."
        :after #("jo-ready")
        :reveal #(#(tin.id jo.id))
        :pattern "ask ?thing to pass the tin to jo")

      (Beat "choose-visitor" "choose-visitor" jo.id
        "You suggest holding the tin for Jo. They consider it, then nod. ‘Please. I'll ask you for it when I'm ready to put the poem away.’ Nell agrees to lend it to you for that purpose. Ivo offers to keep the tray steady. The tin remains in Nell's hand while you make the plan."
        "Jo chose to have the visitor hold the tin."
        :after #("weigh") :group "tin-choice"
        :pattern "choose a holder with ?thing")

      (Beat "set-tin" "set-tin" nell.id
        "Nell places her tin on the clear side of the tray, beside the envelope. Its dull brown top catches little light. ‘You may pick it up,’ she tells you. Ivo holds the tray level until she has let go. Jo watches the tin rather than taking it; this time they want their hands free."
        "Nell placed the tin on the tray and offered it to the visitor."
        :after #("choose-visitor")
        :reveal #(#(tin.id tray))
        :pattern "ask ?thing to set out the tin")

      (Beat "visitor-ready" "ready-visitor" jo.id
        "‘Just hold it for now,’ Jo tells you. ‘I'll ask when I want to use it. Please don't take the poem from my pocket.’ They turn toward Nell, then stop and try a first word under their breath. Ivo hears only the sound and, sensibly, doesn't supply the next one. The tin waits on the tray."
        "Jo explained when the visitor should give them the tin."
        :after #("set-tin")
        :pattern "check the timing with ?thing")

      (Beat "visitor-end" "accept-tin" nell.id
        "With Nell's permission, you lift the tin from the tray and hold it for Jo. It is light, with a firm, rounded edge. Nell lets you take it without asking what Jo wrote. ‘I'm ready to say hello, anyway,’ Jo tells her. Ivo turns the empty side of the tray toward the breeze."
        "Nell lent the tin to the visitor to hold for Jo."
        :after #("visitor-ready")
        :reveal #(#(tin.id "pack"))
        :pattern "accept the tin from ?thing")

      (Beat "poem-detail" "hear-poem" jo.id
        "Jo smiles at your question but doesn't say it aloud. ‘I worked on the words on my own. There are a few lines I like and one I'm still not sure about.’ They look toward Nell. ‘It's for her, so she can hear it when I decide. I don't need the whole street to hear it first.’"
        "Jo described their wish to share the poem themselves."
        :after #("weigh")
        :pattern "ask ?thing about the poem")

      (Beat "ivo-detail" "hear-ivo" ivo.id
        "Ivo rubs his forehead. ‘I saw the word I wrote earlier and thought it would make a good notice. I didn't think about who might read it.’ He looks at Jo. ‘Next time I'll ask before I call.’ Jo says he can still help, and his face lights up. ‘I can be very quiet,’ he says, almost in a whisper."
        "Ivo explained how he came to make the notice."
        :after #("weigh")
        :pattern "ask ?thing about the notice")
     )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {nell.id road.id jo.id road.id ivo.id road.id}
    :props {tin.id nell.id notice ivo.id envelope tray tray road.id}
    :local {notice (Entity "feature" "the notice" #("notice" "paper")
                          "A small sheet of paper with writing on one side.")
            envelope (Entity "feature" "the envelope" #("envelope")
                            "A paper envelope with a folding flap.")
            tray (Entity "feature" "the tray" #("tray")
                         "A small tray beside the public path.")}
    :fixtures [tin.id notice envelope tray]
    :open-holders {tray "on"}
    :aliases {nell.id #("nell") jo.id #("jo") ivo.id #("ivo")
              tin.id #("tin" "pocket tin")}
    :answers {"where is nells pocket tin" tin-place
              "where is the notice" notice-place
              "where is the envelope" envelope-place
              "what did ivo call out" call-state
              "what does jo want" jo-plan
              "who knows about the poem" poem-state}
    :village v))

(setv common
  #("listen close to jo"
    "where is the notice"
    "catch the call with ivo"
    "where is the notice"
    "ask jo what went wrong"
    "where is the notice"
    "shelter the paper in envelope"
    "where is the notice"
    "tell ivo to wait"
    "ask nell about her tin"
    "ask jo what they need"
    "weigh the choices with nell"))

(setv jo-route
  #("choose the loan for jo"
    "where is the envelope"
    "ask jo to keep the envelope"
    "where is the envelope"
    "ready the loan with jo"
    "where is nells pocket tin"
    "ask nell to pass the tin to jo"
    "where is nells pocket tin"))

(setv visitor-route
  #("choose a holder with jo"
    "where is nells pocket tin"
    "ask nell to set out the tin"
    "where is nells pocket tin"
    "check the timing with jo"
    "where is nells pocket tin"
    "accept the tin from nell"
    "where is nells pocket tin"))

(setv walkthroughs
  {"jo-end" (+ common jo-route)
   "visitor-end" (+ common visitor-route)})

(setv optional-walkthroughs
  {"jo-end" (+ common #("ask jo about the poem" "ask ivo about the notice") jo-route)
   "visitor-end" (+ common #("ask ivo about the notice" "ask jo about the poem") visitor-route)})
