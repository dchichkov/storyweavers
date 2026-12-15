"An arrow, a satchel, and a lesson on Bracken Hill."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "ewan-knox-satchel")
      ewan (v.fact "ewan-knox")
      mara (v.fact "mara-gill")
      road (v.fact "bracken-hill")
      home (v.fact "fernwick-27-bracken-hill")
      board "arrow-lesson-board"
      patch "arrow-lesson-patch"
      sheet "arrow-lesson-sheet"
      strip "arrow-lesson-strip"
      corner "arrow-lesson-corner")

(assert (= (satchel.one "owner") ewan.id))
(assert (= (satchel.attribute "base") "cloth"))
(assert (satchel.allowed? "shift" ewan.id))
(assert (and (= (get ewan.fields "pronouns") "he")
             (= (get mara.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))

(setv entry-room road.id
      anchor-facts #("ewan-knox-satchel" "ewan-knox" "mara-gill"
                     "bracken-hill" "fernwick-27-bracken-hill"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn corner-place [w]
  (if (in "slide-under" w.story)
    (at-item w corner)
    "The sheet has not lost a corner."))

(defn first-try [w]
  (if (in "press-first" w.story)
    "Mara pressed the sheet flat. It slipped off the board onto the gritty patch."
    "Mara has not tried pressing the sheet yet."))

(defn lesson-state [w]
  (cond
    (in "show-teacher" w.story)
      "Ewan has shown Mara how to hold an edge without pressing the whole sheet."
    (in "invite-teacher" w.story)
      "Ewan has agreed to teach; he has not shown the edge hold yet."
    (in "notice-grit" w.story)
      "Ewan noticed the grit and has an idea, but has not yet been asked to teach."
    True "Ewan has not yet shown Mara his way to hold the paper."))

(defn choice-state [w]
  (cond
    (in "choose-satchel" w.story)
      "Mara chose to shelter the sheet in Ewan's satchel."
    (in "choose-display" w.story)
      "Mara chose to leave the arrow on the board, held by the satchel."
    (in "compare-ways" w.story)
      "Mara can choose shelter in the satchel or a visible arrow on the board."
    True "Mara has not yet compared the two ways."))

(defn sheet-state [w]
  (cond
    (in "slide-under" w.story)
      "A corner was torn off as Mara slid the sheet under the satchel. The arrow remains on the board."
    (in "tuck-sheet" w.story)
      "The sheet is in the open satchel. Its edge shows, but the arrow is below the rim."
    (in "lift-sheet" w.story)
      "The sheet is back on the board, with its arrow showing."
    (in "press-first" w.story)
      "Mara's first press sent the sheet onto the patch."
    True "The arrow sheet is on the board."))

(setv story-type
  (connected-story
    "Ewan's Arrow Against the Breeze"
    road.id
    "A paper arrow lifts at one end of a board on Bracken Hill. Mara presses at the air and misses; Ewan catches the other end with two fingers. ‘It's pointing to School Brae,’ Mara says. ‘I wanted someone coming along here to see it.’ Ewan has his blue satchel with him. The paper gives another dry rattle, and he looks at you."
    "Help Ewan teach Mara a way to handle the arrow, then carry out her choice."
    {"shelter-end" #("arrow-sheltered"
                     "The sheet rests in Ewan's open satchel, its arrow below the rim.")
     "display-end" #("arrow-displayed"
                     "The arrow stays on the board; its torn corner rests on the patch.")}
    #(
      (Beat "steady-edge" "steady-edge" ewan.id
        "You catch the lifting edge beside Ewan's fingers. The paper gives a sharp little snap, then lies still for a moment. Mara leans over the board. ‘I thought a flat hand would do it,’ she says, spreading her fingers above the arrow. Ewan opens his mouth, then waits. The breeze nudges the free end again."
        "The visitor steadied an edge while Mara prepared to try."
        :pattern "steady the edge with ?thing")

      (Beat "press-first" "press-first" mara.id
        "Mara puts her palm down, hard and quick. The sheet slides from under it, slides lightly across the board, and lands on the gritty patch beside the pavement. ‘Oh! I meant to keep it here.’ Ewan keeps hold of his satchel and watches the paper settle. You can see the dark arrow against the pale sheet, but its edge lies among little stones."
        "Mara's first press sent the sheet onto the patch."
        :after #("steady-edge")
        :reveal #(#(sheet patch))
        :pattern "try a flat hand with ?thing")

      (Beat "notice-grit" "notice-grit" ewan.id
        "Ewan crouches beside the board, not quite reaching for the sheet. ‘The edge is against the grit,’ he says softly. He points to one small stone at the corner. Mara bends to see it. ‘I was looking at my hand, not where the paper could go.’ Ewan's quick smile appears; he seems to have something more to say."
        "Ewan noticed grit beside the fallen sheet."
        :after #("press-first")
        :pattern "follow the edge with ?thing")

      (Beat "invite-teacher" "invite-teacher" ewan.id
        "You ask Ewan to show you both what he has in mind. He glances at Mara, then at the narrow strip of spare paper on the board. ‘Could I use that first?’ Mara steps back and gives him room. ‘Please do. I was about to press even harder.’ Ewan sets two fingers beside the strip and takes a breath."
        "Ewan agreed to teach with the spare strip."
        :after #("notice-grit")
        :pattern "invite a lesson from ?thing")

      (Beat "show-teacher" "show-teacher" ewan.id
        "Ewan holds one end of the strip with a fingertip and lets the other end lift. ‘Not the whole hand,’ he says. ‘Just enough here that I can feel it start to move.’ He lets Mara feel the pull at the free end, then returns the strip to the board. She tries the same light hold and laughs when the strip stays."
        "Ewan demonstrated a light hold at one edge."
        :after #("invite-teacher")
        :pattern "learn the edge hold from ?thing")

      (Beat "compare-ways" "compare-ways" mara.id
        "Mara looks from the sheet on the patch to Ewan's satchel. ‘We could shelter it in there, or put it back on the board and use the satchel to hold it.’ Ewan says he will move his own bag if she wants. He points out that the arrow needs to face up to be read. Mara asks you to help her choose."
        "Mara compared protecting the sheet with showing the arrow."
        :after #("show-teacher")
        :pattern "compare the two ways with ?thing")

      (Beat "choose-satchel" "choose-satchel" mara.id
        "‘Shelter first,’ Mara says. ‘I'd rather keep the sheet together than have it fly off again.’ She points to Ewan's satchel but leaves the paper where it is. Ewan nods. ‘I'll open it on the board. Then you can lift the sheet by the edge we practiced.’ The satchel is still in his hand."
        "Mara chose the satchel; neither object has moved."
        :after #("compare-ways") :group "arrow-choice"
        :pattern "choose shelter with ?thing")

      (Beat "set-satchel" "set-satchel" ewan.id
        "Ewan sets his blue cloth satchel on the board and opens it. The gray trim lies against the wood, and the opening faces you. ‘There's room for the sheet if we don't squeeze it,’ he says. Mara holds the board steady at its far edge. The sheet remains on the patch, where you can reach it without brushing the grit across it."
        "Ewan opened his satchel on the board."
        :after #("choose-satchel")
        :reveal #(#(satchel.id board))
        :pattern "open the satchel with ?thing")

      (Beat "tuck-sheet" "tuck-sheet" ewan.id
        "You lift the sheet by a clear edge, as Ewan showed you, and ease it into the open satchel. Its pale edge remains visible above the rim. The dark arrow, though, is below it. Mara peers in. ‘Oh. Someone passing won't see which way to turn.’ Ewan holds the satchel still while you let go of the paper."
        "The sheet is in the satchel, with the arrow below the rim."
        :after #("set-satchel")
        :reveal #(#(sheet satchel.id))
        :pattern "shelter the sheet with ?thing")

      (Beat "turn-satchel" "turn-satchel" mara.id
        "Mara leans to either side of the open satchel, trying to see the arrow from the path. She can see the paper's edge, but not the mark below the rim. ‘That's a cost I didn't think of,’ she says. Ewan suggests that she can give the direction in words while the sheet is sheltered. She tries saying it aloud."
        "Mara found that the sheltered arrow cannot be read from the path."
        :after #("tuck-sheet")
        :pattern "test the sheltered arrow with ?thing")

      (Beat "practise-words" "practise-words" ewan.id
        "Ewan points along Bracken Hill toward the School Brae junction. Mara follows his hand, then tries the direction again without pointing into the satchel. ‘School Brae joins this road,’ she says. ‘There, that sounds better.’ Ewan smiles and lets her finish. The sheet stays in the open bag; neither of them lifts it out to make a sign."
        "Mara practiced giving the direction in words."
        :after #("turn-satchel")
        :pattern "practise the direction with ?thing")

      (Beat "shelter-end" "shelter-end" mara.id
        "Mara stands by the board and says the direction once more, this time in her own bright voice. ‘I can tell someone, even if my arrow can't.’ Ewan rests a hand beside his satchel, pleased that the paper is out of the grit. A little of its edge shows above the open rim. Mara thanks him for letting her learn his light hold."
        "Mara will give the direction while the sheet remains sheltered."
        :after #("practise-words")
        :pattern "finish the sheltered lesson with ?thing")

      (Beat "choose-display" "choose-display" mara.id
        "‘Let's show the arrow,’ Mara says. ‘I want a person coming along the road to see it without having to ask me.’ Ewan agrees to set his satchel on the board as a weight. For now he keeps it in his hand, and the sheet stays on the patch. Mara points to a clear part of the board."
        "Mara chose the display; neither object has moved."
        :after #("compare-ways") :group "arrow-choice"
        :pattern "choose a display with ?thing")

      (Beat "lift-sheet" "lift-sheet" mara.id
        "You lift the sheet by its clear edge and bring it back to the board. Mara holds the other end lightly, leaving the dark arrow facing up. The paper gives a small rustle but does not slide away. ‘That felt different from my first try,’ she says. Ewan waits with his satchel until you both have the sheet where you want it."
        "The visitor returned the sheet to the board."
        :after #("choose-display")
        :reveal #(#(sheet board))
        :pattern "return the sheet with ?thing")

      (Beat "weight-sheet" "weight-sheet" ewan.id
        "Ewan sets his satchel on the board beside the sheet. ‘I'll keep hold until we're ready,’ he says, leaving one hand on the blue cloth. Mara wants the bag over one edge, with the arrow itself clear. You can see a few grains of grit on the paper from its fall. Ewan leaves space for Mara to make the next move."
        "Ewan set his satchel beside the sheet."
        :after #("lift-sheet")
        :reveal #(#(satchel.id board))
        :pattern "set the weight with ?thing")

      (Beat "slide-under" "slide-under" mara.id
        "Mara slides the edge of the sheet under the satchel while Ewan steadies the bag. A grain catches; there is a tiny tear. A corner breaks away and drops onto the patch. ‘I should have lifted it over the grit,’ she says, holding the rest still. The arrow is clear on the board, but the little torn corner lies below."
        "A corner was torn off and fell onto the patch."
        :after #("weight-sheet")
        :reveal #(#(corner patch))
        :pattern "slide the edge with ?thing")

      (Beat "read-arrow" "read-arrow" ewan.id
        "Ewan steps back with you and reads the arrow from the path. ‘That still points the right way,’ he says. Mara studies the torn edge, then places one finger beside it rather than pressing it flat. ‘Next time I'll lift it first.’ Ewan nods. The satchel holds the sheet, and the missing corner is still on the patch."
        "Ewan read the displayed arrow; Mara noticed the torn edge."
        :after #("slide-under")
        :pattern "read the arrow with ?thing")

      (Beat "display-end" "display-end" mara.id
        "Mara stands back to let the arrow speak for itself. ‘There. A person can see it before they reach us.’ Ewan looks at the small corner on the patch and then at his satchel holding the sheet. ‘And I can see what the grit did,’ he says. Mara gives him a quick smile. ‘Your turn as teacher was worth the wait.’"
        "The arrow remains displayed with its torn corner on the patch."
        :after #("read-arrow")
        :pattern "finish the displayed lesson with ?thing")

      (Beat "ask-satchel" "ask-satchel" ewan.id
        "Ewan describes his satchel in a voice just above the rustle of the paper. ‘It's cloth, with gray trim. I like the firm grip.’ He explains that he can move it himself if it is useful for the lesson. Mara listens without reaching for it. Ewan's hand traces a small oval in the air as he talks."
        "Ewan described his own satchel."
        :pattern "ask ?thing about his satchel")

      (Beat "ask-first-try" "ask-first-try" mara.id
        "Mara holds up her palm and shows you the movement she made earlier, without pressing the paper again. ‘I thought a bigger hand would mean a better hold. I didn't notice I was pushing sideways.’ She makes the motion more slowly in the air. ‘That little slide was enough to send the sheet off the board.’"
        "Mara described the sideways push in her first try."
        :after #("press-first")
        :pattern "ask ?thing about her first try")

      (Beat "ask-strip" "ask-strip" ewan.id
        "Ewan picks up the spare strip for a moment and lets its free end rise. ‘It's easier to see the pull on a narrow piece,’ he says. He puts it back on the board, separate from the arrow sheet. ‘I can feel the movement before I see much of it.’ Mara watches his fingertip rather than the lifted end."
        "Ewan explained why he used the narrow strip."
        :after #("show-teacher")
        :pattern "ask ?thing about the strip")

      (Beat "ask-direction" "ask-direction" mara.id
        "Mara points toward the junction. ‘Bracken Hill joins School Brae. That's the turn I want to show.’ She makes a little arrow in the air with her finger, then lets her arm fall. ‘I like a sign people can see for themselves. But I can speak, too, if the paper needs to be out of the way.’"
        "Mara explained the direction she wants to show."
        :after #("compare-ways")
        :pattern "ask ?thing about the turn")
     )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {ewan.id road.id mara.id road.id}
    :props {satchel.id ewan.id
            board road.id patch road.id sheet board strip board corner None}
    :local {board (Entity "feature" "the practice board" #("board")
                    "A small board set beside the paved path.")
            patch (Entity "feature" "the gritty patch" #("patch")
                    "A patch beside the board, with little stones on it.")
            sheet (Entity "feature" "the arrow sheet" #("sheet" "paper")
                    "A pale paper sheet with a dark arrow.")
            strip (Entity "feature" "the spare strip" #("strip")
                    "A narrow strip of spare paper.")
            corner (Entity "feature" "the torn corner" #("corner")
                     "A small corner of pale paper.")}
    :fixtures [satchel.id board patch sheet strip corner]
    :open-holders {board "on" patch "on" satchel.id "in"}
    :aliases {ewan.id #("ewan") mara.id #("mara") satchel.id #("satchel")}
    :answers {"where is ewans satchel" satchel-place
              "where is the sheet" sheet-place
              "where is the corner" corner-place
              "what did mara try" first-try
              "what has ewan taught" lesson-state
              "what did mara choose" choice-state
              "what happened to the sheet" sheet-state}
    :village v))

