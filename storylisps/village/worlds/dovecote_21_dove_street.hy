"An early guest and a few words on Dove Street."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "dovecote-21-dove-street")
      street (v.fact "dove-street")
      nell (v.fact "nell-reed")
      jo (v.fact "jo-reed")
      em (v.fact "em-daw")
      hall (v.fact "dove-parish-hall"))

(assert (= (get home.fields "access") "family"))
(assert (= (home.one "street") street.id))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get nell.fields "pronouns") "she")
             (= (get jo.fields "pronouns") "they")
             (= (get em.fields "pronouns") "they")))
(assert (hall.allowed? "manage" nell.id))

(setv entry-room street.id
      anchor-facts #("dovecote-21-dove-street" "dove-street" "nell-reed"
                     "jo-reed" "em-daw" "dove-parish-hall")
      card "early-welcome-invitation"
      patch "early-welcome-patch"
      crate "early-welcome-crate"
      tray "early-welcome-tray"
      stems "early-welcome-stems"
      ribbon "early-welcome-ribbon"
      paper "early-welcome-paper")

(defn card-place [w] (at-item w card))
(defn stems-place [w] (at-item w stems))
(defn ribbon-place [w] (at-item w ribbon))
(defn paper-place [w] (at-item w paper))

(defn em-meaning [w]
  (if (in "em-meaning" w.story)
    "Em meant leading visitors along the street, not leading the flower work. They came early to help with the flowers."
    "Em hasn't yet explained what they thought the invitation meant."))

(defn nell-view [w]
  (if (in "tell-nell" w.story)
    "Nell knows Em wants to help, not lead the flower work. She wants to include them now."
    "Nell thinks Em came ready to lead the flower work. She had wanted to keep that job herself."))

(defn flower-choice [w]
  (cond
    (in "choose-display" w.story)
      "Em chose a flower display on the crate. The choice itself didn't move the stems."
    (in "choose-posy" w.story)
      "Em chose a bunch to hold. The choice itself didn't move the stems."
    True "Em hasn't chosen a way to join the flower work yet."))

