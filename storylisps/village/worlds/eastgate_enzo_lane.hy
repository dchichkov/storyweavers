"An announcement waits while Faris decides who needs to hear it."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      enzo (v.fact "enzo-lane")
      ciro (v.fact "ciro-lane")
      faris (v.fact "faris-moss")
      reem (v.fact "reem-moss")
      street (v.fact "market-walk")
      shed (v.fact "market-repair-shed")
      draft "enzo-paper-draft"
      notice "enzo-paper-notice"
      bird "enzo-paper-bird"
      board "enzo-paper-board"
      tray "enzo-paper-tray")

(assert (= (get enzo.fields "role") "engineer"))
(assert (and (= (get enzo.fields "pronouns") "he")
             (= (get ciro.fields "pronouns") "he")
             (= (get faris.fields "pronouns") "he")
             (= (get reem.fields "pronouns") "she")))
(assert (and (in ciro.id (enzo.targets "child"))
             (in reem.id (faris.targets "parent"))
             (< (get faris.fields "age") (get ciro.fields "age"))))
(assert (and (= (street.attribute "access") "open")
             (in "east-avenue" (street.targets "joins"))
             (in street.id (shed.targets "street"))))
(assert (and (= (get shed.fields "access") "staff")
             (shed.allowed? "manage" enzo.id)))

(setv entry-room street.id
      anchor-facts #("enzo-lane" "ciro-lane" "faris-moss" "reem-moss"
                     "market-walk" "market-repair-shed"))

(defn draft-place [w]
  (at-item w draft))

(defn bird-place [w]
  (at-item w bird))

(defn notice-place [w]
  (at-item w notice))

(defn board-state [w]
  (cond
    (in "post-notice" w.story)
      "The board holds the notice asking for help with folded paper."
    (and (in "raise-draft" w.story) (not (in "turn-draft" w.story)))
      "Enzo's draft is on the board, with its writing showing."
    True "There is no paper on the board."))

(defn correction-state [w]
  (cond
    (in "faris-corrects" w.story)
      "Faris pointed out that Enzo's draft named the surprise and its receiver. He asked to keep that part from a public notice."
    (in "raise-draft" w.story)
      "The draft is showing. Faris has not yet said what is wrong with the words."
    True "Faris has not yet seen the words Enzo plans to display."))

(defn choice-state [w]
  (cond
    (in "choose-public" w.story)
      "Faris chose a public request that does not name his surprise."
    (in "choose-private" w.story)
      "Faris chose to ask Ciro directly, without a public request."
    True "Faris has not chosen how to ask for help."))

