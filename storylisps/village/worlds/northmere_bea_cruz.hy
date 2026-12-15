"Bea and Pavel make room for a welcome on Northmere Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bea (v.fact "bea-cruz")
      pavel (v.fact "pavel-cruz")
      bryn (v.fact "bryn-lake")
      lane (v.fact "northmere-lane")
      bryn-home (v.fact "northmere-23-mirror-turn")
      greenhouse (v.fact "northmere-greenhouse")
      sheet "cruz-welcome-sheet"
      board "cruz-welcome-board"
      stool "cruz-welcome-stool"
      patch "cruz-welcome-patch"
      verge "cruz-welcome-verge")

(assert (= (get bea.fields "pronouns") "she"))
(assert (= (get bryn.fields "pronouns") "they"))
(assert (in bryn.id (pavel.targets "neighbor")))
(assert (= (lane.attribute "access") "open"))
(assert (= (get bryn-home.fields "access") "family"))

(setv entry-room lane.id
      anchor-facts #("bea-cruz" "pavel-cruz" "bryn-lake" "northmere-lane"
                     "northmere-23-mirror-turn" "northmere-greenhouse"))

(defn sheet-place [w]
  (at-item w sheet))

(defn stool-place [w]
  (at-item w stool))

(defn bryn-place [w]
  (at-item w bryn.id))

(defn path-state [w]
  (cond
    (in "clear-gap" w.story)
      "The stool is back on the verge. The part of the path Pavel tested is clear."
    (in "test-gap" w.story)
      "The stool is on the patch in the path. Pavel had to turn sideways to pass it."
    True
      "The stool is on the verge. No one has put it in the path."))

(defn sheet-words [w]
  (if (in "draw-welcome" w.story)
    "Bea wrote welcome bryn and drew a row of small leaves on the sheet."
    "Bea has not written the welcome on the sheet yet."))

(defn welcome-plan [w]
  (cond
    (in "hand-end" w.story)
      "Bryn has the folded welcome in their hands."
    (in "show-fold" w.story)
      "Bea has shown Bryn the folded welcome and still holds it."
    (in "fold-sheet" w.story)
      "Bea holds the folded welcome."
    (in "choose-fold" w.story)
      "Bea and Bryn chose a folded welcome, but the sheet is still on the board."
    (in "stool-end" w.story)
      "The welcome is on the stool at the verge for Bryn to see."
    (in "steady-sheet" w.story)
      "The welcome is on the stool, with its edge held by a stone."
    (in "move-sheet" w.story)
      "The welcome is on the stool; its edge is not yet held by the stone."
    (in "choose-stool" w.story)
      "Bea and Bryn chose the stool, but the sheet is still on the board."
    (in "offer-ways" w.story)
      "Bea offered the stool or a folded welcome. Neither has been chosen."
    True
      "Bea has not offered the two ways to show the welcome yet."))