(setv story-type
  (connected-story
    "The Early Stems on Dove Street"
    street.id
    "A folded invitation slips in Em's hand as they stop outside 21 Dove Street. They're early. Nell has a tray of flowers on the public path, and Jo is beside a small crate. ‘Are you ready to lead?’ Nell asks. Em looks at the tray, then at Nell. ‘I thought I'd come and help first.’"
    "Find out what the invitation meant to each person, then help Em join the flower work."
    {"display-end" #("street-display" "The flowers stay on the crate for the street display.")
     "posy-end" #("hand-posy" "Em holds the wrapped bunch.")}
    #(
      (Beat "arrival" "hear-arrival" em.id
        "Em opens their hand to show you the invitation. A little breeze catches the folded paper, and it slips onto a dry patch of pavement. ‘Oh! I didn't mean to come so soon,’ they say. ‘I had time, so I came.’ Nell watches the paper rather than reaching across the tray. Jo puts a foot beside it to stop it blowing away."
        "Em arrived early and the invitation fell."
        :reveal #(#(card patch))
        :pattern "ask ?thing about arriving early")

      (Beat "lift-card" "lift-card" jo.id
        "Jo points to the clear top of the crate. You lift the invitation from the pavement and smooth it there with your palm. The fold keeps rising, so Jo holds one corner while you press the other. ‘There,’ they say. ‘We can read it without standing in the way.’ Em leans over, their bright voice suddenly quiet."
        "The visitor moved the invitation onto the crate."
        :after #("arrival")
        :reveal #(#(card crate))
        :pattern "smooth the invitation with ?thing")

      (Beat "read-card" "read-card" jo.id
        "Jo reads the two short lines aloud: ‘Come when you're ready. You could lead.’ They look from Em to Nell. ‘Lead what?’ Nell opens her mouth, but Em speaks at the same time. Both stop. Jo smiles at you. ‘That sounded clear when I heard it yesterday. Now I'm not so sure.’ The paper stays open on the crate."
        "Jo read the invitation and noticed its two meanings."
        :after #("lift-card")
        :pattern "read the invitation with ?thing")

      (Beat "em-meaning" "hear-meaning" em.id
        "Em taps the word ‘lead’ on the paper. ‘I thought Nell meant I could lead people along the street to the hall. I know that way. I didn't think she meant the flowers.’ They look at the stems. ‘I came early because I like making things with people. I don't want to tell everyone what to do.’"
        "Em explained what they understood and why they came early."
        :after #("read-card")
        :pattern "ask ?thing what lead meant")

      (Beat "tell-nell" "tell-nell" nell.id
        "You tell Nell what Em meant by leading: showing people the way, not running the flower work. Nell blinks. ‘I thought you wanted to lead the flowers. I was going to ask you to wait, because I wanted to do that myself.’ She turns to Em. ‘But you can help now. I'm glad you came early.’ Em's shoulders drop."
        "Nell learned what Em meant and welcomed their help."
        :after #("em-meaning")
        :pattern "tell ?thing what em meant")

      (Beat "nell-plan" "hear-plan" nell.id
        "Nell lifts a stem from the tray, then sets it back. ‘I wanted flowers ready before people come to the hall,’ she says. ‘I'm a florist, and I like finding a place for each one. I was afraid I'd have to give that up.’ She smiles at Em. ‘I can keep an eye on the whole thing and still make room for you.’"
        "Nell explained why she wanted to lead the flower work."
        :after #("tell-nell")
        :pattern "ask ?thing about the flower plan")

      (Beat "em-wish" "hear-wish" em.id
        "Em bends to smell the flowers. ‘I'd like to do something with my hands,’ they say. ‘I don't mind whether people see it on the street or I hold it for a while. I just didn't want to stand here with nothing to do until everyone else came.’ Jo offers them the loose ribbon to feel; Em lets it rest on the tray again."
        "Em said they wanted to make something alongside the others."
        :after #("tell-nell")
        :pattern "ask ?thing what they would enjoy")

      (Beat "compare" "compare-ways" jo.id
        "Jo holds both hands out. ‘We could spread the stems on the crate for a street display. Or we could tie them as a bunch for Em to hold.’ They look at Em rather than choosing for them. Nell likes either idea; she can still arrange the other flowers later. For now the small bunch remains on the tray."
        "Jo offered two ways for Em to join."
        :after #("nell-plan" "em-wish")
        :pattern "compare the flower ideas with ?thing")

      (Beat "choose-display" "choose-display" em.id
        "Em studies the crate. ‘I'd like people to see the flowers as they come along,’ they say. ‘Let's make the street display.’ Jo clears a little space beside the invitation with their hand, without moving the paper. Nell points out the long stems. Nobody has moved the bunch yet; Em wants you and Jo to help lay it out."
        "Em chose the street display."
        :after #("compare")
        :group "flower-choice"
        :pattern "choose the street display with ?thing")

      (Beat "spread-stems" "spread-stems" jo.id
        "You lift the bunch from the tray with Jo and lay it across the clear part of the crate. Jo turns one stem so its flower faces the street; you ease another out from underneath. The invitation remains beside them. Em stands where people will approach and says, ‘I can see the yellow one from here. Let it stay there.’"
        "The visitor and Jo moved the stems to the crate."
        :after #("choose-display")
        :reveal #(#(stems crate))
        :pattern "spread the stems with ?thing")

      (Beat "display-ribbon" "display-ribbon" em.id
        "Em picks up the ribbon from the tray and brings it to the crate. You help them lay it in a loose curve beside the stems, with one end near the invitation. ‘Not a bow,’ Em says. ‘I like the line as it is.’ Nell steps back to see it from the path and gives the yellow flower a quick smile."
        "Em moved the ribbon beside the displayed stems."
        :after #("spread-stems")
        :reveal #(#(ribbon crate))
        :pattern "curve the ribbon with ?thing")

      (Beat "display-end" "finish-display" nell.id
        "Nell stands with you on the street side of the crate. The flowers and ribbon are easy to see, and Em is already pointing out the yellow flower to Jo. ‘We can add more later,’ Nell says. ‘For now I like the space around them.’ Em grins. ‘And I can still show people which way to go.’"
        "The street display is ready to be seen."
        :after #("display-ribbon")
        :pattern "finish the street display with ?thing")

      (Beat "choose-posy" "choose-posy" em.id
        "Em touches the edge of the paper on the tray. ‘A bunch, please. I'd like to hold it while we wait,’ they say. Jo offers to help tie the stems, and Nell suggests leaving the flowers at different heights. The bunch is still on the tray. Em makes room in their hands, ready for it when it is tied."
        "Em chose a bunch to hold."
        :after #("compare")
        :group "flower-choice"
        :pattern "choose the hand posy with ?thing")

      (Beat "tie-stems" "tie-stems" jo.id
        "You gather the stems from the tray while Jo loops the ribbon around them. The first loop is loose; Jo holds it while you draw the next one snug. Em takes the tied bunch in both hands, careful not to flatten the flowers. ‘That's better than leading anything,’ they say, and Jo laughs. The tray has room for the paper now."
        "The visitor and Jo tied the stems and gave the bunch to Em."
        :after #("choose-posy")
        :reveal #(#(stems em.id) #(ribbon em.id))
        :pattern "tie the stems with ?thing")

      (Beat "wrap-posy" "wrap-posy" em.id
        "Em holds the bunch steady while you lift the paper from the tray and fold it around the stems. They tuck the edge under the ribbon and turn the bunch so the flowers show above the paper. ‘It's a little uneven,’ Em says. Nell answers, ‘Good. Each flower has its own place.’ Em keeps the wrapped bunch in their hands."
        "The visitor wrapped the bunch Em holds."
        :after #("tie-stems")
        :reveal #(#(paper em.id))
        :pattern "wrap the posy with ?thing")

      (Beat "posy-end" "finish-posy" em.id
        "Em holds the bunch up for Jo to see. The paper makes a soft crackle as they turn it, and a yellow flower lifts above the others. ‘I can carry this while we wait,’ they say. Nell asks which stem Em chose first. Em points, then begins to tell her why its small crooked flower caught their eye."
        "Em holds the finished bunch."
        :after #("wrap-posy")
        :pattern "finish the hand posy with ?thing")

      (Beat "words-detail" "discuss-words" jo.id
        "Jo points to the two lines on the invitation. ‘I heard Nell say them yesterday and thought I knew what she meant. But I didn't ask what Em would hear.’ They trace the fold without covering the words. ‘A short note can leave out a lot. Even so, this one gave us something to point at while we spoke.’"
        "Jo recalled hearing the words before the invitation fell."
        :after #("read-card")
        :pattern "discuss the written words with ?thing")

      (Beat "timing-detail" "discuss-timing" em.id
        "Em says they had a little time before the others were expected and didn't want to spend it alone. ‘I thought early would be useful,’ they say. ‘Then Nell asked if I was ready to lead, and I thought perhaps I'd got the day wrong.’ Their laugh is bright again. ‘I'm glad you asked what I meant.’"
        "Em described why the early arrival felt uncertain."
        :after #("em-meaning")
        :pattern "discuss the early time with ?thing")

      (Beat "hall-detail" "discuss-hall" nell.id
        "Nell looks along Dove Street toward the hall. She helps look after it and had wanted flowers ready for the people coming there. ‘I know the hall, and Em knows the way too,’ she says. ‘That doesn't make us the same person with the same ideas.’ She rubs a little green mark from her thumb and smiles."
        "Nell spoke about the hall and her flower plan."
        :after #("tell-nell")
        :pattern "discuss the hall with ?thing")

      (Beat "flower-detail" "discuss-flowers" jo.id
        "Jo tells you why they suggested the two flower ideas. ‘A display can be seen from the path. A bunch can go with the person holding it.’ They make a little shape in the air with their hands. ‘I like both. Em should get to choose what they want to make, though. It isn't my early time.’"
        "Jo explained the difference between the two ideas."
        :after #("compare")
        :pattern "discuss the flower ideas with ?thing")

      (Beat "note-detail" "discuss-note" nell.id
        "Nell remembers writing the note in a hurry. ‘I meant you could lead the flower work, even though I hoped you'd say no,’ she tells Em. ‘That wasn't very clear, was it?’ Em shakes their head. Nell laughs at herself. ‘Next time I'll say which work I mean, and ask what you actually want.’"
        "Nell recalled what she meant when she wrote the note."
        :after #("tell-nell")
        :pattern "discuss the note with ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {nell.id street.id jo.id street.id em.id street.id}
    :props {card em.id patch street.id crate street.id tray street.id
            stems tray ribbon tray paper tray}
    :local {
      card (Entity "feature" "the invitation" #("invitation" "note")
        "A folded invitation with two short lines.")
      patch (Entity "feature" "the dry patch" #("patch")
        "A dry patch of pavement beside the path.")
      crate (Entity "feature" "the small crate" #("crate")
        "A low crate with a flat top.")
      tray (Entity "feature" "the flower tray" #("tray")
        "A tray with room for a small bunch and flower things.")
      stems (Entity "feature" "the flower stems" #("stems" "flowers" "bunch")
        "A small bunch of stems, including a yellow flower.")
      ribbon (Entity "feature" "the ribbon" #("ribbon")
        "A length of ribbon for the flowers.")
      paper (Entity "feature" "the wrapping paper" #("paper")
        "A sheet of paper for wrapping stems.")}
    :fixtures [card patch crate tray stems ribbon paper]
    :open-holders {patch "on" crate "on" tray "on"}
    :aliases {nell.id #("nell") jo.id #("jo") em.id #("em")}
    :answers {
      "where is the invitation" card-place
      "where are the stems" stems-place
      "where is the ribbon" ribbon-place
      "where is the wrapping paper" paper-place
      "what did em mean" em-meaning
      "what does nell think" nell-view
      "what has em chosen" flower-choice}
    :village v))

(setv common
  #("ask em about arriving early"
    "where is the invitation"
    "smooth the invitation with jo"
    "where is the invitation"
    "read the invitation with jo reed"
    "ask em daw what lead meant"
    "tell nell what em meant"
    "ask nell reed about the flower plan"
    "ask em what they would enjoy"
    "compare the flower ideas with jo"))

(setv walkthroughs
  {"display-end"
    (+ common
      #("choose the street display with em"
        "where are the stems"
        "spread the stems with jo"
        "where are the stems"
        "where is the ribbon"
        "curve the ribbon with em"
        "where is the ribbon"
        "finish the street display with nell"))
   "posy-end"
    (+ common
      #("choose the hand posy with em daw"
        "where are the stems"
        "where is the ribbon"
        "tie the stems with jo"
        "where are the stems"
        "where is the ribbon"
        "where is the wrapping paper"
        "wrap the posy with em"
        "where is the wrapping paper"
        "finish the hand posy with em"))})

(setv optional-walkthroughs
  {"display-end"
    (+ common
      #("discuss the written words with jo"
        "discuss the early time with em"
        "discuss the hall with nell"
        "discuss the flower ideas with jo"
        "discuss the note with nell"
        "what did em mean"
        "what does nell think"
        "choose the street display with em"
        "what has em chosen"
        "where are the stems"
        "spread the stems with jo"
        "where are the stems"
        "where is the ribbon"
        "curve the ribbon with em"
        "where is the ribbon"
        "finish the street display with nell"))
   "posy-end"
    (+ common
      #("discuss the written words with jo"
        "discuss the early time with em"
        "discuss the hall with nell"
        "choose the hand posy with em"
        "what has em chosen"
        "where are the stems"
        "where is the ribbon"
        "tie the stems with jo"
        "where are the stems"
        "where is the ribbon"
        "discuss the flower ideas with jo"
        "where is the wrapping paper"
        "wrap the posy with em"
        "where is the wrapping paper"
        "discuss the note with nell"
        "finish the hand posy with em"))})
