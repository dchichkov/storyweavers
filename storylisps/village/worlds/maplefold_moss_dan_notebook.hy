"An early welcome catches on Red Sill."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "moss-dan-notebook")
      moss (v.fact "moss-dan")
      rin (v.fact "rin-dan")
      ami (v.fact "ami-dan")
      tom (v.fact "tom-soto")
      home (v.fact "maplefold-23-red-sill")
      street (v.fact "red-sill")
      sheet "welcome-fold-sheet"
      path "welcome-fold-path"
      ledge "welcome-fold-ledge"
      turn "welcome-fold-far-turn")

(assert (= (notebook.one "owner") moss.id))
(assert (and (notebook.allowed? "shift" moss.id)
             (notebook.allowed? "lend" moss.id)
             (= (notebook.attribute "base") "paper")))
(assert (and (= (get moss.fields "pronouns") "they")
             (= (get rin.fields "pronouns") "they")
             (= (get ami.fields "pronouns") "she")
             (= (get tom.fields "pronouns") "he")))
(assert (and (< (get ami.fields "age") (get rin.fields "age"))
             (in ami.id (moss.targets "child"))
             (in rin.id (moss.targets "child"))))
(assert (and (= (street.attribute "access") "open")
             (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("moss-dan-notebook" "moss-dan" "rin-dan" "ami-dan"
                     "tom-soto" "maplefold-23-red-sill" "red-sill"))

(defn sheet-place [w]
  (at-item w sheet))

(defn notebook-place [w]
  (at-item w notebook.id))

(defn path-state [w]
  (cond
    (in "slide-sheet" w.story)
      "The sheet is on the wooden ledge. The part of the path it covered is clear."
    (in "pass-sheet" w.story)
      "Rin holds the sheet. The part of the path it covered is clear."
    True
      "The sheet is still across the path edge. Its loose end reaches onto the paving."))

(defn choice-state [w]
  (cond
    (in "slide-sheet" w.story) "Moss chose the ledge, and the sheet is on it."
    (in "pass-sheet" w.story) "Moss chose Rin's hands, and Rin holds the sheet."
    (in "choose-ledge" w.story) "Moss chose the ledge, but the sheet has not moved yet."
    (in "choose-hand" w.story) "Moss chose Rin's hands, but the sheet has not moved yet."
    (in "weigh-plans" w.story) "Moss is studying the ledge and Rin's hands."
    True "No one has chosen where to move the sheet."))

(defn arrival-state [w]
  (if (in "arrival" w.story)
    "Tom has arrived on Red Sill. He came after the time he expected."
    "Tom has not arrived at the welcome yet."))

(defn welcome-state [w]
  (cond
    (in "show-ledge" w.story)
      "Tom has seen the welcome on the sheet at the ledge."
    (in "read-welcome" w.story)
      "Moss has read the welcome to Tom from the notebook."
    (in "copy-welcome" w.story)
      "Moss has copied the welcome onto the sheet, but Tom has not been shown it yet."
    (in "fetch-notebook" w.story)
      "Moss has the words in the notebook. Tom has not heard or seen them yet."
    True
      "Moss has not brought the notebook out yet."))

(setv story-type
  (connected-story
    "The Welcome That Wouldn't Wait"
    street.id
    "A long sheet snaps open on Red Sill. One end slides across the paving just as Rin calls, ‘That's for Tom!’ Moss catches the other end, but a breeze lifts the middle. Ami points at the sheet with one small finger. The three are making a surprise welcome for their neighbour, and Tom is due any moment."
    "Help Moss, Rin and Ami make a welcome for Tom without leaving the sheet across the public path."
    {"ledge-end" #("welcome-on-ledge"
                   "The welcome stays on the ledge, where Tom can see it. The path is clear.")
     "hand-end" #("welcome-in-hand"
                  "Rin holds the folded sheet, and Tom has heard Moss read the welcome. The path is clear.")}
    #(
      (Beat "find-edge" "find-edge" rin.id
        "Rin holds up a corner of the long sheet, then lets it settle when the breeze catches it. ‘We were going to make a welcome for Tom,’ they say. ‘I wanted it big enough to see from the turn.’ The other end lies across the path edge. Ami watches it lift and fall, while Moss keeps one hand near the loose corner."
        "Rin showed you the loose welcome sheet."
        :pattern "find the loose edge with ?thing")

      (Beat "fetch-notebook" "fetch-notebook" moss.id
        "Moss goes inside and returns with their red notebook. They hold it open in one hand and write a few words on a page: ‘Tom, we're glad you're here.’ ‘I use this to record things,’ they say, with a smile. ‘I can keep the words here until we're ready.’ Rin wants the welcome to be a surprise, not just a piece of paper."
        "Moss brought their notebook out and wrote the welcome."
        :after #("find-edge")
        :reveal #(#(notebook.id moss.id))
        :pattern "call ?thing for the notebook")

      (Beat "trace-path" "trace-path" moss.id
        "Moss follows the sheet with a finger from one end to the other. ‘It's beside the paving,’ they say. ‘We can leave it there while I get the words right.’ Rin looks from the paving to the sheet but says nothing. A passing breeze raises the middle again, and the end makes a soft scraping sound against the ground."
        "Moss was mistaken about the position of the sheet."
        :after #("fetch-notebook")
        :pattern "trace the edge with ?thing")

      (Beat "ami-corrects" "ami-corrects" ami.id
        "Ami points again. ‘On path,’ she says quietly. Moss bends down beside her and sees that the loose end crosses the edge of the paving. ‘You're right, Ami. I was looking at the other end.’ Rin puts a boot beside the paper without stepping on it. The breeze lets the sheet fall flat, but it has not moved off the path."
        "Ami corrected Moss about the sheet."
        :after #("trace-path")
        :pattern "listen to the pointing from ?thing")

      (Beat "test-space" "test-space" rin.id
        "You and Rin follow the clear paving with your eyes. Rin takes a small step along it, stops before the sheet and steps back. ‘Someone coming round the turn might not see that end,’ they say. The wooden ledge stands off the paving, with enough room for the sheet. Rin also offers two hands. Neither place has been chosen yet."
        "You and Rin found two places for the sheet."
        :after #("ami-corrects")
        :pattern "test the clear space with ?thing")

      (Beat "arrival" "notice-arrival" moss.id
        "Moss looks toward the turn. Tom comes into sight, later than he had expected to arrive but sooner than the welcome is ready. ‘Oh! We haven't even moved the sheet,’ Moss says under their breath. They close the notebook over the words. Rin turns the blank side of the sheet toward Tom, though its end still lies on the paving."
        "Tom arrived before the welcome was ready."
        :after #("test-space")
        :reveal #(#(tom.id street.id))
        :pattern "watch the turn with ?thing")

      (Beat "greet-tom" "greet-tom" tom.id
        "‘Sorry I'm late,’ Tom says, stopping short of the loose paper. His voice is bright, but he looks a little shy at the sight of everyone waiting. ‘I thought I'd be here before you started.’ Rin grins. ‘Don't read anything yet!’ Tom agrees to wait beside the ledge while you all get ready. He has seen the sheet, not the words in Moss's notebook."
        "Tom agreed to wait for the welcome."
        :after #("arrival")
        :pattern "greet the late guest with ?thing")

      (Beat "weigh-plans" "weigh-plans" moss.id
        "Moss opens the notebook just enough to see their own writing. ‘We could spread the sheet on the ledge and copy the words,’ they say. ‘Or Rin could hold it folded while I read from here.’ Rin likes the first idea but can hold the sheet for the second. Tom waits with his back partly turned. The sheet is still on the path edge."
        "Moss offered a written welcome or a spoken one."
        :after #("greet-tom")
        :pattern "weigh the welcome with ?thing")

      (Beat "choose-ledge" "choose-ledge" moss.id
        "‘The ledge,’ Moss says, looking at Rin. ‘Let's give Tom something he can see as well as hear.’ Rin likes that and makes room beside the wooden support. Moss keeps the notebook in their hand; you can move the sheet. No one lifts it yet, and its loose end still reaches across the paving while you get into place."
        "Moss chose the ledge; the sheet has not moved."
        :after #("weigh-plans") :group "welcome-choice"
        :pattern "choose the ledge with ?thing")

      (Beat "slide-sheet" "slide-sheet" sheet
        "You gather the loose end, lift the sheet clear of the paving and slide it onto the wooden ledge. Rin catches the far corner before the breeze can turn it over. Now the part of the path beneath it is clear. Moss sets a hand on the sheet and keeps the notebook open with the other. Tom waits a little way off, looking toward the turn."
        "You moved the sheet from the path to the ledge."
        :after #("choose-ledge")
        :reveal #(#(sheet ledge))
        :pattern "slide ?thing onto the ledge")

      (Beat "copy-welcome" "copy-welcome" moss.id
        "Moss copies the words from their notebook onto the sheet. Rin holds a corner flat and sounds out ‘glad’ with them. Ami leans close to see the marks appear. ‘Big enough?’ Moss asks. Rin steps back and nods. Tom is still looking away; he can hear their voices but has not yet been shown the writing on the ledge."
        "Moss copied the notebook words onto the sheet."
        :after #("slide-sheet")
        :pattern "copy the welcome with ?thing")

      (Beat "show-ledge" "show-ledge" tom.id
        "‘Now turn,’ Rin says. Tom turns and reads the sheet on the ledge. For a moment he says nothing; then his face opens into a quick smile. ‘You wrote all that for me?’ Ami says, ‘Glad!’ and points to the word. Tom reads it aloud to her. Moss holds the notebook against their side while the sheet stays on the ledge."
        "Tom saw the written welcome."
        :after #("copy-welcome")
        :pattern "show the written welcome to ?thing")

      (Beat "ledge-end" "finish-ledge" tom.id
        "Tom steps closer to the ledge without crossing the clear part of the path. ‘I was sorry to be late,’ he says, ‘but I'm glad I didn't miss this.’ Rin presses the corner of the sheet flat once more. Moss closes the notebook and keeps it in their hand. Ami asks Tom to read the short welcome again, and he does."
        "Tom enjoyed the welcome on the ledge."
        :after #("show-ledge")
        :pattern "finish the ledge welcome with ?thing")

      (Beat "choose-hand" "choose-hand" moss.id
        "‘Rin can hold it,’ Moss says. ‘I'll read the words instead of making Tom wait while I copy them.’ Rin spreads their hands and gives a quiet nod. Ami stands beside them, ready to help with a corner. The sheet has not moved yet; its loose end remains across the paving. Moss keeps the notebook closed for the moment."
        "Moss chose Rin's hands; the sheet has not moved."
        :after #("weigh-plans") :group "welcome-choice"
        :pattern "choose the hand with ?thing")

      (Beat "pass-sheet" "pass-sheet" sheet
        "You lift the loose end off the paving and bring the sheet to Rin. They take it in both hands, and Ami helps fold one end toward the middle. The part of the path beneath it is clear. Rin holds the folded sheet close, with no long end hanging down. Moss opens the notebook while Tom waits beside the ledge."
        "You moved the sheet from the path into Rin's hands."
        :after #("choose-hand")
        :reveal #(#(sheet rin.id))
        :pattern "pass ?thing to rin")

      (Beat "fold-sheet" "fold-sheet" rin.id
        "Rin tries to fold the sheet once more, but one corner sticks out by their elbow. Ami presses it in with a small hand. ‘There,’ Rin says. They keep hold while you check that no paper reaches the paving. Tom hears the rustle and smiles without turning. Moss finds the page in the notebook and waits for Rin's nod."
        "Rin and Ami made the sheet easier to hold."
        :after #("pass-sheet")
        :pattern "fold the long corner with ?thing")

      (Beat "read-welcome" "read-welcome" moss.id
        "Rin nods. Moss reads from the notebook in their low voice: ‘Tom, we're glad you're here.’ Ami repeats the last word a little louder. Tom turns toward them, surprised, and Rin gives a small bow with the folded sheet still in their hands. ‘That's a welcome I can hear as well as see,’ Tom says. Moss smiles down at the page."
        "Moss read the notebook welcome to Tom."
        :after #("fold-sheet")
        :pattern "read the welcome with ?thing")

      (Beat "hand-end" "finish-hand" tom.id
        "Tom thanks Ami for saying the last word and thanks Rin for holding the sheet. ‘I thought being late meant I'd missed everything,’ he says. Rin shakes their head. ‘We were waiting for you.’ Moss closes the notebook, keeping it in their own hand. The folded sheet stays with Rin, and Tom has room to stand beside them."
        "Tom enjoyed the spoken welcome."
        :after #("read-welcome")
        :pattern "finish the spoken welcome with ?thing")

      (Beat "ami-detail" "remember-point" ami.id
        "You ask Ami about her pointing. She points down at the paving again and says, ‘Path.’ Moss smiles. ‘You saw the end I missed.’ Ami puts her finger against her own boot and looks up at you. She does not need to say the whole thing again; she is pleased that Moss understood her when she spoke."
        "Ami remembered pointing out the path."
        :after #("ami-corrects")
        :pattern "remember the pointing with ?thing")

      (Beat "notebook-detail" "discuss-notebook" moss.id
        "Moss turns the red notebook in their hand. Its plain cover has a soft look, and the rounded edge fits against their palm. ‘I like having a place to record words before I say them,’ they tell you. ‘I can change my mind about how to use them, too.’ They keep the notebook, rather than lending it for the welcome."
        "Moss explained why they use their notebook."
        :after #("fetch-notebook")
        :pattern "discuss the red notebook with ?thing")

      (Beat "tom-detail" "hear-delay" tom.id
        "Tom tells you he expected to arrive earlier. ‘I kept thinking I'd hurry the last bit, but then I saw everyone at the turn and stopped.’ He laughs softly. ‘I didn't know what you were making.’ He is talking about what he saw when he arrived, not claiming he has or has not seen the welcome since."
        "Tom described his late arrival."
        :after #("greet-tom")
        :pattern "hear about the delay from ?thing")
     )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {moss.id street.id
           rin.id street.id
           ami.id street.id
           tom.id turn}
    :props {notebook.id home.id
            sheet path
            path street.id
            ledge street.id
            turn None}
    :local {sheet (Entity "feature" "welcome sheet" #("sheet")
                    "A long, light sheet with room for large words.")
            path (Entity "feature" "path edge" #("path")
                   "The edge of the paved public path.")
            ledge (Entity "feature" "wooden ledge" #("ledge")
                    "A small wooden support set off the paving for the welcome.")
            turn (Entity "feature" "far turn" #("turn")
                   "The turn beyond the welcome.")}
    :details {notebook.id "Moss's red notebook has a plain cover and rounded edge."}
    :aliases {moss.id #("moss")
              rin.id #("rin")
              ami.id #("ami")
              tom.id #("tom")
              notebook.id #("notebook")}
    :fixtures [sheet path ledge turn]
    :open-holders {path "on" ledge "on"}
    :answers {"where is the sheet" sheet-place
              "where is the notebook" notebook-place
              "is the path clear" path-state
              "what has moss chosen" choice-state
              "has tom arrived" arrival-state
              "what is the welcome" welcome-state}
    :village v))

