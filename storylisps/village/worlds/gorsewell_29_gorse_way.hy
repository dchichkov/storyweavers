"Eva's Fold"
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "gorsewell-29-gorse-way")
      road (v.fact "gorse-way")
      jemal (v.fact "jemal-kade")
      eva (v.fact "eva-piper")
      enid (v.fact "enid-pike")
      steps (v.fact "well-steps")
      crate "eva-fold-crate"
      card "eva-fold-card")

(assert (= (get home.fields "access") "family"))
(assert (= (home.one "street") road.id))
(assert (= (jemal.one "home") home.id))
(assert (and (in eva.id (jemal.targets "neighbor"))
             (in enid.id (jemal.targets "neighbor"))))
(assert (and (in steps.id (road.targets "joins"))
             (= (road.attribute "access") "open")
             (= (get jemal.fields "pronouns") "he")
             (= (get eva.fields "pronouns") "she")
             (= (get enid.fields "pronouns") "she")))

(setv entry-room road.id
      anchor-facts #("gorsewell-29-gorse-way" "gorse-way" "jemal-kade"
                     "eva-piper" "enid-pike" "well-steps"))

(defn card-place [w]
  (at-item w card))

(defn rumor-state [w]
  (cond
    (in "correct-eva" w.story)
      "Eva has said she was wrong to tell Jemal that his key was lost. The shine she saw wasn't proof of a key."
    (in "hear-eva" w.story)
      "Eva has repeated that Jemal lost his key. She saw a shine in a folded card, but hasn't yet taken back her words."
    True
      "Eva has just said that Jemal lost his key. Nobody has yet asked how she came to say it."))

(defn enid-state [w]
  (cond
    (in "ask-enid" w.story)
      "Earlier, Enid saw Jemal set the folded card on the crate. She picked it up and passed it to Eva. She didn't look inside and didn't see a key."
    True
      "You haven't yet asked Enid what she saw."))

(defn drawing-state [w]
  (cond
    (in "open-drawing" w.story)
      "Jemal opened the card and showed you his pencil drawing for a small box. A dark line bends at a right angle; there was no key inside."
    (in "trace-mark" w.story)
      "You saw a dark pencil line on the outside of the folded card. You haven't seen what is inside."
    True
      "You haven't yet seen the drawing."))

(defn choice-state [w]
  (cond
    (in "give-enid" w.story)
      "You passed the drawing to Enid, who wanted to see the box Jemal drew."
    (in "give-jemal" w.story)
      "You returned the drawing to Jemal, who wanted to change a line."
    (in "choose-enid" w.story)
      "You chose to bring the drawing to Enid; the choice itself didn't move it."
    (in "choose-jemal" w.story)
      "You chose to bring the drawing back to Jemal; the choice itself didn't move it."
    (in "weigh-routes" w.story)
      "Jemal offered you a choice: return the drawing to him for a change, or bring it to Enid to see."
    True
      "Jemal hasn't yet offered a choice about the drawing."))