(setv story-type
  (connected-story
    "Faris and the Words Facing Out"
    street.id
    "On Market Walk, Enzo lifts a sheet toward a small board. Faris makes a sudden grab for the air. ‘Wait! I haven't seen what you wrote!’ Ciro is beside him, holding a blank sheet. Faris keeps a folded paper bird close to his coat. Enzo wants to find help with it before Faris's mother, Reem, comes along."
    "Help Faris decide who needs to hear about the folded paper, then put his choice into action."
    {"public-end" #("a-request-on-the-board"
                    "The short request stays on the board. Faris can come back for the bird on the tray.")
     "private-end" #("a-request-between-friends"
                     "The board stays empty. Faris holds his bird and can take it to Reem when he is ready.")}
    #(
      (Beat "greet-enzo" "greet-enzo" enzo.id
        "Enzo stops with the sheet just short of the board. ‘I thought a notice would bring us a helper,’ he says, in a bright voice that goes a little quiet. ‘The bird won't stand up. I can mend things, but I don't know much about folding paper.’ Faris keeps the bird against his coat. Ciro watches the sheet, not the bird."
        "Enzo wants a helper for the paper bird."
        :pattern "greet ?thing by the board")

      (Beat "raise-draft" "raise-draft" enzo.id
        "You hold the board steady while Enzo sets his sheet against it, writing outward. ‘There. Can you read it?’ The words say that Faris has a paper bird for Reem and needs help making it stand. Enzo smiles at the clear writing. Faris's hand darts up again. From here, anyone passing could read the sheet."
        "Enzo displayed the draft with the private words showing."
        :after #("greet-enzo")
        :reveal #(#(draft board))
        :pattern "raise the draft with ?thing")

      (Beat "faris-corrects" "faris-corrects" faris.id
        "‘That's for Mum!’ Faris says. ‘If she reads it, she'll know what it is before I give it to her.’ Enzo's smile drops. He had meant to ask for help, not give away the surprise. ‘You're right,’ he says. Faris points at the sheet. ‘Can we turn it over? She might come past here.’"
        "Faris corrected Enzo about the surprise in the draft."
        :after #("raise-draft")
        :pattern "hear the correction from ?thing")

      (Beat "turn-draft" "turn-draft" draft
        "You lift the draft from the board and turn it writing down on the tray. The edge of the sheet curls up, so Ciro smooths it with one finger. The board is bare again. Enzo lets out a breath. ‘I saw a way to ask everyone,’ he says. ‘I didn't stop to ask what everyone needed to know.’"
        "The draft is on the tray with its writing down."
        :after #("faris-corrects")
        :reveal #(#(draft tray))
        :pattern "turn ?thing onto the tray")

      (Beat "hear-faris" "hear-faris" faris.id
        "Faris opens his hands just enough to show you a paper wing, then closes them around it again. ‘It keeps falling on its nose,’ he says. ‘Mum likes birds. I want to give her one that can stand beside her.’ He wants help with the fold, but he wants to be the one who tells Reem about the bird."
        "Faris wants folding help without losing his surprise."
        :after #("turn-draft")
        :pattern "hear the bird problem from ?thing")

      (Beat "compare-plans" "compare-plans" ciro.id
        "Ciro holds up his blank sheet. ‘We could ask for help with folded paper and leave the bird out of it,’ he says. ‘Or Faris could ask me. I can try a fold, although it might take me a little time.’ Enzo looks at Faris instead of the board. Faris studies Ciro's fingers, then the empty space on the board."
        "Ciro offered a quiet public request or his own help."
        :after #("hear-faris")
        :pattern "compare the two plans with ?thing")

      (Beat "choose-public" "choose-public" faris.id
        "Faris points at the blank sheet. ‘Ask about folded paper. Don't put Mum's name on it, or say it's a bird.’ He likes the idea that someone passing might know a good fold. Ciro is ready to write, but he has not written anything yet. The board remains empty; the first draft remains on the tray."
        "Faris chose a public request without the surprise."
        :after #("compare-plans")
        :group "help-choice"
        :pattern "choose a public request with ?thing")

      (Beat "write-notice" "write-notice" ciro.id
        "Ciro writes slowly: ‘Help with folded paper? Please ask Faris.’ He places the new sheet on the tray, clear of the turned draft. Faris reads the words aloud under his breath. ‘That doesn't say what I'm making,’ he says. Enzo nods, but leaves the new sheet where Ciro put it. It is not on the board yet."
        "Ciro wrote the short request and placed it on the tray."
        :after #("choose-public")
        :reveal #(#(notice tray))
        :pattern "write the short request with ?thing")

      (Beat "post-notice" "post-notice" ciro.id
        "You lift the new sheet from the tray and set it on the board. Ciro holds one corner while you smooth the other. The words face the street, and there is room to read them without seeing the draft on the tray. Faris tries saying the request as if he were a passerby. ‘I think I'd understand that,’ he says."
        "The public request is on the board."
        :after #("write-notice")
        :reveal #(#(notice board))
        :pattern "post the notice with ?thing")

      (Beat "public-fold" "public-fold" enzo.id
        "While they wait, Faris lets Enzo see the bird. Enzo sets it on the tray and eases the bottom fold open with a fingertip. It rocks, then stands. ‘I nearly pressed the wings flat,’ he says. Ciro points out that the wider bottom did the work. Faris leans close to check the wings and leaves the bird on the tray."
        "Enzo opened the bottom fold; the bird stands on the tray."
        :after #("post-notice")
        :reveal #(#(bird tray))
        :pattern "try the standing fold with ?thing")

      (Beat "public-end" "public-end" faris.id
        "Faris takes the turned draft from the tray and folds it into his hand. He leaves the bird standing while he steps back to read the new notice once more. ‘If someone knows a better fold, they can tell me,’ he says. Enzo moves beside the board, careful not to cover the short request with his coat."
        "Faris holds the draft; the bird stands on the tray."
        :after #("public-fold")
        :reveal #(#(draft faris.id))
        :pattern "finish the public request with ?thing")

      (Beat "choose-private" "choose-private" faris.id
        "Faris turns to Ciro. ‘I'd rather ask you. Then I don't have to tell the whole street anything.’ Ciro gives a small nod and puts his blank sheet under his arm. Faris still holds the bird; he has not handed it over. Enzo leaves the board empty and waits to see whether Ciro wants a hand."
        "Faris chose to ask Ciro directly."
        :after #("compare-plans")
        :group "help-choice"
        :pattern "choose a quiet request with ?thing")

      (Beat "private-ask" "private-ask" faris.id
        "Faris speaks to Ciro rather than the street. ‘Can you make the bottom wide enough to stand? Please don't change the wings.’ Ciro bends his head to hear, then repeats the part about the wings. Enzo starts to offer a tool, catches himself and asks, ‘Would a finger do?’ Ciro smiles. ‘Let's try that first.’"
        "Faris asked Ciro for a wide bottom and unchanged wings."
        :after #("choose-private")
        :pattern "make the quiet request with ?thing")

      (Beat "lend-bird" "lend-bird" faris.id
        "Faris opens his hands and passes the bird to Ciro. The paper gives a soft rustle against Ciro's sleeve as he cups it. ‘The point keeps tipping,’ Faris says, showing him with a finger but not taking it back. Ciro moves away from the board's edge so he has room for both hands. Enzo watches from beside the tray."
        "Faris lent the bird to Ciro."
        :after #("private-ask")
        :reveal #(#(bird ciro.id))
        :pattern "lend the bird through ?thing")

      (Beat "private-fold" "private-fold" ciro.id
        "Ciro works the bottom fold open between his fingers. One side goes too far and the bird leans. ‘Oh. That isn't right,’ he says. He eases it back and shows Faris the wider base, his hands curved around the bird. Faris checks both wings. ‘Those are still mine,’ he says, and Ciro laughs. Ciro keeps holding the bird."
        "Ciro adjusted the base while keeping the bird in his hands."
        :after #("lend-bird")
        :pattern "shape the bottom with ?thing")

      (Beat "private-end" "private-end" ciro.id
        "Ciro gives the bird back to Faris, who cups it beside the folded draft Enzo passes him from the tray. Faris tries a step without squeezing the wings. ‘I'll show Mum when I see her,’ he says. Ciro keeps his blank sheet under his arm. Enzo looks at the bare board and leaves it that way."
        "Faris holds the bird and draft; the board remains empty."
        :after #("private-fold")
        :reveal #(#(bird faris.id) #(draft faris.id))
        :pattern "finish the quiet request with ?thing")

      (Beat "enzo-mistake" "enzo-mistake" enzo.id
        "Enzo rubs a thumb along the board's edge. ‘I wrote what I knew so a helper would understand at once. I didn't think about Reem reading it.’ He glances at Faris. ‘You caught something I missed.’ His voice is bright again, but he does not reach for a sheet. ‘Next time I'll ask you to read my words first.’"
        "Enzo explained how he made the mistake."
        :after #("faris-corrects")
        :pattern "ask ?thing about the mistake")

      (Beat "faris-surprise" "faris-surprise" faris.id
        "‘I made it for Mum myself,’ Faris says. ‘The wings were the hard part. I want her to see those before anybody tells her what they are.’ He presses two fingers together to show how he made a sharp fold. ‘I don't mind asking for help. I just want to give it to her myself.’"
        "Faris explained what he wants Reem to see."
        :after #("hear-faris")
        :pattern "ask ?thing about the surprise")

      (Beat "ciro-fold" "ciro-fold" ciro.id
        "Ciro holds his hands at an angle. ‘A fold can look straight from the top and still tip underneath,’ he says. He moves his fingers apart to show a wider base. ‘I'd start at the bottom, not the wings. If I pressed the whole thing flat, it might stand, but it wouldn't look much like a bird.’"
        "Ciro described a way to work on the base."
        :after #("compare-plans")
        :pattern "ask ?thing about folding")

      (Beat "notice-words" "notice-words" ciro.id
        "Ciro repeats the words he wrote: ‘Help with folded paper? Please ask Faris.’ He taps each word in the air as he says it. ‘It doesn't promise what kind of help, and it doesn't name who the paper is for. Faris can decide what else to say to anyone who asks.’ He lets his hand fall and waits."
        "Ciro explained the words of the short request."
        :after #("write-notice")
        :pattern "ask ?thing about the wording")

      (Beat "shed-work" "shed-work" enzo.id
        "Enzo nods toward the repair shed. ‘I work there. Usually someone brings me a thing and tells me what it needs to do.’ He looks at Faris. ‘Today I tried to do the asking for him. That wasn't quite the same job.’ He lifts one hand as if to reach for a tool, then lets it fall."
        "Enzo compared his repair work with asking for Faris."
        :after #("greet-enzo")
        :pattern "ask ?thing about repair work")

      (Beat "faris-saw" "faris-saw" faris.id
        "Faris points toward the board. ‘I saw Mum's name when Enzo held the paper up. Then I saw the word bird.’ He shakes his head. ‘I didn't read all of it at first. Those two words were enough.’ He is pleased that Enzo listened. ‘I can read quickly when it's something I don't want Mum to see!’"
        "Faris described the words he saw on the raised draft."
        :after #("faris-corrects")
        :pattern "ask ?thing what he saw")
      )

    :rooms [street.id shed.id]
    :closed [shed.id]
    :cast {enzo.id street.id ciro.id street.id faris.id street.id}
    :props {draft enzo.id notice None bird faris.id board street.id tray street.id}
    :local {
      draft (Entity "feature" "the draft" #("draft")
              "A sheet with writing on one side.")
      notice (Entity "feature" "the short notice" #("notice" "short notice")
               "A sheet with a short request for help with folded paper.")
      bird (Entity "feature" "the paper bird" #("bird" "paper bird")
             "A small folded paper bird with two wings.")
      board (Entity "feature" "the small board" #("board" "small board")
              "A board Enzo brought out for a message.")
      tray (Entity "feature" "the paper tray" #("tray" "paper tray")
             "A flat tray beside the board, with room for sheets of paper.")}
    :fixtures [draft notice bird board tray]
    :open-holders {board "on" tray "on"}
    :aliases {enzo.id #("enzo") ciro.id #("ciro") faris.id #("faris")}
    :answers {
      "where is the draft" draft-place
      "where is the paper bird" bird-place
      "where is the short notice" notice-place
      "what is on the board" board-state
      "what did faris correct" correction-state
      "what did faris choose" choice-state}
    :village v))

