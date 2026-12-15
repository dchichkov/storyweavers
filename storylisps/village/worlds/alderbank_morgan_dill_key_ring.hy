"Two Cues for Morgan's Ring."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "morgan-dill-key-ring")
      morgan (v.fact "morgan-dill")
      nora (v.fact "nora-vale")
      kit (v.fact "kit-vale")
      home (v.fact "alderbank-27-alder-close")
      vale-home (v.fact "four-wren-lane")
      street (v.fact "alder-close")
      board "ring-cue-board"
      patch "ring-cue-patch"
      clicker "ring-cue-clicker"
      ribbon "ring-cue-ribbon")

(assert (and (= (ring.one "owner") morgan.id)
             (ring.allowed? "shift" morgan.id)
             (= (ring.attribute "sound") "none")))
(assert (and (= (get morgan.fields "pronouns") "they")
             (= (get nora.fields "pronouns") "she")
             (= (get kit.fields "pronouns") "he")))
(assert (and (in kit.id (nora.targets "child"))
             (< (get kit.fields "age") (get nora.fields "age"))))
(assert (and (= (get home.fields "access") "family")
             (= (ring.one "kept-at") home.id)
             (= (get ring.fields "slot") "hook")))
(assert (and (= (street.attribute "access") "open")
             (= (home.one "street") street.id)
             (in kit.id (vale-home.targets "residents"))))

(setv entry-room street.id
      anchor-facts #("morgan-dill-key-ring" "morgan-dill" "nora-vale"
                     "kit-vale" "alderbank-27-alder-close"
                     "four-wren-lane" "alder-close"))

(defn ring-place [w]
  (at-item w ring.id))

(defn clicker-place [w]
  (at-item w clicker))

(defn ribbon-place [w]
  (at-item w ribbon))

(defn cue-choice [w]
  (cond
    (in "choose-sight" w.story)
      (if (in "set-ribbon" w.story)
        "Morgan chose the sight cue, and the red ribbon is on the board."
        "Morgan chose the sight cue. Nora still has the ribbon.")
    (in "choose-sound" w.story)
      (if (in "set-clicker" w.story)
        "Morgan chose the sound cue, and the wooden click maker is on the board."
        "Morgan chose the sound cue. Kit still has the click maker.")
    True "Morgan hasn't chosen a cue yet."))

(defn missing-click [w]
  (cond
    (in "tap-board" w.story)
      "The click maker made a click when the board was tapped. The ring itself was quiet."
    (in "test-clicker" w.story)
      "Kit made a click with the loose wooden click maker. The ring itself was quiet."
    (in "kit-correction" w.story)
      "Kit found the loose click maker on the patch and picked it up. He hasn't tested it yet."
    True
      "The familiar click was missing. The wooden click maker is on the patch."))

(defn kit-notice [w]
  (if (in "kit-correction" w.story)
    "Kit noticed the wooden click maker on the patch. He said the sound had come from it, not from the ring."
    "Kit hasn't yet said what he noticed on the patch."))

(defn sight-state [w]
  (cond
    (in "fold-ribbon" w.story)
      "The red ribbon is folded over the top of the board, with its ends hanging down the front."
    (in "set-ribbon" w.story)
      "The red ribbon is on the board, but it hasn't been folded over the top."
    True
      "There's no red ribbon on the board."))

