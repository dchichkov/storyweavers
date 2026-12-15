"Stitch at the Window and the Small Drum."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      stitch (v.fact "maplefold-stitch")
      moss (v.fact "moss-dan")
      rin (v.fact "rin-dan")
      ray (v.fact "ray-soto")
      home (v.fact "maplefold-23-red-sill")
      street (v.fact "red-sill")
      tray "stitch-round-tray"
      lid "stitch-round-lid"
      cloth "stitch-round-cloth"
      bead "stitch-round-bead")

(assert (and (= (stitch.one "owner") moss.id)
             (= (stitch.one "home") home.id)))
(assert (= (stitch.attribute "toy") "string"))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get moss.fields "pronouns") "they")
             (= (get rin.fields "pronouns") "they")
             (= (get ray.fields "pronouns") "he")))
(assert (and (= (street.attribute "access") "open")
             (in "maple-drive" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("maplefold-stitch" "moss-dan" "rin-dan" "ray-soto"
                     "maplefold-23-red-sill" "red-sill"))

(defn bead-place [w]
  (at-item w bead))

(defn listener [w]
  (cond
    (or (.get w.story "tin-listen") (.get w.story "cloth-listen"))
      "Rin listened to Ray's call and has turned back toward the game."
    (.get w.story "switch")
      "Rin is listening with their back to the game. Ray is the caller, and you move the bead."
    (.get w.story "test")
      "Ray is listening with his back to the game. Rin made the first landing."
    (.get w.story "ray-wants")
      "Ray is listening with his back to the game. Rin is to make the first landing."
    True
      "Ray wants to listen to a round, but the round has not started."))

(defn first-sound [w]
  (cond
    (.get w.story "guess")
      "Ray heard a clack and guessed the tin lid. Rin had meant to use the cloth."
    (.get w.story "test")
      "The bead made a clack on the tin lid. Ray has not given his guess yet."
    True
      "The bead has not made the first sound of the round yet."))

(defn next-plan [w]
  (cond
    (.get w.story "tin-place")
      "You set the bead on the tin lid for Ray's call."
    (.get w.story "cloth-place")
      "You set the bead on the cloth for Ray's call."
    (.get w.story "choose-tin")
      "You chose the tin lid with Ray. The bead has not moved for that call yet."
    (.get w.story "choose-cloth")
      "You chose the cloth with Ray. The bead has not moved for that call yet."
    (.get w.story "reset")
      "The bead is back on the tray. You and Ray have not chosen its next landing."
    (.get w.story "switch")
      "Ray is the new caller. There is a bead to return before the next call."
    True
      "Ray has not become the caller yet."))

(defn rin-heard [w]
  (cond
    (.get w.story "tin-listen")
      "Rin heard a little clink and guessed the tin lid."
    (.get w.story "cloth-listen")
      "Rin heard a little rustle and said they were not sure."
    (.get w.story "switch")
      "Rin has taken the listening turn but has not given a new guess."
    True
      "Rin has not taken the listening turn yet."))

(defn cat-place [w]
  "Stitch is inside at home. Moss says it likes to play with string; this game is outside.")

(setv story-type
  (connected-story
    "Stitch at the Window and the Small Drum"
    street.id
    "A tin lid rings on Red Sill. Rin has caught it before it can roll into the street, and a small wooden bead jumps in a tray. Ray laughs, then turns his back. ‘Can I have a round where I only hear?’ he asks. At the window of 23 Red Sill, Stitch watches from inside. Moss holds the window shut and looks at the three things on the pavement."
    "Play a round by sound, then change who listens and help Ray make a new call."
    {"tin-end" #("tin-round" "The bead remains on the tin lid. Rin can see it now, and Ray has had his turn as caller.")
     "cloth-end" #("cloth-round" "The bead remains on the cloth. Rin can see it now, and Ray has had his turn as caller.")}
    #(
      (Beat "notice" "notice-ring" moss.id
        "Moss steadies the tray with one hand. ‘That lid has a big voice for its size,’ they say. Inside the window, Stitch's pointed ears turn toward the sound. Moss smiles at the cat, then at Ray. ‘We can play out here, and Stitch can stay in.’ Rin puts the lid beside a folded cloth and waits for your hand to leave the tray."
        "Moss made space for the sound game outside."
        :pattern "notice the ring with ?thing")

      (Beat "ray-wants" "hear-ray" ray.id
        "Ray faces the other way, his hands at his sides. ‘Don't tell me which place you use. I want to hear it and guess.’ He can hear the people beside him and the steps on the street, but he cannot see the bead while he faces away. ‘If I get it wrong, don't help too soon,’ he adds and grins."
        "Ray chose to listen without watching the bead."
        :after #("notice") :pattern "ask ?thing for a round")

      (Beat "rin-wants" "hear-rin" rin.id
        "Rin points to the cloth. ‘I want a soft sound. Not a big lid sound.’ They hold a finger above the bead without moving it. The tray, the lid and the folded cloth are close together on the pavement. Moss suggests that Rin wait until Ray is facing away. Rin peeps at his back and says, ‘Ready.’"
        "Rin wanted the bead to land softly."
        :after #("ray-wants") :pattern "hear rins plan from ?thing")

      (Beat "cat-window" "ask-stitch" moss.id
        "Moss follows your glance to the window. ‘That's Stitch. It likes string, but I haven't brought any out for this game.’ The small gray cat sits inside; its long tail is curled beside it. Moss rests a hand on the shut window. ‘It can watch from there while we make our odd little noises out here.’"
        "Moss pointed out Stitch inside the home."
        :after #("notice") :pattern "ask ?thing about stitch")

      (Beat "test" "test-landing" rin.id
        "Rin reaches for the bead and aims for the folded cloth. Their sleeve brushes the edge of the tin lid. The bead slips from their fingers onto the lid instead, making a sharp little clack. Ray lifts his head but keeps facing away. Rin freezes with their hand over the tin. ‘Oh. That wasn't the soft one,’ they whisper to you."
        "Rin accidentally moved the bead onto the tin lid."
        :after #("rin-wants") :reveal #(#(bead lid))
        :pattern "test the soft landing with ?thing")

      (Beat "guess" "hear-guess" ray.id
        "‘Tin,’ Ray says. ‘It went clack, not thump.’ Rin turns the lid a little with one finger, leaving the bead where it is. ‘Yes, but I meant the cloth!’ Ray laughs and turns just enough for Moss to show him. ‘Then I heard where it landed, not where you meant it to go.’ Rin studies the small gap between lid and cloth."
        "Ray guessed the actual landing, not Rin's intended one."
        :after #("test") :pattern "hear the first guess from ?thing")

      (Beat "switch" "switch-turn" moss.id
        "‘Half a round each,’ Moss says. ‘Ray, would you like to call now? Rin can listen.’ Ray turns back toward the tray. Rin turns away and puts both hands behind their back. You stand beside Ray, where he can show you a place without Rin seeing it. Moss stays by the window, watching both the game and Stitch inside."
        "Ray became the caller and Rin became the listener."
        :after #("guess") :pattern "change the listening turn with ?thing")

      (Beat "call-practice" "practice-call" ray.id
        "Ray bends close enough to speak just to you. ‘I'll tell you where to set it. Then I'll be quiet while Rin listens.’ He points first to the lid and then to the cloth, without touching either. Rin, facing away, says they cannot hear his words. Ray straightens and raises a hand so they know he is ready."
        "Ray prepared to call a landing privately to the visitor."
        :after #("switch") :pattern "learn the new call from ?thing")

      (Beat "reset" "reset-bead" ray.id
        "Ray points to the bead still resting on the lid. You lift it between finger and thumb and return it to the tray. It taps once against the wood. Rin hears the tap but keeps facing away. ‘That was getting ready,’ Ray says. ‘The next sound is the one to guess.’ The lid and cloth wait on either side of the tray."
        "The visitor returned the bead from the lid to the tray."
        :after #("call-practice") :reveal #(#(bead tray))
        :pattern "return the bead to the tray with ?thing")

      (Beat "choose-tin" "choose-tin" ray.id
        "Ray puts his hand near the tin lid and looks at you. You point to it. He nods and whispers, ‘The lid, then. Let's see if a little sound is enough.’ Rin cannot see your hands and Ray does not say the name aloud. The bead is still in the tray; choosing the lid has not made it move."
        "The visitor and Ray chose the tin lid."
        :after #("reset") :group "landing-choice"
        :pattern "choose the tin with ?thing")

      (Beat "tin-place" "place-tin" ray.id
        "Ray holds still. You lift the bead from the tray and set it gently on the tin lid. Even gently, it gives a clear little clink. The lid does not roll this time, and the bead stays near its middle. Rin tips their head toward the sound. Ray presses his lips together, waiting rather than giving the answer away."
        "The visitor moved the bead from the tray onto the tin lid."
        :after #("choose-tin") :reveal #(#(bead lid))
        :pattern "set the bead on tin with ?thing")

      (Beat "tin-listen" "listen-tin" rin.id
        "‘The lid!’ Rin says, still facing away. ‘Only a little clink this time.’ Ray gives you a quick smile but lets Rin turn before he says anything. Rin sees the bead on the lid and taps the pavement beside it, not the lid itself. ‘I made a bigger sound by mistake. Yours was small, but I heard it.’"
        "Rin heard a clink and guessed the tin lid."
        :after #("tin-place") :pattern "hear the little clink from ?thing")

      (Beat "tin-end" "finish-tin" moss.id
        "Moss lets go of the window and comes a step closer to the tray. Stitch remains inside, looking out. Ray gives Rin the place beside him, and they both look at the bead on the lid. No one touches it again. Moss leans down as if to listen too. ‘A very small drum,’ they say quietly. ‘It needs a very small band.’"
        "The bead remained on the lid at the end of the round."
        :after #("tin-listen") :pattern "finish the tin round with ?thing")

      (Beat "choose-cloth" "choose-cloth" ray.id
        "Ray holds his hand over the folded cloth and looks at you. You point to it. He nods and whispers, ‘The cloth, then. Maybe Rin will hear almost nothing.’ Rin cannot see your hands, and Ray does not say the name aloud. The bead is still in the tray; you have chosen its landing but have not moved it."
        "The visitor and Ray chose the folded cloth."
        :after #("reset") :group "landing-choice"
        :pattern "choose the cloth with ?thing")

      (Beat "cloth-place" "place-cloth" ray.id
        "Ray holds still. You lift the bead from the tray and lower it onto the folded cloth. The cloth gives a faint rustle, but the bead makes no clear clack. It rests in a small fold instead of rolling. Rin tips their head toward the sound. Ray waits with his mouth shut, though his smile is getting harder to hide."
        "The visitor moved the bead from the tray onto the cloth."
        :after #("choose-cloth") :reveal #(#(bead cloth))
        :pattern "set the bead on cloth with ?thing")

      (Beat "cloth-listen" "listen-cloth" rin.id
        "Rin waits, then says, ‘I heard your sleeve. Was there a bead sound?’ Ray shakes his head, then remembers Rin is facing away. ‘There was a little rustle,’ he says. ‘You can turn now.’ Rin sees the bead in the fold. ‘I wasn't sure,’ they say, and put a finger beside it without lifting it."
        "Rin heard a rustle but was not sure where the bead landed."
        :after #("cloth-place") :pattern "hear the quiet guess from ?thing")

      (Beat "cloth-end" "finish-cloth" moss.id
        "Moss lets go of the window and comes a step closer to the tray. Stitch remains inside, looking out. Ray gives Rin the place beside him, and they both look at the bead in the cloth fold. No one touches it again. Moss bends close, then says in a quiet voice, ‘That bead is wearing soft shoes.’ Rin puts a hand over their mouth."
        "The bead remained on the cloth at the end of the round."
        :after #("cloth-listen") :pattern "finish the cloth round with ?thing")

      (Beat "mistake-talk" "talk-mistake" rin.id
        "Rin holds up the sleeve that brushed the lid. ‘I thought my hand was over the cloth. It wasn't.’ They show you the space between the two places without moving either one. ‘Ray got the real sound, not the sound I wanted to make.’ Their quick smile returns. ‘Next time I can look at my sleeve as well as my hand.’"
        "Rin explained how the first landing went wrong."
        :after #("guess") :pattern "ask ?thing about the missed landing")

      (Beat "hearing-talk" "talk-hearing" ray.id
        "Ray remembers the first clack. ‘I knew that sound was the lid, but I didn't know Rin meant to use the cloth.’ He rubs a finger against his ear and smiles. ‘A sound can tell me something without telling me everything.’ He looks toward Rin. ‘I liked waiting to guess. It gave the little noise a chance to be important.’"
        "Ray described what the first sound did and did not tell him."
        :after #("guess") :pattern "ask ?thing about the first sound")

      (Beat "moss-talk" "talk-moss" moss.id
        "Moss says, ‘Rin likes a plan they can show with their hands. Ray likes to wait and work a sound out.’ They glance toward the window. ‘Stitch likes string.’ The cat shifts its ears at a passing step. Moss smiles. ‘I wanted a quiet rest, but I don't mind a small game with the rest.’"
        "Moss described what each of them enjoyed."
        :after #("notice") :pattern "ask ?thing about the game")

      (Beat "sound-talk" "talk-sound" rin.id
        "Rin points toward the lid and the cloth. ‘They don't sound alike when something lands on them.’ They stop before touching either one. ‘The first time, I wanted soft and got clack. Ray heard the clack.’ They look pleased at having found the words for it. ‘I wanted to try being the one who listens, too.’"
        "Rin recalled the different landing sounds and their wish to listen."
        :after #("guess") :pattern "ask ?thing about the landing sounds")
     )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {moss.id street.id rin.id street.id ray.id street.id stitch.id home.id}
    :props {tray street.id lid street.id cloth street.id bead tray}
    :local {tray (Entity "feature" "the wooden tray" #("tray")
                   "A small wooden tray with room for a bead.")
            lid (Entity "feature" "the tin lid" #("lid" "tin lid")
                  "A round tin lid with a shallow middle.")
            cloth (Entity "feature" "the folded cloth" #("cloth" "folded cloth")
                    "A soft cloth folded into a small square.")
            bead (Entity "feature" "the wooden bead" #("bead" "wooden bead")
                   "A small smooth wooden bead.")}
    :fixtures [stitch.id tray lid cloth bead]
    :open-holders {tray "on" lid "on" cloth "on"}
    :aliases {moss.id #("moss") rin.id #("rin") ray.id #("ray") stitch.id #("stitch")}
    :answers {"where is the bead" bead-place
              "who is listening" listener
              "what was the first sound" first-sound
              "what is the next plan" next-plan
              "what did rin hear" rin-heard
              "where is stitch" cat-place}
    :village v))

(setv common
  #("notice the ring with moss"
    "ask ray for a round"
    "hear rins plan from rin"
    "where is the bead"
    "test the soft landing with rin"
    "where is the bead"
    "hear the first guess from ray"
    "change the listening turn with moss"
    "learn the new call from ray"
    "where is the bead"
    "return the bead to the tray with ray"
    "where is the bead"))

(setv walkthroughs
  {"tin-end"
   (+ common #("choose the tin with ray"
               "where is the bead"
               "set the bead on tin with ray"
               "where is the bead"
               "hear the little clink from rin"
               "finish the tin round with moss"))
   "cloth-end"
   (+ common #("choose the cloth with ray"
               "where is the bead"
               "set the bead on cloth with ray"
               "where is the bead"
               "hear the quiet guess from rin"
               "finish the cloth round with moss"))})

(setv optional-walkthroughs
  {"cloth-end"
   (+ common #("ask moss about stitch"
               "ask moss about the game"
               "ask rin about the missed landing"
               "ask ray about the first sound"
               "ask rin about the landing sounds"
               "who is listening"
               "what was the first sound"
               "choose the cloth with ray"
               "what is the next plan"
               "where is the bead"
               "set the bead on cloth with ray"
               "where is the bead"
               "hear the quiet guess from rin"
               "what did rin hear"
               "finish the cloth round with moss"))})
