"The Bread List in the Wind."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "mara-venn-key-ring")
      mara (v.fact "mara-venn")
      elin (v.fact "elin-venn")
      salim (v.fact "salim-dari")
      home (v.fact "alderbank-21-miller-row")
      road (v.fact "miller-row"))

(assert (= (ring.one "owner") mara.id))
(assert (and (= (ring.attribute "base") "steel")
             (ring.allowed? "shift" mara.id)
             (ring.allowed? "lend" mara.id)))
(assert (and (= (get mara.fields "pronouns") "she")
             (= (get elin.fields "pronouns") "she")
             (= (get salim.fields "pronouns") "he")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (road.attribute "access") "open")
             (in "alder-close" (road.targets "joins"))
             (= (home.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("mara-venn-key-ring" "mara-venn" "elin-venn"
                     "salim-dari" "alderbank-21-miller-row" "miller-row")
      sheet "bread-list-sheet"
      ledge "bread-list-ledge"
      patch "bread-list-patch"
      frame "bread-list-frame"
      tray "bread-list-tray"
      block "bread-list-block"
      clip "bread-list-clip")

(defn sheet-place [w] (at-item w sheet))
(defn ring-place [w] (at-item w ring.id))
(defn block-place [w] (at-item w block))
(defn promise-answer [w]
  (if (in "remember-promise" w.story)
    "Mara promised Elin she would keep the ring in her own hand until they got home. She has not offered it to anyone."
    "Mara is holding her ring. Elin has something to say about a promise."))
(defn slip-answer [w]
  (cond
    (in "try-corner" w.story)
    "Elin first left the sheet on the ledge. Later she tried lifting a corner; the wind folded it back. She did not lift the sheet away."
    (in "hear-mistake" w.story)
    "Elin left the sheet on the ledge and the wind caught it. You pressed it down on the patch."
    (in "pin-sheet" w.story)
    "You pressed the sheet down on the patch. Elin has not yet explained how it came loose."
    True "The wind is lifting the sheet from the ledge."))
(defn plan-answer [w]
  (cond
    (in "support-end" w.story) "The sheet is on the tray with the block on it."
    (in "weight-sheet" w.story) "The block is on the sheet on the tray."
    (in "tray-sheet" w.story) "The sheet is on the tray; the block is beside it."
    (in "set-block" w.story) "The block is on the tray; the sheet is still on the patch."
    (in "choose-support" w.story) "Mara chose the tray and block. Nothing moved just because she chose."
    (in "turn-end" w.story) "The sheet is clipped to the frame."
    (in "clip-sheet" w.story) "The clip holds the sheet on the frame."
    (in "raise-sheet" w.story) "The sheet is against the frame, held there for the moment."
    (in "choose-turns" w.story) "Mara chose to take turns. Nothing moved just because she chose."
    (in "offer-plans" w.story) "Salim has offered a frame or a tray and block. Mara has not chosen."
    True "No plan has been settled."))

(setv story-type
  (connected-story
    "The Bread List in the Wind"
    road.id
    "A sheet of paper jumps at the edge of a low stand on Miller Row. Elin makes a grab for it and misses. Mara has her small key ring in one hand and reaches out with the other; Salim catches the stand before it tips. The sheet is still on the ledge, but another breath of wind could take it. A frame, a tray and a wood block stand close by."
    "Save Elin's bread list and help the three find a way to display it."
    {"turn-end" #("list-on-frame" "The list stays upright on the frame, held by its clip.")
     "support-end" #("list-on-tray" "The list stays flat on the tray, held by the wood block.")}
    #((Beat "pin-sheet" "pin-sheet" mara.id
        "You press the sheet down on a clear patch beside the stand. The paper makes a dry, quick sound under your palm. Mara catches the edge with her free hand, and the wind passes over it. Elin lets out a breath. ‘I thought it would stay where I left it,’ she says. Salim steadies the stand until it stops rocking."
        "The visitor pressed the sheet onto the patch."
        :reveal #(#(sheet patch))
        :pattern "press the sheet with ?thing")
      (Beat "hear-mistake" "hear-mistake" elin.id
        "‘I set it on the ledge while I found the clip,’ Elin says. ‘I thought the stand was wide enough.’ She points to the folded corner. The sheet had nearly gone before she could reach it. She wants people passing the bakehouse to see the bread list today, not a blank frame. ‘I can write another one, but this one is ready.’"
        "Elin explained why she left the sheet on the ledge."
        :after #("pin-sheet")
        :pattern "ask ?thing how the sheet slipped")
      (Beat "remember-promise" "remember-promise" mara.id
        "Elin looks at the ring in Mara's hand. ‘You said you'd keep it until we got home, remember?’ Mara nods. She had promised after a day when they spent a long time looking for it. ‘I won't hand it to someone else while we do this,’ she says. ‘I can still use my free hand. We'll need to work out how.’"
        "Mara remembered her promise to keep the ring herself."
        :after #("pin-sheet")
        :pattern "ask ?thing about the promise")
      (Beat "try-corner" "try-corner" elin.id
        "Elin tries to lift the sheet by one corner while Mara holds the other. The folded edge rises, catches the wind and folds back over Elin's fingers. ‘Oh! That didn't work.’ She lets the corner settle on the patch again. Nothing has been attached to the frame. Salim watches the paper rather than reaching over their hands."
        "Elin tried one corner; the sheet remained on the patch."
        :after #("hear-mistake")
        :pattern "watch ?thing try the corner")
      (Beat "offer-plans" "offer-plans" salim.id
        "Salim points to the upright frame. ‘One of us can hold the paper there while another fixes the clip. Then we change hands.’ He taps the tray. ‘Or set the block and paper on this, and the block can do some of the holding.’ Elin likes the upright frame; Mara looks at the flat tray. Both want the writing easy to read."
        "Salim offered a turn-taking plan and a supported plan."
        :after #("try-corner")
        :pattern "ask ?thing for two ways")
      (Beat "choose-turns" "choose-turns" mara.id
        "Mara looks at the frame and then at Elin. ‘Let's take turns. You and our visitor can hold the sheet while I bring the clip across.’ Elin smiles at the thought of the list standing where people can read it as they pass. The sheet remains on the patch for now; Mara's choice has not lifted it."
        "Mara chose to take turns at the frame."
        :after #("offer-plans" "remember-promise")
        :group "display-choice"
        :pattern "choose to take turns with ?thing")
      (Beat "raise-sheet" "raise-sheet" elin.id
        "You take the lower edge while Elin takes the upper one. Together you lift the sheet from the patch and hold it flat against the upright frame. The folded corner tries to rise again, but Elin keeps a finger on it. ‘There,’ she says. Mara moves her free hand toward the clip; the paper is not fixed yet."
        "The visitor and Elin raised the sheet against the frame."
        :after #("choose-turns")
        :reveal #(#(sheet frame))
        :pattern "raise the list with ?thing")
      (Beat "clip-sheet" "clip-sheet" mara.id
        "Mara picks up the clip with her free hand and presses it over the top edge of the sheet and frame. Elin slowly takes her finger away. You ease your hand back too; the paper stays upright, though its lower edge lifts a little in the wind. Mara keeps the ring in her other hand and gives Elin a quick smile."
        "Mara fixed the clip to the sheet on the frame."
        :after #("raise-sheet")
        :reveal #(#(clip frame))
        :pattern "fasten the top with ?thing")
      (Beat "turn-end" "turn-end" elin.id
        "Elin stands back and reads the list aloud. The folded corner is still there, but the words are clear from the path. ‘That's the side I wanted people to see,’ she says. Salim lets go of the stand and gives the frame a small nod. Mara holds out her free hand for Elin to walk beside her."
        "Elin could read the clipped list on the frame."
        :after #("clip-sheet")
        :pattern "read the upright list with ?thing")
      (Beat "choose-support" "choose-support" mara.id
        "Mara points to the tray. ‘Let's make the block do some of the holding. Then we won't all have to keep a hand on the paper.’ Elin would rather see her list upright, but she agrees to try it flat. Salim turns the tray toward them. The sheet is still on the patch, and the block is still on the ledge."
        "Mara chose the tray and block."
        :after #("offer-plans" "remember-promise")
        :group "display-choice"
        :pattern "choose to make a support with ?thing")
      (Beat "set-block" "set-block" salim.id
        "You lift the wood block from the ledge and set it beside the open part of the tray. Salim holds the tray steady while you do it. The block lands with a low knock and does not roll. ‘Leave room for the writing,’ he says. The sheet has not moved yet; Elin keeps its corner down on the patch."
        "The visitor moved the block from the ledge to the tray."
        :after #("choose-support")
        :reveal #(#(block tray))
        :pattern "set the block with ?thing")
      (Beat "tray-sheet" "tray-sheet" elin.id
        "Elin lifts one side of the sheet and you lift the other. You lay it on the tray beside the block, with the writing facing up. The folded corner still rises. Elin reaches to smooth it, then stops and looks at the block. ‘That can hold the corner, can't it?’ Mara has her free hand ready by the tray."
        "The visitor and Elin moved the sheet onto the tray."
        :after #("set-block")
        :reveal #(#(sheet tray))
        :pattern "lay the list with ?thing")
      (Beat "weight-sheet" "weight-sheet" salim.id
        "You slide the block onto the folded corner while Salim holds the tray steady. The paper settles flat under the wood. Elin leans in to check the writing; only a blank part is covered. ‘I can still see it,’ she says, and sounds pleased and a little surprised. The clip remains on the ledge, unused."
        "The visitor placed the block on the sheet."
        :after #("tray-sheet")
        :reveal #(#(block sheet))
        :pattern "weight the corner with ?thing")
      (Beat "support-end" "support-end" elin.id
        "Elin reads the list from above the tray. A passing breath of wind lifts the free edge, but the block holds the folded corner down. ‘It isn't upright,’ she says, ‘but I like being able to point at the words.’ She points to the first line for Mara. Salim lets go of the tray and steps back."
        "Elin could read the weighted list on the tray."
        :after #("weight-sheet")
        :pattern "read the flat list with ?thing")
      (Beat "work-talk" "work-talk" mara.id
        "Mara brushes a little flour from her sleeve. ‘I work at Mill Bakehouse,’ she says. ‘Elin wrote the list for me to show people what's ready today.’ She wants the words where a passer can read them without having to ask her. Her voice is soft, but Elin hears and calls, ‘I made the letters big!’"
        "Mara explained why Elin wrote the list."
        :pattern "ask ?thing about the bread list")
      (Beat "writing-talk" "writing-talk" elin.id
        "Elin shows you the broad letters she made for the first line. ‘I started small, then I thought about someone reading while they walked past.’ She made the next line bigger and left space between the words. ‘Mum can tell me if I got a bread name wrong. I don't want anyone going in to ask for something that isn't there.’"
        "Elin explained her large lettering."
        :after #("pin-sheet")
        :pattern "ask ?thing about her writing")
      (Beat "wood-talk" "wood-talk" salim.id
        "Salim runs a finger along the smooth side of the block. ‘A flat face is useful here,’ he says. ‘A round bit would want to roll away.’ He is a carpenter, and he likes finding a use for a small piece of wood. He leaves the choice of the display to Mara and Elin; the list is theirs to arrange."
        "Salim explained why the block has a flat face."
        :after #("offer-plans")
        :pattern "ask ?thing about the wood")
      (Beat "promise-talk" "promise-talk" elin.id
        "‘We looked under everything that day,’ Elin says. ‘Mum had the ring all along, in a pocket we'd both forgotten.’ She laughs at herself as well as Mara. The promise was to keep it in Mara's hand until they got home, so both of them would know where it was. Elin isn't asking to hold it herself."
        "Elin recalled why Mara made the promise."
        :after #("remember-promise")
        :pattern "ask ?thing why she remembered")
      (Beat "wind-talk" "wind-talk" salim.id
        "‘I saw that corner lift before the rest,’ Salim says. He holds two fingers apart to show the small gap he noticed. ‘It didn't look like much, then the whole edge moved.’ He doesn't claim to know when the next breath of wind will come. The loose corner gave him the idea of holding more than one part of the sheet."
        "Salim described the corner he saw lift."
        :after #("try-corner")
        :pattern "ask ?thing what the wind did")
      (Beat "ring-talk" "ring-talk" mara.id
        "Mara opens her fingers enough to show the small steel ring, then closes them around it again. ‘Mine,’ she says. ‘I can shift it myself. Today I'm keeping it with me, as I said I would.’ Its plain surface catches only a little light. She doesn't offer it to you, Elin or Salim, and nobody needs it for the list."
        "Mara showed the ring without handing it over."
        :after #("remember-promise")
        :pattern "ask ?thing to show the ring")
      (Beat "bread-talk" "bread-talk" elin.id
        "Elin says the list is for today, not a promise that the same bread will be ready every day. ‘I can write a new one when it changes,’ she says. She likes the sound of that: new words, a clean sheet, another chance to make the letters even. For now she wants the list she has already written to be read."
        "Elin explained that the list is for today."
        :after #("hear-mistake")
        :pattern "ask ?thing when the list is for"))
    :rooms [road.id]
    :cast {mara.id road.id elin.id road.id salim.id road.id}
    :props {ring.id mara.id
            sheet ledge
            ledge road.id
            patch road.id
            frame road.id
            tray road.id
            block ledge
            clip ledge}
    :local {sheet (Entity "item" "the bread list" #("sheet" "list")
                    "A sheet with Elin's large writing and a folded corner.")
            ledge (Entity "feature" "the low ledge" #("ledge" "stand")
                    "The low stand has a ledge for the display pieces.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the stand.")
            frame (Entity "feature" "the upright frame" #("frame")
                    "An upright frame for showing a sheet.")
            tray (Entity "feature" "the flat tray" #("tray")
                    "A flat tray with room for a sheet and a small block.")
            block (Entity "item" "the wood block" #("block")
                    "A small block of wood with flat faces.")
            clip (Entity "item" "the display clip" #("clip")
                    "A clip for holding a sheet to the frame.")}
    :fixtures [ring.id sheet ledge patch frame tray block clip]
    :open-holders {ledge "on" patch "on" frame "on" tray "on" sheet "on"}
    :aliases {mara.id #("mara") elin.id #("elin") salim.id #("salim")
              ring.id #("ring" "key ring")}
    :answers {"where is the sheet" sheet-place
              "where is maras key ring" ring-place
              "where is the block" block-place
              "what did mara promise" promise-answer
              "what happened to the sheet" slip-answer
              "what is the plan" plan-answer}
    :village v))

(setv common
  #("ask mara about the bread list"
    "where is the sheet"
    "where is maras key ring"
    "what did mara promise"
    "press the sheet with mara"
    "where is the sheet"
    "what happened to the sheet"
    "ask elin how the sheet slipped"
    "ask mara about the promise"
    "what did mara promise"
    "watch elin try the corner"
    "what happened to the sheet"
    "ask salim for two ways"
    "what is the plan"))

(setv walkthroughs
  {"turn-end"
   (+ common
      #("choose to take turns with mara"
        "what is the plan"
        "where is the sheet"
        "raise the list with elin"
        "where is the sheet"
        "what is the plan"
        "fasten the top with mara"
        "where is the sheet"
        "where is maras key ring"
        "what is the plan"
        "read the upright list with elin"))
   "support-end"
   (+ common
      #("choose to make a support with mara"
        "what is the plan"
        "where is the block"
        "set the block with salim"
        "where is the block"
        "where is the sheet"
        "lay the list with elin"
        "where is the sheet"
        "where is the block"
        "weight the corner with salim"
        "where is the block"
        "where is the sheet"
        "where is maras key ring"
        "what is the plan"
        "read the flat list with elin"))})

(setv optional-walkthroughs
  {"turn-end"
   (+ common
      #("ask elin about her writing"
        "ask salim about the wood"
        "ask elin why she remembered"
        "ask salim what the wind did"
        "ask mara to show the ring"
        "ask elin when the list is for"
        "choose to take turns with mara"
        "raise the list with elin"
        "where is the sheet"
        "fasten the top with mara"
        "what is the plan"
        "read the upright list with elin"))
   "support-end"
   (+ common
      #("ask elin about her writing"
        "ask salim about the wood"
        "choose to make a support with mara"
        "set the block with salim"
        "where is the block"
        "lay the list with elin"
        "weight the corner with salim"
        "ask elin why she remembered"
        "ask salim what the wind did"
        "ask mara to show the ring"
        "ask elin when the list is for"
        "where is the sheet"
        "where is the block"
        "read the flat list with elin"))})
