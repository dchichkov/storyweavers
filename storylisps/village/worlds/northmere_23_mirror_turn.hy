"An unexpected wet stripe interrupts Nell and Bryn's paper boat routine."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "northmere-23-mirror-turn")
      street (v.fact "mirror-turn")
      road (v.fact "dock-leaf")
      bryn (v.fact "bryn-lake")
      nell (v.fact "nell-lake")
      pavel (v.fact "pavel-cruz")
      patch "boat-turn-patch"
      boat "boat-turn-paper-boat"
      stripe "boat-turn-blue-stripe"
      cup "boat-turn-cup"
      board "boat-turn-board"
      rack "boat-turn-rack")

(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (get bryn.fields "pronouns") "they")
             (in bryn.id (home.targets "residents"))))
(assert (and (= (get nell.fields "pronouns") "she")
             (in bryn.id (nell.targets "parent"))))
(assert (and (= (get pavel.fields "pronouns") "he")
             (in pavel.id (bryn.targets "neighbor"))))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("northmere-23-mirror-turn" "mirror-turn" "dock-leaf"
                     "bryn-lake" "nell-lake" "pavel-cruz"))

(defn boat-place [w]
  (at-item w boat))

(defn stripe-place [w]
  (at-item w stripe))

(defn boat-plan [w]
  (cond
    (in "standing-end" w.story)
      "Nell chose a standing boat. It has its stripe inside."
    (in "flat-end" w.story)
      "Nell chose a flat boat. Its stripe rests beside it."
    (in "standing-boat" w.story)
      "The boat stands on the rack. The stripe has not yet been placed inside."
    (in "flat-boat" w.story)
      "The boat is flat on the board. The stripe has not yet been placed beside it."
    (in "choose-standing" w.story)
      "Nell chose the standing way. The boat has not been moved yet."
    (in "choose-flat" w.story)
      "Nell chose the flat way. The boat has not been moved yet."
    (in "compare-ways" w.story)
      "Nell can choose a flat boat with its stripe beside it, or a standing boat with the stripe inside."
    True
      "Nell has not chosen what to do with the boat."))

(defn stripe-story [w]
  (cond
    (in "spot-dots" w.story)
      "The blue stripe came loose when Bryn pulled the boat's wet edge. The dots underneath showed that its blue face was wet."
    (in "pull-edge" w.story)
      "The stripe came loose when Bryn pulled the boat's wet edge. Nobody has checked its underside yet."
    True
      "The stripe is still inside the paper boat. Bryn has not pulled the wet edge."))

(defn nell-wish [w]
  (cond
    (in "standing-end" w.story)
      "Nell wanted a boat that could stand. She chose the rack and can see the blue by looking inside."
    (in "flat-end" w.story)
      "Nell wanted to see the blue. She chose the board, where the stripe is beside the flat boat."
    (in "compare-ways" w.story)
      "Nell wants to see the blue and also likes the boat standing up. She can choose which matters more now."
    (in "greet-nell" w.story)
      "Nell wants to keep the blue stripe with her paper boat."
    True
      "Nell is looking at her wet paper boat and its blue stripe."))

(defn board-story [w]
  (cond
    (in "test-supports" w.story)
      "The board has a dry top. The little rack has a gap that can hold a boat upright."
    True
      "The board and the little rack are beside the patch, but their tops have not been tested."))