(setv story-type
  (connected-story
    "Bea's Welcome in the Wind"
    lane.id
    "A sheet of paper flips against Bea's boot on Northmere Lane. She catches one corner, but the other lifts again in the breeze. Pavel has a board beside him and a small stool at the grassy verge. They are making a surprise welcome for their neighbor Bryn, who is coming to visit. Bea wants Bryn to see it at once. Pavel looks from the paper to the public path."
    "Help Bea make a welcome that Bryn can enjoy, with room left for people to pass."
    {"stool-end" #("welcome-on-stool"
                   "Bryn stands beside the verge and reads the welcome again. The sheet stays on the stool.")
     "hand-end" #("welcome-in-hand"
                  "Bryn carries the folded welcome in their hands. The stool remains at the verge.")}
    #(
      (Beat "catch-flap" "catch-flap" bea.id
        "The paper flips up again. You catch the loose corner before it can fold under Bea's boot, and together you slide the sheet onto Pavel's board. Bea presses it flat with both palms. ‘That was nearly a very short welcome,’ she says, with a quick smile. The board is beside the path; the corners of the sheet still move in the breeze."
        "You and Bea moved the sheet from the patch onto the board."
        :reveal #(#(sheet board))
        :pattern "catch the sheet with ?thing")

      (Beat "first-idea" "first-idea" bea.id
        "You suggest stretching the welcome across the path so Bryn cannot miss it. Bea's eyes grow brighter. ‘That would be a surprise!’ Pavel shakes his head. ‘And where would anyone else walk?’ He points along the paving. Bea looks at the open stretch, then at the sheet. ‘Maybe there's more room than it looks,’ she says. Nothing has been moved for the idea."
        "Pavel questioned the idea of a welcome across the path."
        :after #("catch-flap")
        :pattern "suggest a banner across the path to ?thing")

      (Beat "test-gap" "test-gap" pavel.id
        "Bea sets the small stool on the patch as a test of her idea. Pavel tries to pass between it and the edge of the paving. He has to turn sideways, and his boot brushes the stool with a hollow knock. ‘Oh,’ Bea says. ‘I thought that gap was wider.’ The stool remains on the patch; the sheet is still on the board."
        "Bea's test put the stool in the path and showed a narrow gap."
        :after #("first-idea")
        :reveal #(#(stool patch))
        :pattern "test the gap with ?thing")

      (Beat "clear-gap" "clear-gap" pavel.id
        "You take one side of the stool and Pavel takes the other. Together you lift it from the patch and set it back at the grassy verge. It lands with a soft thump. Bea walks along the paving without turning sideways. ‘All right,’ she says. ‘Not across the path. I still want Bryn to find the welcome without searching for it.’"
        "You and Pavel moved the stool back to the verge."
        :after #("test-gap")
        :reveal #(#(stool verge))
        :pattern "clear the gap with ?thing")

      (Beat "draw-welcome" "draw-welcome" bea.id
        "Bea takes a pencil from her pocket and bends over the sheet on the board. You hold one edge while she writes WELCOME BRYN in big letters. Then she draws a row of small leaves underneath. One leaf has a very long stem. ‘That one's reaching for the sun,’ she says. The sheet stays flat on the board when you let go."
        "Bea wrote the welcome and drew leaves on the sheet."
        :after #("clear-gap")
        :pattern "help write the welcome with ?thing")

      (Beat "late-word" "late-word" pavel.id
        "Pavel looks toward the end of the lane. ‘Bryn said they'd come by now,’ he says. ‘They may be late.’ Bea lifts her pencil, ready to add another leaf, then puts it away. She had wanted to have everything up before Bryn arrived. You suggest keeping the sheet on the board for the moment. Pavel nods and watches the turn."
        "Bryn has not arrived at the expected time."
        :after #("draw-welcome")
        :pattern "watch for the visitor with ?thing")

      (Beat "arrival" "arrival" pavel.id
        "Footsteps sound from the turn. Bryn comes along the lane, a little out of breath, and raises a hand. ‘Sorry I'm late. I was at home longer than I meant to be.’ Bea's hand flies over the writing, but Bryn is already close. Pavel smiles. ‘You're just in time to help us with something,’ he says. Bryn comes up beside them."
        "Bryn arrived from home after the expected time."
        :after #("late-word")
        :reveal #(#(bryn.id lane.id))
        :pattern "welcome the late arrival with ?thing")

      (Beat "greet" "greet-bryn" bryn.id
        "‘A surprise?’ Bryn asks, looking at Bea's hand on the paper. Bea laughs and moves just enough to show one leaf. ‘Only a little one now.’ Bryn says they would like to see it, though they don't need a big show. ‘I'd rather be close enough to read it than have everyone calling the words to me from the other side of the path.’"
        "Bryn wants to see the welcome close up without a big show."
        :after #("arrival")
        :pattern "greet ?thing beside the board")

      (Beat "offer-ways" "offer-ways" bea.id
        "Bea looks at the stool on the verge, then at Bryn. ‘We could lay it there for you to read. Or I could fold it and give it to you to keep.’ Bryn likes both ideas and asks you to help Bea decide. Pavel points out a small stone beside the board that could hold a corner. The sheet has not left the board."
        "Bea offered a display on the stool or a folded welcome to keep."
        :after #("greet")
        :pattern "consider the two welcomes with ?thing")

      (Beat "choose-stool" "choose-stool" bea.id
        "You suggest the stool. Bea holds her hands apart as if making a frame around the page. ‘Then the leaves can all be seen at once.’ Bryn smiles and says they would like to stand beside it for a while. Pavel puts the small stone within reach, but no one places it on the paper yet. The welcome is still on the board."
        "Bea and Bryn chose to display the sheet on the stool."
        :after #("offer-ways")
        :group "welcome-choice"
        :pattern "choose the stool display with ?thing")

      (Beat "move-sheet" "move-sheet" bea.id
        "You lift one edge of the sheet while Bea lifts the other. Together you carry it the short distance to the stool and lay it on top, with the writing facing Bryn. A corner curls in the air. Bryn leans nearer but waits while Bea keeps a finger on the page. The board beside the path is empty now."
        "You and Bea moved the welcome from the board onto the stool."
        :after #("choose-stool")
        :reveal #(#(sheet stool))
        :pattern "set the welcome on the stool with ?thing")

      (Beat "steady-sheet" "steady-sheet" pavel.id
        "Pavel passes you the small stone, and you set it on the curling edge of the sheet. Bea lets go one finger at a time. The paper lifts a little, then settles against the stool. ‘The long leaf is still showing,’ Bryn says. Bea bends to see and grins. From beside the verge, Bryn can read the whole welcome."
        "The stone holds an edge of the welcome on the stool."
        :after #("move-sheet")
        :pattern "steady the welcome with ?thing")

      (Beat "stool-end" "finish-stool" bryn.id
        "Bryn reads the words aloud, slowly enough to give the leaves their own moment. ‘That's a fine welcome,’ they say. Bea points out the leaf reaching for the sun, and Bryn chooses a small crooked one as their favorite. Pavel joins them at the verge. The paper remains under its stone on the stool, and the paving beside them is clear."
        "Bryn enjoyed the welcome displayed on the stool."
        :after #("steady-sheet")
        :pattern "read the stool welcome with ?thing")

      (Beat "choose-fold" "choose-fold" bea.id
        "You suggest folding the welcome so Bryn can keep it. Bea considers the long leaf. ‘It'll have a crease,’ she says, then smiles at Bryn. ‘But you can open it again.’ Bryn says they would like to carry it home. Bea places her hands beside the sheet, ready to fold; she has not lifted it from the board yet."
        "Bea and Bryn chose a folded welcome for Bryn to keep."
        :after #("offer-ways")
        :group "welcome-choice"
        :pattern "choose the folded welcome with ?thing")

      (Beat "fold-sheet" "fold-sheet" bea.id
        "You hold one edge while Bea brings the other across and presses a crease with her palm. She folds the sheet once more, leaving a little green leaf showing on the outside. Then she lifts the folded welcome from the board and holds it carefully. ‘It's smaller than I planned,’ she says. Bryn reaches toward it, but waits for Bea."
        "Bea folded the sheet and lifted it into her hands."
        :after #("choose-fold")
        :reveal #(#(sheet bea.id))
        :pattern "fold the welcome with ?thing")

      (Beat "show-fold" "show-fold" bryn.id
        "Bea opens the folded sheet just enough for Bryn to read the letters and see the row of leaves. Bryn touches the long stem with one fingertip. ‘This one looks as if it's waving at me.’ Bea closes the sheet again, leaving the little leaf outside. She still has it in her hands. Pavel moves closer to see the leaf too."
        "Bryn saw the writing and leaves before Bea closed the fold again."
        :after #("fold-sheet")
        :pattern "show the folded welcome to ?thing")

      (Beat "hand-end" "finish-hand" bea.id
        "Bea offers the folded welcome to Bryn, who takes it in both hands. ‘I'll open it again at home,’ they say. Bea taps the little leaf on the outside. ‘That one can be your way to find the top.’ Bryn tucks the edge of the paper between their fingers rather than into a pocket, keeping the leaf in sight."
        "Bea gave the folded welcome to Bryn."
        :after #("show-fold")
        :reveal #(#(sheet bryn.id))
        :pattern "give the folded welcome with ?thing")

      (Beat "leaf-story" "leaf-story" bea.id
        "Bea points to the place on the board where she drew the leaves. ‘I made the long one by mistake. My hand slipped, and I thought I'd have to start again.’ She shows you the movement with her pencil in the air. ‘Then it looked as if it wanted more light, so I kept it.’ She puts the pencil back in her pocket."
        "Bea explained how the long leaf came to be."
        :after #("draw-welcome")
        :pattern "ask ?thing about the long leaf")

      (Beat "gap-story" "gap-story" pavel.id
        "Pavel shows you how he turned his shoulders during the earlier test. ‘I expected to walk straight through,’ he says. ‘Instead, I touched the stool with my boot.’ He makes a small knocking sound with his tongue, and Bea laughs. ‘I saw it wobble,’ she says. Pavel adds that the test changed his idea of how much room the gap gave him."
        "Pavel described what happened during the earlier gap test."
        :after #("clear-gap")
        :pattern "ask ?thing about the gap test")

      (Beat "bryn-story" "bryn-story" bryn.id
        "Bryn rubs their hands together and smiles at Bea. ‘I didn't know you were making anything for me. I thought we were only meeting for a walk.’ Bea says the walk was real too; the welcome was the part she wanted to keep quiet. ‘Then you managed half the surprise,’ Bryn says. ‘I'm glad I came, even if I'm late.’"
        "Bryn explains what they expected from the visit."
        :after #("greet")
        :pattern "ask ?thing about the surprise")

      (Beat "pavel-leaf" "pavel-leaf" pavel.id
        "Pavel holds his thumb and finger close together. ‘Bea's smallest leaf is about this wide,’ he says. ‘She made it after the long one.’ Bea gives him a look. ‘You were watching the whole time?’ ‘Most of it,’ he admits. ‘I was also trying to see round the bend.’ Bryn asks whether the smallest leaf has a stem. ‘It does,’ Bea says."
        "Pavel recalls watching Bea draw the small leaf."
        :after #("greet")
        :pattern "ask ?thing what he noticed")
      )
    :rooms [lane.id bryn-home.id greenhouse.id]
    :closed [bryn-home.id greenhouse.id]
    :cast {bea.id lane.id pavel.id lane.id bryn.id bryn-home.id}
    :props {sheet patch board lane.id stool verge patch lane.id verge lane.id}
    :local {
      sheet (Entity "feature" "the welcome sheet" #("sheet" "welcome")
                    "A sheet of paper for Bea's welcome.")
      board (Entity "feature" "the drawing board" #("board")
                    "A flat board beside the path.")
      stool (Entity "feature" "the small stool" #("stool")
                    "A small stool with a flat top.")
      patch (Entity "feature" "the path patch" #("patch")
                    "A patch of paving on the public path.")
      verge (Entity "feature" "the grassy verge" #("verge")
                    "A strip of grass beside the paving.")}
    :fixtures [sheet board stool patch verge]
    :open-holders {board "on" stool "on" patch "on" verge "on"}
    :aliases {bea.id #("bea") pavel.id #("pavel") bryn.id #("bryn")}
    :answers {"where is the welcome sheet" sheet-place
              "where is the stool" stool-place
              "where is bryn" bryn-place
              "what happened to the path" path-state
              "what is written on the sheet" sheet-words
              "what is the welcome plan" welcome-plan}
    :village v))

