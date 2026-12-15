"Irma and Kim find a use for a wrong number."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "irma-pond-key-ring")
      irma (v.fact "irma-pond")
      kim (v.fact "kim-ross")
      home (v.fact "northmere-27-basin-edge")
      street (v.fact "basin-edge"))

(assert (and (= (get irma.fields "pronouns") "she")
             (= (get kim.fields "pronouns") "they")))
(assert (and (= (ring.one "owner") irma.id)
             (= (ring.one "kept-at") home.id)
             (ring.allowed? "shift" irma.id)))
(assert (and (= (ring.attribute "base") "steel")
             (= (ring.attribute "shape") "oval")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (street.attribute "access") "open")
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("irma-pond-key-ring" "irma-pond" "kim-ross"
                     "northmere-27-basin-edge" "basin-edge")
      table "pond-measure-table"
      ruler "pond-measure-ruler"
      pencil "pond-measure-pencil"
      card "pond-measure-card"
      tray "pond-measure-tray"
      frame "pond-measure-frame")

(defn ring-place [w]
  (at-item w ring.id))

(defn card-place [w]
  (at-item w card))

(defn reading [w]
  (cond
    (in "find-span" w.story)
      "The ring reaches from one to six on the ruler. The length is five centimetres, not six."
    (in "repeat-reading" w.story)
      "The same setup gave six again, but Kim has not yet counted the space between the marks."
    (in "read-ruler" w.story)
      "Kim called the reading six. The ring starts at the one mark, not at zero."
    True
      "Kim has not yet read the ring against the ruler."))

(defn card-state [w]
  (cond
    (in "wide-test" w.story)
      "The card has a six-centimetre mouth and a fold. It rests on the frame; Irma tried the ring in it."
    (in "wide-fold" w.story)
      "The card has been folded into a wide cradle on the frame. Irma has not tried the ring in it yet."
    (in "wide-place" w.story)
      "The card is on the frame. The wide cradle has not been folded yet."
    (in "close-test" w.story)
      "The card has a close outline of the ring and rests on the tray. Irma tried the ring against it."
    (in "close-draw" w.story)
      "The card has a close outline on the tray. Irma has not tried the ring against it yet."
    (in "close-place" w.story)
      "The card is on the tray. The close outline has not been drawn yet."
    True
      "The card is still on the table, without either plan."))

(defn choice-state [w]
  (cond
    (in "choose-wide" w.story)
      "Irma chose the wide cradle, with room for her fingers."
    (in "choose-close" w.story)
      "Irma chose the close outline, so she can see the shape of the ring."
    (in "compare-uses" w.story)
      "Irma has heard both ideas but has not chosen one."
    True
      "Irma has not yet compared the two ideas."))

(defn space-state [w]
  (cond
    (in "try-space" w.story)
      "Irma tried the extra space with her fingers. It gave her more room than the close marks."
    (in "find-span" w.story)
      "Kim has found the five-centimetre span, but Irma has not tried the extra space."
    True
      "The extra space has not been tried."))

