"A voice in Nell's pocket tin sends an early guest the wrong way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "nell-lake-pocket-tin")
      nell (v.fact "nell-lake")
      bryn (v.fact "bryn-lake")
      bea (v.fact "bea-cruz")
      home (v.fact "northmere-23-mirror-turn")
      street (v.fact "mirror-turn")
      patch "tin-voice-patch"
      note "tin-voice-note"
      tray "tin-voice-tray")

(assert (= (tin.one "owner") nell.id))
(assert (and (= (tin.attribute "base") "tin")
             (= (tin.attribute "store") "shelf")
             (tin.allowed? "lend" nell.id)))
(assert (and (= (get nell.fields "pronouns") "she")
             (= (get bryn.fields "pronouns") "they")
             (= (get bea.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("nell-lake-pocket-tin" "nell-lake" "bryn-lake"
                     "bea-cruz" "northmere-23-mirror-turn" "mirror-turn"))

(defn tin-place [w]
  (at-item w tin.id))

(defn note-place [w]
  (at-item w note))

(defn bea-heard [w]
  (cond
    (in "hear-bea" w.story)
    "Bea said she thought the invitation meant she should come back after lunch. The voice in the tin seemed to tell her the same thing."
    (in "read-note" w.story)
    "Bea has read the words that fell from the tin. She hasn't yet said what she thought the invitation meant."
    True
    "Bea heard a voice say to come back later. She hasn't yet explained what she made of it."))

(defn invitation [w]
  (if (in "hear-invite" w.story)
    "Bryn said Bea could come when she liked; the game was to start after lunch. They hadn't meant that she must stay away until then."
    "Bryn hasn't yet explained what they meant by the invitation."))

(defn nell-offer [w]
  (cond
    (in "choose-tray" w.story)
    "Nell chose to lend the tin for the tray plan."
    (in "choose-hand" w.story)
    "Nell chose to let Bea hold the tin for the voice plan."
    (in "make-offer" w.story)
    "Nell offered two ways to start: the visitor can set her tin on the tray, or Bea can hold it for a voice."
    True
    "Nell hasn't yet offered a way to start the game."))

(defn bea-part [w]
  (cond
    (in "tray-end" w.story)
    "Bea chose the first word for the tin on the tray."
    (in "hand-end" w.story)
    "Bea made the first voice while holding the tin."
    (in "tray-word" w.story)
    "Bea has chosen a first word for the tin on the tray."
    (in "hand-voice" w.story)
    "Bea has made a voice with the tin."
    (in "choose-tray" w.story)
    "Bea wants to choose the first word for the tray game."
    (in "choose-hand" w.story)
    "Bea wants to make the first voice herself."
    (in "hear-bea" w.story)
    "Bea wants a part in the game now, not just a place to wait."
    True
    "Bea hasn't yet said what part she wants."))

(setv story-type
 (connected-story
  "Nell's Tin Says Come In"
  street.id
  "‘Come back later!’ A low voice comes from Nell's blue tin. Nell's shoulders shake with a laugh, but Bea stops at the bend instead of coming closer. Bryn looks from Bea to the tin. Nell had brought it out from her shelf for a game; she hadn't expected the voice to make Bea turn away."
  "Find out what Bea understood, then help her take a real part in the game."
  {"tray-end" #("first-word" "Bea's word begins the game, with Nell's tin on the tray.")
   "hand-end" #("first-voice" "Bea's voice begins the game, with Nell's tin in her hands.")}
  #(
   (Beat "answer-joke" "answer-joke" nell.id
    "‘That was me!’ Nell says, lifting her face from the tin. She shakes it, and a folded bit of paper slips onto a clear patch of paving. ‘I put the words in so the tin would know what to say.’ Bryn starts to laugh, then sees Bea's face. Bea hasn't come any nearer. Nell's smile goes small."
    "Nell showed how she made the voice; a note fell onto the paving."
    :reveal #(#(note patch))
    :pattern "answer ?thing about the voice")

   (Beat "read-note" "read-note" bea.id
    "You ask Bea to read the note with you. It says, ‘COME BACK LATER,’ in large, uneven letters. Bea reads it twice, once aloud and once very quietly. Nell looks at the paper and then at Bea. ‘I thought it was funny,’ she says. Bea rubs a finger along the fold without picking the note up."
    "Bea read Nell's joke aloud."
    :after #("answer-joke")
    :pattern "read the note with ?thing")

   (Beat "hear-bea" "hear-bea" bea.id
    "‘I came early,’ Bea says. ‘Bryn said the game would start after lunch. I thought that meant I shouldn't come in until then.’ The voice of the tin seemed to say the same thing. She wants to play, but she doesn't want to stand about while everyone else gets ready. Nell presses her lips together and listens."
    "Bea explained her mistake and asked for a part in the game."
    :after #("read-note")
    :pattern "hear what ?thing understood")

   (Beat "hear-invite" "hear-invite" bryn.id
    "Bryn gives a little sigh. ‘I said you could come when you liked. I meant we'd start the game after lunch, not that you had to wait outside.’ They look at Bea. ‘I'm glad you're here now.’ Bea nods, though her eyes are still on Nell. Nell is turning the round edge of the tin under her thumb."
    "Bryn explained the invitation and welcomed Bea."
    :after #("hear-bea")
    :pattern "hear the invitation from ?thing")

   (Beat "try-voice" "try-voice" nell.id
    "Nell puts the tin near her mouth again. ‘Come back later,’ she says, then stops. ‘Oh. It sounds as if the tin means it.’ She hadn't thought about Bea hearing those words after the invitation. ‘Sorry, Bea. I wanted you to laugh with me, not go away.’ Bea's face grows soft. ‘Can it say something else?’"
    "Nell heard the joke as Bea had heard it and said sorry."
    :after #("hear-invite")
    :pattern "test the voice with ?thing")

   (Beat "make-offer" "make-offer" bea.id
    "Bea comes closer. ‘I could choose what it says. Or I could be the voice.’ Nell likes both ideas. She offers to lend you her tin so you can set it on the small tray while Bea chooses a word. Or Bea could hold the tin and make the first voice herself. Bea asks you to help them decide."
    "Nell offered two ways for Bea to begin."
    :after #("try-voice")
    :pattern "make a start with ?thing")

   (Beat "weigh-plans" "weigh-plans" bryn.id
    "Bryn sets the little tray flat with one hand. ‘A word on the tray, or a voice in Bea's hands,’ they say. Nell points to each in turn. Bea tries a deep voice and then covers her mouth with a smile. Neither plan has started yet. Bryn steps back so that you can ask Nell for the one Bea wants to try."
    "Bryn helped Bea and Nell compare the two plans."
    :after #("make-offer")
    :pattern "weigh the plans with ?thing")

   (Beat "early-detail" "early-detail" bea.id
    "‘I saw the bend before I saw the door,’ Bea says. ‘I thought I could wait there and still be ready on time.’ She had been looking forward to the game, but hadn't known what she could do before it began. ‘I don't mind arriving early,’ she adds. ‘I just like knowing I'm wanted when I do.’"
    "Bea described arriving at the bend."
    :after #("hear-bea")
    :pattern "ask ?thing about arriving early")

   (Beat "invite-detail" "invite-detail" bryn.id
    "Bryn remembers giving the invitation in a hurry. ‘I put the time for the game at the end, and I can see why Bea heard it as the time to arrive.’ They had wanted room to get things ready, not an empty street. ‘Next time I'll say both things plainly,’ they say. Bea gives them a quick nod."
    "Bryn considered how the invitation sounded."
    :after #("hear-invite")
    :pattern "ask ?thing about the invitation")

   (Beat "tin-detail" "tin-detail" nell.id
    "‘It's mine,’ Nell says. ‘I keep little things in it on my shelf. Today I wanted it for the game.’ She shows you the plain blue side and the round edge, then draws it back. ‘If you use it, please ask me first.’ Bea says the tin makes an excellent voice even though it hasn't got a mouth."
    "Nell described her tin and asked to be consulted."
    :after #("try-voice")
    :pattern "ask ?thing about her tin")

   (Beat "word-detail" "word-detail" bea.id
    "‘A word can be an invitation too,’ Bea says. She tries ‘hello’ in a voice so low that Nell has to bend her head to hear it. Then Bea tries it high, and Nell laughs. Bea hasn't chosen a first word for the tray game yet; she enjoys the sound of this one for its own sake."
    "Bea tried the sound of a welcoming word."
    :after #("make-offer")
    :pattern "ask ?thing about a word")

   (Beat "joke-detail" "joke-detail" nell.id
    "Nell says she had wanted the tin to sound as if it could talk without her. ‘I made my voice low and kept my face behind it.’ She had not expected Bea to think the words were meant for her. Nell asks whether a tin could have a very small voice instead. Bea answers in a whisper, ‘Yes, please.’"
    "Nell explained how she made the joke."
    :after #("try-voice")
    :pattern "ask ?thing how the joke worked")

   (Beat "fold-note" "fold-note" bea.id
    "You fold the paper along its old crease and set it on the tray. Bea watches the large letters disappear inside the fold. ‘We can keep the joke without making it the first thing anyone reads,’ she says. Nell agrees. There is still room on the tray for the tin if that is the plan they choose."
    "The visitor folded the note and moved it to the tray."
    :after #("read-note")
    :reveal #(#(note tray))
    :pattern "fold the note with ?thing")

   (Beat "choose-tray" "choose-tray" nell.id
    "You ask Nell for the tray plan. Bea wants to choose a word that the tin can say to someone coming round the bend. Nell agrees to lend you the tin for that, and Bea points to a clear space on the tray. Nell is still holding her tin. ‘Not a long word,’ she says. ‘It has a little voice.’"
    "Nell agreed to lend the tin for Bea's word."
    :after #("weigh-plans")
    :group "tin-choice"
    :pattern "choose the tray plan with ?thing")

   (Beat "place-tin" "place-tin" nell.id
    "Nell passes you the light tin. You set it on the tray where Bea pointed, with the plain blue side facing the bend. It makes a small, bright sound against the tray. Nell bends to listen and asks you to tap it again. ‘First Bea gets her word,’ Bryn says. Bea is already thinking, her mouth half open."
    "The visitor set Nell's lent tin on the tray."
    :after #("choose-tray")
    :reveal #(#(tin.id tray))
    :pattern "set the tin on the tray with ?thing")

   (Beat "tray-word" "tray-word" bea.id
    "Bea studies the blue tin. ‘Welcome,’ she says. Nell tests the word in her low tin voice, then tries it once more with a very small voice. Bea likes the small one better. Bryn stands at the bend and calls back, ‘I heard it!’ The word belongs to Bea, even when Nell is the one saying it."
    "Bea chose welcome as the first word for the tin."
    :after #("place-tin")
    :pattern "choose the first word with ?thing")

   (Beat "tray-end" "tray-end" bryn.id
    "You give the tray a gentle tap. Nell says ‘Welcome’ in the little voice, and Bea waves to Bryn at the bend. Bryn takes a step toward them with a straight face, then breaks into a smile. ‘That's a much better sound to arrive to.’ Bea asks Nell if the tin can learn another word after lunch. Nell says it can learn lots."
    "Bea's word welcomed Bryn to the game."
    :after #("tray-word")
    :pattern "begin the tray game with ?thing")

   (Beat "choose-hand" "choose-hand" nell.id
    "You ask Nell about the voice plan. Bea wants to hold the tin and make it speak for herself. Nell agrees, though she keeps it in her own hands for the moment. ‘Make it sound little,’ she suggests. Bea shakes her head. ‘First it will sound enormous.’ Nell laughs. The two of them wait for you to begin."
    "Nell agreed that Bea could hold the tin."
    :after #("weigh-plans")
    :group "tin-choice"
    :pattern "choose the voice plan with ?thing")

   (Beat "offer-tin" "offer-tin" nell.id
    "You ask Nell to offer the tin. She holds it out, and Bea takes it in both hands. The round edge fits against Bea's palms; she turns the plain side toward Nell. ‘It doesn't look enormous,’ Nell says. Bea draws a deep breath. Bryn puts a hand over their mouth, ready to hear what comes out."
    "Nell passed her tin to Bea."
    :after #("choose-hand")
    :reveal #(#(tin.id bea.id))
    :pattern "offer the tin to bea with ?thing")

   (Beat "hand-voice" "hand-voice" bea.id
    "Bea holds the tin near her face. ‘COME IN!’ she calls, in a voice much bigger than the tin. Nell jumps, then gives an answering shout. Bryn laughs so hard they have to lean on the tray. Bea tries again in a tiny voice, and Nell leans close to catch it. ‘This tin can do both,’ Bea says."
    "Bea made a large voice and a small voice with the tin."
    :after #("offer-tin")
    :pattern "hear the first voice from ?thing")

   (Beat "hand-end" "hand-end" bryn.id
    "At your request, Bryn walks to the bend and comes back as the next guest. Bea keeps the tin in her hands and gives them a small ‘Come in.’ Nell opens her arms wide enough for Bryn to pass between. ‘I'm early,’ Bryn says. ‘Good,’ says Bea, and makes the tin say it again."
    "Bea welcomed Bryn with her own tin voice."
    :after #("hand-voice")
    :pattern "begin the voice game with ?thing")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {nell.id street.id bryn.id street.id bea.id street.id}
  :props {tin.id nell.id patch street.id note None tray street.id}
  :local {patch (Entity "feature" "the clear patch" #("patch")
                       "A clear patch of paving beside the bend.")
          note (Entity "feature" "the folded note" #("note" "paper")
                       "A bit of paper with large, uneven letters inside.")
          tray (Entity "feature" "the small tray" #("tray")
                       "A small tray with room for a tin and a folded note.")}
  :details {street.id "Mirror Turn bends past the front path. The paving is dry, and there is room to stand together."
            home.id "The Lake family home stands by the street."
            tin.id "Nell's light, blue, oval tin has a plain face and a round edge."
            nell.id "Nell has a quick smile and a low voice."
            bryn.id "Bryn speaks in a warm voice and watches Nell and Bea."
            bea.id "Bea stands at the bend, listening."}
  :aliases {nell.id #("nell") bryn.id #("bryn") bea.id #("bea")
            tin.id #("tin" "pocket tin")}
  :fixtures [tin.id patch note tray]
  :open-holders {patch "on" tray "on"}
  :answers {"where is the tin" tin-place
            "where is the note" note-place
            "what did bea hear" bea-heard
            "what did bryn mean" invitation
            "what has nell offered" nell-offer
            "how is bea joining" bea-part}
  :village v))

(setv common
  #("answer nell about the voice"
    "read the note with bea"
    "hear what bea understood"
    "hear the invitation from bryn"
    "test the voice with nell"
    "make a start with bea"
    "weigh the plans with bryn"))

(setv tray-route
  #("choose the tray plan with nell"
    "set the tin on the tray with nell"
    "choose the first word with bea"
    "begin the tray game with bryn"))

(setv hand-route
  #("choose the voice plan with nell"
    "offer the tin to bea with nell"
    "hear the first voice from bea"
    "begin the voice game with bryn"))

(setv extra
  #("ask bea about arriving early"
    "ask bryn about the invitation"
    "ask nell about her tin"
    "ask bea about a word"
    "ask nell how the joke worked"
    "fold the note with bea"))

(setv walkthroughs
  {"tray-end" (+ common tray-route)
   "hand-end" (+ common hand-route)})

(setv optional-walkthroughs
  {"tray-end" (+ common extra tray-route)
   "hand-end" (+ common extra hand-route)})
