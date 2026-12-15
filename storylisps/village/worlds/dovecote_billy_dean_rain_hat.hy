"A wet edge gives Billy and Tim two ways to go on."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "billy-dean-rain-hat")
      billy (v.fact "billy-dean")
      tim (v.fact "tim-dean")
      anna (v.fact "anna-yu")
      home (v.fact "dovecote-27-stone-arch")
      street (v.fact "stone-arch")
      tray "hat-edge-tray"
      sheet "hat-edge-sheet"
      wet "hat-edge-wet-patch"
      dry "hat-edge-dry-patch"
      peg "hat-edge-peg")

(assert (= (hat.one "owner") billy.id))
(assert (and (= (hat.attribute "base") "nylon")
             (hat.allowed? "shift" billy.id)))
(assert (and (= (get billy.fields "pronouns") "he")
             (= (get tim.fields "pronouns") "he")
             (= (get anna.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in billy.id (tim.targets "parent"))
             (in billy.id (anna.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("billy-dean-rain-hat" "billy-dean" "tim-dean"
                     "anna-yu" "dovecote-27-stone-arch" "stone-arch"))

(defn hat-place [w] (at-item w hat.id))
(defn sheet-place [w] (at-item w sheet))

(defn wet-answer [w]
  (cond
    (in "understand" w.story)
      "The wet edge touched the sheet. The raised hat kept the other patch dry in this little test; that does not prove it will keep out every shower."
    (in "compare" w.story)
      "The edge left a wet patch when it touched the sheet. Under the raised hat, the other patch stayed dry during the test."
    (in "press-edge" w.story)
      "The wet edge touched the sheet and left a patch. Billy Dean has guessed that water gets through the hat, but the guess has not yet been tested."
    True
      "There is no wet patch on the sheet yet. Billy's hat has a wet edge."))

(defn choice-answer [w]
  (cond
    (in "wear-end" w.story)
      "Billy is wearing the hat. The wet edge is away from the sheet."
    (in "peg-end" w.story)
      "Billy's hat is on the peg, with its wet edge in the air."
    (in "wear-fit" w.story)
      "Billy chose to wear the hat and has put it on."
    (in "peg-place" w.story)
      "Billy chose the peg and has placed the hat on it."
    (in "wear-choice" w.story)
      "Billy chose to wear the hat, but has not picked it up yet."
    (in "peg-choice" w.story)
      "Billy chose the peg, but has not moved the hat there yet."
    (in "weigh" w.story)
      "Billy can wear the hat or leave it on the peg to air. He has not chosen."
    True
      "Billy has not chosen what to do with the hat."))

(defn test-answer [w]
  (cond
    (in "compare" w.story)
      "The edge touched one patch. Billy then held the hat above another while the shower fell; that patch stayed dry during the test."
    (in "press-edge" w.story)
      "The edge has touched one patch. There has not yet been a test with the hat held above another patch."
    True
      "The two patches have not yet been tested."))

(defn sheet-answer [w]
  (cond
    (in "compare" w.story)
      (+ (sheet-place w) " One patch got wet from the edge; the other stayed dry under the raised hat.")
    (in "press-edge" w.story)
      (+ (sheet-place w) " A wet patch shows where the edge touched it.")
    True (sheet-place w)))

(setv story-type
  (connected-story
    "Billy Dean's Wet Edge"
    street.id
    "A gust sends Tim's sheet flying across Stone Arch. Billy Dean catches at it with his rain hat, and a drop runs off its brown edge. ‘Oh,’ he says. ‘Perhaps water gets through it.’ Anna reaches for the sheet too late. The shower is light, but Tim wants a dry place to draw, and the sheet is still moving."
    "Catch Tim's sheet, test Billy's guess, and help Billy decide what to do with his hat."
    {"wear-end" #("hat-worn" "Billy goes on wearing his hat; Tim has a dry patch to draw on.")
     "peg-end" #("hat-airing" "Billy leaves his hat on the peg to air; Tim has a dry patch to draw on.")}
    #(
      (Beat "catch" "catch-sheet" tim.id
        "You catch the sheet just before it reaches the wet paving. Tim points to a tray beside him, and you lay the sheet flat on it. The tray gives the paper a little shelter from the breeze. ‘That's the side I want to draw on,’ he says, holding one corner while Anna steadies the other."
        "You caught Tim's sheet and laid it on the tray."
        :reveal #(#(sheet tray))
        :pattern "catch the sheet with ?thing")

      (Beat "press-edge" "press-edge" billy.id
        "Billy brings the hat close so Tim can see the drop on its edge. Tim touches the edge to the sheet before anyone can stop him. A dark patch spreads across the paper. ‘Sorry,’ he says. Billy lifts the cap again, but the patch stays. Anna leans over the tray without touching the wet place."
        "Tim touched the wet edge to the sheet."
        :after #("catch")
        :reveal #(#(wet sheet))
        :pattern "touch the edge with ?thing")

      (Beat "guess" "hear-guess" billy.id
        "‘There it is,’ Billy says. ‘The hat must let water through.’ His low voice is certain, but Anna points at the dark patch. ‘You touched it with a wet edge. Would we see the same thing if the hat stayed above the paper?’ Tim looks from the patch to a clean part of his sheet."
        "Billy Dean guessed that water gets through the hat; Anna suggested a comparison."
        :after #("press-edge")
        :pattern "hear the guess from ?thing")

      (Beat "compare" "compare-patches" billy.id
        "You point to a clean part of the sheet. Billy holds his hat above it while a few drops fall on the crown, keeping the wet edge clear of the paper. When he lifts the hat, that patch is still dry. He sets the cap on the tray, crown up. Tim bends close to see both patches."
        "The raised hat sheltered a second patch during the shower."
        :after #("guess")
        :reveal #(#(dry sheet) #(hat.id tray))
        :pattern "compare the patches with ?thing")

      (Beat "understand" "follow-water" anna.id
        "Anna traces a line in the air from the wet edge to the first patch. ‘That water was already on the edge,’ she says. ‘We saw it touch.’ Billy Dean nods, then points to the dry patch. ‘And this time I kept the edge away.’ Tim smiles. ‘So we know what made my mark, anyway.’"
        "Anna and Billy distinguished contact with the edge from a leak."
        :after #("compare")
        :pattern "follow the water with ?thing")

      (Beat "weigh" "weigh-plans" tim.id
        "Tim wants to use the dry part of the sheet now. Billy wants his hat ready for the next shower. Anna points to a peg on a small stand beside the tray. Billy could leave the cap there to air, or wear it with the wet edge clear of the paper. The hat remains on the tray while they consider."
        "Tim and Billy considered wearing or airing the hat."
        :after #("understand")
        :pattern "weigh the plans with ?thing")

      (Beat "wear-choice" "choose-wearing" billy.id
        "Billy looks up at the pale sky. ‘I'll wear it. If the rain comes back, I won't have to reach for it.’ Tim asks him to keep the edge away from the sheet. ‘I will,’ Billy says. He has made his choice, but the hat is still on the tray, beside the two patches."
        "Billy chose to wear the hat; it remains on the tray."
        :after #("weigh") :group "hat-plan"
        :pattern "choose wearing with ?thing")

      (Beat "wear-fit" "fit-hat" billy.id
        "Billy lifts his hat by the crown and puts it on. A drop falls from the edge onto the paving, not onto Tim's sheet. He tips his head toward Tim. ‘Is that far enough away?’ Tim holds up a hand between the cap and the tray. ‘Yes. I can draw without reaching under it.’"
        "Billy put on his hat."
        :after #("wear-choice")
        :reveal #(#(hat.id billy.id))
        :pattern "fit the hat with ?thing")

      (Beat "wear-turn" "turn-toward-rain" tim.id
        "Tim turns the tray so the dry patch faces him. Billy stands on the other side, the wet edge of his hat away from the paper. Anna watches a small drop slide off the cap. ‘It still has water on it,’ she says. ‘But it doesn't have to touch your drawing.’ Tim starts a line."
        "Tim turned the tray and began his drawing."
        :after #("wear-fit")
        :pattern "turn the tray with ?thing")

      (Beat "wear-end" "finish-wearing" billy.id
        "Billy takes a slow step back and looks at Tim's first line. ‘A roof?’ he asks. ‘Not yet,’ Tim says. ‘It might be a boat.’ Billy laughs and leaves him to decide. The cap stays on Billy's head, ready for the rain; a dark patch and a dry drawing place remain on the sheet."
        "Billy kept the hat on while Tim drew."
        :after #("wear-turn")
        :pattern "finish wearing with ?thing")

      (Beat "peg-choice" "choose-airing" billy.id
        "Billy looks at the peg and then at the wet edge. ‘I'll let it air for a while. I can stand here with you instead of walking on.’ Tim likes the space that gives his drawing. Billy has not moved the hat yet; it is still on the tray, within reach of its owner."
        "Billy chose to air the hat; it remains on the tray."
        :after #("weigh") :group "hat-plan"
        :pattern "choose airing with ?thing")

      (Beat "peg-place" "hang-hat" billy.id
        "Billy lifts the cap from the tray and sets it on the peg. Its round edge hangs clear, with air on both sides. One drop falls to the paving. Tim has more room around the sheet now, though Billy's head is bare. ‘I can see the edge from here,’ Anna says. ‘Let's leave it there a moment.’"
        "Billy placed his hat on the peg."
        :after #("peg-choice")
        :reveal #(#(hat.id peg))
        :pattern "hang the hat with ?thing")

      (Beat "peg-turn" "turn-toward-air" anna.id
        "Anna turns the stand a little so the wet edge of the cap faces the breeze. Billy Dean watches it move, then holds the stand steady until it stops. ‘A bare head is the worse part,’ he says, rubbing his hair. ‘But the edge gets air, and Tim has the whole tray.’ Tim draws on the dry patch."
        "Anna turned the stand so the hat's wet edge faces the breeze."
        :after #("peg-place")
        :pattern "turn the stand with ?thing")

      (Beat "peg-end" "finish-airing" billy.id
        "A few drops remain on the cap's edge, and Billy leaves it on the peg. Tim holds up the sheet without bringing it near the stand. ‘Boat,’ he says, showing the line he has made. ‘A good day for one,’ Billy says, looking at the sky. Anna laughs; Billy's hair is already dotted with rain."
        "Billy left the hat on the peg while Tim drew."
        :after #("peg-turn")
        :pattern "finish airing with ?thing")

      (Beat "sheet-story" "ask-sheet-story" tim.id
        "‘I brought the sheet out to draw with Dad,’ Tim says. ‘I wanted to see the roofs from here, not just remember them.’ He glances up at the houses, then at Anna. ‘Maybe a boat as well. It doesn't have to be a picture of only one thing.’ His quiet voice grows firmer at the last words."
        "Tim explained what he wanted to draw."
        :pattern "ask ?thing about the drawing")

      (Beat "anna-story" "ask-anna-story" anna.id
        "Anna says she stopped to see what Tim was drawing. ‘I work with thread, so I like seeing a line become something,’ she says. ‘A line can look quite wrong until you see where the next one goes.’ Tim asks whether a boat can have a roof. ‘It's your boat,’ Anna says. ‘Try it and see.’"
        "Anna explained why she stopped to watch."
        :pattern "ask ?thing about lines")

      (Beat "hat-story" "ask-hat-story" billy.id
        "‘It's my rain hat,’ Billy says. ‘Nylon, with a gray trim. I keep it on a hook at home when I'm not using it.’ He holds his hands apart to show its small oval shape. ‘It's light enough that I sometimes forget I've got it. Today I remembered when the first drops came down.’"
        "Billy described his own rain hat."
        :pattern "ask ?thing about his hat")

      (Beat "seam-story" "ask-seam-story" billy.id
        "Billy recalls how he held the cap above the clean patch. ‘I kept the wet edge clear, even where the seam comes round,’ he says. ‘The patch underneath stayed dry for those few drops.’ He doesn't say what would happen in a long shower. Tim likes that answer better than a guess about every kind of rain."
        "Billy recalled the short test above the clean patch."
        :after #("compare")
        :pattern "ask ?thing about the seam")

      (Beat "tim-test" "ask-tim-test" tim.id
        "‘I thought I'd made a mess of all of it,’ Tim says, remembering the first dark patch. ‘Then Dad held the hat above another bit, and that bit stayed dry.’ He points to the place where he touched the edge. ‘I did that part too fast. Next time I'll look at what is wet before I touch the paper.’"
        "Tim recalled his touch and the comparison."
        :after #("understand")
        :pattern "ask ?thing what he learned")

      (Beat "wind-story" "ask-wind-story" anna.id
        "Anna remembers the gust that sent the sheet moving. ‘It didn't need much wind,’ she says. ‘A light sheet can go before a hand gets to it.’ She presses her palm flat in the air, as if holding a corner. Tim grins. ‘I saw you reach.’ ‘And I saw you both reach faster,’ she answers."
        "Anna remembered the gust and how they tried to catch the sheet."
        :after #("compare")
        :pattern "ask ?thing about the gust")

      (Beat "plan-story" "ask-plan-story" billy.id
        "‘A hat on my head is ready when I need it,’ Billy says. ‘On the peg, its edge gets air and the tray has more space.’ He looks at Tim's sheet. ‘Either way, I can keep the wet edge off that paper.’ Anna asks if he wants her to hold the stand if he uses it. Billy thanks her."
        "Billy Dean described the benefit of each plan."
        :after #("weigh")
        :pattern "ask ?thing about the plans")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {billy.id street.id tim.id street.id anna.id street.id}
    :props {hat.id billy.id tray street.id sheet street.id
            wet None dry None peg street.id}
    :local {
      tray (Entity "feature" "the drawing tray" #("tray")
              "A shallow tray beside the public path.")
      sheet (Entity "feature" "Tim's sheet" #("sheet" "paper")
               "Tim's sheet has room for a drawing.")
      wet (Entity "feature" "the wet patch" #("wet patch")
             "A dark patch where the wet edge touched the sheet.")
      dry (Entity "feature" "the dry patch" #("dry patch")
             "The part of the sheet sheltered during the short test.")
      peg (Entity "feature" "the airing peg" #("peg" "stand")
             "A peg on a small stand, beside the drawing tray.")}
    :fixtures [hat.id tray sheet wet dry peg]
    :open-holders {tray "on" sheet "on" peg "on"}
    :details {hat.id "A small brown nylon cap with gray trim and a round edge."
              street.id "Stone Arch has a paved path and a low curb. A tray and a small stand are beside the path."}
    :aliases {billy.id #("billy") tim.id #("tim") anna.id #("anna")
              hat.id #("hat" "rain hat")}
    :answers {"where is billys hat" hat-place
              "where is tims sheet" sheet-answer
              "why is the sheet wet" wet-answer
              "what did the test show" test-answer
              "what did billy choose" choice-answer}
    :village v))

(setv common #("catch the sheet with tim"
               "touch the edge with billy"
               "hear the guess from billy"
               "compare the patches with billy"
               "follow the water with anna"
               "weigh the plans with tim"))

(setv walkthroughs
  {"wear-end" (+ common #("choose wearing with billy"
                           "fit the hat with billy"
                           "turn the tray with tim"
                           "finish wearing with billy"))
   "peg-end" (+ common #("choose airing with billy"
                          "hang the hat with billy"
                          "turn the stand with anna"
                          "finish airing with billy"))})

(setv long-common
  #("catch the sheet with tim"
    "ask tim about the drawing"
    "ask anna about lines"
    "ask billy about his hat"
    "touch the edge with billy"
    "hear the guess from billy"
    "compare the patches with billy"
    "ask billy about the seam"
    "ask anna about the gust"
    "follow the water with anna"
    "ask tim what he learned"
    "weigh the plans with tim"
    "ask billy about the plans"))

(setv optional-walkthroughs
  {"wear-end" (+ long-common #("choose wearing with billy"
                                "fit the hat with billy"
                                "turn the tray with tim"
                                "finish wearing with billy"))
   "peg-end" (+ long-common #("choose airing with billy"
                               "hang the hat with billy"
                               "turn the stand with anna"
                               "finish airing with billy"))})