(setv story-type
  (connected-story
    "Irma's Six Centimetre Surprise"
    street.id
    "‘Six centimetres? That can't be right.’ Kim is looking at Irma's oval key ring on Basin Edge. Irma holds the ring in her hand, and a ruler lies on a small table outside. She wants a card that will be useful when she sets the ring down. Kim wants to know where their reading went wrong. A blank card waits beside the ruler."
    "Repeat Kim's reading, find the length, and help Irma make one of two useful cards."
    {"close-end" #("close-outline" "The card with the outline rests on the tray. Irma has her ring.")
     "wide-end" #("wide-cradle" "The folded card rests on the frame. Irma has her ring.")}
    #(
      (Beat "hear-number" "hear-number" kim.id
        "Kim taps the ruler with a finger. ‘I got six, but the ring looks smaller than that. I didn't mean to make it grow.’ Irma's quick smile gives way to a confused look. ‘Let's do it again before we make anything,’ she says. Kim turns the ruler so you can see the numbers, leaving space on the table for the ring."
        "Kim wants to repeat the surprising reading."
        :pattern "hear the number from ?thing")

      (Beat "set-ring" "set-ring" irma.id
        "Irma opens her hand and sets her steel key ring on the table beside the ruler. It makes a small sound against the wood. ‘You may help us measure it here,’ she says. ‘I'll keep it when we're done.’ Kim waits for her hand to clear, then points to the numbered edge. The blank card is still beside the pencil."
        "Irma set her ring on the table."
        :after #("hear-number")
        :reveal #(#(ring.id table))
        :pattern "ask ?thing to set out the ring")

      (Beat "read-ruler" "read-ruler" kim.id
        "Kim lines up one end of the oval with a mark and looks at the other end. ‘There: six.’ Irma leans nearer. The far end does reach the six, but the near end rests at one. Kim has read the number at the far end as if the ring began at zero. They leave everything in place so you can see it."
        "Kim read the far mark as the whole length."
        :after #("set-ring")
        :pattern "read the ruler with ?thing")

      (Beat "repeat-reading" "repeat-reading" kim.id
        "You help Kim lift and replace the ruler, starting the ring at one again. The far end meets six again. ‘Same answer,’ Kim says, then stops. ‘Same start, too.’ Irma watches the two ends rather than the number alone. A light breeze moves the corner of the card, but the ring and ruler stay where you set them."
        "The same start reproduced the wrong reading."
        :after #("read-ruler")
        :pattern "repeat the reading with ?thing")

      (Beat "find-span" "find-span" kim.id
        "You point from one to two, then on to six. Kim counts the spaces aloud: ‘One, two, three, four, five.’ They put a finger at each end and laugh softly. ‘Five centimetres across the long way. I counted the start as well as the length.’ Irma looks pleased. ‘Now we have a number I can use, not a growing ring.’"
        "The length between one and six is five centimetres."
        :after #("repeat-reading")
        :pattern "find the span with ?thing")

      (Beat "try-space" "try-space" irma.id
        "At your suggestion, Irma holds two fingers beside the ring while Kim points out a six-centimetre space on the ruler. ‘That extra bit lets me get a finger in,’ she says. Five is the better reading of the ring itself; six could leave a little room around it. Kim nods. ‘A wrong answer can still give us an idea, if we know what it means.’"
        "Irma found that the wider space leaves room for a finger."
        :after #("find-span")
        :pattern "try the wider space with ?thing")

      (Beat "compare-uses" "compare-uses" irma.id
        "Irma looks from the blank card to the ring. ‘A close outline would show me the shape,’ she says. Kim points to the frame. ‘Or we could fold the card with a six-centimetre mouth. It would be less close, but easier to reach into.’ Irma touches neither tray nor frame. She asks you which one to make with her."
        "Irma compared a close outline with a wide cradle."
        :after #("try-space")
        :pattern "compare the uses with ?thing")

      (Beat "choose-close" "choose-close" irma.id
        "‘The close outline,’ Irma agrees. ‘I want to see the shape as well as the length.’ Kim turns the tray toward you, without moving the card. The pencil is still on the table and the ring is beside the ruler. Irma holds her hand over the blank card for a moment, as if trying to see the finished oval."
        "Irma chose an outline; the card has not moved."
        :after #("compare-uses")
        :group "card-design"
        :pattern "choose the close outline with ?thing")

      (Beat "close-place" "close-place" kim.id
        "You slide the card from the table onto the shallow tray. Kim catches its far edge before it can run over the side. ‘There. The tray gives us a flat place to draw.’ Irma keeps the ring beside the ruler for the moment. The card is still blank, and the small sound of the pencil rolling stops when Kim steadies it."
        "The blank card moved onto the tray."
        :after #("choose-close")
        :reveal #(#(card tray))
        :pattern "slide the card to the tray with ?thing")

      (Beat "close-draw" "close-draw" kim.id
        "Irma sets her ring on the card while you draw around its outside. Kim holds the tray steady. The pencil makes a soft sound against the card, and an oval appears, five centimetres along its long side. Irma lifts the ring and returns it to the table. ‘That looks like mine,’ she says. She has not tested the outline yet."
        "The card now has a close outline."
        :after #("close-place")
        :reveal #(#(ring.id table))
        :pattern "trace the oval with ?thing")

      (Beat "close-test" "close-test" irma.id
        "Irma lowers the ring onto the drawn oval and turns it a little. The line sits close to the outside of the steel. ‘I can see when it's in place,’ she says. You watch her lift it again and set it on the table. Kim points out that the outline shows the shape, but does not hold the ring or give fingers extra room."
        "Irma tested the ring against the close outline."
        :after #("close-draw")
        :reveal #(#(ring.id table))
        :pattern "test the outline with ?thing")

      (Beat "close-end" "close-end" irma.id
        "Irma picks up her ring from the table and curls her fingers around it. The card with the outline stays on the tray, its pencil line visible in the soft light. ‘I'll keep that where I can see the shape,’ she says. Kim looks once more at the ruler and grins. ‘And I'll look at both ends next time.’"
        "The outline remains on the tray; Irma holds her ring."
        :after #("close-test")
        :reveal #(#(ring.id irma.id))
        :pattern "finish the outline with ?thing")

      (Beat "choose-wide" "choose-wide" irma.id
        "‘Let's make the wide one,’ Irma says. ‘I want to get my fingers around the ring without picking at it.’ Kim moves a hand toward the frame, then waits for you. The card remains flat on the table; choosing the wider mouth has not folded it. Irma studies her ring, ready to try it when the card is made."
        "Irma chose a wide cradle; the card has not moved."
        :after #("compare-uses")
        :group "card-design"
        :pattern "choose the wide cradle with ?thing")

      (Beat "wide-place" "wide-place" kim.id
        "You lift the blank card onto the small frame. Kim steadies the frame with one hand and smooths the card with the other. ‘It needs a fold on each side,’ they say. Irma watches from the other side of the table. Her ring remains by the ruler, and the card has not yet been marked or folded."
        "The blank card moved onto the frame."
        :after #("choose-wide")
        :reveal #(#(card frame))
        :pattern "move the card to the frame with ?thing")

      (Beat "wide-fold" "wide-fold" kim.id
        "Kim helps you mark a six-centimetre space on the card, this time starting at zero. You fold the sides up along the marks. The card opens into a shallow cradle on the frame. ‘It's wider than the ring,’ Kim says. ‘That was the point this time.’ Irma brings her hand close, looking at the room between the folded sides."
        "The card was folded with a six-centimetre mouth."
        :after #("wide-place")
        :pattern "fold the wide mouth with ?thing")

      (Beat "wide-test" "wide-test" irma.id
        "Irma sets the ring in the cradle, then slips a finger beside it and lifts it out. ‘There. I don't have to pinch the edge,’ she says. She returns the ring to the table. The card stays open on the frame. Kim looks at the space where the ring had been and says, ‘Not a close fit, but a useful one.’"
        "Irma tried the ring in the wide cradle."
        :after #("wide-fold")
        :reveal #(#(ring.id table))
        :pattern "test the cradle with ?thing")

      (Beat "wide-end" "wide-end" irma.id
        "Irma picks her ring up from the table. The folded card remains on the frame, with its wide mouth open to the light. ‘I like being able to get my finger in,’ she says. Kim lays the ruler straight beside the pencil. ‘Five for the ring, six for the space,’ they say, and Irma gives them a quick smile."
        "The cradle remains on the frame; Irma holds her ring."
        :after #("wide-test")
        :reveal #(#(ring.id irma.id))
        :pattern "finish the cradle with ?thing")

      (Beat "first-mark" "first-mark" kim.id
        "Kim puts a finger near the one on the ruler. ‘That's where I started the first time. I was looking at the far end and forgot to look back here.’ They sound more interested than bothered. ‘When we repeated it from one, we got the same six. Repeating the setup showed us the mistake; it didn't change the start.’"
        "Kim explained the starting mark."
        :after #("repeat-reading")
        :pattern "ask ?thing about the first mark")

      (Beat "ring-story" "ring-story" irma.id
        "Irma tells you that the key ring is hers. ‘It's steel, and it has a good firm grip,’ she says. ‘I brought it out because I wanted to see what we could make for it.’ She rubs her thumb against her finger as if feeling its round edge. ‘Please ask me if you'd like to borrow it another day.’"
        "Irma spoke about her ring."
        :after #("hear-number")
        :pattern "ask ?thing about her ring")

      (Beat "extra-space" "extra-space" kim.id
        "Kim holds their fingers apart. ‘The extra centimetre wasn't part of the ring. It was space we decided to leave around it.’ They bring their fingers a little closer together. ‘I nearly crossed out the six and stopped there. Then Irma tried the space for her hand, and I could see why she liked it.’"
        "Kim explained the use of the extra space."
        :after #("try-space")
        :pattern "ask ?thing about the extra space")

      (Beat "card-wish" "card-wish" irma.id
        "‘A line can show me a shape,’ Irma says, making a little oval in the air. ‘A fold can hold something for a moment.’ She smiles at Kim. ‘I don't need the card to do both jobs at once.’ Kim nods, then looks at the pencil. A faint gray mark on their finger shows where they steadied it."
        "Irma described the two uses she considered."
        :after #("compare-uses")
        :pattern "ask ?thing about the card")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {irma.id street.id kim.id street.id}
    :props {ring.id irma.id
            table street.id
            ruler table
            pencil table
            card table
            tray table
            frame table}
    :local {table (Entity "feature" "the small table" #("table")
                    "A small wooden table outside on Basin Edge.")
            ruler (Entity "feature" "the ruler" #("ruler")
                    "A ruler with numbered centimetre marks.")
            pencil (Entity "feature" "the pencil" #("pencil")
                     "A pencil for marking the card.")
            card (Entity "feature" "the card" #("card")
                   "A piece of pale card.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with a flat surface.")
            frame (Entity "feature" "the small frame" #("frame")
                    "A small frame that can support the card.")}
    :fixtures [ring.id table ruler pencil card tray frame]
    :open-holders {table "on" tray "on" frame "on"}
    :aliases {irma.id #("irma") kim.id #("kim") ring.id #("ring" "key ring")}
    :answers {"where is the ring" ring-place
              "where is the card" card-place
              "what did kim measure" reading
              "what happened to the card" card-state
              "what did irma choose" choice-state
              "what did irma find about the space" space-state}
    :village v))

(setv common
  #("hear the number from kim"
    "ask irma to set out the ring"
    "read the ruler with kim"
    "repeat the reading with kim"
    "find the span with kim"
    "try the wider space with irma"
    "compare the uses with irma"))

(setv walkthroughs
  {"close-end"
    (+ common
       #("choose the close outline with irma"
         "slide the card to the tray with kim"
         "trace the oval with kim"
         "test the outline with irma"
         "finish the outline with irma"))
   "wide-end"
    (+ common
       #("choose the wide cradle with irma"
         "move the card to the frame with kim"
         "fold the wide mouth with kim"
         "test the cradle with irma"
         "finish the cradle with irma"))})

(setv optional-walkthroughs
  {"close-end"
    (+ common
       #("ask kim about the first mark"
         "ask irma about her ring"
         "ask kim about the extra space"
         "ask irma about the card"
         "choose the close outline with irma"
         "slide the card to the tray with kim"
         "trace the oval with kim"
         "test the outline with irma"
         "finish the outline with irma"))
   "wide-end"
    (+ common
       #("choose the wide cradle with irma"
         "move the card to the frame with kim"
         "fold the wide mouth with kim"
         "test the cradle with irma"
         "ask kim about the first mark"
         "ask irma about her ring"
         "ask kim about the extra space"
         "ask irma about the card"
         "finish the cradle with irma"))})