(setv story-type
  (connected-story
    "Nell's Blue Boat on the Turn"
    street.id
    "A cup tips with a little clack on Mirror Turn. Water runs under Nell's paper boat, and its blue stripe sticks to the wet fold. Nell stops with her hand in the air. Bryn bends beside her; Pavel, their neighbour, is passing on the paved street. A dry board and a little rack stand nearby. Nell says, ‘It was going to be a boat all the way.’"
    "Help Nell find a place for her wet paper boat and its blue stripe."
    {"flat-end" #("blue-beside-boat"
                  "The flattened boat and its blue stripe remain side by side on the board.")
     "standing-end" #("blue-inside-boat"
                      "The boat remains upright on the rack, with the blue stripe inside.")}
    #((Beat "greet-nell" "greet-nell" nell.id
        "Nell points at the boat, not the cup. ‘We make one before we go out,’ she says. ‘I carry it, and Bryn says where it might sail.’ Today she wanted the blue stripe to be water inside it. Bryn gives her a quick smile. ‘I was about to say it could sail past the bend. Then the cup went over.’"
        "Nell described the boat routine." :pattern "hear the boat story from ?thing")

      (Beat "pull-edge" "pull-edge" bryn.id
        "Bryn tries to free the folded edge with a fingertip. The wet paper holds for a moment, then the blue stripe comes away and falls onto the patch. ‘Oh. I thought it was part of the fold,’ they say. Nell makes a small sound and bends closer. The boat is still on the patch; the loose stripe lies beside it."
        "Bryn pulled the edge and the stripe came loose."
        :after #("greet-nell") :reveal #(#(stripe patch))
        :pattern "ask ?thing to free the edge")

      (Beat "spot-dots" "spot-dots" stripe
        "You look at the loose stripe without lifting it. Tiny blue dots show on the damp patch just under one end. Pavel bends his head. ‘The blue side was down when it fell,’ he says. Nell looks from the dots to the stripe. If the wet blue is pressed against the boat, it could leave a mark there too."
        "The dots showed that the blue face was wet."
        :after #("pull-edge") :pattern "study the dots by ?thing")

      (Beat "hear-pavel" "hear-pavel" pavel.id
        "Pavel had seen the stripe come away as he passed. ‘I nearly said to press it straight back on,’ he admits. ‘Those dots changed my mind.’ He points with one finger, keeping his hands to himself. ‘It can dry apart from the boat. Or Nell can keep it inside, blue side up, if she wants them together now.’"
        "Pavel changed his suggestion after seeing the dots."
        :after #("spot-dots") :pattern "hear the new idea from ?thing")

      (Beat "test-supports" "test-supports" board
        "You touch the board's top with one finger. It is dry. Beside it, the little rack has a gap just wide enough for the folded bottom of the boat. Bryn watches your hand. ‘Flat on the board, or standing in the rack,’ they say. Nell peers into the gap and puts two fingers apart to show how wide it is."
        "You found a dry board and a gap in the rack."
        :after #("spot-dots") :pattern "test the top of ?thing")

      (Beat "find-crease" "find-crease" nell.id
        "Nell points to the long crease in the paper. ‘I can make it flat again,’ she says. ‘But then it won't stand like a boat.’ Bryn lets her show you the crease without pressing it. ‘And if it stands,’ Nell adds, ‘the blue can go inside like water.’ She looks at the board, then at the rack."
        "Nell identified the crease and the two shapes."
        :after #("spot-dots") :pattern "follow the fold with ?thing")

      (Beat "compare-ways" "compare-ways" nell.id
        "You tell Nell what you found. The board has room for the boat and stripe side by side; the rack can hold the boat open, with the stripe inside. ‘I like seeing all the blue,’ she says. ‘I like a standing boat too.’ Bryn waits while she looks at both places. Neither the boat nor the stripe has moved."
        "Nell considered the two places."
        :after #("hear-pavel" "test-supports" "find-crease")
        :pattern "compare the places with ?thing")

      (Beat "choose-flat" "choose-flat" nell.id
        "Nell points to the board. ‘I want to see the whole blue bit,’ she says. She knows the boat will have to be flattened for this way. Bryn nods and gives you room beside the patch. Pavel keeps the board steady with a finger at its far edge. For now, the boat and the stripe remain on the patch."
        "Nell chose the flat way without moving the paper."
        :after #("compare-ways") :group "boat-place-choice"
        :pattern "choose the flat way with ?thing")

      (Beat "flat-boat" "flat-boat" boat
        "You lift the boat by its dry edge and press the old crease gently open. The paper settles flat on the dry board. Nell watches the shape change. ‘It looks smaller,’ she says, with a little disappointment. Bryn points to the long fold still showing in the paper. ‘You can see where the boat was made.’ The stripe remains on the patch."
        "You flattened the boat on the board."
        :after #("choose-flat") :reveal #(#(boat board))
        :pattern "flatten ?thing on the board")

      (Beat "flat-stripe" "flat-stripe" stripe
        "You lift the stripe by its pale end and lay it blue side up beside the flat boat. The blue is all in view, with a little space between it and the folded paper. Nell puts her chin close to the board. ‘There it is,’ she says. The dots remain on the patch where the stripe had fallen."
        "You placed the stripe beside the flat boat."
        :after #("flat-boat") :reveal #(#(stripe board))
        :pattern "lay ?thing beside the boat")

      (Beat "flat-end" "flat-end" nell.id
        "Nell follows the blue stripe with one finger in the air. ‘It isn't standing,’ she says, ‘but I can see every bit.’ Bryn stands beside her and lets her take her time. Pavel lifts his finger from the far edge of the board. The flat paper stays where you placed it, and the stripe stays beside it."
        "Nell kept the whole stripe in view."
        :after #("flat-stripe") :pattern "finish the flat boat with ?thing")

      (Beat "choose-standing" "choose-standing" nell.id
        "Nell points to the little rack. ‘A boat stands up,’ she says. ‘Please put the blue inside it.’ Bryn reminds her that the sides will hide some blue from where she stands. Nell bends and looks down into the empty gap. ‘I'll look from above.’ The choice made, she waits; the paper has not moved yet."
        "Nell chose the standing way without moving the paper."
        :after #("compare-ways") :group "boat-place-choice"
        :pattern "choose the standing way with ?thing")

      (Beat "standing-boat" "standing-boat" boat
        "You lift the boat by its dry edge and fit its folded bottom into the rack's gap. The sides open a little, and the boat stands without your hand. Nell gives a quick smile. Bryn looks down between the sides. ‘There's room for the stripe,’ they say. It is still on the patch, with its blue face showing."
        "You set the boat upright on the rack."
        :after #("choose-standing") :reveal #(#(boat rack))
        :pattern "stand ?thing in the rack")

      (Beat "standing-stripe" "standing-stripe" stripe
        "You lift the stripe by its pale end and set it blue side up inside the boat. From the side, the paper wall hides most of the blue. Nell rises on her toes, then asks Bryn to point it out from above. ‘There! Water,’ she says. The boat remains upright in the rack, with the stripe inside."
        "You placed the stripe inside the standing boat."
        :after #("standing-boat") :reveal #(#(stripe boat))
        :pattern "set ?thing inside the boat")

      (Beat "standing-end" "standing-end" nell.id
        "Nell walks a little way around the rack, looking down at her boat from each side. ‘It can sail past the bend now,’ she says. Bryn laughs softly. ‘And perhaps past Pavel too.’ Pavel steps aside and makes room for the little boat's imagined journey. The paper boat stays standing, its blue stripe tucked inside."
        "Nell kept the boat standing with its stripe inside."
        :after #("standing-stripe") :pattern "finish the standing boat with ?thing")

      (Beat "remember-routine" "remember-routine" nell.id
        "Nell tells you about an earlier boat. ‘That one went past a tree and a big stone,’ she says. Bryn remembers saying the stone was an island. Nell shakes her head. ‘It was a whale.’ Bryn gives the matter some thought. ‘Then I think the whale was very patient with our boat.’ Nell grins at them."
        "Nell recalled an earlier imagined journey."
        :after #("greet-nell") :pattern "ask ?thing about another boat")

      (Beat "remember-pull" "remember-pull" bryn.id
        "‘I saw the edge stuck and thought a little pull would help,’ Bryn says. ‘I didn't see that the stripe was caught there too.’ They curl a finger against their palm to show the short movement they made. ‘Nell saw it fall before I did.’ Nell nods once, looking pleased to have been the first to notice."
        "Bryn recalled the mistaken pull."
        :after #("pull-edge") :pattern "ask ?thing about the pull")

      (Beat "ask-about-dots" "ask-about-dots" pavel.id
        "Pavel holds up a finger as if there were a tiny dot on it. ‘I saw blue on the patch before I thought about the wet side,’ he says. ‘Then you looked underneath and I understood.’ He smiles at Nell. ‘A little mark can tell us which side touched.’ Nell holds up her own finger and makes a dot in the air."
        "Pavel recalled what the dots showed him."
        :after #("spot-dots") :pattern "ask ?thing about the dots")

      (Beat "tap-cup" "tap-cup" cup
        "You tap the side of the cup. It makes the same little clack you heard when it tipped. Nell tries the sound with her tongue: ‘Clack.’ Bryn answers with a much softer one, and Pavel's is so low that Nell asks him to do it again. The cup stays on its side; none of you needs to move it for the game."
        "You made a sound with the cup."
        :after #("greet-nell") :pattern "tap the side of ?thing")

      (Beat "ask-about-blue" "ask-about-blue" nell.id
        "‘I made the blue water before we came out,’ Nell says. She holds her hands apart to show you the long stripe she made. ‘Bryn said the boat needed somewhere to go. I said it needed water first.’ Bryn puts a hand over their heart. ‘You were right. My boat would have had a very dry trip.’"
        "Nell recalled making the blue water."
        :after #("greet-nell") :pattern "ask ?thing about blue water")

      (Beat "ask-about-rack" "ask-about-rack" pavel.id
        "Pavel shows you the gap in the little rack with two fingers held apart. ‘A folded bottom can sit in there,’ he says. ‘The sides don't have to be pressed down.’ He remembers Nell looking into the gap when you tested the board. ‘She saw it was just wide enough before I did. I was still looking at the top.’"
        "Pavel described the rack's gap."
        :after #("test-supports") :pattern "ask ?thing about the gap"))
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {bryn.id street.id nell.id street.id pavel.id street.id}
    :props {patch street.id boat patch stripe boat cup patch
            board street.id rack street.id}
    :local {patch (Entity "feature" "clear patch" #("patch")
                   "A clear patch beside the paved way.")
            boat (Entity "feature" "paper boat" #("boat")
                  "Nell folded this little boat from paper.")
            stripe (Entity "feature" "blue stripe" #("stripe")
                    "A narrow strip of paper, blue on one side and pale on the other.")
            cup (Entity "feature" "cup" #()
                 "A small cup lying on its side.")
            board (Entity "feature" "dry board" #("board")
                   "A small board with room for the paper boat and stripe.")
            rack (Entity "feature" "little rack" #("rack")
                  "A small rack with a gap across its top.")}
    :fixtures [patch boat stripe cup board rack]
    :open-holders {patch "on" boat "in" board "on" rack "on"}
    :aliases {bryn.id #("bryn") nell.id #("nell") pavel.id #("pavel")}
    :answers {"where is the boat" boat-place
              "where is the stripe" stripe-place
              "what is the boat plan" boat-plan
              "what happened to the stripe" stripe-story
              "what does nell want" nell-wish
              "what did you find" board-story}
    :village v))

(setv common
  #("hear the boat story from nell"
    "where is the boat"
    "where is the stripe"
    "ask bryn to free the edge"
    "where is the boat"
    "where is the stripe"
    "study the dots by blue stripe"
    "hear the new idea from pavel"
    "test the top of dry board"
    "follow the fold with nell"
    "compare the places with nell"))

(setv flat-route
  #("where is the boat"
    "where is the stripe"
    "choose the flat way with nell"
    "where is the boat"
    "where is the stripe"
    "flatten paper boat on the board"
    "where is the boat"
    "where is the stripe"
    "lay blue stripe beside the boat"
    "where is the boat"
    "where is the stripe"
    "finish the flat boat with nell"))

(setv standing-route
  #("where is the boat"
    "where is the stripe"
    "choose the standing way with nell"
    "where is the boat"
    "where is the stripe"
    "stand paper boat in the rack"
    "where is the boat"
    "where is the stripe"
    "set blue stripe inside the boat"
    "where is the boat"
    "where is the stripe"
    "finish the standing boat with nell"))

(setv walkthroughs
  {"flat-end" (+ common flat-route)
   "standing-end" (+ common standing-route)})

(setv optional-walkthroughs
  {"standing-end"
   (+ common
      #("ask nell about another boat"
        "ask bryn about the pull"
        "ask pavel about the dots"
        "tap the side of cup"
        "ask nell about blue water"
        "ask pavel about the gap"
        "go to dock leaf"
        "go to mirror turn")
      standing-route)})
