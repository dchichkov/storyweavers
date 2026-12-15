"A paper pattern gives three neighbors a little show."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "dovecote-29-dove-street-doormat")
      home (v.fact "dovecote-29-dove-street")
      road (v.fact "dove-street")
      tari (v.fact "tari-okoro")
      billy (v.fact "billy-dean")
      tim (v.fact "tim-dean")
      sheet "dove-show-pattern-sheet"
      folded-place "dove-show-fold-place"
      front-place "dove-show-front-place"
      back-place "dove-show-back-place")

(assert (and (= (mat.one "owner") home.id)
             (= (mat.one "kept-at") home.id)
             (= (get mat.fields "portable") False)))
(assert (and (= (mat.attribute "base") "coir")
             (= (mat.attribute "face") "plain")
             (= (mat.attribute "trim") "gray")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in "stone-arch" (road.targets "joins"))))
(assert (and (= (get tari.fields "pronouns") "she")
             (= (get billy.fields "pronouns") "he")
             (= (get tim.fields "pronouns") "he")
             (< (get tim.fields "age") (get tari.fields "age"))
             (< (get tim.fields "age") (get billy.fields "age"))
             (in billy.id (tim.targets "parent"))))

(setv entry-room road.id
      anchor-facts #("dovecote-29-dove-street-doormat"
                     "dovecote-29-dove-street"
                     "dove-street"
                     "tari-okoro"
                     "billy-dean"
                     "tim-dean"))

(defn sheet-place [w]
  (setv place (.get w.positions sheet))
  (cond
    (= place folded-place)
      "The pattern sheet is on the fold place, with part of its blue drawing under the fold."
    (= place front-place)
      "The pattern sheet is on the front place, with the blue arcs face up."
    (= place back-place)
      "The pattern sheet is on the back place, with its plain back face up."
    True (at-item w sheet)))

(defn arc-state [w]
  (setv place (.get w.positions sheet))
  (cond
    (= place folded-place)
      "Some blue arcs show; the rest are under the fold."
    (= place front-place)
      "The blue arcs are visible on the face of the sheet."
    (= place back-place)
      "The blue arcs are underneath the sheet, not on its plain back."
    True "The sheet is not in any of the three show places."))

(defn billy-thought [w]
  (cond
    (in "tim-corrects" w.story)
      "Billy thought the arcs came from the mat. Tim corrected him: he drew them on the paper."
    (in "mat-comparison" w.story)
      "Billy thought the arcs came from the mat. The visible face of the mat is plain; Tim has not yet explained his drawing."
    (in "billy-guesses" w.story)
      "Billy thinks Tim copied the arcs from the mat."
    True "Billy has not yet said where he thinks the arcs came from."))

(defn tim-notice [w]
  (cond
    (in "tim-corrects" w.story)
      "Tim said the mat is plain and that he drew the arcs himself. He noticed that a fold can hide part of his drawing."
    (in "mat-comparison" w.story)
      "Tim is looking at the plain mat and the folded paper. He has not yet explained the difference."
    True "Tim noticed that part of his paper drawing went under a fold."))

(defn show-plan [w]
  (cond
    (in "fold-finish" w.story)
      "The show ended with the sheet folded, so some arcs remain visible and some are hidden."
    (in "front-finish" w.story)
      "The show ended with the sheet face up, so the blue arcs remain visible."
    (in "fold-paper" w.story)
      "The folded sheet is ready for the show: some arcs show and some are hidden."
    (in "front-paper" w.story)
      "The sheet is face up for the show; its arcs are visible."
    (in "fold-choice" w.story)
      "The fold show was chosen. A choice alone did not move the sheet."
    (in "front-choice" w.story)
      "The face-up show was chosen. A choice alone did not move the sheet."
    (in "show-talk" w.story)
      "Tari offered a face-up show or a fold show. Neither has been chosen yet."
    True "The three neighbors have not yet settled on a show."))

(defn mat-place [w]
  "The doormat stays on the floor at 29 Dove Street. Its face can be seen from the public path.")

