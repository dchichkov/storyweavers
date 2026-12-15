"Jemal's satchel and the noon chime."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "jemal-kade-satchel")
      jemal (v.fact "jemal-kade")
      eva (v.fact "eva-piper")
      enid (v.fact "enid-pike")
      home (v.fact "gorsewell-29-gorse-way")
      street (v.fact "gorse-way")
      steps (v.fact "well-steps"))

(assert (and (= (satchel.one "owner") jemal.id)
             (satchel.allowed? "shift" jemal.id)
             (= (satchel.attribute "base") "cloth")))
(assert (and (= (get jemal.fields "pronouns") "he")
             (= (get eva.fields "pronouns") "she")
             (= (get enid.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (in steps.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("jemal-kade-satchel" "jemal-kade" "eva-piper"
                     "enid-pike" "gorsewell-29-gorse-way" "gorse-way"
                     "well-steps")
      crate "jemal-chime-crate"
      board "jemal-chime-sample-board"
      tray "jemal-chime-drying-tray"
      stand "jemal-chime-notice-stand"
      stone "jemal-chime-loose-stone"
      sample "jemal-chime-woven-sample"
      notice "jemal-chime-paper-notice"
      stain "jemal-chime-board-mark")

(defn satchel-place [w]
  (at-item w satchel.id))

(defn sample-place [w]
  (at-item w sample))

(defn notice-place [w]
  (at-item w notice))

(defn bell-state [w]
  (cond
    (in "sample-chime" w.story)
      "The noon chime sounded after the sample went up and before the notice was posted."
    (in "notice-chime" w.story)
      "The noon chime sounded after the notice was posted and before the sample went up."
    True "The noon chime hasn't sounded yet."))

(defn stain-state [w]
  (cond
    (in "sample-display" w.story)
      "The wet ink left a dark mark on the sample board. Eva's sample is there too."
    (in "sample-dry" w.story)
      "The sample is on the drying tray, with its clean side up. No ink was pressed onto the sample board."
    (in "open-satchel" w.story)
      "Jemal found ink from the notice on one side of Eva's sample. It hasn't been pressed onto the sample board."
    True
      "Jemal hasn't opened the satchel since it fell."))

(defn deadline-state [w]
  (cond
    (in "notice-late" w.story)
      "The sample reached its board before the chime. The notice reached the stand afterward."
    (in "sample-dry" w.story)
      "The notice reached the stand before the chime. Eva's sample is drying instead of going on the board at noon."
    (in "sample-chime" w.story)
      "The sample is on its board. The chime has sounded; the notice still needs to reach the stand."
    (in "notice-chime" w.story)
      "The notice is on the stand. The chime has sounded; Eva's sample still needs a place to dry."
    (in "notice-early" w.story)
      "The notice is on the stand. Eva's sample is still waiting, and the chime hasn't sounded."
    (in "sample-display" w.story)
      "The sample is on its board. The notice is still waiting, and the chime hasn't sounded."
    (in "choose-sample" w.story)
      "You chose the sample first. Neither paper nor cloth has moved because of that choice."
    (in "choose-notice" w.story)
      "You chose the notice first. Neither paper nor cloth has moved because of that choice."
    True
      "Eva wants her sample on the board by the noon chime. Enid wants her notice at the stand by then."))

(setv story-type
  (connected-story
    "The Ink in Jemal's Satchel"
    street.id
    "Jemal's gray satchel slips from his hand and lands on the paving with a soft thump. Eva reaches for it, then stops: a dark line is spreading through the cloth at one edge. Enid looks toward Well Steps. ‘Oh, that will be my notice,’ she says. Somewhere nearby a clock is getting ready to strike noon."
    "Find out what happened in the satchel, then decide which errand will reach its place before the noon chime."
    {"sample-end" #("sample-before-chime"
                    "The sample stays on Eva's board, and Enid's notice is at the stand on Well Steps.")
     "notice-end" #("notice-before-chime"
                    "Enid's notice stays at the stand, and Eva's sample rests clean side up on the drying tray.")}

    #(
      (Beat "spot" "greet-fall" jemal.id
        "‘That landed better than I did last winter,’ Jemal says, though he is looking at the dark line without a smile. He crouches beside his satchel. Eva holds her hands close to her coat; Enid peers down the street toward Well Steps. Jemal asks you to help him work out what can be saved before the clock sounds. Nobody has opened the bag yet."
        "Jemal invited you to help after the fall."
        :pattern "greet ?thing after the fall")

      (Beat "steady" "steady-satchel" jemal.id
        "You hold the crate steady while Jemal lifts his own satchel onto it. The light gray cloth has picked up a little grit from the paving. ‘I thought I had room for both,’ he says. ‘I didn't think about the ink.’ Eva bends close but doesn't touch the bag. Enid says nothing for a moment, watching the dark line at its edge."
        "Jemal moved his satchel from the paving to the crate."
        :after #("spot")
        :reveal #(#(satchel.id crate))
        :pattern "steady the crate for ?thing")

      (Beat "open-satchel" "unpack-papers" jemal.id
        "Jemal opens the satchel and draws out Enid's notice and Eva's woven sample. A wet letter has made a dark patch on the cloth. He lays both things on the crate, apart from one another. ‘I folded the notice while the ink was still wet,’ he admits. ‘I thought the sample would keep it flat. Instead, it took the ink.’"
        "Jemal unpacked the notice and the ink-marked sample."
        :after #("steady")
        :reveal #(#(notice crate) #(sample crate))
        :pattern "unpack the satchel with ?thing")

      (Beat "read-notice" "read-warning" enid.id
        "Enid holds the notice by one corner so you can read it without touching the wet patch. It says that a stone on Well Steps is loose. The writing is a blur at one edge, but the words can still be read. ‘I'd like it at the stand before noon,’ she says. ‘A walker is due to pass there at the chime.’ She lays the notice back on the crate."
        "Enid showed you the readable notice."
        :after #("open-satchel")
        :pattern "read the warning with ?thing")

      (Beat "turn-sample" "turn-weaving" eva.id
        "Eva turns the sample carefully on the crate. One face has a dark patch; the other is still clean. ‘I wanted the first side on the board for the noon collection,’ she says in a low voice. ‘The other side shows the weave too, but I'd rather let the ink dry before I turn it up.’ Her thumb stops just short of the dark patch."
        "Eva found a clean reverse on her sample."
        :after #("read-notice")
        :pattern "turn the weaving with ?thing")

      (Beat "weigh" "weigh-errands" jemal.id
        "Jemal looks from Eva's board to the road for Well Steps. ‘I can't set the sample up and get the notice there before the chime,’ he says. ‘Not with the ink like this.’ Eva wants her sample seen at noon. Enid wants the walker to see her warning. They ask you to choose which should go first. Both things remain on the crate."
        "The two errands need a first choice."
        :after #("turn-sample")
        :pattern "weigh the errands with ?thing")

      (Beat "choose-sample" "favor-sample" eva.id
        "You choose Eva's sample first. Eva lets out a breath and points to the sample board. ‘The marked side was meant to face out,’ she says. ‘If we use it now, the ink may reach the board as well.’ Enid folds her hands. She would rather have the notice there on time, but she lets you go ahead. Nothing has moved yet."
        "You chose to set up the sample first."
        :after #("weigh") :group "first-errand"
        :pattern "choose the sample first with ?thing")

      (Beat "sample-display" "display-weaving" eva.id
        "You lift the sample by its clean edges and set it on Eva's board. She holds the top while you smooth the cloth below. A damp corner touches the wood and leaves a dark mark. Eva sees it when she lifts the corner. ‘That wasn't there before,’ she says. The sample is up for the collection, but the mark is plain beside it."
        "The sample is on the board, and ink marked the board."
        :after #("choose-sample")
        :reveal #(#(sample board) #(stain board))
        :pattern "display the weaving with ?thing")

      (Beat "sample-chime" "hear-sample-chime" jemal.id
        "Jemal starts toward the crate for Enid's notice, then the clock begins to strike. He stops and counts under his breath. Eva's sample is already on the board; Enid's notice is not yet at Well Steps. ‘We'll still take it,’ Enid says. ‘The walker may have passed, but other people use that road.’ Jemal nods and waits for the last note."
        "Noon sounded with the sample up and the notice still waiting."
        :after #("sample-display")
        :pattern "hear the chime with ?thing")

      (Beat "notice-late-pack" "carry-late-warning" enid.id
        "Enid folds the notice along a dry edge and gives it to you. You slide it into your pack with the writing clear of the fold. ‘Please use the stand beside the loose stone,’ she says. ‘I want the words facing the road.’ Eva remains by her board, lifting the edge of the sample to see how far the ink has gone."
        "Enid gave you the notice after the chime."
        :after #("sample-chime")
        :reveal #(#(notice "pack"))
        :pattern "carry the late warning for ?thing")

      (Beat "notice-late" "post-late-warning" stand
        "At Well Steps you slide the notice onto the stand, facing the road. The loose stone shifts a little under your boot before you step away. The words are still readable despite the blur at the edge. The noon walker may already have gone by, but the notice is here for the next person. Your pack is empty of the paper."
        "The notice reached the stand after noon."
        :after #("notice-late-pack") :carry #(notice)
        :reveal #(#(notice stand))
        :pattern "post the late warning at ?thing")

      (Beat "sample-end" "leave-late-warning" stand
        "You press the dry corner of the notice against the stand and leave it facing the path. From here the stone and the warning can be seen together. Back on Gorse Way, Eva has the sample up for her collection, with the ink mark on the board beside it. Enid's warning arrived later than she wanted, but it has a place now."
        "The late notice remains visible at Well Steps."
        :after #("notice-late")
        :pattern "leave the late warning at ?thing")

      (Beat "choose-notice" "favor-warning" enid.id
        "You choose Enid's notice first. Her face grows brighter, then she looks at Eva. ‘I know that means the sample waits,’ she says. Eva nods slowly. She had wanted the marked side on the board for the collection, but the clean reverse may be useful once the ink dries. The notice and sample are both still on the crate; choosing has not carried either one."
        "You chose to take the notice first."
        :after #("weigh") :group "first-errand"
        :pattern "choose the warning first with ?thing")

      (Beat "notice-early-pack" "carry-early-warning" enid.id
        "Enid folds the notice along its dry edge and passes it to you. You tuck it into your pack, leaving the words clear of the fold. ‘The stand is beside the loose stone on Well Steps,’ she says. ‘Face the writing toward the road, please.’ Jemal holds the crate for Eva while you set off. The sample stays where he laid it."
        "Enid gave you the notice before the chime."
        :after #("choose-notice")
        :reveal #(#(notice "pack"))
        :pattern "carry the early warning for ?thing")

      (Beat "notice-early" "post-early-warning" stand
        "You reach the stand on Well Steps and slide the notice into place with its writing toward the road. The loose stone moves a little when your boot brushes it. Enid's letter is still readable despite the blur. There is time to see the notice and the stone together before you turn back toward Gorse Way. The clock has not struck yet."
        "The notice reached the stand before noon."
        :after #("notice-early-pack") :carry #(notice)
        :reveal #(#(notice stand))
        :pattern "post the early warning at ?thing")

      (Beat "notice-chime" "hear-warning-chime" jemal.id
        "You return to Gorse Way as the clock begins to strike. Jemal counts the notes with you. Enid asks whether the words face the road; when you tell her they do, she smiles. Eva's sample is still on the crate. She looks at its wet side and then at the empty board. ‘The collection won't see it there at noon,’ she says."
        "Noon sounded with the notice posted and the sample waiting."
        :after #("notice-early")
        :pattern "hear the clock with ?thing")

      (Beat "sample-dry" "dry-weaving" eva.id
        "You move the sample to the drying tray while Eva holds the clean edge. Together you turn the clean side up without pressing the wet patch against her board. The weave shows in the light, even though the sample missed the noon collection. Eva runs a finger just above the threads. ‘I can use this side when it's dry,’ she says, her voice full of surprise."
        "The sample is on the tray with its clean side up."
        :after #("notice-chime")
        :reveal #(#(sample tray))
        :pattern "dry the weaving with ?thing")

      (Beat "notice-end" "leave-drying" eva.id
        "Eva leaves the sample on the tray and moves the empty board into the shade. ‘The clean side has a good pattern,’ she says. ‘I might not have looked at it if the first side had gone straight up.’ Jemal turns his satchel over to find the ink on its edge. Enid is already looking along the road toward Well Steps."
        "Eva keeps the sample on the tray rather than the board."
        :after #("sample-dry")
        :pattern "leave the weaving to dry with ?thing")

      (Beat "ask-fold" "ask-ink-fold" jemal.id
        "Jemal holds up his empty hands to show how he folded the notice. ‘The writing was inside the fold, and I thought that would keep it off the cloth. I put the fold against the sample instead.’ He gives a short laugh. ‘A carpenter can make a bad guess about paper.’ He doesn't claim that the fall made the first mark."
        "Jemal explained his mistake with the wet notice."
        :after #("open-satchel")
        :pattern "ask ?thing about the fold")

      (Beat "ask-weave" "ask-reverse" eva.id
        "Eva describes the two faces of her weaving. ‘The first has the pattern I chose for the board. The reverse has the same threads, but the light catches them differently.’ She pauses, then adds, ‘I hadn't meant to show that side today.’ Her voice is quiet, but she sounds pleased that the clean face has a pattern of its own."
        "Eva described the two faces of her sample."
        :after #("turn-sample")
        :pattern "ask ?thing about the reverse")

      (Beat "ask-stone" "ask-stone-place" enid.id
        "‘The stone is beside the notice stand, not under it,’ Enid says. ‘I felt it move when I walked that way earlier.’ She points toward Well Steps. ‘The notice says what I found. It doesn't say the whole road is closed.’ Her warm voice turns firm on the last words. ‘I want people to have a chance to see the loose place.’"
        "Enid described what she felt on Well Steps earlier."
        :after #("read-notice")
        :pattern "ask ?thing about the stone")

      (Beat "ask-satchel" "ask-bag-care" jemal.id
        "Jemal brushes a little grit from his sleeve. ‘The satchel is mine. I usually wipe the cloth when it needs it,’ he says. ‘I'll deal with the ink after these errands.’ He looks at Eva and Enid rather than reaching for either of their things. ‘I offered to carry them together. I should have asked whether the writing was dry.’"
        "Jemal described his satchel and his offer to carry."
        :after #("open-satchel")
        :pattern "ask ?thing about the satchel")
    )

    :rooms [street.id steps.id home.id]
    :closed [home.id]
    :cast {jemal.id street.id eva.id street.id enid.id street.id}
    :props {satchel.id street.id
            crate street.id board street.id tray street.id
            stand steps.id stone steps.id
            sample satchel.id notice satchel.id stain None}
    :local {crate (Entity "feature" "wooden crate" #("crate")
                    "A wooden crate beside the public path.")
            board (Entity "feature" "sample board" #("board")
                    "Eva's board has space for a woven sample.")
            tray (Entity "feature" "drying tray" #("tray")
                   "A shallow tray with a flat surface.")
            stand (Entity "feature" "notice stand" #("stand")
                    "A stand beside the path on Well Steps.")
            stone (Entity "feature" "loose stone" #("stone")
                    "A paving stone beside the notice stand.")
            sample (Entity "item" "woven sample" #("sample" "weaving")
                     "A small piece of Eva's weaving, with a different face on each side.")
            notice (Entity "item" "paper notice" #("notice" "warning")
                     "Enid's notice has writing on one side.")
            stain (Entity "feature" "dark mark" #("mark")
                    "A dark ink mark on the sample board.")}
    :fixtures [satchel.id crate board tray stand stone sample notice stain]
    :open-holders {crate "on" board "on" tray "on" stand "on"}
    :aliases {jemal.id #("jemal") eva.id #("eva") enid.id #("enid")
              satchel.id #("satchel")}
    :answers {"where is jemals satchel" satchel-place
              "where is the sample" sample-place
              "where is the notice" notice-place
              "has the bell rung" bell-state
              "what happened to the ink" stain-state
              "which errand is waiting" deadline-state}
    :village v))

(setv common
  #("greet jemal after the fall"
    "where is jemals satchel"
    "steady the crate for jemal"
    "where is jemals satchel"
    "where is the sample"
    "where is the notice"
    "unpack the satchel with jemal"
    "where is the sample"
    "where is the notice"
    "read the warning with enid"
    "turn the weaving with eva"
    "weigh the errands with jemal"))

(setv sample-route
  #("choose the sample first with eva"
    "where is the sample"
    "display the weaving with eva"
    "where is the sample"
    "hear the chime with jemal"
    "where is the notice"
    "carry the late warning for enid"
    "where is the notice"
    "go to well steps"
    "where is the notice"
    "post the late warning at notice stand"
    "where is the notice"
    "leave the late warning at notice stand"))

(setv notice-route
  #("choose the warning first with enid"
    "where is the notice"
    "carry the early warning for enid"
    "where is the notice"
    "go to well steps"
    "where is the notice"
    "post the early warning at notice stand"
    "where is the notice"
    "go to gorse way"
    "hear the clock with jemal"
    "where is the sample"
    "dry the weaving with eva"
    "where is the sample"
    "leave the weaving to dry with eva"))

(setv walkthroughs
  {"sample-end" (+ common sample-route)
   "notice-end" (+ common notice-route)})

(setv optional-walkthroughs
  {"sample-end" (+ common
                   #("ask jemal about the fold"
                     "ask eva about the reverse"
                     "ask enid about the stone"
                     "ask jemal about the satchel")
                   sample-route)
   "notice-end" (+ common
                   #("ask jemal about the fold"
                     "ask eva about the reverse"
                     "ask enid about the stone"
                     "ask jemal about the satchel")
                   notice-route)})
