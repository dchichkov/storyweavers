"A lid finds a place in Morgan's rehearsal."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "morgan-dill-gloves")
      morgan (v.fact "morgan-dill")
      ada (v.fact "ada-firth")
      nora (v.fact "nora-vale")
      home (v.fact "alderbank-27-alder-close")
      road (v.fact "alder-close")
      lane "wren-lane"
      lid "dill-rehearsal-lid"
      crate "dill-rehearsal-crate"
      rail "dill-rehearsal-rail")

(assert (= (gloves.one "owner") morgan.id))
(assert (= (gloves.attribute "base") "wool"))
(assert (gloves.allowed? "shift" morgan.id))
(assert (and (in lane (road.targets "joins"))
             (= (road.attribute "access") "open")
             (= (get home.fields "access") "family")))
(assert (and (= (get morgan.fields "pronouns") "they")
             (= (get ada.fields "pronouns") "she")
             (= (get nora.fields "pronouns") "she")))

(setv entry-room road.id
      anchor-facts #("morgan-dill-gloves" "morgan-dill" "ada-firth"
                     "nora-vale" "alderbank-27-alder-close" "alder-close"))

(defn lid-place [w] (at-item w lid))
(defn glove-place [w] (at-item w gloves.id))

(defn press-result [w]
  (if (in "press-edge" w.story)
    "Ada pressed one edge. The other edge jumped and the lid rattled; pressing it did not stop the sound."
    "Ada has not yet pressed the lid."))

(defn nora-listening [w]
  (cond
    (in "try-tap" w.story)
      "Nora has heard Ada leave a space for one deliberate tap. She can listen for the words after it."
    (in "quiet-rehearsal" w.story)
      "Nora has heard Ada try the words with the lid resting on wool."
    (in "compare" w.story)
      "Nora heard the rattle stop when the lid left the crate. She no longer thinks every sound has to be shut out."
    (in "press-edge" w.story)
      "Nora heard the rattle cut across the words. She wants to hear the end of the line."
    True
      "Nora is waiting to hear Ada's line."))

(defn plan-state [w]
  (cond
    (in "cushion" w.story)
      "Morgan's gloves are under the lid on the crate."
    (in "angle" w.story)
      "The lid is on the rail, ready for a deliberate tap."
    (in "choose-quiet" w.story)
      "Ada chose the wool plan. The choice alone did not move the lid."
    (in "choose-sound" w.story)
      "Ada chose the tap plan. The choice alone did not move the lid."
    (in "offer-plans" w.story)
      "Ada can try wool under the lid or make a place for one tap."
    True
      "The group has not yet chosen what to do with the lid."))

(defn glove-agreement [w]
  (cond
    (in "cushion" w.story)
      "Morgan agreed to use their gloves under the lid for this rehearsal; they are on the crate."
    (in "borrow-wool" w.story)
      "Morgan agreed to use their gloves under the lid. They have not placed them there yet."
    True
      "Morgan owns the gloves and has not agreed to put them under the lid."))