(setv story-type
  (connected-story
    "Tim's Arcs at the Door"
    road.id
    "‘Half of them have gone!’ Tim points at a folded sheet on a little board beside Dove Street. Blue arcs stop at the fold. Billy leans close, and Tari looks from the paper toward the doormat at 29 Dove Street. Tim wants the drawing to show; Tari wants to make the surprise into a little show. The mat stays at the door, where its face can be seen from the public path."
    "Find out what the fold hides, then help the neighbors make a show with the same sheet."
    {"front-finish" #("arcs-face-up" "The blue arcs remain face up on the front place.")
     "fold-finish" #("arcs-partly-hidden" "The folded sheet remains on the fold place, with some arcs hidden.")}
    #(
      (Beat "hear-tim" "hear-tim" tim.id
        "Tim holds one hand just above the paper. ‘I folded it to make it small, and the blue stopped here. I didn't rub it out.’ His quiet voice grows firmer when you look at the fold with him. He wants you to find the rest without tearing the sheet. Tari steadies the little board against the breeze, but leaves the paper where it is."
        "Tim asked for help finding the hidden drawing."
        :pattern "listen to ?thing about the fold")

      (Beat "billy-guesses" "billy-guesses" billy.id
        "Billy bends down, his hands on his knees. ‘Those arcs are from Tari's mat, aren't they? I thought I'd seen a blue pattern at her door.’ He looks pleased to have an answer. Tim opens his mouth, then waits as Billy points from the paper toward the low doorway. Tari says softly, ‘Let's look before we decide where the lines came from.’"
        "Billy guessed that the drawing came from the mat."
        :after #("hear-tim")
        :pattern "hear ?thing guess about the arcs")

      (Beat "mat-comparison" "mat-comparison" mat.id
        "From the public path you compare the visible mat with Tim's folded drawing. The mat is blue coir, with gray trim and a plain face. There are no arcs on that face. Billy squints, then gives a short laugh. ‘I was sure of it. Perhaps I saw Tim's paper instead.’ He doesn't touch the mat; it stays on the floor at Tari's door."
        "The plain face of the mat showed Billy's guess was wrong."
        :after #("billy-guesses")
        :pattern "compare ?thing with the drawing")

      (Beat "tim-corrects" "tim-corrects" tim.id
        "‘I drew the arcs,’ Tim says. ‘The mat is blue, but it doesn't have my lines.’ Billy nods. ‘You were right to stop me. I saw blue and filled in the rest.’ Tim points to the paper again. ‘And I think the fold is hiding some. Can we open it on the board?’ Tari moves her hand aside to give you room."
        "Tim corrected Billy and suggested opening the paper."
        :after #("mat-comparison")
        :pattern "invite ?thing to explain the lines")

      (Beat "unfold-paper" "unfold-paper" sheet
        "You lift the folded edge and open the sheet on the front place of the board. Blue arcs run across the crease and continue to the far edge. Tim follows them with a finger in the air. ‘There! I thought they were still there.’ The paper gives a dry rustle. Billy watches the line cross the crease instead of guessing what is underneath."
        "The sheet was opened with its drawn face up."
        :after #("tim-corrects")
        :reveal #(#(sheet front-place))
        :pattern "unfold ?thing on the board")

      (Beat "turn-paper" "turn-paper" sheet
        "You lift the sheet, turn it over, and set it on the back place. The blue arcs disappear again. This side is plain paper, with the crease still running across it. ‘Oh!’ says Billy. ‘Now the whole lot has gone.’ Tim smiles, but doesn't answer at once. Tari watches the edge settle and asks him where he thinks the blue is now."
        "The sheet was turned and placed with its plain back up."
        :after #("unfold-paper")
        :reveal #(#(sheet back-place))
        :pattern "turn ?thing to the plain side")

      (Beat "read-back" "read-back" tim.id
        "Tim points below the sheet without lifting it. ‘It's on the other side. Turning isn't the same as folding: we can't see any blue now, but none of it has been rubbed out.’ Billy grins. ‘I nearly said it had gone again.’ Tari likes the pause before Tim's answer. ‘That could be the start of a show,’ she says."
        "Tim distinguished the plain back from the hidden drawing."
        :after #("turn-paper")
        :pattern "ask ?thing where the blue went")

      (Beat "show-talk" "show-talk" tari.id
        "Tari taps the board beside the paper. ‘We could show the whole drawing, then leave it face up. Or we could fold it and leave part for someone to find.’ Tim likes the hidden lines; Billy wants to see all the arcs at once. Tari asks you to choose which little show to make. The sheet stays plain side up while they wait."
        "Tari offered two different ways to show the paper."
        :after #("read-back")
        :pattern "plan the little show with ?thing")

      (Beat "front-choice" "front-choice" tari.id
        "‘Let's give Billy the whole view,’ you say. Tari nods toward the front place. ‘First we'll turn it back, then Tim can show us where his lines run.’ Billy steps to the side so Tim has room. Nobody moves the paper yet: its plain back still faces up on the back place, and the blue remains underneath."
        "The face-up show was chosen without moving the sheet."
        :after #("show-talk")
        :group "show-choice"
        :pattern "choose the whole drawing with ?thing")

      (Beat "front-paper" "front-paper" sheet
        "You turn the paper over and lay it on the front place. The arcs come back into view, blue against the pale sheet. Billy leans in, then checks himself and lets Tim stand nearest. Tim traces the air above the long line. ‘That one goes all the way over the crease,’ he says. Tari holds the board steady while the paper settles."
        "The actual sheet was turned face up on the front place."
        :after #("front-choice")
        :reveal #(#(sheet front-place))
        :pattern "show the face of ?thing")

      (Beat "front-lines" "front-lines" tim.id
        "Tim starts at one edge and follows the blue arcs with his finger just above the paper. ‘I made the small one first. Then I made the long one go across it.’ Billy follows more slowly. ‘I can see where I got mixed up,’ he says. Tim gives him a quick smile and points out the crease running through both lines."
        "Tim showed Billy how the visible lines cross."
        :after #("front-paper")
        :pattern "follow the blue lines with ?thing")

      (Beat "front-finish" "front-finish" billy.id
        "Billy looks at the whole drawing for a long moment. ‘That's better than the one I made up in my head,’ he says. He asks Tim whether he can show it to someone coming along the path. Tim turns the board a little toward the street, leaving the sheet face up. Tari smiles at the blue lines and the plain mat beyond them."
        "The face-up drawing was left visible for the show."
        :after #("front-lines")
        :pattern "open the whole show with ?thing")

      (Beat "fold-choice" "fold-choice" tim.id
        "‘Let's leave something to find,’ you say. Tim's smile is quick. He wants someone to see the short blue lines first and then discover where they continue. Billy agrees to look without lifting the fold until Tim invites him. The paper has not moved: its plain back is still up on the back place, with the drawing underneath."
        "The fold show was chosen without moving the sheet."
        :after #("show-talk")
        :group "show-choice"
        :pattern "choose the hidden lines with ?thing")

      (Beat "fold-front" "fold-front" sheet
        "You turn the paper blue side up and set it on the front place. Tim checks the direction of the crease. ‘Fold this edge over that way,’ he says, showing you with his hands but not touching the sheet. Billy watches the long arc run across the middle. Tari keeps the board steady, and the sheet lies open for a moment."
        "The sheet was turned face up before folding."
        :after #("fold-choice")
        :reveal #(#(sheet front-place))
        :pattern "prepare the drawn side of ?thing")

      (Beat "fold-paper" "fold-paper" sheet
        "You fold the edge along the old crease and move the sheet onto the fold place. Part of the drawing is covered; the ends of the blue arcs still show. Tim points at one end. ‘Someone can follow that and guess where it goes.’ Billy tries with his finger in the air. Tari asks him to keep his guess until Tim is ready."
        "The sheet was folded, hiding part of the drawing."
        :after #("fold-front")
        :reveal #(#(sheet folded-place))
        :pattern "fold ?thing along the crease")

      (Beat "fold-finish" "fold-finish" billy.id
        "Billy bends close to the folded sheet. ‘I think this line goes right across,’ he says. Tim lets him finish, then asks him to wait before opening it. ‘That's the show. Someone gets to wonder first.’ Billy laughs and steps back. The sheet stays folded on the board, with a little blue showing and the rest waiting under the paper."
        "The folded drawing was left partly hidden for the show."
        :after #("fold-paper")
        :pattern "open the hidden line show with ?thing")

      (Beat "tim-blue" "tim-blue" tim.id
        "‘I wanted blue lines that could cross without all looking the same,’ Tim says. He draws a small arc in the air, then a longer one over it. ‘I didn't use the mat as a pattern. I just like that blue is near the door, too.’ His voice is quiet, but he keeps his hand up until Billy has followed both lines."
        "Tim explained why he drew the blue arcs."
        :after #("hear-tim")
        :pattern "ask ?thing about his blue lines")

      (Beat "tari-mat" "tari-mat" tari.id
        "Tari glances toward her doorway. ‘The mat is coir, and the gray is around its edge. The face is plain.’ She rubs her thumb against her own sleeve to show the rough feel she means. ‘It's for wiping boots, not for holding a picture.’ The mat remains at the door while the neighbors work with the paper outside."
        "Tari described the mat and its use."
        :pattern "ask ?thing about the mat")

      (Beat "billy-memory" "billy-memory" billy.id
        "Billy tips his head toward Tim. ‘I remembered blue by the door, and I was too quick with the rest. A builder should know the difference between looking and saying what he expects to see.’ His voice is light rather than cross. ‘Tim, next time I get ahead of you, you can stop me sooner.’ Tim says, ‘I tried!’"
        "Billy acknowledged that he had guessed too quickly."
        :after #("tim-corrects")
        :pattern "ask ?thing about his guess")

      (Beat "tim-fold" "tim-fold" tim.id
        "Tim holds his palms together, then opens them like the sides of a book. ‘A fold puts one bit over another. It doesn't have to change the drawing underneath.’ He leaves his hands open for Billy to see. ‘A turn puts the other side up instead.’ Billy tries the two movements himself, slowly enough that Tim can see which is which."
        "Tim explained the difference between a fold and a turn."
        :after #("read-back")
        :pattern "ask ?thing about folds and turns")

      (Beat "tari-show" "tari-show" tari.id
        "Tari says she likes a show that gives someone time to look. ‘At the kiln I look at shapes from more than one side. Here Tim has given us two sides of a sheet, and a fold as well.’ She smiles at him. ‘You can tell us when to look and when to wait. You don't have to make the paper into anything else.’"
        "Tari described what she likes about Tim's show."
        :after #("show-talk")
        :pattern "ask ?thing about looking")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {tari.id road.id billy.id road.id tim.id road.id}
    :props {mat.id road.id
            sheet folded-place
            folded-place road.id
            front-place road.id
            back-place road.id}
    :local {sheet (Entity "feature" "the pattern sheet" #("pattern sheet" "sheet" "paper")
                    "A sheet of paper with a crease and blue arcs drawn on one side.")
            folded-place (Entity "feature" "the fold place" #("fold place")
                           "A place on the little board for the folded sheet.")
            front-place (Entity "feature" "the front place" #("front place")
                          "A place on the little board for the sheet with its drawing face up.")
            back-place (Entity "feature" "the back place" #("back place")
                         "A place on the little board for the sheet with its plain back up.")}
    :details {road.id "Dove Street curves past the houses. The public path is paved; a little board stands near the view of Tari's door."
              home.id "Tari's home stands beyond its front path."
              mat.id "The blue coir doormat has gray trim and a plain face. It rests on the floor at 29 Dove Street, visible from the public path."
              tari.id "Tari speaks softly and watches the paper with a quick smile."
              billy.id "Billy bends carefully to look, ready with a guess."
              tim.id "Tim has a quiet voice and a quick smile."}
    :aliases {tari.id #("tari")
              billy.id #("billy")
              tim.id #("tim")
              mat.id #("doormat" "mat")}
    :fixtures [mat.id sheet folded-place front-place back-place]
    :open-holders {folded-place "on" front-place "on" back-place "on"}
    :answers {"where is the pattern sheet" sheet-place
              "where are the blue arcs" arc-state
              "what did billy think" billy-thought
              "what did tim notice" tim-notice
              "what is the show plan" show-plan
              "where is the doormat" mat-place}
    :village v))

(setv common
  #("listen to tim about the fold"
    "hear billy guess about the arcs"
    "compare doormat with the drawing"
    "invite tim to explain the lines"
    "where is the pattern sheet"
    "unfold pattern sheet on the board"
    "where is the pattern sheet"
    "turn pattern sheet to the plain side"
    "where is the pattern sheet"
    "ask tim where the blue went"
    "plan the little show with tari"))

(setv walkthroughs
  {"front-finish"
    (+ common
      #("choose the whole drawing with tari"
        "where is the pattern sheet"
        "show the face of pattern sheet"
        "where is the pattern sheet"
        "follow the blue lines with tim"
        "open the whole show with billy"))
   "fold-finish"
    (+ common
      #("choose the hidden lines with tim"
        "where is the pattern sheet"
        "prepare the drawn side of pattern sheet"
        "where is the pattern sheet"
        "fold pattern sheet along the crease"
        "where is the pattern sheet"
        "open the hidden line show with billy"))})

(setv optional-walkthroughs
  {"fold-finish"
    (+ #("ask tari about the mat"
         "listen to tim about the fold"
         "ask tim about his blue lines"
         "hear billy guess about the arcs"
         "compare doormat with the drawing"
         "invite tim to explain the lines"
         "ask billy about his guess"
         "where is the pattern sheet"
         "unfold pattern sheet on the board"
         "where is the pattern sheet"
         "turn pattern sheet to the plain side"
         "where is the pattern sheet"
         "ask tim where the blue went"
         "ask tim about folds and turns"
         "plan the little show with tari"
         "ask tari about looking")
       #("choose the hidden lines with tim"
         "where is the pattern sheet"
         "prepare the drawn side of pattern sheet"
         "where is the pattern sheet"
         "fold pattern sheet along the crease"
         "where is the pattern sheet"
         "open the hidden line show with billy"))})
