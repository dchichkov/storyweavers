"An unexpected crease gives Niall a chance to teach Sue."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "sue-hale-rain-hat")
      sue (v.fact "sue-hale")
      niall (v.fact "niall-price")
      home (v.fact "kingfisher-31-leat-road")
      road (v.fact "leat-road")
      paper "hat-lesson-practice-paper"
      board "hat-lesson-practice-board"
      tray "hat-lesson-folding-tray"
      patch "hat-lesson-clear-patch"
      pencil "hat-lesson-pencil")

(assert (and (= (hat.one "owner") sue.id)
             (= (hat.attribute "base") "nylon")
             (hat.allowed? "shift" sue.id)))
(assert (= (get sue.fields "pronouns") "she"))
(assert (and (= (get niall.fields "pronouns") "he")
             (= (get niall.fields "role") "librarian")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in "kingfisher-way" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("sue-hale-rain-hat" "sue-hale" "niall-price"
                     "kingfisher-31-leat-road" "leat-road"))

(defn paper-place [w] (at-item w paper))
(defn hat-place [w] (at-item w hat.id))

(defn chosen-lesson [w]
  (cond
    (in "choose-fold" w.story) "Sue chose to try a folded paper pocket."
    (in "choose-trace" w.story) "Sue chose to try drawing around her hat."
    (in "study-crease" w.story) "Sue has heard both possibilities but hasn't chosen one."
    True "Sue hasn't chosen a lesson."))

(defn paper-work [w]
  (cond
    (in "redraw-line" w.story) "The paper has a second, wider line around the first."
    (in "trace-attempt" w.story) "The paper has a close line that leaves too little room."
    (in "adjust-fold" w.story) "The paper has a folded pocket with room at its center."
    (in "fold-attempt" w.story) "The first fold is crowded at one edge and won't stay open."
    (in "catch-paper" w.story) "The sheet has a crease from Sue's first grab."
    True "Sue's sheet has not yet fallen."))

(defn teaching [w]
  (cond
    (in "teach-trace" w.story)
      "Niall showed Sue how a little space outside a line can make a difference."
    (in "teach-fold" w.story)
      "Niall showed Sue how to leave the center of a fold open."
    (in "invite-teacher" w.story)
      "Niall agreed to teach, but hasn't yet shown Sue either skill."
    True "Niall hasn't been asked to teach."))

(defn first-fall [w]
  (if (in "catch-paper" w.story)
    "Sue and the visitor caught at the sheet together. It slipped down and took a crease."
    "A breeze has caught the edge of Sue's sheet; it hasn't fallen yet."))

(setv story-type
  (connected-story
    "Sue's Hat and the Creased Sheet"
    road.id
    "A sheet of paper jumps in the hand of Sue Hale just as she brings her brown rain hat out onto Leat Road. Niall Price reaches for the paper, but Sue calls, ‘Wait! I want to learn how to make something for my hat.’ The breeze lifts a corner. You are close enough to help catch it."
    "Help Sue learn from Niall, then make either a paper pocket or a line with room for her hat."
    {"fold-end" #("paper-pocket" "The folded paper pocket stays on the tray. Sue keeps her hat with her.")
     "trace-end" #("roomy-outline" "The wider outline and Sue's hat remain side by side on the board.")}
    #((Beat "catch-paper" "catch-paper" sue.id
        "You reach for one edge of the sheet. Sue catches the other and pulls it quickly toward her; the paper slips between your fingers and lands on a clear patch of paving. A sharp crease runs across it. ‘Oh! I thought pulling would save it,’ she says. Niall crouches to see the crease. Sue keeps hold of her hat."
        "Sue's quick pull left the sheet creased on the patch."
        :reveal #(#(paper patch))
        :pattern "catch the paper with ?thing")
      (Beat "sue-wish" "hear-wish" sue.id
        "Sue looks from the creased paper to the hat in her hand. ‘I was going to make a paper shape for it. Not a real case, just something to try out here.’ She smiles at Niall. ‘You are always so quiet when I start talking. Today I'd like you to teach me, if you will.’"
        "Sue wants to learn a paper skill from Niall."
        :after #("catch-paper")
        :pattern "hear the wish from ?thing")
      (Beat "invite-teacher" "invite-teacher" niall.id
        "Niall's quick smile comes and goes. ‘All right. But I want both of you to try, not just watch my hands.’ He points to the board and the shallow tray beside it. ‘We can use either. The paper is still good for practice, even with that crease. Let's see what Sue wants to try first.’"
        "Niall agreed to teach Sue and the visitor."
        :after #("sue-wish")
        :pattern "invite ?thing to teach")
      (Beat "study-crease" "study-crease" niall.id
        "Niall points toward the crease. ‘A fold can make paper stand up. A line can show how much space something takes. The first thing Sue tries will tell me what to show her.’ Sue looks interested. ‘A pocket that stands, or a line I can use for a shape? Let me pick. You can help with my first try.’"
        "Niall offered a folding lesson or a drawing lesson."
        :after #("invite-teacher")
        :pattern "study the crease with ?thing")

      (Beat "choose-fold" "choose-fold" sue.id
        "‘The standing pocket,’ Sue says. ‘I want to see paper hold a shape.’ She points to the shallow tray, where there is room to work. Niall asks you to bring the practice paper to Sue when you are ready. The choice itself moves nothing; the first fold will be yours to make with her."
        "Sue chose the folding lesson."
        :after #("study-crease") :group "lesson-choice"
        :pattern "choose folding with ?thing")
      (Beat "fold-attempt" "attempt-fold" sue.id
        "You set the paper on the tray and fold one edge toward the middle. Sue presses the next edge hard against it. The paper snaps back with a dry crackle, and the little pocket closes almost flat. ‘I made it tight,’ Sue says. ‘I thought tight meant it would stand.’ Niall bends closer to the crowded edge."
        "Sue's first tight fold left the pocket nearly flat."
        :after #("choose-fold") :carry #(paper)
        :reveal #(#(paper tray))
        :pattern "attempt the fold with ?thing")
      (Beat "teach-fold" "teach-fold" niall.id
        "Niall rests a finger beside the crowded edge without taking the paper away. ‘Leave a little room between those folds,’ he says. He opens his hands to show a wide middle. ‘Press the edges, not the space you want to keep.’ Sue copies the shape with her own hands. ‘Oh. I was pressing the very part I needed.’"
        "Niall taught Sue to leave the center of the fold open."
        :after #("fold-attempt")
        :pattern "teach the fold with ?thing")
      (Beat "adjust-fold" "adjust-fold" sue.id
        "You ease the crowded fold open while Sue holds the other edge on the tray. Together you press two new creases, leaving a space in the middle. The paper stands in a shallow pocket instead of springing flat. Sue leans down until her eyes are level with it. ‘There! I can see daylight inside.’ Niall grins."
        "Sue and the visitor made an open paper pocket."
        :after #("teach-fold")
        :pattern "adjust the pocket with ?thing")
      (Beat "fold-end" "finish-fold" niall.id
        "Sue holds her hat above the paper pocket and considers the space. ‘The hat is bigger, but now I know what the middle is for.’ She keeps the hat in her hand and leaves the practice pocket standing on the tray. Niall says, ‘Next time you can try a larger sheet.’ Sue laughs. ‘And a lighter hand.’"
        "Sue finished with the paper pocket on the tray."
        :after #("adjust-fold")
        :pattern "finish the pocket with ?thing")

      (Beat "choose-trace" "choose-trace" sue.id
        "‘The line,’ Sue says. ‘I want a shape I can see all at once.’ She points to the board and its pencil. Niall asks you to bring the practice paper there when you are ready. Sue has not set down her hat, and the choice moves no paper. She looks ready to start as soon as you are."
        "Sue chose the drawing lesson."
        :after #("study-crease") :group "lesson-choice"
        :pattern "choose drawing with ?thing")
      (Beat "trace-attempt" "attempt-trace" sue.id
        "You spread the paper on the board. Sue sets her hat on it and draws close around the edge, keeping the pencil tight against the brim. She lifts the pencil and studies the line beside the hat. ‘A perfect fit!’ she says. Niall looks at the narrow gap, then at the round brim. He doesn't reach for the pencil."
        "Sue's first line followed the brim too closely."
        :after #("choose-trace") :carry #(paper)
        :reveal #(#(paper board) #(hat.id board))
        :pattern "attempt the outline with ?thing")
      (Beat "teach-trace" "teach-trace" niall.id
        "‘It is a good line of the edge,’ Niall says softly. ‘But a paper shape needs a little more room if the hat is to sit inside it.’ He holds his finger just outside the line. Sue measures the gap with her eyes. ‘I drew what I could see, not the space I'd need,’ she says."
        "Niall taught Sue to allow room outside the first line."
        :after #("trace-attempt")
        :pattern "teach the outline with ?thing")
      (Beat "lift-hat" "lift-hat" sue.id
        "Sue picks her hat up from the board and holds it while you look at the line together. The narrow shape of the first outline is clear now. ‘I can see why you wanted more room,’ she says. Niall points along the outside without touching the pencil. ‘Keep that little gap all the way around, if you can.’"
        "Sue lifted her hat so the first line could be seen."
        :after #("teach-trace") :reveal #(#(hat.id sue.id))
        :pattern "lift the hat with ?thing")
      (Beat "redraw-line" "redraw-line" sue.id
        "You hold the sheet steady on the board while Sue draws a second line outside the first. The gap is not perfectly even, but it goes all the way around. Sue sets her hat beside the paper and compares the brim with the new shape. ‘That gives it room,’ she says. Niall nods at the wider line."
        "Sue drew a wider line and set her hat beside the paper."
        :after #("lift-hat") :reveal #(#(hat.id board))
        :pattern "draw a wider line with ?thing")
      (Beat "trace-end" "finish-trace" sue.id
        "Sue studies the two lines on the board. She points with the pencil to the space between them. ‘I like having the first one there. It shows me what I changed.’ Her hat stays beside the paper. ‘You didn't need to draw it for me,’ she tells Niall. ‘You showed me where to look.’"
        "Sue finished with the wider outline and her hat on the board."
        :after #("redraw-line")
        :pattern "finish the outline with ?thing")

      (Beat "hat-story" "hear-hat" sue.id
        "‘It's my rain hat,’ Sue says. ‘The brown part is nylon, and the trim is gray. I like the round edge; it keeps its shape when I hold it.’ She makes an oval in the air with one finger. ‘I wanted to try the paper first. There's no need to change the hat just because I'm learning.’"
        "Sue described her own nylon rain hat."
        :after #("sue-wish")
        :pattern "hear about the hat from ?thing")
      (Beat "paper-memory" "recall-fall" sue.id
        "Sue taps one finger against her palm. ‘I was too quick to grab the sheet when the breeze caught it. I thought you had missed it, but we were both holding an edge for a moment.’ She gives you a quick smile. ‘Next time I'll tell you which side I mean to catch. It made a fine crease, though.’"
        "Sue remembered how the sheet slipped."
        :after #("catch-paper")
        :pattern "recall the fall with ?thing")
      (Beat "quiet-voice" "hear-niall" niall.id
        "Niall speaks quietly enough that you lean closer. ‘At the library I often wait until someone has finished asking before I answer. Sue can fill a whole pause by herself.’ His eyes grow brighter. ‘That isn't me finding fault. Today she made a pause for me, and I'd like to use it to show her something she can try.’"
        "Niall welcomed a chance to teach."
        :after #("invite-teacher")
        :pattern "hear the pause from ?thing")
      (Beat "sue-lesson" "hear-sue" sue.id
        "‘I don't mind getting the first try wrong,’ Sue says. ‘I mind when someone takes it away and finishes before I've seen what they did.’ She glances at Niall. ‘He's good at giving a person time. If I ask him to explain again, he'll do it without making it sound like a bad question.’ Niall gives her a small bow."
        "Sue explained what helps her learn."
        :after #("invite-teacher")
        :pattern "hear about learning from ?thing")
      (Beat "space-talk" "talk-space" niall.id
        "Niall opens one hand and closes the other into a fist. ‘Space can be part of a shape, even when there is nothing to touch there. A fold needs room to open; a line can leave room around an edge.’ He opens his fist again. ‘Sue may find a different way to show you. Ask her what she sees.’"
        "Niall described space in a fold and around a line."
        :after #("study-crease")
        :pattern "talk about space with ?thing")
      (Beat "visitor-role" "discuss-hands" sue.id
        "Sue holds out both hands. ‘You can steady a sheet while I draw, or work a fold with me. I don't need an audience standing perfectly still.’ She curls one hand into a loose cup. ‘And if you see me pressing the wrong bit, say so. I'd rather hear it while I can still change what I'm doing.’"
        "Sue invited the visitor to work beside her."
        :after #("invite-teacher")
        :pattern "discuss helping with ?thing"))
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {sue.id road.id niall.id road.id}
    :props {hat.id sue.id
            paper sue.id
            board road.id
            tray road.id
            patch road.id
            pencil board}
    :local {paper (Entity "item" "practice paper" #("paper" "sheet")
                         "A sheet of paper for Sue's practice.")
            board (Entity "feature" "practice board" #("board")
                         "A flat board with room for a sheet of paper.")
            tray (Entity "feature" "folding tray" #("tray")
                        "A shallow tray with a flat middle.")
            patch (Entity "feature" "clear patch" #("patch")
                         "A clear patch of paving beside the board.")
            pencil (Entity "feature" "practice pencil" #("pencil")
                          "A pencil for drawing on the practice paper.")}
    :fixtures [hat.id board tray patch pencil]
    :open-holders {board "on" tray "on" patch "on"}
    :aliases {sue.id #("sue") niall.id #("niall") hat.id #("rain hat" "hat")}
    :answers {"where is the practice paper" paper-place
              "where is sues rain hat" hat-place
              "which lesson did sue choose" chosen-lesson
              "what happened to the paper" paper-work
              "what has niall taught" teaching
              "how did the paper fall" first-fall}
    :village v))

(setv questions #("where is the practice paper" "where is sues rain hat"
                  "what happened to the paper" "what has niall taught")
      common (+ #("catch the paper with sue")
                questions
                #("hear the wish from sue"
                  "invite niall to teach"
                  "study the crease with niall")
                questions)
      fold-tail (+ #("choose folding with sue")
                   questions
                   #("take practice paper")
                   questions
                   #("attempt the fold with sue")
                   questions
                   #("teach the fold with niall"
                     "adjust the pocket with sue")
                   questions
                   #("finish the pocket with niall"))
      trace-tail (+ #("choose drawing with sue")
                    questions
                    #("take practice paper")
                    questions
                    #("attempt the outline with sue")
                    questions
                    #("teach the outline with niall"
                      "lift the hat with sue")
                    questions
                    #("draw a wider line with sue")
                    questions
                    #("finish the outline with sue"))
      extra #("hear about the hat from sue"
              "recall the fall with sue"
              "hear the pause from niall"
              "hear about learning from sue"
              "talk about space with niall"
              "discuss helping with sue"))

(setv walkthroughs
      {"fold-end" (+ common fold-tail)
       "trace-end" (+ common trace-tail)}
      optional-walkthroughs
      {"fold-end" (+ common extra fold-tail)
       "trace-end" (+ common extra trace-tail)})