(setv story-type
 (connected-story
  "Eva's Fold"
  road.id
  "‘Jemal's lost his key!’ Eva calls across Gorse Way. Jemal stops beside a wooden crate and puts a hand in his pocket. Eva is holding a folded card, and the afternoon light catches a dark line at its edge. ‘What makes you say that?’ Jemal asks. Enid, who was here a little earlier, is now at the turn into Well Steps."
  "Find out where Eva's story came from, then help decide who receives the drawing."
  {"jemal-end" #("drawing-with-jemal" "Jemal has the drawing and can work on his line.")
   "enid-end" #("drawing-with-enid" "Enid has the drawing and can look at the box.")}
  #(
    (Beat "hear-eva" "hear-eva" eva.id
      "Eva holds the card close to her coat. ‘I saw something shine in the fold. Enid had just given it to me, and I thought it was Jemal's key.’ She gives Jemal a sorry look. ‘I said it before I thought to ask.’ Jemal's hand stays in his pocket. ‘Let's find out what you saw,’ he says, his voice bright but quick."
      "Eva explained why she repeated the story."
      :pattern "hear ?thing out")
    (Beat "set-card" "set-card" eva.id
      "You ask Eva to set the card where you can all see it. She lays it on the crate beside the curb, still folded. The wood gives a small hollow knock. ‘I brought the crate out earlier,’ Jemal says. ‘It gives me a place for my bits of paper.’ Eva keeps her hands at her sides, watching the dark edge of the card."
      "Eva set the folded card on the crate."
      :after #("hear-eva") :reveal #(#(card crate))
      :pattern "ask ?thing to set the card down")
    (Beat "trace-mark" "trace-mark" card
      "You follow the dark line on the outside with a fingertip. It turns at a right angle, and the pencil catches the light when you move your head. There is a little shine, but no bit of metal is visible. ‘That was the place,’ Eva says. She leans closer without opening the fold. Jemal looks toward Well Steps, where Enid has stopped."
      "The outside pencil line can shine in the light."
      :after #("set-card")
      :pattern "trace the mark on ?thing")
    (Beat "ask-enid" "ask-enid" enid.id
      "At the turn, Enid rests a hand on her coat. ‘I saw Jemal leave a folded card on the crate. A breeze came up, so I picked it up and passed it to Eva. I didn't open it.’ She smiles at the thought of the little box Jemal had offered to draw for her. ‘I'd like to see his drawing when he's ready.’"
      "Enid saw Jemal leave the card, then passed it to Eva without opening it."
      :after #("trace-mark")
      :pattern "ask ?thing about the card")
    (Beat "test-shine" "test-shine" enid.id
      "Enid turns a dark button on her sleeve toward the light. It gleams for a moment, then goes dark again. ‘There! A shine can be a small thing,’ she says. She hasn't seen inside the card and can't say what made Eva's particular flash. The little test makes her pause. ‘I shouldn't have guessed it was metal either.’"
      "Enid showed that a shine alone does not identify what caused it."
      :after #("ask-enid")
      :pattern "test the shine with ?thing")
    (Beat "open-drawing" "open-drawing" jemal.id
      "Back by the crate, Jemal unfolds the card. Inside is his pencil drawing of a small wooden box, with one corner marked in heavy pencil. No key falls out. ‘Enid asked what a box might look like,’ he says. ‘I drew it for her, though I may want to change this line.’ He takes his key from his pocket, shows it briefly, and puts it back."
      "Jemal opened his drawing; his key was in his pocket."
      :after #("test-shine")
      :pattern "ask ?thing about the drawing")
    (Beat "correct-eva" "correct-eva" eva.id
      "You tell Eva about Enid's account and the shine from her button. Eva studies the open drawing. ‘I saw the pencil shine and made up the rest. Jemal, I'm sorry I said your key was lost.’ Jemal gives her a quick smile. ‘You came back to tell me. That's a good start.’ Eva lets out a breath and smiles too."
      "Eva took back the story and said sorry to Jemal."
      :after #("open-drawing")
      :pattern "tell ?thing about the shine")
    (Beat "weigh-routes" "weigh-routes" jemal.id
      "Jemal points to the heavy corner. ‘I could change that line before Enid sees it. Or she could look now and tell me what she wants.’ Enid has already said she would like to see the drawing. Jemal leaves the card on the crate and asks you to decide whom to bring it to. Neither choice needs him to close his front door or leave the street."
      "Jemal offered two ways to pass on the drawing."
      :after #("correct-eva")
      :pattern "weigh the routes with ?thing")

    (Beat "remember-crate" "remember-crate" eva.id
      "Eva tells you what she remembers from before you arrived. ‘Enid held out the folded card. She said it had been on Jemal's crate, and I took it from her. I didn't see Jemal put it there myself.’ She presses her hands together. ‘I can remember the shine, but I can't tell you what was inside just from that.’"
      "Eva separated Enid's words from what she saw herself."
      :after #("set-card")
      :pattern "ask ?thing how she got it")
    (Beat "remember-button" "remember-button" enid.id
      "Enid turns her sleeve back again. The button no longer catches the light from where she stands. ‘It was the same button a moment ago,’ she says. ‘The light changed when I moved it.’ She laughs softly. ‘I can't use my sleeve to tell you what was in Jemal's card, but I can show you why a quick look may not be enough.’"
      "Enid described the limits of her little test."
      :after #("test-shine")
      :pattern "ask ?thing about the button")
    (Beat "remember-box" "remember-box" enid.id
      "‘I asked Jemal for an idea for a small box,’ Enid says. ‘Not a finished box, just a drawing I could look at and talk over with him.’ She holds her hands apart to show a size, then brings them a little closer. ‘I wasn't sure how wide I wanted it. That's why I wanted to see his idea.’"
      "Enid explained why she asked for a drawing."
      :after #("ask-enid")
      :pattern "ask ?thing about the box")
    (Beat "remember-line" "remember-line" jemal.id
      "Jemal makes a right angle with two fingers. ‘That corner in the drawing took a few tries. I pressed hard on the last line, so it went dark.’ He rubs his thumb against a finger. ‘A pencil mark can look different when the light moves across it. I hadn't thought of someone taking that shine for a key, though.’"
      "Jemal explained the dark corner in his drawing."
      :after #("open-drawing")
      :pattern "ask ?thing about the dark line")
    (Beat "remember-words" "remember-words" eva.id
      "Eva looks down at her hands. ‘I was so sure for a moment that I didn't say I was guessing. I said he'd lost the key.’ She glances at Jemal and gives a small smile. ‘I'm glad he asked me why. I could tell him about the shine, but I couldn't tell him I'd actually seen a key.’"
      "Eva recalled the difference between her guess and her words."
      :after #("correct-eva")
      :pattern "ask ?thing about her words")

    (Beat "choose-jemal" "choose-jemal" jemal.id
      "You suggest returning the drawing to Jemal first. He nods at the dark corner. ‘I'd like another go at that line before Enid looks,’ he says. Eva steps aside so you can reach the crate. The drawing is still lying there; you haven't picked it up or given it to anyone yet. Jemal waits for you to make the next move."
      "You chose to return the drawing to Jemal."
      :after #("weigh-routes") :group "drawing-choice"
      :pattern "choose the changed line with ?thing")
    (Beat "lift-for-jemal" "lift-for-jemal" eva.id
      "You lift the open card from the crate. Eva holds a corner for a moment so it doesn't fold against your hand, then lets go. The pencil drawing is light and a little rough under your fingers. Jemal keeps his hands clear until you are ready to pass it across. The top of the crate is bare where the card lay."
      "You picked up the drawing for Jemal."
      :after #("choose-jemal") :reveal #(#(card "pack"))
      :pattern "lift the drawing for jemal with ?thing")
    (Beat "give-jemal" "give-jemal" jemal.id
      "You pass the card to Jemal. He takes it by the edge and holds the drawing up to the light, turning it until the heavy line is clear. ‘Yes, I can make that corner better,’ he says. Eva watches his hand rather than the shine. The card is no longer on the crate or in your hand; Jemal has it."
      "You gave the drawing back to Jemal."
      :after #("lift-for-jemal") :carry #(card)
      :reveal #(#(card jemal.id))
      :pattern "return the drawing to ?thing")
    (Beat "jemal-end" "finish-jemal" jemal.id
      "Jemal folds the card loosely in his hand. ‘I'll change the line and show Enid when I've done it,’ he says. Eva offers to tell Enid where the drawing has gone if she sees her first. Jemal grins. ‘Tell her I still want to know what size she likes.’ The crate stands empty beside them, its top warm in the light."
      "Jemal keeps the drawing to change the line."
      :after #("give-jemal")
      :pattern "leave the line with ?thing")

    (Beat "choose-enid" "choose-enid" jemal.id
      "You suggest letting Enid see the drawing now. Jemal looks once more at the heavy corner, then nods. ‘She can tell me whether the size is any good before I change a line.’ The card remains on the crate. Eva points along the road toward the turn. You will have to pick up the drawing before you can bring it to Enid."
      "You chose to bring the drawing to Enid."
      :after #("weigh-routes") :group "drawing-choice"
      :pattern "choose the first look with ?thing")
    (Beat "lift-for-enid" "lift-for-enid" eva.id
      "You lift the open card from the crate. Eva catches the edge before the breeze can turn it over, then leaves it in your hands. ‘Enid was at the Well Steps turn,’ she says. The top of the crate is bare now. Jemal asks you to let Enid see the dark corner too; he wants her thoughts before he changes it."
      "You picked up the drawing for Enid."
      :after #("choose-enid") :reveal #(#(card "pack"))
      :pattern "lift the drawing for enid with ?thing")
    (Beat "give-enid" "give-enid" enid.id
      "You bring the drawing to Enid and pass it into her hands. She holds it at arm's length, then closer. ‘Oh, that corner is strong,’ she says, following the heavy line with her eye. ‘But I think the box could be a little wider.’ The card has left your hand. Enid turns toward Gorse Way, ready to tell Jemal what she thinks."
      "You gave the drawing to Enid."
      :after #("lift-for-enid") :carry #(card)
      :reveal #(#(card enid.id))
      :pattern "bring the drawing to ?thing")
    (Beat "enid-end" "finish-enid" enid.id
      "Enid keeps the card open in her hands. She makes a space between her fingers and smiles. ‘About this much wider. I can show Jemal rather than try to describe it from memory.’ The light moves across the pencil line again, and she tips the paper to see the drawing more clearly. She starts toward the turn with her new idea."
      "Enid keeps the drawing to discuss a wider box."
      :after #("give-enid")
      :pattern "leave the first look with ?thing")
   )
  :rooms [road.id steps.id home.id]
  :closed [home.id]
  :cast {jemal.id road.id eva.id road.id enid.id steps.id}
  :props {crate road.id card eva.id}
  :local {crate (Entity "feature" "the wooden crate" #("crate")
                   "A wooden crate beside the curb, with a flat top.")
          card (Entity "item" "the drawing card" #("card" "drawing")
                  "A small card with dark pencil lines on it.")}
  :fixtures [crate card]
  :open-holders {crate "on"}
  :aliases {jemal.id #("jemal") eva.id #("eva") enid.id #("enid")}
  :details {road.id "Gorse Way is paved and quiet. A wooden crate stands near the curb, outside 29 Gorse Way."
            steps.id "Well Steps joins Gorse Way at a turn. Enid is standing nearby in the afternoon light."
            home.id "Jemal's home has a brick wall and white trim. The door is shut."}
  :answers {"where is the drawing" card-place
            "what happened to the rumor" rumor-state
            "what did enid see" enid-state
            "what is on the card" drawing-state
            "who will get the drawing" choice-state}
  :village v))

(setv common #("hear eva out"
               "ask eva to set the card down"
               "trace the mark on card"
               "go to well steps"
               "ask enid about the card"
               "test the shine with enid"
               "go to gorse way"
               "ask jemal about the drawing"
               "tell eva about the shine"
               "weigh the routes with jemal")
      jemal-route #("choose the changed line with jemal"
                    "lift the drawing for jemal with eva"
                    "return the drawing to jemal"
                    "leave the line with jemal")
      enid-route #("choose the first look with jemal"
                   "lift the drawing for enid with eva"
                   "go to well steps"
                   "bring the drawing to enid"
                   "leave the first look with enid"))

(setv walkthroughs
  {"jemal-end" (+ common jemal-route)
   "enid-end" (+ common enid-route)})

(setv optional-walkthroughs
  {"jemal-end" (+ common
    #("ask eva how she got it"
      "ask jemal about the dark line"
      "ask eva about her words"
      "go to well steps"
      "ask enid about the button"
      "ask enid about the box"
      "go to gorse way")
    jemal-route)
   "enid-end" (+ common
    #("ask eva how she got it"
      "ask jemal about the dark line"
      "ask eva about her words"
      "go to well steps"
      "ask enid about the button"
      "ask enid about the box"
      "go to gorse way")
    enid-route)})
