"An arrow meant for Pavel finds Bryn instead."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "pavel-cruz-notebook")
      pavel (v.fact "pavel-cruz")
      bea (v.fact "bea-cruz")
      bryn (v.fact "bryn-lake")
      home (v.fact "northmere-21-northmere-lane")
      greenhouse (v.fact "northmere-greenhouse")
      lane (v.fact "northmere-lane")
      turn (v.fact "mirror-turn")
      arrow "cruz-arrow-arrow"
      crate "cruz-arrow-crate"
      garden "cruz-arrow-garden"
      patch "cruz-arrow-patch")

(assert (and (= (notebook.one "owner") pavel.id)
             (notebook.allowed? "shift" pavel.id)
             (notebook.allowed? "lend" pavel.id)))
(assert (and (= (notebook.attribute "base") "paper")
             (= (notebook.attribute "hue") "green")
             (= (notebook.one "kept-at") home.id)))
(assert (and (= (get pavel.fields "pronouns") "he")
             (= (get bea.fields "pronouns") "she")
             (= (get bryn.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (get greenhouse.fields "access") "staff")
             (= (home.one "street") lane.id)))
(assert (and (= (lane.attribute "access") "open")
             (in turn.id (lane.targets "joins"))
             (in greenhouse.id (pavel.targets "works-at"))))

(setv entry-room lane.id
      anchor-facts #("pavel-cruz-notebook" "pavel-cruz" "bea-cruz"
                     "bryn-lake" "northmere-21-northmere-lane"
                     "northmere-greenhouse" "northmere-lane" "mirror-turn"))

(defn notebook-place [w]
  (at-item w notebook.id))

(defn garden-place [w]
  (at-item w garden))

(defn arrow-place [w]
  (at-item w arrow))

(defn arrow-story [w]
  (cond
    (.get w.story "apologize")
    "Bea meant the arrow for Pavel. Bryn followed it first; Bea has told them she didn't mean to leave them out."
    (.get w.story "follow")
    "Bryn followed Bea's arrow and found Pavel's name underneath it. Bea has not spoken about the mistake yet."
    True
    "The arrow says a garden is ready. Bryn is about to follow it."))

(defn return-plan [w]
  (cond
    (.get w.story "gate-end")
    "Bea opened the paper garden on Pavel's notebook. The notebook is on the crate."
    (.get w.story "ground-end")
    "Bea found the paper garden on the patch. Pavel holds his notebook."
    (.get w.story "gate-open")
    "Bea has opened the paper garden on the notebook."
    (.get w.story "ground-open")
    "Bea has found the paper garden on the patch."
    (.get w.story "gate-place")
    "The folded paper garden is on the notebook. Bea hasn't opened it yet."
    (.get w.story "ground-place")
    "The paper garden is spread on the patch. Bea hasn't seen it yet."
    (.get w.story "gate-choice")
    "The choice is a garden on the notebook. The paper has not been placed there yet."
    (.get w.story "ground-choice")
    "The choice is a garden on the patch. The paper has not been moved there yet."
    (.get w.story "design")
    "Bryn has suggested a notebook gate or a garden on the ground. Neither has been chosen."
    (.get w.story "invite")
    "Bea has agreed to a return surprise. Bryn hasn't described the plan yet."
    True
    "There isn't a return plan yet."))

(defn garden-story [w]
  (cond
    (.get w.story "gate-open")
    "Bea unfolded the paper garden on the notebook. Its drawn rows and enormous seed are visible."
    (.get w.story "ground-open")
    "Bea found the spread paper garden on the patch. Its drawn rows and enormous seed are visible."
    (.get w.story "ground-place")
    "The paper is spread on the patch, with its drawing facing down for the moment."
    (.get w.story "gate-place")
    "The folded paper rests on the notebook; its drawing is still inside."
    (.get w.story "prepare")
    "Bryn put the folded paper on the crate. The drawing is inside."
    True
    "Bryn hasn't brought out the paper garden yet."))

(defn bryn-story [w]
  (cond
    (.get w.story "design")
    "Bryn saw Pavel's name under the arrow and thought of giving Bea a surprise in return. They offered two ways to use the paper garden."
    (.get w.story "apologize")
    "Bryn saw Pavel's name under the arrow. Bea has explained that it was meant for him."
    (.get w.story "follow")
    "Bryn saw Pavel's name under the arrow after following it."
    True
    "Bryn has seen the arrow, but hasn't followed it yet."))

