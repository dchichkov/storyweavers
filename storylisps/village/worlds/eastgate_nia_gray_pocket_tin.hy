"An oval tin and a folded pattern make a little show on Gravel Cross."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "nia-gray-pocket-tin")
      nia (v.fact "nia-gray")
      bina (v.fact "bina-gray")
      jem (v.fact "jem-nash")
      home (v.fact "eastgate-27-gravel-cross")
      road (v.fact "gravel-cross")
      sheet "tin-show-pattern-sheet"
      mat "tin-show-flat-mat"
      tray "tin-show-low-tray")

(assert (= (tin.one "owner") nia.id))
(assert (and (tin.allowed? "shift" nia.id)
             (tin.allowed? "lend" nia.id)
             (= (tin.attribute "base") "tin")
             (= (tin.attribute "shape") "oval")
             (= (tin.attribute "loan") "ask")))
(assert (and (= (get nia.fields "pronouns") "she")
             (= (get bina.fields "pronouns") "she")
             (= (get jem.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (tin.one "kept-at") home.id)
             (= (get tin.fields "slot") "shelf")))
(assert (and (= (road.attribute "access") "open")
             (in home.id (road.targets "buildings"))
             (in bina.id (jem.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("nia-gray-pocket-tin" "nia-gray" "bina-gray"
                     "jem-nash" "eastgate-27-gravel-cross" "gravel-cross"))

(defn paper-face [w]
  (cond
    (in "peek" w.story)
      "The paper is folded on the tray, with one red star showing at the opened corner."
    (in "fold-for-show" w.story)
      "The paper is folded on the tray. Blue dots show, but the red stars are hidden."
    (in "open-fold" w.story)
      "The paper is open, with blue dots and red stars on the same side."
    (in "turn-paper" w.story)
      "The folded paper has its blank back on top."
    True
      "The folded paper shows blue dots; its red stars are hidden."))

(defn paper-place [w]
  (+ (at-item w sheet) " " (paper-face w)))

(defn tin-place [w]
  (at-item w tin.id))

(defn show-plan [w]
  (cond
    (in "fold-end" w.story)
      "Nia's folded show has one star that peeps out; the other stars are still a surprise."
    (in "flat-end" w.story)
      "Nia's open show leaves the dots and stars visible together."
    (in "choose-fold" w.story)
      "Nia chose a folded show with a star showing at the corner."
    (in "choose-flat" w.story)
      "Nia chose to show the whole pattern open."
    (in "compare-plans" w.story)
      "Nia is deciding between an open pattern and a folded surprise."
    True
      "Nia hasn't chosen how to show the pattern."))

(defn bina-guess [w]
  (cond
    (in "open-fold" w.story)
      "Bina thought the stars were gone. Opening the fold showed they were still on the paper."
    (in "guess" w.story)
      "Bina thinks the stars may be gone, but the fold hasn't been opened yet."
    True
      "Bina hasn't made her guess about the missing stars."))

(defn tin-plan [w]
  (cond
    (in "weight-tray" w.story)
      "Nia moved her tin to the tray beside the folded paper."
    (in "pin-flat" w.story)
      "Nia placed her tin on the open paper to hold it flat."
    (in "offer-tin" w.story)
      "Nia set her tin on the mat; she hasn't used it to hold the show yet."
    (in "tin-intent" w.story)
      "Nia offered to use her own tin, but she still has it in her hand."
    True
      "Nia has her tin. She hasn't offered to use it for the show."))

(defn audience-state [w]
  (cond
    (in "fold-end" w.story)
      "Jem has watched the folded show, with one star showing."
    (in "flat-end" w.story)
      "Jem has watched the open pattern."
    (in "invite" w.story)
      "Jem is ready to watch; the show hasn't finished."
    True
      "Jem is nearby, but hasn't been invited to watch the show yet."))

(setv story-type
  (connected-story
    "Nia's Star Behind the Fold"
    road.id
    "A little sheet slides across the mat on Gravel Cross. Nia catches its edge, but her red stars have disappeared: only blue dots show on the folded paper. She has brought her oval pocket tin from its shelf at home. Bina crouches beside the mat, and their neighbor Jem stops to see what the three of you can make of the missing pattern."
    "Find the stars and help Nia make a little show for Jem."
    {"flat-end" #("open-pattern" "The open pattern stays on the mat, held by Nia's tin.")
     "fold-end" #("folded-surprise" "The folded pattern stays on the tray, with one star showing.")}

    #((Beat "notice" "notice-stars" nia.id
        "Nia holds the edge of the paper with one finger. ‘There were red stars with the blue dots. I folded it, and now I can't see a single one.’ She looks at the tin in her other hand, then at you. ‘I wanted Jem to see the whole pattern. Please help me find out what happened before I start again.’"
        "Nia asked for help finding the stars."
        :pattern "ask ?thing about the stars")

      (Beat "guess" "guess-pattern" bina.id
        "Bina bends close, her curls falling forward. The painter studies the blue dots and the blank edge of the fold. ‘Perhaps the stars were on another piece, and it blew away,’ she says. Nia shakes her head, then stops. ‘I think they were here. But I can't see them either.’ Jem watches the empty pavement for a moment."
        "Bina guessed that a piece with the stars had blown away."
        :after #("notice")
        :pattern "guess the missing pattern with ?thing")

      (Beat "turn-paper" "turn-pattern" nia.id
        "You ask Nia to turn the folded paper. She lifts one edge and turns the whole piece over on the mat. The back is plain. Bina reaches toward it, then lets Nia keep hold of the corner. ‘No stars there,’ Jem says. The blue dots are out of sight too, although the paper itself has not left the mat."
        "Nia turned the folded paper blank side up."
        :after #("guess")
        :pattern "turn the paper with ?thing")

      (Beat "open-fold" "open-pattern-fold" nia.id
        "Nia works a fingertip under the fold and opens the paper on the mat. Red stars appear beside the blue dots, all on the same sheet. ‘Oh!’ Bina laughs quietly. ‘I sent us looking for a piece that wasn't missing.’ Nia smooths the crease with her palm. Jem leans in, and the tin gives a small clink in Nia's hand."
        "Nia opened the fold and found the stars."
        :after #("turn-paper")
        :pattern "open the fold with ?thing")

      (Beat "tin-intent" "discuss-pocket-tin" nia.id
        "Nia holds up her pocket tin. It is a light, tan oval, plain on both sides, with a round edge and a seam. ‘I keep it on my shelf at home,’ she says. ‘I brought it out today. I could use it to hold the paper, if you like.’ She keeps it in her hand while you consider the idea."
        "Nia offered to use her own pocket tin."
        :after #("open-fold")
        :pattern "ask ?thing about her tin")

      (Beat "offer-tin" "settle-pocket-tin" nia.id
        "At your suggestion, Nia sets her tin on the mat beside the open paper. Its flat base rests without rocking. She does not put it on the pattern yet. ‘You can point where you think it should go,’ she says. ‘I'll move it.’ Bina gives the paper a little room, and Jem steps to the other side of the mat."
        "Nia placed her tin beside the paper."
        :after #("tin-intent")
        :reveal #(#(tin.id mat))
        :pattern "set the tin beside the paper with ?thing")

      (Beat "invite" "invite-watcher" jem.id
        "You invite Jem to be the first person to watch. ‘I'd be glad to,’ they say, settling on their heels. ‘At the shop I like a surprise, but I also like a good look at what's on offer.’ Nia grins. Bina points to the crease without touching it. ‘The fold hid the stars once. Perhaps that can be part of the show.’"
        "Jem agreed to watch Nia's show."
        :after #("offer-tin")
        :pattern "invite ?thing to watch")

      (Beat "compare-plans" "compare-shows" nia.id
        "Nia considers the open paper. ‘I can leave it flat so Jem sees every dot and star at once. My tin can hold one edge.’ She touches the crease. ‘Or I can fold it again and let one star peep out. Jem can wait for the others.’ Bina likes the clear pattern; Jem looks surprised at the word ‘wait.’"
        "Nia described an open show and a folded surprise."
        :after #("invite")
        :pattern "compare the show plans with ?thing")

      (Beat "choose-flat" "choose-open-show" nia.id
        "‘Let's show it all,’ Nia says. She spreads her fingers above the pattern without moving the paper. ‘I want Jem to see how the rows go together, not have to guess.’ Bina smiles at the neat red and blue rows. The tin remains beside the sheet for now. Nia asks you to point to an edge where it will not cover a star."
        "Nia chose the open show."
        :after #("compare-plans")
        :group "show-choice"
        :pattern "choose the open show with ?thing")

      (Beat "pin-flat" "weight-open-pattern" nia.id
        "You point to a clear corner. Nia lifts her tin from the mat and sets it on that corner of the open paper. The rounded edge holds the sheet without covering a dot or a star. A small breeze lifts the opposite edge, then lets it settle. ‘There,’ Nia says. ‘The whole pattern can stay in sight while Jem looks.’"
        "Nia used her tin to hold the open sheet."
        :after #("choose-flat")
        :reveal #(#(tin.id sheet))
        :pattern "weight the open paper with ?thing")

      (Beat "flat-practice" "practice-open-show" bina.id
        "Bina tries being the first watcher. She follows one row with her finger in the air, never touching the paper. ‘Blue, red, blue, red. I can see where each row begins.’ Nia points out a star at the far end that Bina nearly missed. Jem waits with a smile. ‘I'm ready when your first watcher has finished,’ they say."
        "Bina practiced looking at the complete pattern."
        :after #("pin-flat")
        :pattern "practice the open show with ?thing")

      (Beat "flat-end" "finish-open-show" jem.id
        "Jem bends over the mat and follows the rows as Bina did. ‘The little star at the end makes the last row different,’ they say. Nia laughs. ‘You found it before I could point!’ The paper stays open under the tin, with every star and dot visible. Bina moves aside so Jem can take one more look."
        "Jem watched the open pattern."
        :after #("flat-practice")
        :pattern "show the open pattern to ?thing")

      (Beat "choose-fold" "choose-folded-show" nia.id
        "‘Let's make Jem wait for a star,’ Nia says. She points to the old crease, but leaves the paper open. ‘It looked worse when the stars went away. Now I think that could be the best part.’ Jem puts a hand over their eyes for a moment. Bina laughs. The tin is still beside the sheet, not holding it."
        "Nia chose the folded show."
        :after #("compare-plans")
        :group "show-choice"
        :pattern "choose the folded show with ?thing")

      (Beat "fold-for-show" "fold-pattern-again" nia.id
        "Nia folds the paper along the old crease and lifts it onto the low tray. Blue dots remain on top; the red stars disappear inside. She presses the fold gently, then lets go. The tin is still on the mat. ‘It really does look as if they're gone,’ Jem says. ‘This time I know better, and I still want to see.’"
        "Nia folded the sheet and moved it onto the tray."
        :after #("choose-fold")
        :reveal #(#(sheet tray))
        :pattern "fold the pattern again with ?thing")

      (Beat "weight-tray" "steady-folded-show" nia.id
        "You point to the clear end of the tray. Nia carries her tin across from the mat and sets it beside the folded paper. The tray stays steady when she lifts the paper's corner. ‘The tin isn't hiding a star,’ she says. ‘It's keeping the tray from sliding while I make one appear.’ Jem draws closer to watch her hand."
        "Nia set her tin on the tray beside the folded sheet."
        :after #("fold-for-show")
        :reveal #(#(tin.id tray))
        :pattern "steady the tray with ?thing")

      (Beat "peek" "open-star-corner" nia.id
        "Nia lifts one corner of the fold just enough for a red point to show. She leaves the rest of the paper folded. Jem puts their face close to the tray. ‘One star!’ they say. ‘Are there more?’ Nia presses the other corner with a finger and smiles. ‘You'll have to wait a little. That is the show.’"
        "Nia opened one corner to show a single star."
        :after #("weight-tray")
        :pattern "open a star corner with ?thing")

      (Beat "fold-end" "finish-folded-show" jem.id
        "Jem points to the red point at the fold. ‘I thought the empty side was the end. Now it's the beginning.’ Nia keeps the corner open and the other stars hidden. Bina asks to be the next watcher, and Jem moves aside with a small bow. The folded paper and Nia's tin remain beside each other on the tray."
        "Jem watched the folded surprise."
        :after #("peek")
        :pattern "show the star corner to ?thing")

      (Beat "trace" "trace-tin-edge" tin.id
        "You follow the oval edge of Nia's tin with a finger, without making a mark on it. One end curves into the other; there is no point to catch your hand. Nia follows your finger with her eyes. ‘It has a seam, but no picture,’ she says. ‘The paper has enough pictures for both of them today.’"
        "You followed the plain oval edge of the tin."
        :after #("offer-tin")
        :pattern "trace ?thing with a finger")

      (Beat "blank-side" "recall-blank-side" bina.id
        "‘When Nia turned the folded paper, I saw the blank back,’ Bina says. ‘I thought that made my guess more likely. Then she opened the fold and there were the stars.’ She smiles at Nia. ‘I was ready to search the road instead of asking what was inside the fold. You were right to want another look.’"
        "Bina recalled her mistaken guess and the opened fold."
        :after #("open-fold")
        :pattern "ask ?thing about the blank side")

      (Beat "audience" "ask-watcher" jem.id
        "Jem rocks back on their heels. ‘A show can give me everything at once, or let me wait for a bit,’ they say. ‘I'm happy with either. If there's a surprise, don't tell me where every star is before I get a chance to look.’ Nia makes a small bow. ‘I'll try not to tell you too much.’"
        "Jem explained what they enjoy as a watcher."
        :after #("invite")
        :pattern "ask ?thing about watching")

      (Beat "shelf" "ask-shelf" nia.id
        "‘My tin has a place on the shelf at home,’ Nia says. ‘I brought it out myself. It's good for keeping little things, and today its flat bottom is useful too.’ She draws an oval in the air with one finger. ‘I like that it fits my hand. It doesn't need a picture on the outside for me to know it.’"
        "Nia described where she keeps her tin."
        :after #("tin-intent")
        :pattern "ask ?thing about the shelf"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {nia.id road.id bina.id road.id jem.id road.id}
    :props {tin.id nia.id sheet mat mat road.id tray road.id}
    :local {sheet (Entity "feature" "the pattern sheet" #("paper" "sheet" "pattern sheet")
                          "Nia's sheet has a crease across it. Ask what can be seen to check the pattern now.")
            mat (Entity "feature" "the flat mat" #("mat" "flat mat")
                        "A small flat mat beside the public path.")
            tray (Entity "feature" "the low tray" #("tray" "low tray")
                         "A low tray beside the mat, with room for the sheet and tin.")}
    :fixtures [tin.id sheet mat tray]
    :open-holders {mat "on" tray "on" sheet "on"}
    :aliases {nia.id #("nia") bina.id #("bina") jem.id #("jem")
              tin.id #("tin" "pocket tin")}
    :answers {"where is the paper" paper-place
              "where is nias tin" tin-place
              "what can we see" paper-face
              "what is the plan" show-plan
              "what did bina think" bina-guess
              "what is nia doing with the tin" tin-plan
              "is jem ready to watch" audience-state}
    :village v))

(setv common
  #("ask nia about the stars"
    "guess the missing pattern with bina"
    "where is the paper"
    "turn the paper with nia"
    "where is the paper"
    "open the fold with nia"
    "where is the paper"
    "ask nia about her tin"
    "where is nias tin"
    "set the tin beside the paper with nia"
    "where is nias tin"
    "invite jem to watch"
    "compare the show plans with nia"))

(setv flat-route
  #("choose the open show with nia"
    "what is the plan"
    "where is nias tin"
    "weight the open paper with nia"
    "where is nias tin"
    "practice the open show with bina"
    "show the open pattern to jem"))

(setv fold-route
  #("choose the folded show with nia"
    "what is the plan"
    "where is the paper"
    "fold the pattern again with nia"
    "where is the paper"
    "where is nias tin"
    "steady the tray with nia"
    "where is nias tin"
    "where is the paper"
    "open a star corner with nia"
    "where is the paper"
    "show the star corner to jem"))

(setv walkthroughs
  {"flat-end" (+ common flat-route)
   "fold-end" (+ common fold-route)})

(setv optional-walkthroughs
  {"flat-end" (+ common
                 #("trace tin with a finger"
                   "ask bina about the blank side"
                   "ask jem about watching"
                   "ask nia about the shelf")
                 flat-route)
   "fold-end" (+ common
                 #("ask nia about the shelf"
                   "ask jem about watching"
                   "trace tin with a finger"
                   "ask bina about the blank side")
                 fold-route)})