(setv common
  #("catch the sheet with bea"
    "suggest a banner across the path to bea"
    "test the gap with pavel"
    "clear the gap with pavel"
    "help write the welcome with bea"
    "watch for the visitor with pavel"
    "welcome the late arrival with pavel"
    "greet bryn beside the board"
    "consider the two welcomes with bea"))

(setv walkthroughs
  {"stool-end"
    (+ common #("choose the stool display with bea"
                "set the welcome on the stool with bea"
                "steady the welcome with pavel"
                "read the stool welcome with bryn"))
   "hand-end"
    (+ common #("choose the folded welcome with bea"
                "fold the welcome with bea"
                "show the folded welcome to bryn"
                "give the folded welcome with bea"))})

(setv optional-walkthroughs
  {"stool-end"
    (+ common #("ask bea about the long leaf"
                "ask pavel about the gap test"
                "ask bryn about the surprise"
                "ask pavel what he noticed"
                "choose the stool display with bea"
                "set the welcome on the stool with bea"
                "steady the welcome with pavel"
                "read the stool welcome with bryn"))
   "hand-end"
    (+ common #("ask bea about the long leaf"
                "ask pavel about the gap test"
                "ask bryn about the surprise"
                "ask pavel what he noticed"
                "choose the folded welcome with bea"
                "fold the welcome with bea"
                "show the folded welcome to bryn"
                "give the folded welcome with bea"))})