(setv common
  #("find the loose edge with rin"
    "where is the sheet"
    "call moss for the notebook"
    "trace the edge with moss"
    "listen to the pointing from ami"
    "test the clear space with rin"
    "watch the turn with moss"
    "greet the late guest with tom"
    "weigh the welcome with moss"
    "where is the sheet"))

(setv walkthroughs
  {"ledge-end"
    (+ common
      #("choose the ledge with moss"
        "where is the sheet"
        "slide welcome sheet onto the ledge"
        "where is the sheet"
        "copy the welcome with moss"
        "show the written welcome to tom"
        "finish the ledge welcome with tom"))
   "hand-end"
    (+ common
      #("choose the hand with moss"
        "where is the sheet"
        "pass welcome sheet to rin"
        "where is the sheet"
        "fold the long corner with rin"
        "read the welcome with moss"
        "finish the spoken welcome with tom"))})

(setv optional-walkthroughs
  {"ledge-end"
    (+ common
      #("remember the pointing with ami"
        "discuss the red notebook with moss"
        "hear about the delay from tom"
        "choose the ledge with moss"
        "where is the sheet"
        "slide welcome sheet onto the ledge"
        "where is the sheet"
        "copy the welcome with moss"
        "show the written welcome to tom"
        "finish the ledge welcome with tom"))
   "hand-end"
    (+ common
      #("choose the hand with moss"
        "where is the sheet"
        "pass welcome sheet to rin"
        "where is the sheet"
        "fold the long corner with rin"
        "read the welcome with moss"
        "remember the pointing with ami"
        "discuss the red notebook with moss"
        "hear about the delay from tom"
        "finish the spoken welcome with tom"))})
