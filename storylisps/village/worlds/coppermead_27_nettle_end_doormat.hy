"Jay and Mika try two ways to notice an arrival."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "coppermead-27-nettle-end-doormat")
      home (v.fact "coppermead-27-nettle-end")
      street (v.fact "nettle-end")
      mika (v.fact "mika-north")
      jay (v.fact "jay-north"))

(assert (= (mat.one "kept-at") home.id))
(assert (and (= (mat.attribute "base") "coir")
             (= (mat.attribute "sound") "none")
             (= (mat.attribute "hue") "blue")))
(assert (and (= (get mat.fields "portable") False)
             (not (mat.allowed? "shift" mika.id))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (street.attribute "access") "open")))
(assert (and (= (get mika.fields "pronouns") "they")
             (= (get jay.fields "pronouns") "they")
             (in mika.id (jay.targets "parent"))
             (in jay.id (home.targets "residents"))))

(setv entry-room street.id
      anchor-facts #("coppermead-27-nettle-end-doormat"
                     "coppermead-27-nettle-end" "nettle-end"
                     "mika-north" "jay-north")
      card "arrival-cue-card"
      tin "arrival-cue-tin"
      board "arrival-cue-board"
      tray "arrival-cue-tray")

(defn card-place [w] (at-item w card))
(defn tin-place [w] (at-item w tin))
(defn mat-place [w] (at-item w mat.id))

(defn door-memory [w]
  (if (in "hear-story" w.story)
    "Mika said their boots made no sound on the coir mat. Jay had been listening for the steps they knew from the paving."
    "Mika and Jay haven't yet told you what happened at the door."))

(defn trial-memory [w]
  (cond
    (in "hear-steps" w.story)
      "Jay tapped the tin, but Mika missed the soft sound while steps passed on the street. They heard a harder tap afterward."
    (in "tap-tin" w.story)
      "Jay tapped the tin softly. Mika hasn't yet said what they heard."
    True
      "The tin hasn't been tested on the street."))

(defn choice-state [w]
  (cond
    (in "sight-end" w.story)
      "Jay chose the card. It is on the board, where Mika can see it from their place on the pavement."
    (in "sound-end" w.story)
      "Jay chose the tin. It is on the tray, ready for a person to tap it; Jay has the card."
    (in "test-sight" w.story)
      "The card is on the board, and Mika has tried seeing it from the pavement."
    (in "place-card" w.story)
      "The card is on the board, but Mika hasn't tried the view yet."
    (in "choose-sight" w.story)
      "Jay chose the card. It hasn't been placed on the board yet."
    (in "return-card" w.story)
      "The tin is on the tray, and Jay has the card back."
    (in "test-sound" w.story)
      "The tin is on the tray. Jay tapped it there and Mika heard it."
    (in "place-tin" w.story)
      "The tin is on the tray, but Jay hasn't tested it there yet."
    (in "choose-sound" w.story)
      "Jay chose the tin. It hasn't been placed on the tray yet."
    True
      "Jay hasn't chosen the card or the tin."))

(defn mika-wish [w]
  (if (in "hear-story" w.story)
    "Mika wants a cue that Jay can notice without having to guess whether anyone has arrived."
    "Mika hasn't explained what they want yet."))

