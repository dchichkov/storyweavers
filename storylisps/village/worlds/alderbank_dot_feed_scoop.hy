(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "alderbank-dot-feed-scoop")
      jules (v.fact "jules-penn")
      rafi (v.fact "rafi-penn")
      dot (v.fact "alderbank-dot")
      home (v.fact "alderbank-23-brook-turn")
      street (v.fact "brook-turn")
      next-street (v.fact "miller-row")
      tray "dot-lesson-tray"
      patch "dot-lesson-patch"
      pan "dot-lesson-pan"
      box "dot-lesson-box"
      grain "dot-lesson-grain")

(assert (and (= (scoop.one "owner") jules.id)
             (= (scoop.one "used-with") dot.id)))
(assert (and (= (scoop.attribute "base") "tin")
             (= (scoop.attribute "loan") "ask")
             (scoop.allowed? "shift" jules.id)))
(assert (and (= (get jules.fields "pronouns") "he")
             (= (get rafi.fields "pronouns") "he")
             (= (get dot.fields "pronouns") "it")))
(assert (and (= (home.one "street") street.id)
             (= (get home.fields "access") "family")))
(assert (and (= (street.attribute "access") "open")
             (in next-street.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("alderbank-dot-feed-scoop" "jules-penn" "rafi-penn"
                     "alderbank-dot" "alderbank-23-brook-turn"
                     "brook-turn" "miller-row"))

(defn scoop-place [w] (at-item w scoop.id))
(defn grain-place [w] (at-item w grain))

(defn first-try [w]
  (if (in "quick-shake" w.story)
    "Rafi tried a quick shake. Grain went over the round edge and onto the patch."
    "Rafi hasn't tried the scoop yet."))

(defn lesson-state [w]
  (cond
    (in "practice-edge" w.story)
    "Jules showed Rafi the round edge. Rafi then moved grain from the pan into the scoop with a slow turn."
    (in "show-edge" w.story)
    "Jules showed Rafi how the round edge lets a little grain move at a time. Rafi hasn't tried that turn yet."
    (in "invite-lesson" w.story)
    "Jules is ready to teach. He wants Rafi to watch the edge rather than shake fast."
    (in "quick-shake" w.story)
    "Jules didn't agree with the quick shake. The grain on the patch gives him something to teach about."
    True "Rafi wants to try, and Jules is watching."))

(defn plan-state [w]
  (cond
    (in "hand-lift" w.story)
    "Jules is holding the empty scoop; the grain is in the pan."
    (in "box-place" w.story)
    "The scoop is in the open box with the grain still in it."
    (in "hand-empty" w.story)
    "The grain is in the pan and the empty scoop is still on the tray."
    (in "box-ready" w.story)
    "The box is beside the pan. The scoop is still on the tray."
    (in "choose-hand" w.story)
    "Jules will take the scoop in his hand, but it is still on the tray."
    (in "choose-box" w.story)
    "Rafi wants the scoop in the box for another look, but it is still on the tray."
    (in "compare-places" w.story)
    "Jules can hold the scoop for the walk home, or Rafi can leave it in the open box for a little longer."
    True "They haven't chosen where to leave the scoop."))

(defn dot-state [w]
  (if (in "dot-talk" w.story)
    "Jules said Dot is at home. He brought its scoop outside for this practice."
    "Dot is at home; Jules brought its scoop outside."))

(setv story-type
  (connected-story
    "The Grain at Dot's Round Edge"
    street.id
    "A dry rattle comes from the tray on Brook Turn. Rafi has a hand near Dot's small cream scoop, and the grain inside runs toward its round edge. Jules has brought the scoop out from home for Rafi to try; Dot is at home. A pan and an open box wait beside the tray. Rafi looks up at you. ‘Should I shake it fast?’"
    "Help Rafi learn from his first try, then decide with him and Jules where the scoop should rest."
    {"hand-end" #("scoop-in-hand" "Jules holds the empty scoop, ready to carry it home.")
     "box-end" #("scoop-in-box" "The scoop and grain remain visible in the open box for another look.")}
    #(
      (Beat "quick-shake" "suggest-shake" rafi.id
        "‘A quick shake,’ you suggest. Jules says softly, ‘I don't think fast will help.’ Rafi tries it anyway. The scoop tips, grain rattles over its edge, and a little pile lands on the paving. Rafi sets the scoop back on the tray and looks at the pile. ‘Oh. I thought it would all stay together.’"
        "Rafi tried a quick shake; the grain fell onto the patch."
        :reveal #(#(grain patch))
        :pattern "suggest a quick shake to ?thing")

      (Beat "invite-lesson" "invite-teaching" jules.id
        "Jules starts to reach for the scoop, then stops when you ask him to show Rafi instead. He has a quick smile. ‘All right. First, let's get the grain where we can see it. Then I'll show you what that edge does.’ Rafi crouches by the patch. ‘I want to try again,’ he says, not quite looking at Jules."
        "Jules agreed to teach Rafi from the spill."
        :after #("quick-shake")
        :pattern "invite ?thing to teach")

      (Beat "move-pan" "slide-pan" rafi.id
        "You slide the shallow pan beside the grain. Its bottom makes a soft scrape on the paving. Rafi holds one side while you settle it on the clear patch. ‘That can catch it,’ he says. Jules points to the low rim and waits for Rafi to decide how to get the grain over it."
        "The pan is on the patch beside the grain."
        :after #("invite-lesson")
        :reveal #(#(pan patch))
        :pattern "slide the pan with ?thing")

      (Beat "gather-grain" "gather-spill" rafi.id
        "Rafi uses his hands to sweep the little pile over the low rim of the pan. A few grains click against the tin. You hold the pan still while he gathers the last of them, and he looks pleased when he can see the whole pile again. ‘It didn't go as far as I thought,’ he says."
        "Rafi gathered the spilled grain into the pan."
        :after #("move-pan")
        :reveal #(#(grain pan))
        :pattern "gather the grain with ?thing")

      (Beat "show-edge" "show-round-edge" jules.id
        "Jules takes the empty scoop from the tray and holds its round edge above the pan. ‘Watch this side, not my hand,’ he says. He turns the scoop slowly, stops, then turns it a little more. Rafi follows the edge with a finger in the air. Jules returns the empty scoop to the tray. ‘Now you try with grain.’"
        "Jules demonstrated a slow turn and returned the scoop to the tray."
        :after #("gather-grain")
        :pattern "ask ?thing to show the edge")

      (Beat "practice-edge" "practice-turn" rafi.id
        "Rafi lifts the scoop and draws grain into it from the pan. He starts to turn his wrist quickly, catches himself, and slows down. The grain settles inside rather than going over the far edge. He sets the scoop back on the tray. ‘I watched the side that time,’ he says. Jules nods, and Rafi grins at him."
        "Rafi practiced the slow turn and left the grain in the scoop."
        :after #("show-edge")
        :reveal #(#(grain scoop.id))
        :pattern "practice the slow turn with ?thing")

      (Beat "compare-places" "compare-places" jules.id
        "Jules looks toward home. ‘I can empty it and hold it until we go in.’ Rafi points to the open box. ‘Or leave it there a little longer? I want to see the grain against that edge again.’ Jules considers both. He owns the scoop and agrees to either; neither of them has moved it from the tray."
        "Jules agreed to two places for the scoop."
        :after #("practice-edge")
        :pattern "weigh the two places with ?thing")

      (Beat "choose-hand" "choose-hand" jules.id
        "You suggest that Jules hold the scoop for the walk home. He likes that: he can take it back to its shelf when they go in. Rafi asks to see the grain emptied first, so he can watch the edge once more. Jules agrees. The scoop and its grain remain on the tray while they get ready."
        "Jules chose to hold the scoop; it remains on the tray."
        :after #("compare-places")
        :group "scoop-place-choice"
        :pattern "choose the hand for ?thing")

      (Beat "hand-empty" "empty-to-pan" rafi.id
        "Rafi steadies the pan while Jules lifts the scoop. Jules turns the round edge down a little at a time; grain runs into the pan with a light rattle. Rafi asks him to stop halfway, then to finish. Jules sets the empty scoop back on the tray. ‘That was two small turns,’ Rafi says."
        "Jules emptied the grain into the pan and returned the scoop to the tray."
        :after #("choose-hand")
        :reveal #(#(grain pan))
        :pattern "watch the grain run with ?thing")

      (Beat "hand-lift" "lift-for-home" jules.id
        "Jules lifts the empty scoop from the tray and holds it by its firm grip. The cream tin catches a little soft light. ‘I'll carry this in when we're ready,’ he says. Rafi looks into the pan, then at Jules's hand. The grain stays in the pan; Jules hasn't taken the scoop home yet."
        "Jules lifted and holds the empty scoop."
        :after #("hand-empty")
        :reveal #(#(scoop.id jules.id))
        :pattern "ask ?thing to hold the scoop")

      (Beat "hand-end" "finish-hand" rafi.id
        "Rafi holds the pan steady and asks whether he can try another slow turn another day. ‘Yes,’ Jules says. ‘You can tell me what to watch next time.’ Rafi smiles at that. Jules keeps the empty scoop in his hand, while the grain lies in the pan on the patch beside the tray."
        "Jules holds the scoop and Rafi has the grain in the pan."
        :after #("hand-lift")
        :pattern "finish the hand lesson with ?thing")

      (Beat "choose-box" "choose-box" rafi.id
        "You agree with Rafi that the open box would give him another look. Jules says the scoop can stay there for a little while. ‘Please leave the grain in it for now,’ Rafi adds. He points to the space beside the pan. The scoop is still on the tray; choosing the box hasn't moved it."
        "Rafi chose the open box; the scoop remains on the tray."
        :after #("compare-places")
        :group "scoop-place-choice"
        :pattern "choose the box with ?thing")

      (Beat "box-ready" "settle-box" rafi.id
        "You set the open box on the patch beside the pan. Rafi presses a corner to see whether it will sit flat. It rocks once on the paving, so together you turn it until its bottom is steady. Jules watches the scoop on the tray. ‘There's room for the whole thing,’ Rafi says."
        "The open box is steady on the patch."
        :after #("choose-box")
        :reveal #(#(box patch))
        :pattern "settle the box with ?thing")

      (Beat "box-place" "place-in-box" jules.id
        "At your request, Jules lifts his scoop from the tray and sets it in the open box. The grain stays inside; he keeps the round edge level as he lowers it. Rafi leans over, then shifts aside so you can see too. The cream scoop is visible against the bottom of the box."
        "Jules placed the filled scoop in the open box."
        :after #("box-ready")
        :reveal #(#(scoop.id box))
        :pattern "ask ?thing to set the scoop in the box")

      (Beat "box-end" "finish-box" rafi.id
        "Rafi points at the little space between the grain and the scoop's round edge. ‘That's what I couldn't see when I shook it.’ Jules bends beside him. ‘I couldn't see it from where I stood, either.’ They leave the box open for another look; the scoop and grain remain inside it."
        "The scoop and grain remain visible in the open box."
        :after #("box-place")
        :pattern "finish the box lesson with ?thing")

      (Beat "shake-talk" "recall-shake" rafi.id
        "Rafi makes a quick shaking motion with an empty hand. ‘I thought fast meant the grain would stay in the middle,’ he says. ‘It went the other way.’ He turns his palm over and watches it for a moment. ‘I didn't know my hand could make the edge go down that far.’"
        "Rafi described what he expected from the quick shake."
        :after #("quick-shake")
        :pattern "ask ?thing about the first shake")

      (Beat "edge-talk" "discuss-edge" jules.id
        "Jules draws a small curve in the air. ‘The edge isn't sharp, so I can watch the grain roll over it. A little turn lets me stop before more follows.’ He speaks quietly, but Rafi comes close to hear him. ‘I like seeing the bit that's about to move,’ Jules adds."
        "Jules explained what he watches at the round edge."
        :after #("show-edge")
        :pattern "ask ?thing about the round edge")

      (Beat "try-talk" "recall-practice" rafi.id
        "‘I nearly did the fast bit again,’ Rafi admits. He shows you the start of the turn with his empty hand, then slows it. ‘But I could see the edge before the grain got there.’ He asks Jules whether grownups have to practice too. Jules's quick smile is answer enough at first."
        "Rafi described catching himself during the slow turn."
        :after #("practice-edge")
        :pattern "ask ?thing about his slow turn")

      (Beat "dot-talk" "ask-about-dot" jules.id
        "‘Dot's at home,’ Jules says. ‘I brought its scoop out so Rafi could practice with me here.’ Rafi gives a low cluck and then laughs at himself. Jules says Dot's grain has a way of making a good rattle in tin, but today he wants Rafi to see how it moves as well as hear it."
        "Jules said Dot is at home and explained why he brought the scoop out."
        :after #("invite-lesson")
        :pattern "ask ?thing about dot")

      (Beat "box-talk" "discuss-box" rafi.id
        "Rafi runs a finger along the upper edge of the box. ‘I like that I can look down into it,’ he says. ‘A hand goes all the way around a grip, but the box has space around the scoop.’ He tips his head to one side. ‘I can see the round bit from here.’"
        "Rafi explained why the open box is interesting to him."
        :after #("compare-places")
        :pattern "ask ?thing about the box")

      (Beat "shelf-talk" "discuss-shelf" jules.id
        "Jules says the scoop has a shelf at home. ‘I brought it out for this, so I'll take it back when we're done here.’ He touches the tray, not the scoop. ‘I like knowing where to find a small thing. Rafi likes knowing how it works. Today we both get something to look at.’"
        "Jules described the scoop's usual shelf."
        :after #("invite-lesson")
        :pattern "ask ?thing about the shelf")
      )
    :rooms [street.id next-street.id home.id]
    :closed [home.id]
    :cast {jules.id street.id rafi.id street.id}
    :props {scoop.id tray grain scoop.id tray street.id patch street.id
            pan street.id box street.id}
    :local {
      tray (Entity "feature" "the low tray" #("tray")
                   "A low tray with a flat place for the scoop.")
      patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the tray.")
      pan (Entity "feature" "the shallow pan" #("pan")
                  "A shallow pan with a low rim.")
      box (Entity "feature" "the open box" #("box")
                  "A small open box with a flat bottom.")
      grain (Entity "feature" "the practice grain" #("grain")
                    "A little pile of dry grain.")}
    :fixtures [scoop.id grain tray patch pan box]
    :open-holders {tray "on" patch "on" pan "in" box "in" scoop.id "in"}
    :aliases {jules.id #("jules") rafi.id #("rafi") scoop.id #("scoop")}
    :answers {
      "where is the scoop" scoop-place
      "where is the grain" grain-place
      "what did rafi try" first-try
      "what is the lesson" lesson-state
      "what is the plan" plan-state
      "where is dot" dot-state}
    :village v))

(setv common
  #("suggest a quick shake to rafi"
    "where is the scoop"
    "where is the grain"
    "invite jules to teach"
    "slide the pan with rafi"
    "gather the grain with rafi"
    "where is the grain"
    "ask jules to show the edge"
    "practice the slow turn with rafi"
    "where is the grain"
    "weigh the two places with jules"))

(setv walkthroughs
  {"hand-end"
    (+ common #("choose the hand for jules"
                "where is the scoop"
                "watch the grain run with rafi"
                "where is the grain"
                "ask jules to hold the scoop"
                "where is the scoop"
                "finish the hand lesson with rafi"))
   "box-end"
    (+ common #("choose the box with rafi"
                "where is the scoop"
                "settle the box with rafi"
                "ask jules to set the scoop in the box"
                "where is the scoop"
                "finish the box lesson with rafi"))})

(setv optional-walkthroughs
  {"hand-end"
    (+ common #("ask rafi about the first shake"
                "ask jules about the round edge"
                "ask rafi about his slow turn"
                "ask jules about dot"
                "ask rafi about the box"
                "ask jules about the shelf"
                "go to miller row"
                "go to brook turn"
                "choose the hand for jules penn"
                "what is the plan"
                "watch the grain run with rafi penn"
                "where is the grain"
                "ask jules to hold the scoop"
                "where is the scoop"
                "finish the hand lesson with rafi"))
   "box-end"
    (+ common #("ask jules about the shelf"
                "ask rafi about the first shake"
                "ask jules about dot"
                "ask jules about the round edge"
                "ask rafi about his slow turn"
                "ask rafi about the box"
                "choose the box with rafi penn"
                "what is the plan"
                "settle the box with rafi"
                "ask jules penn to set the scoop in the box"
                "where is the scoop"
                "where is the grain"
                "finish the box lesson with rafi"))})