(setv story-type
  (connected-story
    "The Lid Between Two Lines"
    road.id
    "CLACK! A metal lid jumps on a wooden crate as Ada is halfway through a line. Morgan's hands are still in the air where they had been marking the pause; Nora has missed the last words. The three are practicing on Alder Close. Morgan brought their small wool gloves from home, and holds them now. Ada looks at the lid as if it has spoken out of turn."
    "Find out what makes the lid rattle, then help the three make room for the words."
    {"quiet-end" #("wool-under-lid"
                   "The lid rests on Morgan's wool gloves on the crate. Ada's next line has room to be heard.")
     "sound-end" #("tap-on-rail"
                   "The lid rests on the rail. Ada has made a place for one tap before her next line.")}
    #(
      (Beat "press-edge" "press-edge" ada.id
        "You point to the edge that is jumping. Ada presses it with one finger. The far edge jumps up and goes CLACK against the crate; her finger comes away and the lid settles where it was. ‘Well, that was worse,’ she says, with a quick laugh. Nora covers one ear, then asks what the last word was. Ada hasn't finished the line."
        "Ada's attempt failed; the lid remains on the crate."
        :pattern "ask ?thing to press the edge")

      (Beat "hear-ada" "hear-ada" ada.id
        "‘I thought I could hold that edge down and keep going,’ Ada says. She taps her own knee instead of the lid. ‘I want to get to the end without shouting. It is a little line, not a speech across a field.’ Morgan smiles at that. Nora says she would like to hear the little line, if it gets a chance."
        "Ada wants the words heard without shouting."
        :after #("press-edge") :pattern "ask ?thing about the line")

      (Beat "hear-morgan" "hear-morgan" morgan.id
        "Morgan turns the gloves over in their hands. The tan wool has gray trim, and the pair looks small against the crate. ‘The lid is touching wood,’ they say quietly. ‘I heard it there, not out in the road. We could lift it clear and listen again.’ Ada steps back, leaving you room to reach the lid."
        "Morgan suggested testing the lid away from the wood."
        :after #("hear-ada") :pattern "ask ?thing where the sound starts")

      (Beat "lift-lid" "lift-lid" morgan.id
        "You lift the lid from the crate and rest it on the nearby rail. Its edge gives one thin tap as it lands, then stays quiet. Ada says her last few words again; this time Nora hears them. Morgan points from the lid to the bare top of the crate. ‘It was meeting that wood over and over,’ they say."
        "The lid was lifted from the crate to the rail."
        :after #("hear-morgan") :reveal #(#(lid rail))
        :pattern "lift the lid with ?thing")

      (Beat "compare" "compare" nora.id
        "‘I was ready to send the lid away,’ Nora says. ‘I thought the sound came from the road, and that we'd have to talk over it.’ She looks at the lid on the rail. ‘One tap didn't hide the words. It was the rattling that did.’ Ada tries a short pause with her mouth open, waiting for an imaginary tap."
        "Nora heard the difference and changed her mind about the sound."
        :after #("lift-lid") :pattern "compare the sounds with ?thing")

      (Beat "return-lid" "return-lid" ada.id
        "At Ada's request, you bring the lid back to the crate. It rocks once and settles on the wood. ‘Now we know what we are changing,’ she says. Morgan holds their gloves clear while Nora watches the edge. Ada doesn't press it again. She says the line softly, stopping before the place where the sound caught her."
        "The lid returned to the crate for the choice."
        :after #("compare") :reveal #(#(lid crate))
        :pattern "return the lid with ?thing")

      (Beat "offer-plans" "offer-plans" ada.id
        "Ada points first to Morgan's gloves, then to the rail. ‘Wool under it might give us a quiet line. Or the lid could go on the rail, and we could leave a space for one tap.’ Morgan says the gloves are theirs to offer, and no one should assume they will offer them. Nora wants to try either plan with the actual words."
        "Ada offered a wool plan and a tap plan."
        :after #("return-lid") :pattern "weigh the two plans with ?thing")

      (Beat "choose-quiet" "choose-quiet" ada.id
        "‘Let's hear the words without the rattle first,’ Ada says. She chooses the wool plan and looks to Morgan rather than reaching for their gloves. The lid is still on the crate. Nora says she will listen from the same place as before, so she can tell whether the end of the line comes through."
        "Ada chose the wool plan; nothing moved."
        :after #("offer-plans") :group "lid-plan"
        :pattern "choose the wool plan with ?thing")

      (Beat "borrow-wool" "borrow-wool" morgan.id
        "Morgan opens their hands and looks at the wool pair. ‘Yes. I'll put them under the lid for this rehearsal,’ they say. ‘I want them back when we're done; they keep my hands warm.’ They still hold the gloves. Ada waits beside the crate, and Nora gives Morgan a little more room to reach its top."
        "Morgan agreed to place their gloves under the lid for this rehearsal."
        :after #("choose-quiet") :pattern "request the wool from ?thing")

      (Beat "cushion" "cushion" morgan.id
        "You lift the lid just clear of the crate. Morgan lays their gloves on the wood, side by side, and you lower the lid onto the wool. It settles without the sharp clack. Morgan draws their hands back and watches the edge for a moment. Ada is ready to try the line, but she has not spoken it yet."
        "Morgan placed the gloves on the crate and the lid was lowered onto them."
        :after #("borrow-wool") :reveal #(#(gloves.id crate) #(lid gloves.id))
        :pattern "settle the lid with ?thing")

      (Beat "quiet-rehearsal" "quiet-rehearsal" ada.id
        "Ada takes a breath and speaks the line from the beginning. Her voice is bright at first, then softer at the end. The lid stays on the wool without rattling across the words. Nora repeats the last word correctly. ‘There it is,’ Ada says, pleased, and tries the little pause once more without making it longer."
        "Ada rehearsed the line with the lid on the gloves."
        :after #("cushion") :pattern "rehearse the quiet line with ?thing")

      (Beat "quiet-end" "quiet-end" nora.id
        "Nora says the end reached her without Ada having to raise her voice. She asks for the line once more because she likes how it sounds, not because she missed a word. Morgan stands by the crate; their gloves are still under the lid, where they agreed to leave them for the rehearsal. Ada begins again."
        "Nora heard the quiet line; the gloves remain under the lid."
        :after #("quiet-rehearsal") :pattern "hear the quiet ending with ?thing")

      (Beat "choose-sound" "choose-sound" ada.id
        "Ada chooses the tap. ‘Not all that clatter,’ she says, ‘just one sound in the space before the last words.’ Nora nods, ready to listen for what follows it. The lid is still on the crate; nobody has moved it as part of the choice. Morgan keeps hold of their gloves and watches Ada mark the pause."
        "Ada chose the tap plan; nothing moved."
        :after #("offer-plans") :group "lid-plan"
        :pattern "choose the tap plan with ?thing")

      (Beat "angle" "angle" morgan.id
        "You lift the lid and set its edge against the rail. Morgan steadies the rail while you find a place where the lid can rest. A light touch gives a single clear tap instead of the long rattle on the crate. Morgan keeps their gloves in hand. Ada holds up one finger: one tap, then the words."
        "The lid moved from the crate to the rail."
        :after #("choose-sound") :reveal #(#(lid rail))
        :pattern "angle the lid with ?thing")

      (Beat "try-tap" "try-tap" ada.id
        "Ada starts her line and stops at her raised finger. You touch the lid once. Tap. She waits until the sound has gone, then says the last words. The first time, she comes in too soon; the second time, the words are clear. ‘Oh, that space is longer than I thought,’ she says, with a smile at Nora."
        "Ada found a space for one tap and the words after it."
        :after #("angle") :pattern "try the tap with ?thing")

      (Beat "invite-listener" "invite-listener" morgan.id
        "Morgan moves their raised hand down at the place for the tap. They don't touch the lid. ‘Nora, listen for the next words, not just the sound,’ they say. Nora nods and shifts her attention back to Ada. The gloves remain in Morgan's hands, while the lid rests against the rail within your reach."
        "Morgan gave Nora a cue to listen after the tap."
        :after #("try-tap") :pattern "make a listening cue with ?thing")

      (Beat "sound-end" "sound-end" nora.id
        "Nora hears the tap, then Ada's last words in the space after it. ‘I thought I wanted no sound at all,’ she says. ‘I wanted a chance to hear what came next.’ Ada grins and keeps her finger raised for another try. The lid stays on the rail, and Morgan holds their own gloves."
        "Nora heard the words after the tap; the lid remains on the rail."
        :after #("invite-listener") :pattern "hear the tapped ending with ?thing")

      (Beat "witness" "witness" nora.id
        "Nora remembers what she heard during the first test. ‘When you lifted the lid, there was one tap as it landed. Then Ada could finish. Before that, the clack sounds came so close together that I lost her last word.’ She rubs her ear and smiles. ‘I didn't know a small lid could take up so much of a line.’"
        "Nora described the earlier comparison."
        :after #("compare") :pattern "ask ?thing what she heard")

      (Beat "wool-detail" "wool-detail" morgan.id
        "‘Wool, with gray trim,’ Morgan says of their gloves. ‘I brought them out for my hands. They're small and light, but warm enough for me.’ They remember seeing the lid jump on the crate. ‘A soft layer might change the sound where the two meet. We'd have to try it to know what happens here.’"
        "Morgan described the gloves and their idea for a soft layer."
        :after #("hear-morgan") :pattern "ask ?thing about the wool")

      (Beat "line-detail" "line-detail" ada.id
        "Ada says the line is about waiting for someone to answer. ‘That's why I want a real space in it. If I rush on, it sounds as if I've asked and answered myself.’ She gives you a look, waits a moment, and adds, ‘See? You nearly had time to say something.’ Her bright laugh breaks the pause."
        "Ada explained why the pause matters to her line."
        :after #("hear-ada") :pattern "ask ?thing why she pauses")

      (Beat "tap-detail" "tap-detail" morgan.id
        "Morgan recalls the test on the rail. ‘The first tap had an end. On the crate, the edge kept meeting the wood again.’ They make a small movement with one finger, without touching the lid. ‘A sound can give a listener a place to wait, if the next words don't arrive on top of it.’"
        "Morgan described the earlier single tap."
        :after #("compare") :pattern "ask ?thing about the single tap")
      )
    :rooms [road.id lane home.id]
    :closed [home.id]
    :cast {morgan.id road.id ada.id road.id nora.id road.id}
    :props {gloves.id morgan.id lid crate crate road.id rail road.id}
    :local {lid (Entity "feature" "the metal lid" #("lid")
                       "A light metal lid with a shallow edge.")
            crate (Entity "feature" "the wooden crate" #("crate")
                         "A wooden crate with a broad top.")
            rail (Entity "feature" "the low rail" #("rail")
                        "A low rail beside the public way.")}
    :fixtures [gloves.id lid crate rail]
    :open-holders {crate "on" rail "on" gloves.id "on"}
    :aliases {morgan.id #("morgan") ada.id #("ada") nora.id #("nora")
              gloves.id #("gloves")}
    :answers {"where is the lid" lid-place
              "where are morgans gloves" glove-place
              "what happened when ada pressed" press-result
              "what did nora hear" nora-listening
              "what is the plan" plan-state
              "what did morgan agree" glove-agreement}
    :village v))

(setv common
  #("ask ada to press the edge"
    "what happened when ada pressed"
    "where is the lid"
    "ask ada about the line"
    "ask morgan where the sound starts"
    "lift the lid with morgan"
    "where is the lid"
    "compare the sounds with nora"
    "where is the lid"
    "return the lid with ada"
    "where is the lid"
    "weigh the two plans with ada"))

(setv quiet-route
  #("choose the wool plan with ada"
    "where are morgans gloves"
    "request the wool from morgan"
    "where is the lid"
    "settle the lid with morgan"
    "where is the lid"
    "where are morgans gloves"
    "rehearse the quiet line with ada"
    "hear the quiet ending with nora"))

(setv sound-route
  #("choose the tap plan with ada"
    "where is the lid"
    "angle the lid with morgan"
    "where is the lid"
    "try the tap with ada"
    "make a listening cue with morgan"
    "hear the tapped ending with nora"))

(setv walkthroughs
  {"quiet-end" (+ common quiet-route)
   "sound-end" (+ common sound-route)})

(setv optional-walkthroughs
  {"quiet-end"
   (+ common
      #("go to wren lane"
        "go to alder close"
        "ask nora what she heard"
        "ask morgan about the wool"
        "ask ada why she pauses"
        "ask morgan about the single tap"
        "what did nora hear"
        "what is the plan")
      quiet-route)
   "sound-end"
   (+ common
      #("ask ada why she pauses"
        "ask morgan about the wool"
        "ask nora what she heard"
        "ask morgan about the single tap"
        "what did morgan agree")
      sound-route)})