(setv story-type
  (connected-story
    "The Click on Alder Close"
    street.id
    "A little wooden click maker lies on the paving, and Morgan is looking steadily at a small board. ‘It didn't click,’ they say, reaching into their pouch for their key ring. Nora bends toward the board; Kit points at something near her boot. Morgan brought the ring from its hook at home. They want a cue to check for it before going out, but the old sound has gone missing."
    "Find what made the missing sound, then help Morgan try a sight cue or a sound cue."
    {"sight-end" #("ribbon-cue" "The red ribbon stays on the board. Morgan has their ring.")
     "sound-end" #("clicker-cue" "The wooden click maker stays on the board. Morgan has their ring.")}
    #(
      (Beat "point-board" "point-board" morgan.id
        "You point to the little board beside Morgan. A pale mark shows where something rested against the wood. Morgan holds their key ring in one hand and gives a quick, shy smile. ‘I used to hear a click when I touched the board before going out. Today I missed it.’ Nora looks down at the paving. Kit is already in a crouch beside her."
        "Morgan noticed the missing click."
        :pattern "point out the board to ?thing")

      (Beat "nora-guess" "nora-guess" nora.id
        "‘Wasn't that your ring?’ Nora asks. ‘I thought the ring made the click against the board.’ Morgan turns the small oval of steel in their hand. They aren't sure; they were used to hearing the sound without looking. Kit opens his mouth, then waits while Nora leans closer. A light breeze moves the end of a red ribbon in her hand."
        "Nora guessed that the ring made the sound."
        :after #("point-board")
        :pattern "ask ?thing about the missing click")

      (Beat "try-ring" "try-ring" morgan.id
        "Morgan taps their ring against their palm, then holds it still beside the board. There is no click. ‘That's odd,’ Nora says. ‘I was so sure.’ Morgan doesn't hand the ring over; they return it to their pouch for the moment. Kit points to the paving again, close to Nora's boot. This time both adults follow his finger."
        "Morgan tried the ring, and it was quiet."
        :after #("nora-guess")
        :pattern "try the ring with ?thing")

      (Beat "kit-correction" "kit-correction" kit.id
        "‘Not the ring,’ Kit says. ‘That bit of wood was on the board.’ He picks up the little click maker from the patch of paving and shows it to Nora. Its loose end moves against the rest when he turns it. Nora looks at the pale mark. ‘I missed that. Sorry, Kit. I thought I knew what I'd heard.’"
        "Kit picked up the click maker and corrected Nora."
        :after #("try-ring")
        :reveal #(#(clicker kit.id))
        :pattern "ask ?thing what he noticed")

      (Beat "test-clicker" "test-clicker" kit.id
        "Kit presses the loose end of the click maker with his thumb. Click. He does it again, more softly. Morgan's face grows brighter. ‘That's the sound I missed.’ Nora laughs. ‘And I gave the ring credit for it.’ Kit holds the click maker up beside the pale mark but doesn't fasten it there. He wants Morgan to hear it before anyone decides what to do."
        "Kit made the familiar click with the wooden piece."
        :after #("kit-correction")
        :pattern "test the loose clicker with ?thing")

      (Beat "morgan-wish" "morgan-wish" morgan.id
        "Morgan explains that the board is a small reminder they use before leaving: touch it, then check the pouch for the ring. ‘I like the click, but I also like a cue I can see. I don't want to keep asking Kit to make the sound for me.’ The ring stays in their pouch. Nora holds up her red ribbon against the pale wood."
        "Morgan wants a cue they can use themselves."
        :after #("test-clicker")
        :pattern "ask ?thing how the board helps")

      (Beat "compare-cues" "compare-cues" nora.id
        "Nora holds the ribbon near the top of the board without attaching it. ‘Red would show from the path,’ she says. Kit holds the click maker near the mark: ‘And this could go back here, so Morgan can tap it.’ Morgan looks from one to the other. They ask you to help them choose one to try today. Both pieces remain in the hands of their owners."
        "Nora and Kit showed Morgan two possible cues."
        :after #("morgan-wish")
        :pattern "compare the cues with ?thing")

      (Beat "choose-sight" "choose-sight" morgan.id
        "‘Let's try the red first,’ Morgan says. ‘I want to see it as I come along the path, before I reach the board.’ Nora offers the ribbon for the board. Kit keeps hold of the click maker and watches the space where the ribbon might hang. Nothing has been fitted yet. Morgan asks you to set the ribbon where it will show."
        "Morgan chose to try the sight cue."
        :after #("compare-cues") :group "cue-choice"
        :pattern "choose the sight cue with ?thing")

      (Beat "set-ribbon" "set-ribbon" board
        "Nora passes you the red ribbon. You lay it across the top of the board, leaving both ends visible against the pale wood. The breeze lifts one end, and Kit catches it before it slips off. Morgan steps back to the edge of the patch. ‘I can see red from here,’ they say. The wooden click maker remains in Kit's hand."
        "You moved the ribbon from Nora to the board."
        :after #("choose-sight")
        :reveal #(#(ribbon board))
        :pattern "set the red cue on ?thing")

      (Beat "fold-ribbon" "fold-ribbon" board
        "You fold the ribbon over the top of the board so that its ends hang down the front. Kit lets go. The ends sway, but the fold stays where you set it. Nora moves to one side and sees the red against the pale wood. ‘That's much easier to spot than a little piece lying flat,’ she says. Morgan comes back for a closer look."
        "You folded the ribbon over the board."
        :after #("set-ribbon")
        :pattern "fold the ribbon over ?thing")

      (Beat "sight-test" "sight-test" morgan.id
        "Morgan walks a few steps along Alder Close, turns, and looks back. ‘There it is,’ they say. They come to the board, touch the red ends, and check their pouch for the ring. ‘I didn't need a sound that time.’ Kit asks whether the ribbon will always stay put. Morgan smiles. ‘I can check the fold when I use it.’"
        "Morgan tried seeing the ribbon and checking their pouch."
        :after #("fold-ribbon")
        :pattern "try the red cue with ?thing")

      (Beat "sight-end" "sight-end" morgan.id
        "Morgan leaves the ribbon folded over the board for now. Nora brushes her hands together. ‘I thought we needed that click back, but I like how the red shows.’ Kit keeps the loose click maker in his hand. Morgan thanks him for finding it, then pats their pouch once. The red ends move in the breeze while they all stand beside the board."
        "Morgan kept the visible ribbon cue on the board."
        :after #("sight-test")
        :pattern "finish the sight trial with ?thing")

      (Beat "choose-sound" "choose-sound" morgan.id
        "Morgan listens as Kit makes one more small click. ‘I'd like that back on the board,’ they say. ‘I can tap it myself when I stop to check my pouch.’ Nora lowers the ribbon, still holding it. Kit offers the click maker, but doesn't move it to the board. Morgan asks you to fit it where the pale mark shows."
        "Morgan chose to try the sound cue."
        :after #("compare-cues") :group "cue-choice"
        :pattern "choose the sound cue with ?thing")

      (Beat "set-clicker" "set-clicker" board
        "Kit passes you the wooden click maker. You set its fixed end against the pale mark on the board and fit it there, leaving the other end free to move. Kit takes his hand away. The click maker stays on the board. Morgan brings a finger close but waits for you to finish. Nora still has the ribbon; its red end rests against her sleeve."
        "You moved the click maker from Kit to the board."
        :after #("choose-sound")
        :reveal #(#(clicker board))
        :pattern "fit the wooden cue to ?thing")

      (Beat "tap-board" "tap-board" board
        "You tap the free end of the click maker. Click. The sound is small but clear beside the board. Morgan tries it too, then checks their pouch for the ring. They tap again, and this time Kit answers with a click of his tongue. Nora grins. ‘That one's yours, Kit. I won't blame it on Morgan's ring.’ The click maker stays in place."
        "The fitted click maker made a sound when tapped."
        :after #("set-clicker")
        :pattern "tap the fitted cue on ?thing")

      (Beat "sound-test" "sound-test" kit.id
        "Kit moves a few steps away and asks Morgan to try the click maker once more. They tap it; he hears the little sound and raises his hand. ‘I can hear it from here,’ he says. Morgan checks their pouch again, then steps aside so Kit can see the free end. Nora keeps the ribbon in her hand. Nobody has added it to the board."
        "Kit heard Morgan tap the fitted click maker."
        :after #("tap-board")
        :pattern "hear the board with ?thing")

      (Beat "sound-end" "sound-end" morgan.id
        "Morgan leaves the click maker fitted to the board. They give it a gentle tap before turning toward the path, and the little click follows. ‘That's the one I remember,’ they say. Nora smiles at Kit. He gives a bow, very nearly losing his balance, and catches himself with a laugh. Morgan's ring is still in their pouch, ready for them to use."
        "Morgan kept the sound cue on the board."
        :after #("sound-test")
        :pattern "finish the sound trial with ?thing")

      (Beat "hook-talk" "hook-talk" morgan.id
        "Morgan points toward the green trim of their home. ‘The ring has a hook inside. I brought it out myself today because I wanted to check my reminder.’ They tap their pouch. ‘It's small and plain, and I don't want to leave it behind when I need it.’ The board is only a cue to check; it isn't where they keep the ring."
        "Morgan explained where they keep their ring."
        :pattern "ask ?thing about the hook")

      (Beat "patch-talk" "patch-talk" kit.id
        "Kit points to the patch by Nora's boot. ‘I saw the wooden piece there before I picked it up. The pale mark on the board was the same shape as its end.’ He makes a small shape with his hands. ‘Nora was looking at the ring, so she didn't see it at first.’ Nora nods. ‘Next time, I'll follow your finger sooner.’"
        "Kit described where he first saw the click maker."
        :after #("kit-correction")
        :pattern "ask ?thing about the patch")

      (Beat "guess-talk" "guess-talk" nora.id
        "‘I heard Kit make the click with the wooden piece,’ Nora says. ‘Before that, I thought it was Morgan's ring. I didn't look closely enough.’ She touches the pale board with one finger. ‘I like a sound I can hear without looking, but Morgan is the one who will use the cue.’ Kit gives her a quick smile."
        "Nora described changing her mind about the sound."
        :after #("test-clicker")
        :pattern "ask ?thing about her guess")

      (Beat "board-talk" "board-talk" morgan.id
        "Morgan runs a hand along the side of the little board. ‘The red is easy to notice against this wood. The click maker has a sound I already know. Either could remind me to check my pouch, but neither one can check it for me.’ They look at Kit. ‘You found the part I missed. Thank you for speaking up.’ Kit smiles at the ground."
        "Morgan compared the two kinds of cue."
        :after #("compare-cues")
        :pattern "ask ?thing about the two cues")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {morgan.id street.id nora.id street.id kit.id street.id}
    :props {ring.id morgan.id
            board street.id
            patch street.id
            clicker patch
            ribbon nora.id}
    :local {board (Entity "feature" "the cue board" #("cue board" "board")
                    "A small pale wooden board stands beside the public path.")
            patch (Entity "feature" "the paving patch" #("paving patch" "patch")
                    "A clear patch of paving beside the board.")
            clicker (Entity "item" "the wooden clicker" #("wooden clicker" "clicker")
                      "A small wooden piece with a loose end.")
            ribbon (Entity "item" "the red ribbon" #("red ribbon" "ribbon")
                     "A length of red ribbon.")}
    :fixtures [ring.id board patch clicker ribbon]
    :open-holders {board "on" patch "on"}
    :aliases {morgan.id #("morgan")
              nora.id #("nora")
              kit.id #("kit")
              ring.id #("key ring" "ring")}
    :answers {"where is the key ring" ring-place
              "where is the wooden clicker" clicker-place
              "where is the red ribbon" ribbon-place
              "which cue has been chosen" cue-choice
              "what happened to the click" missing-click
              "what did kit notice" kit-notice
              "what can morgan see on the board" sight-state}
    :village v))

(setv common
  #("point out the board to morgan"
    "where is the key ring"
    "where is the wooden clicker"
    "where is the red ribbon"
    "which cue has been chosen"
    "ask nora about the missing click"
    "try the ring with morgan"
    "what did kit notice"
    "ask kit what he noticed"
    "where is the wooden clicker"
    "what did kit notice"
    "test the loose clicker with kit"
    "what happened to the click"
    "ask morgan how the board helps"
    "compare the cues with nora"))

(setv sight-route
  #("choose the sight cue with morgan"
    "which cue has been chosen"
    "where is the red ribbon"
    "set the red cue on cue board"
    "where is the red ribbon"
    "what can morgan see on the board"
    "fold the ribbon over cue board"
    "what can morgan see on the board"
    "try the red cue with morgan"
    "finish the sight trial with morgan"))

(setv sound-route
  #("choose the sound cue with morgan"
    "which cue has been chosen"
    "where is the wooden clicker"
    "fit the wooden cue to cue board"
    "where is the wooden clicker"
    "tap the fitted cue on cue board"
    "what happened to the click"
    "hear the board with kit"
    "finish the sound trial with morgan"))

(setv walkthroughs
  {"sight-end" (+ common sight-route)
   "sound-end" (+ common sound-route)})

(setv optional-walkthroughs
  {"sight-end"
    (+ common
       #("ask morgan about the hook"
         "ask kit about the patch"
         "ask nora about her guess"
         "choose the sight cue with morgan"
         "set the red cue on cue board"
         "fold the ribbon over cue board"
         "ask morgan about the two cues"
         "try the red cue with morgan"
         "finish the sight trial with morgan"))
   "sound-end"
    (+ common
       #("ask morgan about the hook"
         "ask kit about the patch"
         "ask nora about her guess"
         "choose the sound cue with morgan"
         "fit the wooden cue to cue board"
         "tap the fitted cue on cue board"
         "ask morgan about the two cues"
         "hear the board with kit"
         "finish the sound trial with morgan"))})