(setv story-type
 (connected-story
  "The Quiet Blue Mat"
  street.id
  "Jay reaches for a card and misses. It flaps against their sleeve as Mika comes down the path from 27 Nettle End. ‘You were there all that time?’ Jay asks. Mika lifts a boot and gives the paving a small tap. ‘I thought you'd heard me.’ Beside them are a small board and a tray for a street test. The blue mat is back at home; nobody needs to move it."
  "Help Jay and Mika try a sight or sound cue on the public street."
  {"sight-end" #("card-cue" "The card stays on the board for their sight test.")
   "sound-end" #("tin-cue" "The tin stays on the tray for their sound test.")}

  #((Beat "spill" "catch-card" jay.id
     "Jay tries to catch the card against their coat. Instead, a quick turn of their wrist sends it flying down to the pavement. ‘Oh, that's not the cue I meant!’ they say. Mika bends to see where it landed, and Jay puts out a hand to stop them. ‘Let our visitor try. I want to see if the card is still flat.’"
     "Jay missed the card and it fell on the pavement."
     :reveal #(#(card street.id))
     :pattern "catch the card with ?thing")

    (Beat "lift-card" "lift-card" jay.id
     "You lift the card from the paving and hold it by one corner. A little grit falls away. Jay peers at it through their glasses. ‘Good. I thought I'd bent it.’ The card is still plain and easy to turn in the light. Mika smiles at the careful inspection. Jay asks you to hold it while they explain what went wrong."
     "The visitor lifted the card and holds it."
     :after #("spill")
     :reveal #(#(card "pack"))
     :pattern "lift the card with ?thing")

    (Beat "hear-story" "hear-door-story" mika.id
     "‘Jay was waiting outside,’ Mika says quietly. ‘I came through the door, but they didn't turn. I thought they had heard me.’ Jay shakes their head. They had been listening for Mika's boots on the paving. Mika says the blue coir mat at home made no sound underfoot. ‘I don't want Jay to have to keep guessing where I am.’"
     "Mika explained the missed arrival sound."
     :after #("lift-card")
     :pattern "hear the door story from ?thing")

    (Beat "tap-tin" "try-soft-tap" jay.id
     "Jay brings a little tin from their pocket and taps it with a finger. The sound is thin and quick, almost lost under a pair of steps on the street. ‘That's the sound I had in mind,’ they say. They set the tin on the pavement beside the tray, then look up at Mika, waiting for an answer rather than tapping it again."
     "Jay tried a soft tap and set the tin on the pavement."
     :after #("hear-story")
     :reveal #(#(tin street.id))
     :pattern "try a soft tap with ?thing")

    (Beat "hear-steps" "compare-taps" mika.id
     "‘I missed that one,’ Mika says. Jay looks surprised and taps the tin a little harder where it rests. This time Mika turns. The sound is clear, though not very lovely. Jay laughs. ‘It sounds worse, but you heard it!’ Mika nods. They would rather hear a plain clack than wait for a lovely sound that has already passed."
     "Mika missed the soft tap but heard a harder one."
     :after #("tap-tin")
     :pattern "compare the taps with ?thing")

    (Beat "compare" "weigh-cues" jay.id
     "Jay points first to the board, then to the tray. ‘We could leave the card on the board and try seeing it. Or we could rest the tin on the tray and try the sound there.’ Mika likes the idea of a clear signal, but doesn't mind which one they try. Jay asks you to help choose. For now, the card and tin stay where they are."
     "Jay offered a sight test and a sound test."
     :after #("hear-steps")
     :pattern "weigh the cues with ?thing")

    (Beat "choose-sight" "choose-sight" jay.id
     "You suggest the card. Jay holds a hand up as if it were a card on the board and looks toward Mika. ‘No clack at all. I like that too.’ Mika moves a little way along the pavement, ready to try the view. Jay points out the board's narrow ledge. The card is still in your hand; nobody has set it there yet."
     "Jay chose the sight test; the card is still with the visitor."
     :after #("compare") :group "cue-choice"
     :pattern "choose the card with ?thing")

    (Beat "place-card" "set-card" board
     "You set the card on the board's ledge, with its broad face turned toward the pavement. It stands against the back of the board instead of lying flat. Jay crouches to see it from a lower height, then stands again. ‘There's our bit of light,’ they say. Mika stays where they are, waiting until Jay asks what they can see."
     "The visitor placed the card on the board."
     :after #("choose-sight") :carry #(card)
     :reveal #(#(card board))
     :pattern "set the card on ?thing")

    (Beat "test-sight" "view-card" mika.id
     "Mika looks along the pavement. ‘I can see the card from here,’ they say, and turn their head away. Jay asks them to look back. Mika finds the pale face again against the darker board. ‘That works when I'm looking this way.’ Jay grins. They had wanted something visible without making the whole street listen to a tin."
     "Mika found the card by looking toward the board."
     :after #("place-card")
     :pattern "view the card with ?thing")

    (Beat "sight-end" "finish-sight" jay.id
     "Jay leaves the card on the board for the moment. ‘I'd have to look for it,’ they say, ‘but I can see it without a sound.’ Mika joins them at the board and looks back toward the house. They agree to try the idea together another time, with someone choosing when to show the card. The tin remains on the pavement beside the tray."
     "The card remains on the board after the sight test."
     :after #("test-sight")
     :pattern "finish the sight test with ?thing")

    (Beat "choose-sound" "choose-sound" jay.id
     "You suggest the tin. Jay looks at the tray, thinking. ‘The soft tap was more pleasant, but Mika missed it. Let's try the clear clack.’ Mika holds up a hand in agreement. Jay points to the middle of the tray and asks you to rest the tin there. Neither of you has moved the tin yet; it is still on the pavement."
     "Jay chose the sound test; the tin is still on the pavement."
     :after #("compare") :group "cue-choice"
     :pattern "choose the tin with ?thing")

    (Beat "place-tin" "rest-tin" tray
     "You lift the tin and rest it in the middle of the tray. Its bottom makes a little clink against the surface. Jay puts a finger near the rim but waits before tapping. ‘It's easier to find there,’ they say. Mika walks a few steps along the pavement and turns partly away, so they can listen without watching Jay's hand."
     "The visitor placed the tin on the tray."
     :after #("choose-sound")
     :reveal #(#(tin tray))
     :pattern "rest the tin on ?thing")

    (Beat "test-sound" "sound-tin" jay.id
     "Jay taps the tin on the tray. The clack is sharper than the first soft tap, and Mika turns at once. ‘That one reached me,’ they say. Jay tries another tap, then stops it with a fingertip. ‘It won't make a sound by itself,’ they say. ‘Someone has to tap it.’ Mika likes knowing exactly what made the noise."
     "Jay tapped the tin on the tray and Mika heard it."
     :after #("place-tin")
     :pattern "sound the tin with ?thing")

    (Beat "return-card" "return-card" jay.id
     "You give Jay the card back. They take it by the corner you were holding and slide it against their coat. ‘I still like this,’ they say, ‘just not for our test today.’ Mika looks toward the tray when Jay taps the tin once more. The card is with Jay, and the tin stays where you placed it."
     "The visitor returned the card to Jay."
     :after #("test-sound") :carry #(card)
     :reveal #(#(card jay.id))
     :pattern "return the card to ?thing")

    (Beat "sound-end" "finish-sound" mika.id
     "Mika stands with Jay beside the tray. ‘That clack isn't as sweet as your first tap,’ they say, ‘but I knew when to turn.’ Jay taps the rim once, then leaves the tin resting in the tray. They agree that a person must choose to make the sound. Jay smiles at the plain little tin as if it has surprised them."
     "The tin remains on the tray after the sound test."
     :after #("return-card")
     :pattern "finish the sound test with ?thing")

    (Beat "mat-detail" "ask-mat" mika.id
     "Mika describes the mat at home: blue, with a gray edge, and made of coir. ‘It's there to wipe our boots,’ they say. ‘I didn't think about how quiet it was until Jay told me.’ They brush a little grit from one boot onto the pavement. The mat itself stays at home, where it was before Mika came out."
     "Mika described the mat and its use."
     :after #("hear-story")
     :pattern "ask ?thing about the blue mat")

    (Beat "jay-wish" "ask-jay-wish" jay.id
     "‘I like knowing when Mika is near,’ Jay says. ‘But I don't want to jump every time somebody else walks past.’ They point along the street, where another pair of boots makes a slow, clear sound on the paving. ‘That could be anyone.’ Jay wants a cue they and Mika choose to use, not a guess based on every step."
     "Jay wants a cue they can choose with Mika."
     :after #("hear-story")
     :pattern "ask ?thing what they want to notice")

    (Beat "mika-wish" "ask-mika-wish" mika.id
     "Mika speaks softly, but Jay leans close enough to hear. ‘I don't want you waiting and wondering,’ they say. ‘And I don't want to shout just to tell you I've arrived.’ Jay gives them a quick smile. Mika says a cue would give them something to try together; it would not tell either of them what the other is thinking."
     "Mika wants to signal an arrival without shouting."
     :after #("hear-story")
     :pattern "ask ?thing what they would like")

    (Beat "soft-detail" "recall-soft-tap" jay.id
     "Jay remembers the first tap on the street. ‘I thought it would be enough because I could hear it so well from right beside the tin.’ They hold a finger and thumb a little way apart. ‘Mika was farther away, and there were those steps.’ Jay says the harder tap was less pleasant to them, but it gave Mika something they could hear."
     "Jay reconsidered the first tap after Mika missed it."
     :after #("hear-steps")
     :pattern "recall the first tap with ?thing")

    (Beat "card-detail" "ask-card" jay.id
     "Jay says they brought the plain card because a broad pale face might be easier to see than a little edge. ‘I nearly sent it into the street before we even started,’ they add. They show you the quick turn of the wrist that made them miss it, then keep their hands still. Mika laughs, and Jay gives a bow without trying another catch."
     "Jay explained the card and remembered missing it."
     :after #("lift-card")
     :pattern "ask ?thing about the card")

    (Beat "future-detail" "ask-another-time" mika.id
     "‘Next time we'll tell each other when we're trying it,’ Mika says. ‘Then we can find out what each of us notices from where we are.’ Jay asks whether they can try at a different distance too. ‘Yes,’ Mika says, ‘and you can tell me if you want a rest from listening.’ Jay gives a small, pleased nod."
     "Mika and Jay discussed another possible test."
     :after #("compare")
     :pattern "ask ?thing about another time"))

  :rooms [street.id home.id]
  :closed [home.id]
  :cast {mika.id street.id jay.id street.id}
  :props {mat.id home.id card jay.id tin jay.id board street.id tray street.id}
  :local {card (Entity "item" "the pale card" #("card")
                  "A plain pale card, broad enough to see when its face is turned toward you.")
          tin (Entity "item" "the little tin" #("tin")
                 "A little tin with a rim that can be tapped.")
          board (Entity "feature" "the small board" #("board")
                   "A small upright board with a narrow ledge and a darker back.")
          tray (Entity "feature" "the shallow tray" #("tray")
                  "A shallow tray with a flat middle and a raised edge.")}
  :details {street.id "The paved street bends past 27 Nettle End. Boots sound on the paving; the public way has room for the little board and tray."
            home.id "The Norths' home stands off Nettle End."
            mat.id "The blue coir mat has a plain face and a gray trim. It is kept at 27 Nettle End."
            mika.id "Mika speaks quietly and watches Jay with a quick smile."
            jay.id "Jay looks through their glasses and has a quick, warm voice."}
  :aliases {mika.id #("mika") jay.id #("jay") mat.id #("mat" "doormat")}
  :fixtures [mat.id card tin board tray]
  :open-holders {board "on" tray "on"}
  :answers {"where is the card" card-place
            "where is the tin" tin-place
            "where is the doormat" mat-place
            "what happened at the door" door-memory
            "what happened in the tap test" trial-memory
            "which cue did jay choose" choice-state
            "what does mika want" mika-wish}
  :village v))

