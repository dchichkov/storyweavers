"An accidental bell changes a rehearsal on Leat Road."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bell (v.fact "kingfisher-bird-hide-low-window-desk-bell")
      hide (v.fact "kingfisher-bird-hide")
      window (v.fact "kingfisher-bird-hide-low-window")
      road (v.fact "leat-road")
      way (v.fact "kingfisher-way")
      salma (v.fact "salma-saab")
      fia (v.fact "fia-saab"))

(assert (= (bell.attribute "base") "brass"))
(assert (= (bell.one "owner") hide.id))
(assert (= (bell.one "kept-at") window.id))
(assert (bell.allowed? "shift" salma.id))
(assert (in way.id (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("kingfisher-bird-hide-low-window-desk-bell"
                     "kingfisher-bird-hide"
                     "kingfisher-bird-hide-low-window"
                     "leat-road"
                     "kingfisher-way"
                     "salma-saab"
                     "fia-saab")
      bench "bell-rehearsal-bench"
      tray "bell-rehearsal-tray"
      board "bell-rehearsal-board"
      strip "bell-rehearsal-strip")

(defn bell-place [w]
  (+ (at-item w bell.id)
     (cond
       (in "ring-again" w.story)
       " Salma rang it once on the tray during the new rehearsal; the sound has ended."
       (in "set-bell" w.story)
       " Salma has set it on the tray, but has not yet sounded it there."
       True
       " Salma brought it out from the Low Window and still holds it. The first sound was accidental.")))

(defn strip-place [w]
  (+ (at-item w strip)
     (if (in "set-strip" w.story)
       " Its written side faces the audience on the board."
       " Its written side is face up on the bench.")))

(defn first-sound [w]
  (if (in "repeat-line" w.story)
    "At the first rehearsal, Fia took the accidental bell for the start of her words and began too soon. On the later quiet try, she left a space before speaking. Salma could hear the beginning on that try."
    "Salma accidentally sounded the bell as she came outside. Fia thought it was her starting cue and began before her audience was ready; Salma missed the beginning of her line."))

(defn rehearsal-plan [w]
  (cond
    (in "bell-end" w.story)
    "The bell is on the tray. Salma's single deliberate sound came before a pause, and Fia then gave her line. The audience had the sound and the words separately."
    (in "word-end" w.story)
    "The strip is on the board. Salma kept the bell in her hand without ringing it again, and Fia gave her line after the audience had seen the first words."
    (in "hear-line" w.story)
    "The bell sounded on the tray, then Fia spoke after a pause. They have not yet finished this rehearsal."
    (in "speak-line" w.story)
    "The audience saw the words on the board, and Fia spoke while Salma held the bell quiet. They have not yet finished this rehearsal."
    (in "ring-again" w.story)
    "Salma has sounded the bell once on the tray. Fia has not yet given the line after that sound."
    (in "point-words" w.story)
    "The strip is on the board and the audience has looked at its first words. Fia has not yet given the line from there."
    (in "set-bell" w.story)
    "Salma has put the bell on the tray. The planned sound and the line after it are still to come."
    (in "set-strip" w.story)
    "The visitor has put the strip on the board. The audience has not yet been asked to read the first words there."
    (in "choose-bell" w.story)
    "Fia chose a deliberate bell followed by a pause. Salma still holds the bell; choosing did not put it on the tray."
    (in "choose-words" w.story)
    "Fia chose to let the audience see the words first. The strip is still on the bench; choosing did not move it."
    (in "compare" w.story)
    "Fia has two plans: use one bell sound and a pause, or show the words and keep the bell quiet. She has not chosen."
    True
    "Fia is trying to make the beginning of her line reach her audience. She has not yet settled on a new plan."))

(defn audience-state [w]
  (cond
    (in "bell-end" w.story)
    "Salma and the visitor listened after the bell had finished. Salma could repeat Fia's first word; Fia heard that it had reached her."
    (in "word-end" w.story)
    "Salma and the visitor looked at the written beginning before Fia spoke. Salma could repeat it afterward, with no second bell sound."
    (in "hear-line" w.story)
    "After the deliberate bell and the pause, Salma and the visitor heard Fia's line. Salma repeated its beginning."
    (in "speak-line" w.story)
    "After looking at the board, Salma and the visitor heard Fia's line. Salma repeated its beginning."
    (in "repeat-line" w.story)
    "On the quiet try, Salma heard the beginning after Fia left a space. The first accidental sound had made that beginning easy to miss."
    True
    "At the first attempt, Salma was still coming out when Fia began. She missed the beginning; the visitor heard the bell and saw Fia start."))

(defn bell-facts [w]
  "The small bell belongs to the Bird Hide and is kept at the Low Window. Its base is brass, its green finish is dull, and its ordinary use is ringing. Salma may shift it; the visitor has not been offered a loan. The high shelf at the window is for the keeper, not a place the visitor needs to reach.")

(defn strip-words [w]
  "The strip says, ‘Listen. The reeds are moving.’ Fia wrote the two short sentences as the beginning of her rehearsal. She wants the first word to be heard as a word, not lost under a bell. The strip is a rehearsal prop, not a report that anyone has seen a bird.")

(setv story-type
  (connected-story
    "A Sound Before the Words"
    road.id
    "A bell rings just as Fia says, ‘Listen.’ Her next words disappear under the little bright sound. Salma has come out of the Bird Hide with its Low Window bell in her hand; she looks as surprised as Fia. ‘I didn't mean to ring it,’ she says. Fia has a strip of words on a bench and an audience of Salma and you. She wants to practise a short spoken beginning for people who might stop on the public street. Salma wants to help without making the bell into a demand for silence. The sound of the bell has already made both of them notice how easily a beginning can be missed."
    "Help Fia make a new beginning for her audience, with either a deliberate bell and a pause or words shown before she speaks."
    {"bell-end" #("sound-and-space"
                   "The bell rests on the tray, and Fia's words have followed its sound rather than been covered by it.")
     "word-end" #("words-in-view"
                   "The strip remains on the board, and Salma holds the quiet bell while Fia's words carry across the street.")}
    #(
      (Beat "ask-fia" "ask-fia" fia.id
        "Fia presses her lips together, then laughs once. ‘I thought that was my start. I went straight in, and you weren't even facing me yet.’ She points to the strip on the bench. Her first word is written large; the rest is smaller. ‘I want you to hear the beginning, not just catch the bit after it.’"
        "Fia explains why the lost beginning matters to her."
        :pattern "ask ?thing about the beginning")

      (Beat "ask-salma" "ask-salma" salma.id
        "Salma holds the little bell steady in her palm. ‘I brought it from the Low Window. I was going to show Fia how small it is, and my hand moved as I came through the door.’ She gives a quick smile. ‘That sound was my mistake, not her cue. I can move the bell myself.’"
        "Salma identifies the accidental sound and keeps hold of the bell."
        :after #("ask-fia")
        :pattern "ask ?thing about the sound")

      (Beat "read-strip" "read-strip" strip
        "You trace the first word in the air above the strip without lifting it. ‘Listen. The reeds are moving.’ Fia watches your finger stop between the sentences. ‘That space is supposed to be there,’ she says. ‘I made the first word large so I wouldn't rush past it. I didn't think a bell would get there first.’"
        "The visitor reads the written beginning without moving the strip."
        :after #("ask-salma")
        :pattern "read the words on ?thing")

      (Beat "repeat-line" "repeat-line" fia.id
        "Fia tries again without a bell. She waits until Salma turns, leaves a small space, and says, ‘Listen. The reeds are moving.’ Salma repeats the first word at once. Fia's shoulders drop. ‘There! But if we do use that sound, I need to know where my words go after it.’ The strip stays on the bench."
        "Fia tests a quiet beginning and Salma hears its first word."
        :after #("read-strip")
        :pattern "rehearse the line with ?thing")

      (Beat "compare" "compare" fia.id
        "Fia points first at the tray and then at the board. ‘We could have one bell sound, wait, and then I speak. Or we could put my words where people can see them first and leave the bell quiet.’ Salma says she can set the bell on the tray or keep holding it. Fia asks you to help her choose."
        "Fia offers a sound followed by a pause or a visible written beginning."
        :after #("repeat-line")
        :pattern "weigh the beginnings with ?thing")

      (Beat "choose-bell" "choose-bell" fia.id
        "‘Let's give the sound its own space,’ Fia says when you choose the bell. ‘Then I'll have mine.’ Salma nods toward the tray but keeps the bell in her hand. Fia keeps her eyes on Salma, ready to see when the sound is over. The strip has not moved from the bench, and nobody has rung again."
        "Fia chooses a deliberate sound and a pause; the bell is still held."
        :after #("compare")
        :group "beginning-choice"
        :pattern "choose the bell beginning with ?thing")

      (Beat "set-bell" "set-bell" salma.id
        "Salma bends and sets the bell on the tray herself. Its round edge makes a soft clink against the wood, much smaller than the earlier ring. She takes her hand away and looks at Fia. ‘One sound when you're ready, then I wait.’ The bell is visible on the tray; the strip remains face up on the bench."
        "Salma moves the actual bell from her hand to the tray."
        :after #("choose-bell")
        :reveal #(#(bell.id tray))
        :pattern "settle the bell with ?thing")

      (Beat "ring-again" "ring-again" salma.id
        "Fia lifts her hand, and Salma sounds the bell once where it rests on the tray. The clear note carries over the quiet road. Fia does not begin while it is still growing quieter. Salma watches her rather than reaching for the bell again; you can hear the last thin sound make room for the ordinary steps on the pavement."
        "Salma sounds the bell on the tray and lets the note finish."
        :after #("set-bell")
        :pattern "sound the bell with ?thing")

      (Beat "hear-line" "hear-line" fia.id
        "After the sound has finished, Fia counts a little space on her fingers. ‘Listen. The reeds are moving.’ This time Salma is facing her. ‘Listen,’ Salma repeats, and Fia grins. The bell has not moved from the tray. A passing step comes between the sentences, but the first word has already reached both people in her small audience."
        "Fia speaks after the bell; Salma hears and repeats the first word."
        :after #("ring-again")
        :pattern "hear the spaced line from ?thing")

      (Beat "bell-end" "bell-end" fia.id
        "Fia tries the space once more with her hand, without asking for another ring. ‘That was long enough for me to see you listening,’ she says. Salma leaves the bell on the tray for this pause and smiles at the strip on the bench. Fia says she can take her words up again when they are ready to continue."
        "After the last line, the bell rests on the tray."
        :after #("hear-line")
        :pattern "finish the bell rehearsal with ?thing")

      (Beat "choose-words" "choose-words" fia.id
        "‘Let them see it before I say it,’ Fia decides when you choose the words. ‘Then the first word won't have to arrive all by itself.’ Salma closes her hand gently around the bell and agrees to keep it quiet. The strip is still on the bench; Fia points to the board but has not put anything there."
        "Fia chooses a visible beginning; the strip is still on the bench."
        :after #("compare")
        :group "beginning-choice"
        :pattern "choose the written beginning with ?thing")

      (Beat "set-strip" "set-strip" strip
        "You lift Fia's strip from the bench and set it on the board, written side out. The edge rests against the board's low lip. Fia steps back to see it from your place and moves her head until the large first word is clear. Salma still holds the bell. The bench is bare where the strip had been."
        "The visitor moves the actual strip from the bench to the board."
        :after #("choose-words")
        :reveal #(#(strip board))
        :pattern "display the words on ?thing")

      (Beat "point-words" "point-words" salma.id
        "Salma looks at the strip on the board before Fia speaks. ‘Listen,’ she reads softly, then stops at the space after the word. ‘I can find the beginning before your voice gets here.’ Fia asks you to look too. Salma keeps the bell still in her hand; its accidental sound belongs to the earlier attempt, not this one."
        "Salma and the visitor look at the first written word."
        :after #("set-strip")
        :pattern "share the written start with ?thing")

      (Beat "speak-line" "speak-line" fia.id
        "Fia waits until both of you have looked up from the board. ‘Listen. The reeds are moving.’ Salma repeats the first word and then the rest, with the little space between. ‘I knew where to begin listening,’ she says. Fia gives the board a pleased glance. The strip stays on its lip and the bell stays quiet in Salma's hand."
        "Fia speaks after the audience sees the words; Salma repeats them."
        :after #("point-words")
        :pattern "hear the written line from ?thing")

      (Beat "word-end" "word-end" fia.id
        "Fia stands beside the board, not in front of the words. ‘I like being able to see you find them,’ she says. Salma keeps the bell in her hand and gives Fia the first word once more, almost in a whisper. The strip remains on the board for this pause, where the little audience can still read it."
        "The written beginning remains visible on the board after the line."
        :after #("speak-line")
        :pattern "finish the written rehearsal with ?thing")

      (Beat "ask-memory" "ask-memory" salma.id
        "Salma remembers the first sound clearly: ‘My hand moved at the door, and the bell spoke before I did.’ She had not meant to give Fia a signal. ‘I saw her mouth move, but I was still turning toward her and missed the first word.’ She smiles at Fia. ‘You were quicker than your audience that time.’"
        "Salma recalls what she saw and missed at the accidental sound."
        :after #("compare")
        :pattern "ask ?thing about the first attempt")

      (Beat "ask-space" "ask-space" fia.id
        "Fia holds two fingers a little way apart. ‘That is how much room I want between my two sentences. Not a great long wait; just enough that you can hear where one ends.’ She taps the air between them. ‘I didn't know I'd need room before the first one too, until Salma's bell surprised us.’"
        "Fia explains the spaces she wants around her words."
        :after #("compare")
        :pattern "ask ?thing about the spaces")
      )
    :rooms [road.id way.id hide.id window.id]
    :cast {salma.id road.id fia.id road.id}
    :props {bell.id salma.id
            bench road.id
            tray road.id
            board road.id
            strip bench}
    :local {bench (Entity "feature" "rehearsal bench" #("bench")
                    "A small bench beside the public path, with a flat top.")
            tray (Entity "feature" "wooden tray" #("tray")
                   "A shallow wooden tray with a flat place for the bell.")
            board (Entity "feature" "word board" #("board")
                    "A board with a low lip that can hold a strip facing an audience.")
            strip (Entity "feature" "rehearsal strip" #("strip" "words")
                    "A strip of paper with Fia's two short sentences written on one side.")}
    :details {road.id "The paved road passes the Bird Hide. There is room beside the public path for a small rehearsal."
              way.id "Kingfisher Way joins Leat Road."
              hide.id "The Bird Hide stands at 42 Leat Road, with a wooden front door."
              window.id "The public Low Window is inside the Bird Hide. Its high shelf is for the keeper."
              salma.id "Salma speaks quietly and has a quick smile."
              fia.id "Fia has a warm voice and a strip of words to practise."
              bell.id "The small oval bell has a brass base and a dull green finish."}
    :aliases {salma.id #("salma")
              fia.id #("fia")
              bell.id #("bell" "desk bell")}
    :fixtures [bell.id bench tray board strip]
    :open-holders {bench "on" tray "on" board "on"}
    :answers {"where is the bell" bell-place
              "where is the strip" strip-place
              "what happened at the first sound" first-sound
              "what is the rehearsal plan" rehearsal-plan
              "what did the audience hear" audience-state
              "what is the bell" bell-facts
              "what does the strip say" strip-words}
    :village v))

(setv common
  #("ask fia about the beginning"
    "ask salma about the sound"
    "read the words on strip"
    "rehearse the line with fia"
    "weigh the beginnings with fia"))

(setv walkthroughs
  {"bell-end"
   (+ common
      #("choose the bell beginning with fia"
        "settle the bell with salma"
        "sound the bell with salma"
        "hear the spaced line from fia"
        "finish the bell rehearsal with fia"))
   "word-end"
   (+ common
      #("choose the written beginning with fia"
        "display the words on strip"
        "share the written start with salma"
        "hear the written line from fia"
        "finish the written rehearsal with fia"))})

(setv optional-walkthroughs
  {"word-end"
   (+ common
      #("ask salma about the first attempt"
        "choose the written beginning with fia"
        "display the words on strip"
        "share the written start with salma"
        "hear the written line from fia"
        "ask fia about the spaces"
        "finish the written rehearsal with fia"))})