(setv common
  #("greet enzo by the board"
    "where is the draft"
    "raise the draft with enzo"
    "where is the draft"
    "hear the correction from faris"
    "where is the draft"
    "turn draft onto the tray"
    "where is the draft"
    "hear the bird problem from faris"
    "compare the two plans with ciro"))

(setv public-route
  #("choose a public request with faris"
    "where is the short notice"
    "write the short request with ciro"
    "where is the short notice"
    "post the notice with ciro"
    "where is the short notice"
    "where is the paper bird"
    "try the standing fold with enzo"
    "where is the paper bird"
    "where is the draft"
    "finish the public request with faris"))

(setv private-route
  #("choose a quiet request with faris"
    "make the quiet request with faris"
    "where is the paper bird"
    "lend the bird through faris"
    "where is the paper bird"
    "shape the bottom with ciro"
    "where is the paper bird"
    "where is the draft"
    "finish the quiet request with ciro"))

(setv walkthroughs
  {"public-end" (+ common public-route)
   "private-end" (+ common private-route)})

(setv optional-walkthroughs
  {"public-end"
   (+ common
      #("ask enzo about the mistake"
        "ask faris about the surprise"
        "ask ciro about folding"
        "ask enzo about repair work"
        "ask faris what he saw"
        "choose a public request with faris"
        "where is the short notice"
        "write the short request with ciro"
        "where is the short notice"
        "ask ciro about the wording"
        "post the notice with ciro"
        "where is the short notice"
        "where is the paper bird"
        "try the standing fold with enzo"
        "where is the paper bird"
        "where is the draft"
        "finish the public request with faris"))
   "private-end"
   (+ common
      #("choose a quiet request with faris"
        "make the quiet request with faris"
        "where is the paper bird"
        "lend the bird through faris"
        "where is the paper bird"
        "shape the bottom with ciro"
        "ask enzo about the mistake"
        "ask faris about the surprise"
        "ask ciro about folding"
        "ask enzo about repair work"
        "ask faris what he saw"
        "where is the paper bird"
        "where is the draft"
        "finish the quiet request with ciro"))})