(setv common
  #("steady the edge with ewan"
    "where is the sheet"
    "try a flat hand with mara"
    "where is the sheet"
    "follow the edge with ewan"
    "invite a lesson from ewan"
    "learn the edge hold from ewan"
    "compare the two ways with mara"
    "where is the sheet"))

(setv walkthroughs
  {"shelter-end"
    (+ common
       #("choose shelter with mara"
         "where is the sheet"
         "open the satchel with ewan"
         "where is the sheet"
         "shelter the sheet with ewan"
         "where is the sheet"
         "test the sheltered arrow with mara"
         "practise the direction with ewan"
         "finish the sheltered lesson with mara"))
   "display-end"
    (+ common
       #("choose a display with mara"
         "where is the sheet"
         "return the sheet with mara"
         "where is the sheet"
         "set the weight with ewan"
         "where is the sheet"
         "slide the edge with mara"
         "where is the sheet"
         "read the arrow with ewan"
         "finish the displayed lesson with mara"))})

(setv optional-common
  #("steady the edge with ewan"
    "ask ewan about his satchel"
    "where is the sheet"
    "try a flat hand with mara"
    "where is the sheet"
    "ask mara about her first try"
    "follow the edge with ewan"
    "invite a lesson from ewan"
    "learn the edge hold from ewan"
    "ask ewan about the strip"
    "compare the two ways with mara"
    "ask mara about the turn"))

(setv optional-walkthroughs
  {"shelter-end"
    (+ optional-common
       #("choose shelter with mara"
         "open the satchel with ewan"
         "shelter the sheet with ewan"
         "what happened to the sheet"
         "test the sheltered arrow with mara"
         "practise the direction with ewan"
         "finish the sheltered lesson with mara"))
   "display-end"
    (+ optional-common
       #("choose a display with mara"
         "return the sheet with mara"
         "set the weight with ewan"
         "slide the edge with mara"
         "where is the corner"
         "read the arrow with ewan"
         "finish the displayed lesson with mara"))})