(setv story-type
  (connected-story
    "Bryn and the Backward Garden"
    lane.id
    "A paper arrow on a crate points along Northmere Lane. It says, ‘Your garden is ready.’ Bryn takes a step toward it, with a smile. Bea opens her mouth, too late: she meant the message for Pavel. He stands nearby with his small green notebook in his hand. The paving is dry, and a soft breeze lifts the point of the arrow."
    "Find out who Bea's arrow was meant for, then help Bryn make a return surprise for her."
    {"gate-end" #("garden-on-notebook"
                   "The paper garden stays open on Pavel's notebook, on the crate. Bea bends close to its enormous seed.")
     "ground-end" #("garden-on-ground"
                     "The paper garden stays open on the patch. Pavel holds his notebook while Bea stands beside the drawn rows.")}
    #(
      (Beat "follow" "follow-arrow" bryn.id
        "Bryn follows the arrow to the far side of the crate and lifts it. On the back, in small letters, is ‘For Pavel.’ They blink, then laugh at their own quick step. ‘I thought somebody had made a garden for me. I didn't even check the name.’ Bryn holds the arrow up for Bea to see. Pavel's green notebook stays in his hand."
        "Bryn followed the arrow and found Pavel's name."
        :reveal #(#(arrow bryn.id))
        :pattern "follow the arrow with ?thing")

      (Beat "apologize" "hear-apology" bea.id
        "Bea pushes her glasses up. ‘I only wrote his name on the back. Sorry, Bryn. I wanted Dad to find the arrow and think the little seed in my picture was a real garden.’ Bryn turns the arrow over again. ‘You got me instead.’ Bea gives a quick smile, then waits to see whether they really enjoy the joke."
        "Bea explained whom she meant to surprise."
        :after #("follow")
        :pattern "hear the apology from ?thing")

      (Beat "first-idea" "suggest-hiding" pavel.id
        "You suggest hiding Pavel's notebook as a return trick. ‘Not that, please,’ he says, drawing it against his coat. ‘I brought it out because I want to make a record later. I don't want to spend the afternoon searching for it.’ His voice is warm, but he is firm. Bryn nods. ‘A surprise she can find, then, not a thing he can't.’"
        "Pavel declined to have his notebook hidden."
        :after #("apologize")
        :pattern "suggest hiding the notebook to ?thing")

      (Beat "invite" "invite-surprise" bea.id
        "You tell Bea that Bryn would like to make a surprise for her in return. She looks from Bryn to the arrow and grins. ‘All right. I won't ask what it is. But I want to be the one who finds it.’ She turns toward the lane for a moment while Bryn thinks, giving them room to make a plan."
        "Bea agreed to find a return surprise."
        :after #("first-idea")
        :pattern "invite ?thing to a return surprise")

      (Beat "design" "design-return" bryn.id
        "Bryn takes a sheet from their satchel. On it they quickly draw rows of tiny plants and one enormous seed, then fold the picture inside. ‘What if Pavel's green notebook is a garden gate? Or we could spread the garden on that clear patch and let the book be the seed.’ They tilt their head. ‘You can choose how Bea finds it.’"
        "Bryn designed two ways for Bea to find the paper garden."
        :after #("invite")
        :pattern "design the return with ?thing")

      (Beat "prepare" "prepare-garden" bryn.id
        "Bryn puts the folded paper garden on the crate. A corner lifts in the breeze, and they press it flat again. ‘The drawing is inside. Please move the paper when you've chosen; just naming a plan won't set it up.’ Pavel turns his notebook in his hand, green cover outward. Bea waits a few steps away, looking up the lane."
        "Bryn placed the folded paper garden on the crate."
        :after #("design")
        :reveal #(#(garden crate))
        :pattern "prepare the paper with ?thing")

      (Beat "arrow-detail" "ask-arrow" bea.id
        "‘I wanted Dad to follow the point, then find my little seed picture,’ Bea says. ‘I put his name underneath because I thought the front looked better without it.’ She laughs at that now. ‘Bryn saw the front first, just as I wanted. I hadn't thought about who else might read it before Dad did.’"
        "Bea explained why Pavel's name was under the arrow."
        :after #("apologize")
        :pattern "ask ?thing about the arrow")

      (Beat "book-detail" "ask-notebook" pavel.id
        "‘It's my notebook,’ Pavel says. ‘I keep it at home on the desk and use it for a record. I brought it out with me today.’ He describes the small green cover and its plain face. ‘The paper is light, so a gust can turn a page. I don't need anyone to take it away to make me laugh.’"
        "Pavel described his notebook and why he brought it."
        :after #("first-idea")
        :pattern "ask ?thing about the notebook")

      (Beat "mistake-detail" "ask-mistake" bryn.id
        "Bryn gives a little bow toward the crate. ‘I saw “your garden” and thought, that must be for me. Then I saw Pavel's name on the back.’ They smile at Bea. ‘I wasn't cross. I was surprised at how quickly I made up the rest of the message in my own head. That seemed worth a laugh too.’"
        "Bryn described their mistake without putting the blame on Bea."
        :after #("follow")
        :pattern "ask ?thing about the mistake")

      (Beat "surprise-detail" "ask-surprise" bea.id
        "Bea remembers what she asked for when Bryn offered a return surprise. ‘I wanted to find it myself,’ she says. ‘I didn't need to know what it was first.’ She taps the side of her glasses. ‘A clue is good. A clue with somebody else's name on the back is good too, but perhaps I should put the name on the front next time.’"
        "Bea explained what she wanted from the return surprise."
        :after #("invite")
        :pattern "ask ?thing about surprises")

      (Beat "work-detail" "ask-work" pavel.id
        "Pavel points along Northmere Lane. ‘I work at the greenhouse. A seed there takes more than a drawing to grow, but Bea's picture can have a seed as big as she likes.’ He holds his hands apart to show the size he means. ‘I hope Bryn makes it bigger still. I'd like to see her face when she finds it.’"
        "Pavel connected the garden joke with his work."
        :after #("first-idea")
        :pattern "ask ?thing about his work")

      (Beat "clue-detail" "ask-clue" bryn.id
        "‘The fun was in my wrong guess,’ Bryn says. ‘I don't want Bea to think she has lost anything. She knows a surprise is coming, and she gets to find it.’ They explain that the paper drawing can be used in either plan. ‘The green book can be a gate, or just a pretend seed beside a much bigger garden.’"
        "Bryn explained the clue they designed for Bea."
        :after #("design")
        :pattern "ask ?thing about the new clue")

      (Beat "gate-choice" "choose-gate" bryn.id
        "You choose Bryn's garden gate. ‘Good,’ they say. ‘The notebook can be the green gate, and the folded garden can sit on it until Bea opens the paper.’ Pavel is willing to set his notebook on the crate himself. He has not moved it yet, and Bryn's folded paper is still where they placed it."
        "The visitor chose the notebook gate; nothing moved."
        :after #("prepare")
        :group "garden-choice"
        :pattern "choose the green gate with ?thing")

      (Beat "ground-choice" "choose-ground" bryn.id
        "You choose the garden on the ground. Bryn points to the clear patch beside the crate. ‘Spread the paper there, drawing down. Pavel can hold up the green notebook as a pretend seed, and Bea can turn the garden over to see what has grown.’ Pavel likes the size of that seed. The paper is still folded on the crate."
        "The visitor chose the ground garden; nothing moved."
        :after #("prepare")
        :group "garden-choice"
        :pattern "choose the ground garden with ?thing")

      (Beat "gate-book" "set-gate" pavel.id
        "Pavel sets his notebook on the crate, plain green cover up. He smooths the cover with his palm and takes his hand away. ‘A gate with no handle,’ he says. Bryn points out that the paper can sit on top without anyone writing in the book. Pavel steps back from the crate, leaving the notebook visible there."
        "Pavel moved his notebook from his hand to the crate."
        :after #("gate-choice")
        :reveal #(#(notebook.id crate))
        :pattern "set the green gate with ?thing")

      (Beat "gate-place" "place-gate-garden" pavel.id
        "You lift Bryn's folded paper from the crate and set it on Pavel's notebook. It fits on the green cover, with one paper corner pointing toward Bea. Pavel catches that corner when the breeze lifts it, then lets it settle. ‘That looks like a gate with a very odd roof,’ he says. The garden drawing remains folded inside."
        "The visitor placed the folded paper garden on the notebook."
        :after #("gate-book")
        :reveal #(#(garden notebook.id))
        :pattern "place the paper gate with ?thing")

      (Beat "gate-open" "open-gate-garden" bea.id
        "You call Bea over and point to the green gate. She lifts the paper corner, unfolds the drawing on the notebook, and finds the enormous seed among the tiny rows. ‘That seed would need the whole lane!’ she says. Bryn makes a low, proud sound. The paper stays open on the notebook, and Pavel watches Bea trace one row with a finger."
        "Bea opened the paper garden on the notebook."
        :after #("gate-place")
        :pattern "show the green gate to ?thing")

      (Beat "gate-end" "finish-gate" bryn.id
        "Bryn asks Bea what she would plant beside a seed that size. ‘A smaller seed, so it has a friend,’ she says. Pavel laughs and bends to see the little rows on the paper. The drawing remains open on his notebook on the crate. Bryn gives Bea the arrow to read again, turning its point toward her without moving the notebook."
        "Bea found the garden on Pavel's notebook."
        :after #("gate-open")
        :pattern "finish the gate surprise with ?thing")

      (Beat "ground-place" "spread-ground-garden" bryn.id
        "You lift the folded sheet from the crate and spread it on the clear patch, drawing down. The paper makes a soft sound against the dry paving. Bryn presses its corners so it lies flat. ‘She'll have to turn it over to see what has grown,’ they say. Pavel still holds his notebook; the crate is clear of the garden."
        "The visitor spread the paper garden on the patch, drawing down."
        :after #("ground-choice")
        :reveal #(#(garden patch))
        :pattern "spread the paper garden with ?thing")

      (Beat "ground-seed" "raise-seed" pavel.id
        "Pavel raises his green notebook in one hand. ‘One very large seed,’ he says, with the quick smile of someone pleased with a funny idea. Bryn points from the notebook to the paper on the patch. Pavel lowers the book a little so Bea will be able to see both when she comes over. He keeps the notebook in his hand."
        "Pavel held up his notebook as a pretend seed."
        :after #("ground-place")
        :pattern "raise the pretend seed with ?thing")

      (Beat "ground-open" "turn-ground-garden" bea.id
        "You call Bea over. Pavel shows her the green notebook and asks what might grow from a seed that size. Bea turns the sheet over on the patch. A huge drawn seed sits among rows of tiny plants. ‘It has grown all by itself!’ she says. Bryn laughs so hard they have to sit on the edge of the crate for a moment."
        "Bea turned over and found the paper garden on the patch."
        :after #("ground-seed")
        :pattern "show the ground garden to ?thing")

      (Beat "ground-end" "finish-ground" bryn.id
        "Bea puts a finger beside one tiny plant in the drawing. ‘This one can be mine. The big seed can be yours, Bryn.’ Bryn accepts it with a quiet nod that lasts only a second. Pavel holds his notebook while they look at the paper garden on the patch. Bea asks whether a seed that big would fit through the greenhouse door."
        "Bea found the garden on the patch while Pavel held his notebook."
        :after #("ground-open")
        :pattern "finish the ground surprise with ?thing")
      )
    :rooms [lane.id turn.id home.id greenhouse.id]
    :closed [home.id greenhouse.id]
    :cast {pavel.id lane.id bea.id lane.id bryn.id lane.id}
    :props {notebook.id pavel.id
            arrow crate
            crate lane.id
            patch lane.id
            garden None}
    :local {arrow (Entity "feature" "the paper arrow" #("arrow")
                    "A paper arrow with writing on both sides.")
            crate (Entity "feature" "the small crate" #("crate")
                    "A small crate beside the paved lane.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of dry paving beside the crate.")
            garden (Entity "feature" "the paper garden" #("garden" "paper")
                     "A sheet of paper with Bryn's garden drawn on it.")}
    :fixtures [notebook.id arrow crate patch garden]
    :open-holders {crate "on" patch "on" notebook.id "on"}
    :aliases {pavel.id #("pavel")
              bea.id #("bea")
              bryn.id #("bryn")
              notebook.id #("notebook")}
    :answers {"where is pavels notebook" notebook-place
              "where is the paper garden" garden-place
              "where is the arrow" arrow-place
              "who was the arrow for" arrow-story
              "what is the return plan" return-plan
              "what can be seen on the paper" garden-story
              "what did bryn see" bryn-story}
    :village v))

