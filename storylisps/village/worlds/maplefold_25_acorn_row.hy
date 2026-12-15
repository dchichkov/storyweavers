"Sid teaches a pocket fold on Acorn Row."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "maplefold-25-acorn-row")
      street (v.fact "acorn-row")
      lise (v.fact "lise-clay")
      sid (v.fact "sid-clay"))

(assert (= (home.attribute "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (and (in lise.id (home.targets "residents"))
             (in sid.id (home.targets "residents"))))
(assert (and (= (get lise.fields "pronouns") "she")
             (= (get sid.fields "pronouns") "he")))
(assert (in "elm-turn" (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("maplefold-25-acorn-row" "acorn-row" "lise-clay" "sid-clay")
      board "sid-fold-board"
      paper "sid-fold-paper"
      tin "sid-fold-tin"
      ledge "sid-fold-ledge"
      patch "sid-fold-patch")

(defn paper-place [w]
  (at-item w paper))

(defn first-fold [w]
  (cond
    (in "try-long" w.story)
      "You first folded the paper along its long side. The folded paper was too long for Sid's tin."
    (in "try-short" w.story)
      "You first folded the paper along its short side. It fitted the tin, but the words were inside."
    True
      "You haven't tried a fold yet."))

(defn lesson-state [w]
  (cond
    (in "short-crease" w.story)
      "Sid showed you how to reverse the short fold so the words face out."
    (in "long-crease" w.story)
      "Sid showed you a wide flap that leaves the words easy to read."
    (in "short-show" w.story)
      "Sid is teaching you to keep the words outside a fold small enough for the tin."
    (in "long-show" w.story)
      "Sid is teaching you to leave a wide flap for Lise to read, rather than make it fit the tin."
    (in "try-short" w.story)
      "The short fold needs a look before Sid can show you what to change."
    (in "try-long" w.story)
      "The long fold needs a look before Sid can show you what to change."
    (in "listen" w.story)
      "Sid wants you to try a fold first, so he can teach from what happens."
    True
      "Sid hasn't started his lesson yet."))

(defn words-state [w]
  (cond
    (in "long-end" w.story)
      "Lise has the wide note, with the words facing her."
    (in "short-end" w.story)
      "Sid has the small note, with the words facing out."
    (in "long-crease" w.story)
      "The words face out on the wide flap."
    (in "short-crease" w.story)
      "The words face out on the small fold."
    (in "long-open" w.story)
      "The paper is open on the board, with the words visible."
    (in "short-open" w.story)
      "The paper is open on the board, with the words visible."
    (in "try-short" w.story)
      "The first short fold has the words inside."
    (in "try-long" w.story)
      "The words face out on the first long fold."
    True
      "The paper is open on the board; its words face up."))

(defn recipient-state [w]
  (cond
    (in "long-end" w.story)
      "You gave the wide note to Lise."
    (in "short-end" w.story)
      "You gave the pocket note back to Sid."
    (in "long-crease" w.story)
      "The wide note is ready for Lise, but you haven't handed it to her."
    (in "short-crease" w.story)
      "The pocket note is ready for Sid, but you haven't handed it to him."
    (in "try-long" w.story)
      "The long fold has not been given to anyone."
    (in "try-short" w.story)
      "The short fold has not been given to anyone."
    True
      "The open paper has not been given to anyone."))

(setv story-type
 (connected-story
  "Sid's Two Edges"
  street.id
  "A sheet slips from Sid's pocket and lands on a little board on Acorn Row. Lise reaches for it, then stops. ‘Wait! I wanted to read that.’ Sid catches his small tin before it falls too. He looks at you and smiles. ‘Could I show you a fold? Try one first. Then I'll know where to start.’"
  "Let Sid teach you from your first fold, then give the finished note to the person it suits."
  {"long-end" #("wide-note" "Lise has the wide note in her hand.")
   "short-end" #("pocket-note" "Sid has the small note in his hand.")}

  #((Beat "listen" "listen-to-sid" sid.id
     "Sid sets his tin on the board beside the paper. ‘I wrote two words on it: turn here. Lise wanted to see them, and I wanted to keep the note in my tin. I thought one fold might do both.’ He looks at the two edges. ‘Please try it your way first. I won't tell you which edge to choose.’"
     "Sid invited a first try before teaching."
     :pattern "listen to ?thing")

    (Beat "read" "read-with-lise" lise.id
     "Lise bends to read the small words. ‘Turn here,’ she says, with a quick smile. ‘That's easy while the paper is open. I'd like a note I can read without opening it every time.’ She points without touching the sheet. ‘Sid's tin is small, though. I don't know if my eyes and that tin want the same thing.’"
     "Lise explained why the outside of the note matters."
     :after #("listen") :pattern "read the words with ?thing")

    (Beat "tin-intro" "show-tin" sid.id
     "Sid turns the tin so you can see its short side beside the paper. The metal gives a small click against the board. ‘If it goes in, I can keep it flat in my pocket,’ he says. ‘But Lise is right about the words. Try either edge. Please leave the tin here so we can compare them.’"
     "Sid showed the size of the tin."
     :after #("listen" "read") :pattern "ask ?thing to show the tin")

    (Beat "try-long" "try-long-fold" sid.id
     "You fold the long side of the paper over and press the crease with a finger. The words remain on the outside. You set the folded paper on the long ledge beside the board. ‘That looks good from here,’ Lise says. Sid holds the tin alongside it, and his smile changes. The folded paper is still longer than the tin."
     "The long fold left the words outside but was too long for the tin."
     :after #("listen" "read" "tin-intro")
     :group "first-fold"
     :reveal #(#(paper ledge))
     :pattern "try the long fold with ?thing")

    (Beat "long-show" "show-long-edges" sid.id
     "You point out the ends. Sid lines one end of the tin up with one end of the folded paper; the other end of the paper reaches past it. ‘I thought that would fit,’ he admits. ‘I was looking at the width, not the length.’ Lise can still read the words. Sid asks if you would rather make that easy reading better."
     "Sid noticed why the first long fold would not fit."
     :after #("listen" "read" "tin-intro" "try-long")
     :pattern "show the long edges to ?thing")

    (Beat "long-open" "open-long-fold" sid.id
     "At Sid's quiet instruction, you open the fold and lay the paper on the board again. The first crease is still there, a pale line through the sheet. ‘Don't work against it,’ he says. ‘Use it to find the edge, then fold only part of the paper back.’ Lise waits with her hands at her sides, watching your fingers."
     "You opened the long fold on the board."
     :after #("listen" "read" "tin-intro" "try-long" "long-show")
     :reveal #(#(paper board))
     :pattern "open the long fold with ?thing")

    (Beat "long-crease" "crease-wide-flap" sid.id
     "You fold back a wide flap and run your finger along its edge. Sid asks you to leave the words facing out. You set the note on the long ledge again; its open side shows the writing clearly. Lise reads it without leaning close. ‘That one is for your eyes, not my tin,’ Sid says, his voice pleased rather than sorry."
     "You made a wide, readable flap."
     :after #("listen" "read" "tin-intro" "try-long" "long-show" "long-open")
     :reveal #(#(paper ledge))
     :pattern "crease the wide flap with ?thing")

    (Beat "long-end" "offer-wide-note" lise.id
     "You lift the wide note from the ledge and offer it to Lise. She takes it by the clear edge, leaving the words toward her. ‘I can read it at a glance,’ she says. Sid closes his empty tin with a click. ‘Next time I'll look at both ends first.’ Lise holds up the note and asks him to teach her the flap too."
     "You handed the wide note to Lise."
     :after #("listen" "read" "tin-intro" "try-long" "long-show" "long-open" "long-crease")
     :reveal #(#(paper lise.id))
     :pattern "offer the wide note to ?thing")

    (Beat "try-short" "try-short-fold" sid.id
     "You fold the short side of the paper over and press the crease with a finger. The small fold looks as if it will fit. You set it on the clear patch beside the board, and Sid places the tin alongside it. ‘Yes, that size,’ he says. Then Lise leans over the paper. The words have disappeared inside the fold."
     "The short fold fitted the tin but hid the words."
     :after #("listen" "read" "tin-intro")
     :group "first-fold"
     :reveal #(#(paper patch))
     :pattern "try the short fold with ?thing")

    (Beat "short-show" "show-short-edges" sid.id
     "You show Sid the small folded edge. Lise turns her head, trying to find the writing. ‘I can't see it,’ she says. Sid looks at the paper, then at the tin. ‘I wanted it small, and I forgot which side had the words. We can keep the size and turn the fold the other way.’ He shows you the edge to open."
     "Sid noticed that the first short fold hid the words."
     :after #("listen" "read" "tin-intro" "try-short")
     :pattern "show the short edges to ?thing")

    (Beat "short-open" "open-short-fold" sid.id
     "You open the paper and lay it on the board again. A line from the first fold crosses the sheet. Sid points to it. ‘Turn the paper over before you use that line. Then the words will be on the outside when it closes.’ Lise watches from the other side of the board, ready to say whether she can read them."
     "You opened the short fold on the board."
     :after #("listen" "read" "tin-intro" "try-short" "short-show")
     :reveal #(#(paper board))
     :pattern "open the short fold with ?thing")

    (Beat "short-crease" "crease-pocket-fold" sid.id
     "You turn the paper over and fold it back along the short crease. This time the words face out. You set the small note on the clear patch and compare it with the tin. It fits between the ends. Lise reads the words aloud; Sid gives a quiet laugh. ‘I can keep it, and you don't have to guess what's inside.’"
     "You made a small fold with the words outside."
     :after #("listen" "read" "tin-intro" "try-short" "short-show" "short-open")
     :reveal #(#(paper patch))
     :pattern "crease the pocket fold with ?thing")

    (Beat "short-end" "return-pocket-note" sid.id
     "You lift the small note from the patch and offer it to Sid. He takes it, reads the words on the outside, and holds it beside his tin. ‘I'll keep this one,’ he says. Lise asks him to show her how he turned the paper over. He puts the tin down again so his other hand is free to point."
     "You handed the small note back to Sid."
     :after #("listen" "read" "tin-intro" "try-short" "short-show" "short-open" "short-crease")
     :reveal #(#(paper sid.id))
     :pattern "return the pocket note to ?thing")

    (Beat "why-words" "ask-why-words" lise.id
     "‘Why those words?’ Lise repeats. ‘I was going to use them to mark a turn in my notebook. Sid wrote them small because he wanted to try his tin as well.’ She smiles at him. ‘I can measure wood all day and still lose my place on a page. A note I can read quickly would help me.’"
     "Lise explained what she wanted the words for."
     :after #("listen") :pattern "ask ?thing why the words matter")

    (Beat "teaching" "ask-about-teaching" sid.id
     "Sid rubs a finger along the edge of the board. ‘I know I'm quiet,’ he says. ‘When I have to explain a fold, I like to see what the other person does first. Then I can point to the part they need, instead of saying everything at once.’ Lise nods. ‘That would help me too,’ she says."
     "Sid described how he likes to teach."
     :after #("listen") :pattern "ask ?thing about teaching")

    (Beat "wood" "ask-about-wood" lise.id
     "Lise holds her hands apart, then moves one a little closer. ‘At the woodshop I measure before I turn wood,’ she says. ‘A little difference at an edge can matter. Paper is easier to open and try again, which I like.’ Sid points out that a crease can still show. ‘Yes,’ she says, ‘and that's worth seeing too.’"
     "Lise compared an edge in wood with a crease in paper."
     :after #("listen") :pattern "ask ?thing about wood")

    (Beat "tin-talk" "ask-about-tin" sid.id
     "Sid taps the side of his tin. ‘I like it because it fits in my pocket,’ he says. ‘A piece of paper can stay flat in there, if it isn't too long.’ The tin makes a bright little sound against the board. ‘It doesn't make the writing any bigger, though. Lise's idea and mine aren't quite the same.’"
     "Sid explained why he wanted a small note."
     :after #("listen") :pattern "ask ?thing about the tin")

    (Beat "edge-talk" "trace-an-edge" sid.id
     "You trace an edge of the board with one finger. Sid traces the next side in the air. ‘A fold has two ends as well as two sides,’ he says. ‘I sometimes look at just one part because it's nearest me.’ He glances at Lise. ‘You can tell me when I do that.’ She says she will, if he will listen."
     "Sid spoke about looking at both ends."
     :after #("listen") :pattern "trace an edge with ?thing")

    (Beat "reading" "ask-about-reading" lise.id
     "‘I like the words on the outside,’ Lise says. ‘Then I can tell which note I'm holding before I open it.’ She makes a little frame with her fingers. ‘I don't need a perfect square. I need enough of the writing to see.’ Sid looks through her finger frame and says it is wider than his tin."
     "Lise described the note she could read easily."
     :after #("read") :pattern "ask ?thing about reading")

    (Beat "earlier-words" "ask-about-words" sid.id
     "Sid remembers writing the words on the open sheet. ‘I put them near an edge so there would be room for more later. I didn't think about which way that edge would turn.’ He smiles at the board. ‘That's a useful thing to find out with a small piece of paper. I can try another arrangement another day.’"
     "Sid recalled where he wrote the words."
     :after #("read") :pattern "ask ?thing about writing the words")

    (Beat "pace" "ask-about-pace" lise.id
     "A few steps sound on the paved street, then pass. Lise settles beside the board. ‘There's time,’ she says. ‘Sid doesn't have to make the words come out fast for my sake.’ Sid takes a breath and looks at you. ‘And you can ask me to say a part again.’ Lise gives him a quick smile."
     "Lise made room for Sid to speak at his own pace."
     :after #("listen") :pattern "ask ?thing about the pace"))

  :rooms [street.id home.id]
  :closed [home.id]
  :cast {lise.id street.id sid.id street.id}
  :props {board street.id paper board tin board ledge street.id patch street.id}
  :local {board (Entity "feature" "the little board" #("board")
                  "A little board beside the public path has room for paper and a tin.")
          paper (Entity "feature" "the paper" #("paper" "sheet" "note")
                  "A small sheet of paper has two words and two edges.")
          tin (Entity "feature" "the small tin" #("tin")
                "A small metal tin has a short side and a long side.")
          ledge (Entity "feature" "the long ledge" #("ledge")
                  "A long ledge beside the board has room for a wide note.")
          patch (Entity "feature" "the clear patch" #("patch")
                  "A clear patch beside the board has room for a small note.")}
  :fixtures [board paper tin ledge patch]
  :open-holders {board "on" ledge "on" patch "on"}
  :aliases {lise.id #("lise") sid.id #("sid")}
  :answers {"where is the paper" paper-place
            "what happened to the first fold" first-fold
            "what is sid teaching" lesson-state
            "what can lise read" words-state
            "who will receive the note" recipient-state}
  :village v))

(setv common
 #("listen to sid"
   "read the words with lise"
   "ask sid to show the tin"))

(setv walkthroughs
 {"long-end"
   (+ common
      #("try the long fold with sid"
        "show the long edges to sid"
        "open the long fold with sid"
        "crease the wide flap with sid"
        "offer the wide note to lise"))
  "short-end"
   (+ common
      #("try the short fold with sid"
        "show the short edges to sid"
        "open the short fold with sid"
        "crease the pocket fold with sid"
        "return the pocket note to sid"))})

(setv optional-walkthroughs
 {"long-end"
   (+ common
      #("ask lise why the words matter"
        "ask sid about teaching"
        "ask lise about wood"
        "ask sid about the tin"
        "trace an edge with sid"
        "ask lise about reading"
        "ask sid about writing the words"
        "ask lise about the pace"
        "try the long fold with sid"
        "show the long edges to sid"
        "open the long fold with sid"
        "crease the wide flap with sid"
        "offer the wide note to lise"))
  "short-end"
   (+ common
      #("try the short fold with sid"
        "show the short edges to sid"
        "ask lise why the words matter"
        "ask sid about teaching"
        "ask lise about wood"
        "ask sid about the tin"
        "trace an edge with sid"
        "ask lise about reading"
        "ask sid about writing the words"
        "ask lise about the pace"
        "open the short fold with sid"
        "crease the pocket fold with sid"
        "return the pocket note to sid"))})
