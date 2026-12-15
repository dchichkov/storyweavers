"The Four Before the Eight."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "liv-aster-pencil")
      liv (v.fact "liv-aster")
      mo (v.fact "mo-aster")
      beni (v.fact "beni-saab")
      home (v.fact "kingfisher-23-leat-road")
      road (v.fact "leat-road")
      way (v.fact "kingfisher-way"))

(assert (= (pencil.one "owner") liv.id))
(assert (and (= (pencil.attribute "base") "wood")
             (= (pencil.attribute "hue") "gray")))
(assert (pencil.allowed? "shift" liv.id))
(assert (and (= (get liv.fields "pronouns") "she")
             (= (get mo.fields "pronouns") "they")
             (= (get beni.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (in way.id (road.targets "joins"))
             (in beni.id (liv.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("liv-aster-pencil" "liv-aster" "mo-aster"
                     "beni-saab" "kingfisher-23-leat-road"
                     "leat-road" "kingfisher-way")
      tray "four-eight-tray"
      strip "four-eight-strip"
      ruler "four-eight-ruler"
      gap "four-eight-gap"
      stick "four-eight-stick"
      book "four-eight-book")

(defn pencil-place [w]
  (at-item w pencil.id))

(defn strip-place [w]
  (at-item w strip))

(defn beni-place [w]
  (at-item w beni.id))

(defn clue-state [w]
  (cond
    (in "correct-reading" w.story)
      "The gap is no longer visible. Earlier, the strip began at four on the ruler, not at zero."
    (in "repeat-reading" w.story)
      "The gap is visible on the tray: four centimetres of ruler come before the strip."
    True
      "The ruler and strip have not yet been set up to repeat the reading."))

(defn reading-state [w]
  (cond
    (in "check-eight" w.story)
      "You checked from zero to eight. The strip is eight centimetres long."
    (in "correct-reading" w.story)
      "Beni counted from four to twelve and found eight centimetres, not twelve."
    (in "repeat-reading" w.story)
      "Beni has repeated the twelve reading. The strip starts at four, not zero."
    True
      "Beni first read twelve centimetres for a strip Liv expected to be eight."))

(defn choice-state [w]
  (cond
    (in "flag-end" w.story)
      "The strip is a flag on the stick."
    (in "book-end" w.story)
      "The strip is a bookmark in the book."
    (in "flag-fold" w.story)
      "The strip is folded for a flag, but it is not on the stick yet."
    (in "book-fold" w.story)
      "The strip is folded for a bookmark, but it is not in the book yet."
    (in "choose-flag" w.story)
      "You chose a flag. The strip is still on the tray."
    (in "choose-book" w.story)
      "You chose a bookmark. The strip is still on the tray."
    True
      "No one has chosen what to make with the strip."))

(setv story-type
 (connected-story
  "The Four Before the Eight"
  road.id
  "‘Twelve?’ Mo holds up both hands, then looks at the narrow paper strip on a tray. Liv says the strip was eight centimetres when she made it yesterday. Beni, their neighbour, read twelve just now and has stepped onto Kingfisher Way. Liv has her gray pencil in her hand. The tray, ruler, stick and open book are on Leat Road, where a little breeze moves the paper."
  "Find out how Beni got twelve, then help make something with the strip."
  {"flag-end" #("paper-flag" "The paper flag stands on its stick beside the tray.")
   "book-end" #("paper-bookmark" "The paper bookmark rests between the open pages.")}
  #(
   (Beat "hear-mo" "hear-mo" mo.id
    "Mo presses one finger on the strip before the breeze can lift it. ‘It didn't grow, did it?’ they ask. They had hoped to make a little flag, but now the number is more interesting than the flag. Liv smiles. ‘I don't think paper grows four centimetres in a night. Let's find Beni and see how he read it.’"
    "Mo wants to understand the surprising number."
    :pattern "hear the surprise from ?thing")

   (Beat "invite-beni" "invite-beni" beni.id
    "Beni stops on Kingfisher Way when you call. ‘Twelve, I thought. I only looked at the far end.’ He turns back toward Leat Road with you. ‘I'll show you exactly where I set the ruler. If I got it wrong, I'd rather find out before anyone cuts another strip.’ His low voice is warm, but he looks confused."
    "Beni returns to the tray to repeat his reading."
    :after #("hear-mo")
    :reveal #(#(beni.id road.id))
    :pattern "invite ?thing to repeat the reading")

   (Beat "repeat-reading" "repeat-reading" beni.id
    "At your suggestion Beni sets the strip beside the ruler as before. Its near end sits at four and its far end at twelve. ‘There's my twelve,’ he says. Liv sets her pencil on the tray after writing twelve on the strip. Mo points to the little space before the paper. For the moment, the ruler and strip lie just as Beni left them."
    "Beni repeated his reading, leaving the gap visible."
    :after #("invite-beni")
    :reveal #(#(pencil.id tray) #(gap tray))
    :pattern "repeat the reading with ?thing")

   (Beat "inspect-gap" "inspect-gap" gap
    "You follow the ruler from zero to the near end of the paper. Four centimetres come before the strip even begins. Mo bends close beside you. ‘That bit isn't paper,’ they say, putting a finger beside the empty space. Beni watches without moving the ruler. The gap will disappear from this view if the strip is lined up with zero."
    "You noticed the four centimetres before the strip."
    :after #("repeat-reading")
    :pattern "trace the gap beside ?thing")

   (Beat "correct-reading" "correct-reading" beni.id
    "You ask Beni to count only the part beside the paper. He counts from four to twelve: eight centimetres. ‘I read the number at the end and forgot where I started,’ he says. He slides the ruler until zero meets the near end; the other end meets eight. The little gap is gone. Mo laughs. ‘It didn't grow!’"
    "Beni corrected the reading and aligned zero with the strip."
    :after #("repeat-reading")
    :reveal #(#(gap None))
    :pattern "count from the start with ?thing")

   (Beat "consider-strip" "consider-strip" mo.id
    "Mo holds the strip against the breeze again. ‘A flag for the stick,’ they say, then see the open book. ‘Or a bookmark, so I can find my page.’ Liv points out that both can begin with the same strip. Beni offers to hold the tray steady. Mo looks to you: ‘Which one shall we make first?’"
    "Mo offered a flag or a bookmark for the strip."
    :after #("correct-reading")
    :pattern "consider the strip with ?thing")

   (Beat "choose-flag" "choose-flag" mo.id
    "‘The flag,’ you say. Mo grins and points to the little stick. They want a mark that can be seen from both sides when the paper turns. Liv thinks for a moment about where to draw it. The strip remains flat on the tray, with the old twelve still on it; choosing has not folded or moved it."
    "You chose a flag; the strip remains on the tray."
    :after #("consider-strip") :group "strip-choice"
    :pattern "choose a flag with ?thing")

   (Beat "flag-draw" "flag-draw" liv.id
    "You point out a space beyond the old number. Liv picks up her pencil and draws a small boat on each side of the strip, then crosses out twelve and writes eight. ‘Now the boat has a number that belongs to the paper,’ Mo says. Liv sets her pencil back on the tray. Beni keeps the tray steady."
    "Liv drew boats and corrected the number on the strip."
    :after #("choose-flag")
    :pattern "draw boats with ?thing")

   (Beat "flag-fold" "flag-fold" mo.id
    "You fold the end of the strip around your finger to make a narrow turn for the stick. Mo presses the crease with a thumbnail. The two boats face out, one on each side. ‘Don't hide them inside,’ they say, watching closely. You leave the folded paper on the tray; it has not gone onto the stick yet."
    "You folded the strip for the flag."
    :after #("flag-draw")
    :pattern "fold the flag with ?thing")

   (Beat "flag-end" "flag-end" mo.id
    "You slide the folded end over the stick. Mo turns the stick a little, and first one boat and then the other comes into view. The paper stays on the stick when they let go. ‘A boat on land,’ Beni says. Mo answers, ‘It's waiting for wind.’ A small breeze lifts the free end without taking it away."
    "The folded strip is on the stick as a flag."
    :after #("flag-fold")
    :reveal #(#(strip stick))
    :pattern "raise the flag with ?thing")

   (Beat "choose-book" "choose-book" mo.id
    "‘The bookmark,’ you say. Mo turns toward the open book, pleased to have a way to find their place. They suggest a mark that will show above the pages without covering the words. Liv looks at the strip and nods. It is still flat on the tray; nobody has put it in the book or folded it yet."
    "You chose a bookmark; the strip remains on the tray."
    :after #("consider-strip") :group "strip-choice"
    :pattern "choose a bookmark with ?thing")

   (Beat "book-draw" "book-draw" liv.id
    "You point to the end that will show above the pages. Liv picks up her pencil and draws a small arrow there. She crosses out twelve and writes eight farther down the strip. ‘The arrow can point to my place,’ Mo says. Liv puts her pencil back on the tray, and Beni moves his hand clear of the book."
    "Liv drew an arrow and corrected the number on the strip."
    :after #("choose-book")
    :pattern "draw an arrow with ?thing")

   (Beat "book-fold" "book-fold" mo.id
    "You fold a small tab at the arrow end of the strip. Mo presses the crease, then holds a finger beside the open page to show where they want it. The tab will sit above the page, with the longer part inside. For now you leave the strip on the tray. The book is still open at Mo's place."
    "You folded the strip for the bookmark."
    :after #("book-draw")
    :pattern "fold the bookmark with ?thing")

   (Beat "book-end" "book-end" mo.id
    "You slide the long part of the strip between the pages Mo indicates, leaving the arrow tab above them. Mo closes the book lightly, then opens it at the tab. ‘There!’ they say, finding their place again. Liv smiles at the small arrow. The paper remains in the book, and the stick beside the tray is bare."
    "The folded strip is in the book as a bookmark."
    :after #("book-fold")
    :reveal #(#(strip book))
    :pattern "mark the page with ?thing")

   (Beat "mo-wish" "mo-wish" mo.id
    "Mo points first at the stick, then at the book. ‘I liked the flag because it could move,’ they say. ‘I liked the bookmark because it could stay still and keep my place.’ They make their fingers flutter, then press them together like pages. ‘A bit of paper can do both sorts of thing, just not both at once.’"
    "Mo described why both ideas interested them."
    :after #("hear-mo")
    :pattern "ask ?thing about the two ideas")

   (Beat "pencil-owner" "pencil-owner" liv.id
    "Liv turns her hand so you can see where the pencil had rested against her fingers. ‘That gray pencil is mine,’ she says. ‘I use it for writing. I can make the marks while you and Mo decide where they should go.’ Its wooden body is plain and its surface is dull; there is no bright paint catching the light."
    "Liv offered to make the marks with her own pencil."
    :pattern "ask ?thing about her pencil")

   (Beat "scale-talk" "scale-talk" beni.id
    "Beni holds his hands apart, then brings one finger in from the edge. ‘A number at the far end tells you where that end is. To find the length, you need the start as well.’ He gives a small smile. ‘I know that when I'm thinking about a boat. Today I let my eyes run ahead of me.’"
    "Beni explained why both ends matter."
    :after #("correct-reading")
    :pattern "ask ?thing about the scale")

   (Beat "steady-tray" "steady-tray" tray
    "You put a hand against the edge of the tray. It gives a little scrape on the paving, then stays still. The paper no longer lifts at that corner when the breeze comes through. Mo tries blowing from the other side and watches the free edge move. ‘The wind has to work harder now,’ they say, and stop blowing."
    "You steadied the tray for a moment."
    :pattern "steady the edge of ?thing")

   (Beat "mo-folds" "mo-folds" mo.id
    "Mo makes a crease in the air with two fingers. ‘A little fold can hold onto something,’ they say. ‘A big fold might hide the picture.’ They try the gesture again, smaller this time, and look pleased with it. Liv says a thumbnail makes a good firm crease in paper. Mo shows you their thumbnail with a straight face."
    "Mo thought about the size of a useful fold."
    :after #("hear-mo")
    :pattern "ask ?thing about folding paper")

   (Beat "liv-writing" "liv-writing" liv.id
    "‘I like a mark I can read again tomorrow,’ Liv says. She draws a short line in the air. ‘A number can be clear and still be the wrong number, though. We need to know where it came from.’ Mo asks whether an arrow counts as writing. ‘It's a mark that tells you something,’ Liv answers."
    "Liv distinguished a clear mark from a checked number."
    :pattern "ask ?thing about making marks")

   (Beat "beni-boat" "beni-boat" beni.id
    "Beni cups his hands as if holding a tiny boat. ‘When I work on a boat, a short piece and a long piece can look much the same from one end,’ he says. ‘I try to check before I cut.’ He looks toward the paper. ‘This is a better thing to get wrong. We still have the whole strip.’"
    "Beni compared checking paper with checking a boat piece."
    :after #("correct-reading")
    :pattern "ask ?thing about his boat work")

   (Beat "check-eight" "check-eight" ruler
    "You line the near end of the strip up with zero and read the mark at the other end yourself: eight centimetres. Mo checks beside you, counting the spaces rather than calling out the first number they see. Beni watches, then nods. ‘Eight from zero, and eight from four to twelve. Those are two ways to see the same length.’"
    "You checked the strip from zero to eight."
    :after #("correct-reading")
    :pattern "check eight on ?thing")
   )
  :rooms [road.id way.id home.id]
  :closed [home.id]
  :cast {liv.id road.id mo.id road.id beni.id way.id}
  :props {pencil.id liv.id
          tray road.id strip tray ruler tray gap None stick tray book tray}
  :local
  {tray (Entity "feature" "the paper tray" #("tray")
         "A shallow tray on the paving holds the paper and the small things beside it.")
   strip (Entity "feature" "the paper strip" #("strip" "paper")
          "A narrow strip of paper, eight centimetres long.")
   ruler (Entity "feature" "the small ruler" #("ruler")
          "A ruler marked in centimetres, including zero, four, eight and twelve.")
   gap (Entity "feature" "the ruler gap" #("gap")
        "The empty space from zero to four comes before the near end of the strip.")
   stick (Entity "feature" "the little stick" #("stick")
          "A little upright stick on the tray, with room for a folded paper flag.")
   book (Entity "feature" "the open book" #("book")
         "Mo's book is open on the tray, with room for a narrow bookmark.")}
  :fixtures [pencil.id tray strip ruler gap stick book]
  :open-holders {tray "on" stick "on" book "in"}
  :aliases {liv.id #("liv") mo.id #("mo") beni.id #("beni")
            pencil.id #("pencil")}
  :answers
  {"where is the pencil" pencil-place
   "where is the strip" strip-place
   "where is beni" beni-place
   "where is the clue" clue-state
   "what is the reading" reading-state
   "what has been chosen" choice-state}
  :village v))

(setv common
 #("hear the surprise from mo"
   "where is beni?"
   "go to kingfisher way"
   "invite beni to repeat the reading"
   "where is beni?"
   "go to leat road"
   "where is the pencil?"
   "where is the strip?"
   "where is the clue?"
   "repeat the reading with beni"
   "where is the pencil?"
   "where is the strip?"
   "where is the clue?"
   "correct the reading with beni"))

; The command for the correction is kept with the shared route.
(setv common
 (+ (cut common 0 -1)
    #("count from the start with beni"
      "where is the clue?"
      "what is the reading?"
      "consider the strip with mo"
      "where is the strip?")))

(setv walkthroughs
 {"flag-end"
   (+ common
      #("choose a flag with mo"
        "what has been chosen?"
        "where is the strip?"
        "draw boats with liv"
        "fold the flag with mo"
        "where is the strip?"
        "raise the flag with mo"
        "where is the strip?"))
  "book-end"
   (+ common
      #("choose a bookmark with mo"
        "what has been chosen?"
        "where is the strip?"
        "draw an arrow with liv"
        "fold the bookmark with mo"
        "where is the strip?"
        "mark the page with mo"
        "where is the strip?"))})

(setv optional-common
 #("hear the surprise from mo"
   "ask mo about the two ideas"
   "ask mo about folding paper"
   "ask liv about her pencil"
   "ask liv about making marks"
   "steady the edge of tray"
   "go to kingfisher way"
   "invite beni to repeat the reading"
   "go to leat road"
   "repeat the reading with beni"
   "trace the gap beside gap"
   "where is the clue?"
   "count from the start with beni"
   "check eight on ruler"
   "ask beni about the scale"
   "ask beni about his boat work"
   "consider the strip with mo"))

(setv optional-walkthroughs
 {"flag-end"
   (+ optional-common
      #("choose a flag with mo"
        "draw boats with liv"
        "fold the flag with mo"
        "raise the flag with mo"))
  "book-end"
   (+ optional-common
      #("choose a bookmark with mo"
        "draw an arrow with liv"
        "fold the bookmark with mo"
        "mark the page with mo"))})
