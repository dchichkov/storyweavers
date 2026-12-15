"Vik's Plain Scoop and the Five Blue Dots."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "dock-tea-stall-used-cups-tray-sorting-scoop")
      stall (v.fact "dock-tea-stall")
      tray (v.fact "dock-tea-stall-used-cups-tray")
      road (v.fact "dock-end")
      vik (v.fact "vik-crow")
      salma (v.fact "salma-saab")
      tara (v.fact "tara-crow"))

(assert (and (= (scoop.attribute "base") "wood")
             (= (scoop.attribute "mark") "none")))
(assert (and (= (scoop.one "owner") stall.id)
             (= (scoop.one "kept-at") tray.id)))
(assert (scoop.allowed? "shift" vik.id))
(assert (and (in salma.id (stall.targets "workers"))
             (= (get tray.slots "shelf") {"access" "keeper" "cover" "full" "height" "high"})))
(assert (and (= (get vik.fields "pronouns") "he")
             (= (get salma.fields "pronouns") "she")
             (= (get tara.fields "pronouns") "she")
             (in "willow-run" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("dock-tea-stall-used-cups-tray-sorting-scoop"
                     "dock-tea-stall" "dock-tea-stall-used-cups-tray"
                     "dock-end" "vik-crow" "salma-saab" "tara-crow")
      board "dots-show-board"
      stand "dots-show-stand"
      paper "dots-show-paper"
      clue "dots-show-blue-pattern"
      wrong "dots-show-practice-strip"
      strip "dots-show-new-strip")

(defn pattern-answer [w]
  (cond
    (= (.get w.positions strip) board)
      "The original dots are hidden inside the folded paper. The new strip on the board shows three blue dots, a gap, and two blue dots."
    (in "fold-paper" w.story)
      "The original dots are hidden inside the folded paper. They are not visible from outside it."
    True
      "The paper shows three blue dots, a gap, and two blue dots. Both groups are visible."))

(defn guess-answer [w]
  (cond
    (in "compare-count" w.story)
      "Salma first guessed three dots in each group. Tara remembered that the second group had only two, and Salma removed her six-dot practice strip."
    (in "try-count" w.story)
      "Salma has put down a practice strip with three dots in each group. She has not yet compared it with Tara's memory."
    (in "fold-paper" w.story)
      "Salma has not yet made her guess."
    True
      "Salma can still see both groups. She has not had to guess."))

(defn show-answer [w]
  (cond
    (in "finish-fold" w.story)
      "The folded paper is standing on the little stand. Vik holds the scoop as a pointer, and Salma has given the spoken show."
    (in "finish-strip" w.story)
      "The new five-dot strip is on the board. Salma holds the original folded paper, and Tara has given the show."
    (in "choose-fold" w.story)
      "Salma chose a show with the folded paper and a spoken count. The choice itself did not move the paper."
    (in "choose-strip" w.story)
      "Tara chose a new strip with the remembered dots. The choice itself did not make the strip or move the paper."
    (in "set-scoop" w.story)
      "The scoop is on the board. The group has not chosen a show yet."
    True
      "The group has not chosen a show yet."))

(defn practice-answer [w]
  (cond
    (in "compare-count" w.story) "Salma took the six-dot practice strip away from the board."
    (in "try-count" w.story) (at-item w wrong)
    True "Salma has not made a practice strip yet."))

(setv story-type
  (connected-story
    "Vik's Plain Scoop and the Five Blue Dots"
    road.id
    "A sheet of paper jumps against a display board outside the Dock Tea Stall. Five blue dots flash in two groups: three, then a gap, then two. Tara catches the edge. Salma wants a little show for people passing on Dock End; Vik has come out with the stall's wooden sorting scoop. He thinks the paper needs a fold before the breeze takes it."
    "Help the three make a little show from the pattern, even when a fold hides it."
    {"finish-fold" #("spoken-show" "The folded paper stands for a spoken show; Vik holds the scoop as a pointer.")
     "finish-strip" #("drawn-show" "A new strip shows the five dots; Salma holds the original folded paper.")}
    #(
      (Beat "notice-dots" "notice-dots" tara.id
        "Tara holds the edge of the paper down with one finger. ‘Three here, then two,’ she says. The blue dots are not all the same size, and the gap between the groups is wider than a finger. She wants people to notice the gap as well as the dots. Salma leans close to see before the paper lifts again."
        "Tara pointed out both groups and the gap."
        :pattern "notice the dots with ?thing")

      (Beat "fold-paper" "fold-paper" vik.id
        "‘Fold it in, along that crease,’ Vik says. You do, and the paper settles against the board. Then Salma turns it over. Both groups of dots are inside the fold. Vik's quick smile goes still. ‘I wanted to stop it blowing away. I didn't think about which side would be out.’ The blue pattern can no longer be inspected."
        "The fold hid the original pattern."
        :after #("notice-dots") :reveal #(#(clue None))
        :pattern "fold the paper with ?thing")

      (Beat "try-count" "try-count" salma.id
        "Salma takes a small strip and makes two groups of three blue dots. ‘Six. That's what I saw, isn't it?’ She lays the strip on the board beside the folded paper. Tara draws in a breath but does not answer at once. Salma studies her own strip, pleased with how evenly the groups sit on either side of the gap."
        "Salma made a six-dot guess on a practice strip."
        :after #("fold-paper") :reveal #(#(wrong board))
        :pattern "try the count with ?thing")

      (Beat "compare-count" "compare-count" tara.id
        "‘The first group had three,’ Tara says, ‘but the other had two. I counted when I held the paper.’ Salma counts her strip again. Her finger stops on the extra dot. ‘Oh! I made the groups match.’ She lifts the practice strip away. The mistake has given her an idea: the difference between the groups can be the heart of the show."
        "Tara corrected the remembered count; Salma removed the six-dot strip."
        :after #("try-count") :reveal #(#(wrong None))
        :pattern "compare the groups with ?thing")

      (Beat "set-scoop" "set-scoop" vik.id
        "Vik sets the small sorting scoop on the board. Its brown wood is plain on both sides, with a gray trim and a round edge. ‘This one doesn't have a pattern to lose,’ he says. He brought it from the used cups tray and will take it back himself. Tara turns toward the scoop; Salma looks from it to the folded paper."
        "Vik placed the stall's scoop on the board."
        :after #("compare-count") :reveal #(#(scoop.id board))
        :pattern "set the scoop with ?thing")

      (Beat "choose-fold" "choose-fold" salma.id
        "Salma points to the little stand. ‘Let's keep the fold. I can say three, then two, and Vik can point to the paper with the scoop.’ Tara likes the pause before the second number. The paper is still on the board and the scoop is still beside it. Salma waits for you to help her set up the show."
        "Salma chose a spoken show with the folded paper."
        :after #("set-scoop") :group "show-choice"
        :pattern "choose the spoken show with ?thing")

      (Beat "stand-paper" "stand-paper" tara.id
        "You and Tara lift the folded paper from the board and set it on the little stand. It leans against the back without opening. A breeze lifts one corner, but the fold stays shut. ‘It looks like a tent,’ Tara says. Salma tries saying the two numbers softly, leaving a space between them as wide as the gap she remembers."
        "The folded paper moved from the board to the stand."
        :after #("choose-fold") :reveal #(#(paper stand))
        :pattern "stand the paper with ?thing")

      (Beat "lift-scoop" "lift-scoop" vik.id
        "Vik picks up the scoop from the board by its firm grip. He holds its round end near the paper without touching it. ‘A pointer, just for a moment,’ he says. Tara asks him to move it from one side to the other at the gap. He tries, slowly, and she nods when the pause is long enough."
        "Vik lifted the scoop to use as a pointer."
        :after #("stand-paper") :reveal #(#(scoop.id vik.id))
        :pattern "lift the pointer with ?thing")

      (Beat "rehearse-fold" "rehearse-fold" tara.id
        "Tara stands where a passerby might stand and listens. Salma says, ‘Three blue dots ... two blue dots.’ Vik moves the scoop after the pause. Tara laughs. ‘I nearly said three again. Leave that space in!’ Salma tries once more, letting the second number come as a surprise rather than hurrying it after the first."
        "Tara helped time the spoken count."
        :after #("lift-scoop") :pattern "time the pause with ?thing")

      (Beat "finish-fold" "finish-fold" salma.id
        "A passerby slows at Salma's invitation. She says the numbers, and Vik moves the scoop from one side of the folded paper to the other. The passerby guesses six, then laughs at the second number. Tara taps the stand with excitement. The paper stays folded on its stand; Vik keeps the scoop in his hand, ready to return it."
        "Salma gave the spoken show with the paper on the stand."
        :after #("rehearse-fold") :pattern "give the spoken show with ?thing")

      (Beat "choose-strip" "choose-strip" tara.id
        "Tara points to a clean strip. ‘Let's draw what we remember. Then people can see the gap without opening the paper.’ Salma likes the idea of letting a passerby count for themselves. Vik says the plain scoop can sit beside the strip. Nothing has moved yet; Tara waits with the blue pencil for you to help mark the groups."
        "Tara chose a new strip for a visible show."
        :after #("set-scoop") :group "show-choice"
        :pattern "choose the drawn show with ?thing")

      (Beat "draw-strip" "draw-strip" tara.id
        "Tara makes three blue dots at one end of the clean strip. You leave a finger's width, then make two more at the other end. She places the strip on the board beside the scoop. The dots are not copies of the little uneven ones inside the fold, but the two groups and the gap can be counted from here."
        "A new five-dot strip came into view on the board."
        :after #("choose-strip") :reveal #(#(strip board))
        :pattern "draw the new groups with ?thing")

      (Beat "hand-paper" "hand-paper" salma.id
        "You lift the original folded paper from the board and hand it to Salma. She holds it by the edge, keeping the fold closed. ‘Now there's room for someone to point at the new strip,’ she says. The scoop remains beside it. Tara checks that the gap is easy to see from the other side of the board."
        "Salma took the original folded paper from the board."
        :after #("draw-strip") :reveal #(#(paper salma.id))
        :pattern "hand over the fold with ?thing")

      (Beat "rehearse-strip" "rehearse-strip" vik.id
        "Vik stands across the board and counts without touching the strip. ‘Three and two. The gap helps me see where to stop.’ Tara asks him to look at the scoop too. He turns his head toward its plain face. ‘And none on that,’ he says. Salma smiles behind the folded paper and asks Tara to try the show on a passerby."
        "Vik tested the visible count and the plain scoop."
        :after #("hand-paper") :pattern "test the new strip with ?thing")

      (Beat "finish-strip" "finish-strip" tara.id
        "Tara invites a passerby to count the dots on the strip, then points to the plain wooden scoop. ‘How many there?’ The passerby looks twice and says, ‘None!’ Tara grins. Salma keeps hold of the folded original while the new strip stays on the board. Vik leaves the scoop beside the strip for this little show."
        "Tara gave the visible show with the new strip."
        :after #("rehearse-strip") :pattern "give the drawn show with ?thing")

      (Beat "salma-wish" "salma-wish" salma.id
        "Salma tells you why she wants a show outside the stall. ‘People come past with their minds on tea. I'd like to give them one small thing to notice as well.’ She makes a circle in the air with her finger. ‘Not a long talk. Just enough time for somebody to see something and tell us what they see.’"
        "Salma wants a short show for people passing the stall."
        :pattern "hear the show idea from ?thing")

      (Beat "vik-board" "vik-board" vik.id
        "Vik taps the edge of the display board. He chose it because the paper can lie flat there, rather than on the paving where boots pass. ‘I thought the fold would help with the breeze,’ he says, then stops himself. ‘Well, that was the idea.’ He watches a corner of the board while Tara makes a small tent with her hands."
        "Vik explained why he brought the display board."
        :after #("fold-paper") :pattern "hear about the board from ?thing")

      (Beat "tara-memory" "tara-memory" tara.id
        "Tara holds up three fingers on one hand and two on the other. ‘That's what I saw before the fold,’ she says. ‘The gap was the part I liked. It made me stop counting for a moment.’ She puts her hands down again. She is talking about the earlier view, not claiming she can see through the paper now."
        "Tara described her earlier view of the dots."
        :after #("fold-paper") :pattern "hear the earlier view from ?thing")

      (Beat "salma-mistake" "salma-mistake" salma.id
        "Salma holds up one finger. ‘That was the extra one I gave the second group.’ She laughs at herself, though each cheek is warm. ‘I made both sides the same without noticing. Tara's gap was right, but my count wasn't.’ She likes that a count can surprise even the person who has just written it down."
        "Salma explained how she made the groups match by mistake."
        :after #("compare-count") :pattern "hear about the extra dot from ?thing")

      (Beat "vik-wood" "vik-wood" vik.id
        "Vik describes the scoop as he knows it: small, light, brown wood, with a gray trim and a round edge. Neither face has a mark. ‘It's for sorting at the used cups tray,’ he says. ‘I can shift it, and I'll see it goes back.’ Tara says the plain face makes the blue dots seem brighter by comparison."
        "Vik described the scoop and his plan to return it."
        :after #("set-scoop") :pattern "hear about the wood from ?thing")

      (Beat "tara-pause" "tara-pause" tara.id
        "Tara tries saying the count in one quick breath, then again with a pause. The second time Salma can tell where one group ends and the other begins. ‘That's the gap you can hear,’ Tara says. Vik gives a low laugh and tries it too, making a pause so long that Tara has time to count her fingers."
        "Tara tried turning the gap into a pause."
        :after #("compare-count") :pattern "hear the gap from ?thing")
    )
    :rooms [road.id]
    :cast {vik.id road.id salma.id road.id tara.id road.id}
    :props {scoop.id vik.id
            board road.id stand road.id paper board clue paper
            wrong None strip None}
    :local
      {board (Entity "feature" "display board" #("board")
               "A small board on a support beside the public path.")
       stand (Entity "feature" "little stand" #("stand")
               "A little stand with a back to lean paper against.")
       paper (Entity "feature" "folded paper" #("paper" "sheet")
               "A sheet of paper with a crease across it.")
       clue (Entity "feature" "blue dot pattern" #("pattern" "dots")
              "Three uneven blue dots, a gap, and two more blue dots.")
       wrong (Entity "feature" "practice strip" #("practice")
               "A strip with three blue dots in each of two groups.")
       strip (Entity "feature" "new strip" #("strip")
               "A strip with three blue dots, a gap, and two blue dots.")}
    :fixtures [scoop.id board stand paper clue wrong strip]
    :open-holders {board "on" stand "on" paper "on"}
    :aliases {vik.id #("vik") salma.id #("salma") tara.id #("tara")
              scoop.id #("scoop")}
    :answers
      {"what can i see of the pattern" pattern-answer
       "where is the paper" (fn [w] (at-item w paper))
       "where is the scoop" (fn [w] (at-item w scoop.id))
       "what did salma guess" guess-answer
       "what show is planned" show-answer
       "where is the practice strip" practice-answer}
    :village v))

(setv q "what can i see of the pattern"
      common #("notice the dots with tara" q
               "fold the paper with vik" q
               "try the count with salma" q
               "compare the groups with tara" q
               "set the scoop with vik" q)
      walkthroughs
      {"finish-fold"
        (+ common #("choose the spoken show with salma" q
                    "stand the paper with tara" q
                    "lift the pointer with vik" q
                    "time the pause with tara" q
                    "give the spoken show with salma" q))
       "finish-strip"
        (+ common #("choose the drawn show with tara" q
                    "draw the new groups with tara" q
                    "hand over the fold with salma" q
                    "test the new strip with vik" q
                    "give the drawn show with tara" q))}
      optional-walkthroughs
      {"finish-strip"
        (+ common #("hear the show idea from salma"
                    "hear about the board from vik"
                    "hear the earlier view from tara"
                    "hear about the extra dot from salma"
                    "hear about the wood from vik"
                    "hear the gap from tara"
                    "choose the drawn show with tara" q
                    "draw the new groups with tara" q
                    "hand over the fold with salma" q
                    "test the new strip with vik" q
                    "give the drawn show with tara" q))})