(setv common
  #("follow the arrow with bryn"
    "where is the arrow?"
    "hear the apology from bea"
    "suggest hiding the notebook to pavel"
    "invite bea to a return surprise"
    "design the return with bryn"
    "where is the paper garden?"
    "prepare the paper with bryn"
    "where is the paper garden?"))

(setv gate-route
  #("where is pavels notebook?"
    "choose the green gate with bryn"
    "where is pavels notebook?"
    "set the green gate with pavel"
    "where is pavels notebook?"
    "where is the paper garden?"
    "place the paper gate with pavel"
    "where is the paper garden?"
    "show the green gate to bea"
    "what can be seen on the paper?"
    "finish the gate surprise with bryn"))

(setv ground-route
  #("where is the paper garden?"
    "choose the ground garden with bryn"
    "where is the paper garden?"
    "spread the paper garden with bryn"
    "where is the paper garden?"
    "raise the pretend seed with pavel"
    "where is pavels notebook?"
    "show the ground garden to bea"
    "what can be seen on the paper?"
    "finish the ground surprise with bryn"))

(setv walkthroughs
  {"gate-end" (+ common gate-route)
   "ground-end" (+ common ground-route)})

(setv optional-prefix
  #("ask bea about the arrow"
    "ask pavel about the notebook"
    "ask bryn about the mistake"
    "ask bea about surprises"
    "ask pavel about his work"
    "ask bryn about the new clue"
    "go to mirror turn"
    "go to northmere lane"))

(setv optional-walkthroughs
  {"gate-end" (+ common optional-prefix gate-route)
   "ground-end" (+ common optional-prefix ground-route)})