(setv common
  #("catch the card with jay"
    "where is the card"
    "lift the card with jay"
    "where is the card"
    "hear the door story from mika"
    "where is the tin"
    "try a soft tap with jay"
    "where is the tin"
    "compare the taps with mika"
    "weigh the cues with jay"))

(setv walkthroughs
  {"sight-end"
    (+ common
       #("choose the card with jay"
         "where is the card"
         "set the card on board"
         "where is the card"
         "view the card with mika"
         "finish the sight test with jay"))
   "sound-end"
    (+ common
       #("choose the tin with jay"
         "where is the tin"
         "rest the tin on tray"
         "where is the tin"
         "sound the tin with jay"
         "where is the card"
         "return the card to jay"
         "where is the card"
         "finish the sound test with mika"))})

(setv optional-walkthroughs
  {"sight-end"
    (+ common
       #("ask mika about the blue mat"
         "ask jay what they want to notice"
         "ask mika what they would like"
         "recall the first tap with jay"
         "ask jay about the card"
         "ask mika about another time"
         "which cue did jay choose"
         "choose the card with jay"
         "where is the card"
         "set the card on board"
         "where is the card"
         "view the card with mika"
         "finish the sight test with jay"))
   "sound-end"
    (+ common
       #("ask jay about the card"
         "ask mika about the blue mat"
         "ask jay what they want to notice"
         "ask mika what they would like"
         "recall the first tap with jay"
         "ask mika about another time"
         "which cue did jay choose"
         "choose the tin with jay"
         "where is the tin"
         "rest the tin on tray"
         "where is the tin"
         "sound the tin with jay"
         "where is the card"
         "return the card to jay"
         "where is the card"
         "finish the sound test with mika"))})
