"Zo makes room beneath a sudden rain."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "zo-webb-gloves")
      zo (v.fact "zo-webb")
      dian (v.fact "dian-webb")
      home (v.fact "primrose-25-violet-row")
      road (v.fact "violet-row"))

(assert (and (= (gloves.attribute "base") "wool")
             (= (gloves.attribute "state") "ready")))
(assert (and (= (gloves.one "owner") zo.id)
             (gloves.allowed? "shift" zo.id)))
(assert (and (= (get zo.fields "pronouns") "they")
             (= (get dian.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in "rose-bend" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("zo-webb-gloves" "zo-webb" "dian-webb"
                     "primrose-25-violet-row" "violet-row")
      mat "rain-room-mat"
      hedge "rain-room-hedge"
      crate "rain-room-crate"
      tray "rain-room-tray"
      bird "rain-room-bird"
      card "rain-room-card"
      cover "rain-room-cover"
      wedge "rain-room-wedge")

(defn glove-place [w]
  (at-item w gloves.id))

(defn crate-place [w]
  (at-item w crate))

(defn wedge-place [w]
  (at-item w wedge))

(defn bird-place [w]
  (if (= (.get w.positions cover) tray)
    (+ "The paper bird is under the cover on the tray. " (at-item w tray))
    (+ (at-item w bird) " " (at-item w tray))))

(defn arrow-state [w]
  (cond
    (in "read-arrow" w.story)
      (if (= (.get w.positions cover) tray)
        "You saw the blue arrow point toward the hedge. The card is under the cover now."
        "You saw the blue arrow point toward the hedge. The card is still visible on the tray.")
    (= (.get w.positions cover) tray)
      "The card is under the cover. You didn't read its arrow before the cover went on."
    True
      "An arrow card is visible on the tray. You haven't read it yet."))

(defn shelter-state [w]
  (cond
    (in "shelter-crate" w.story)
      "Zo and Dian are on the sheltered mat. The tray remains there with them."
    (in "shelter-tray" w.story)
      "Zo and Dian are on the sheltered mat. The crate remains there with them."
    (in "shift-crate" w.story)
      "The crate has gone to the hedge, but Zo and Dian haven't stepped onto the mat yet."
    (in "shift-tray" w.story)
      "The tray has gone to the hedge, but Zo and Dian haven't stepped onto the mat yet."
    True
      "Zo and Dian are beside the mat, not yet on it."))

(setv story-type
  (connected-story
    "Zo and the Bird in the Rain"
    road.id
    "A gust sends a paper bird rocking on a tray on Violet Row. Zo catches the edge before it can fall. Rain starts to tap on the paving, and Dian pulls a loose cover toward them. A small mat under a temporary canvas shelter is crowded with a crate and the tray. There is room for Zo and Dian if one of the two can be moved."
    "Help Zo and Dian make room under the canvas while keeping the paper bird sheltered."
    {"crate-end" #("crate-at-hedge" "The crate is by the hedge, and the covered bird is under the canvas with Zo and Dian.")
     "tray-end" #("tray-at-hedge" "The covered bird is by the hedge, and Zo and Dian have room beside the crate.")}
    #(
      (Beat "spot" "spot-trouble" zo.id
        "Zo keeps a finger on the tray. ‘I made the bird this morning. Its wings won't like rain.’ The paper is thin enough to shake when they breathe. Dian holds the canvas edge up with one hand. The mat beneath it is dry, but the crate and tray leave only a narrow strip between them. Zo's gray gloves lie on the crate."
        "Zo wants to protect the bird and make room for two."
        :pattern "spot the trouble with ?thing")

      (Beat "warm-hands" "warm-hands" zo.id
        "You point out Zo's gloves before another drop can reach them. ‘Good idea. My hands are cold,’ they say. Zo picks up their own gray wool gloves from the crate and pulls them on. The fingers are a little stiff at first. They bend both hands, then hold the tray edge again; the bird stays upright."
        "Zo took their gloves from the crate and put them on."
        :after #("spot")
        :reveal #(#(gloves.id zo.id))
        :pattern "offer the gloves to ?thing")

      (Beat "read-arrow" "read-arrow" card
        "The small card beside the bird has a blue arrow on it, pointing toward the hedge. Under it Zo has written, ‘Wind this way.’ The chalk is already a little pale at one end. Zo says they made the card after watching the canvas lift. It gives you a moment to notice which edge of the cover will face the gust."
        "You read Zo's arrow before the card was covered."
        :after #("spot")
        :pattern "read the arrow on ?thing")

      (Beat "cover-bird" "cover-bird" dian.id
        "You hold one edge of the cover while Dian brings the other over the tray. It rests across the rim without pressing the bird. The arrow card disappears beneath it too. Rain ticks on the cover instead of the paper. ‘I can let go now,’ Dian says. Zo takes their hands from the tray and looks at the cover with hope."
        "You and Dian covered the bird and the arrow card."
        :after #("warm-hands")
        :reveal #(#(cover tray))
        :pattern "draw the cover with ?thing")

      (Beat "test-crate" "test-crate" zo.id
        "Zo gives the crate a quick push, hoping to make room without moving it away. Their boot catches the little wooden wedge beside it and sends the wedge onto the wet paving. The crate hardly moves, but the cover shifts with a soft scrape. ‘Oh. That didn't help,’ Zo says. Dian steadies the cover while you fetch the wedge from the path."
        "Zo's test sent the wedge onto the paving."
        :after #("cover-bird")
        :reveal #(#(wedge road.id))
        :pattern "test the crowded space with ?thing")

      (Beat "compare" "compare-places" dian.id
        "Dian looks from the mat to the hedge. ‘One thing has to leave the mat. The crate can go by the hedge, or we can carry the covered tray there instead.’ Zo likes having the bird close, but also wants the crate out of the rain. Dian lets you choose which one to move. Neither has moved yet."
        "Dian offered two different ways to make room."
        :after #("test-crate")
        :pattern "compare the two places with ?thing")

      (Beat "choose-crate" "choose-crate" zo.id
        "‘Let's keep the bird close,’ Zo says when you suggest moving the crate. Dian nods and points to a dry patch beside the hedge, just beyond the canvas edge. The crate is still on the mat. Zo keeps their gloved hands near the tray while you find a grip on the crate's sides; they don't lift it for you."
        "You chose to move the crate, but it is still on the mat."
        :after #("compare") :group "rain-choice"
        :pattern "choose the crate with ?thing")

      (Beat "shift-crate" "shift-crate" dian.id
        "You lift the crate by its sides and set it on the patch by the hedge. It lands with a hollow wooden knock. Dian holds the canvas edge out of your way. The covered tray stays on the mat, and a broad space opens beside it. Zo gives the crate a quick glance and then looks back at the cover."
        "You moved the crate from the mat to the hedge."
        :after #("choose-crate")
        :reveal #(#(crate hedge))
        :pattern "clear the crate with ?thing")

      (Beat "shelter-crate" "shelter-crate" zo.id
        "Zo steps onto the mat beside the covered tray. Dian joins them, turning sideways until both pairs of boots are on the dry surface. A line of rain runs off the canvas just in front of them. ‘There!’ Zo says. They tuck their gloved hands against their coat, leaving enough space around the tray for its cover."
        "Zo and Dian stepped onto the mat beside the tray."
        :after #("shift-crate")
        :reveal #(#(zo.id mat) #(dian.id mat))
        :pattern "make room beside the bird with ?thing")

      (Beat "brace-crate-path" "brace-crate-path" dian.id
        "The cover lifts a little at one corner. You bring the wedge from the paving and set it on the mat against the tray's rim, where it can stop the tray sliding. Dian presses the cover flat again. ‘That will do for this gust,’ she says. The wedge is beside the tray, not on the paper beneath the cover."
        "You placed the wedge against the tray on the mat."
        :after #("shelter-crate")
        :reveal #(#(wedge mat))
        :pattern "brace the tray inside with ?thing")

      (Beat "crate-end" "finish-crate" zo.id
        "Zo listens to the rain on the canvas. ‘I can hear it, but the bird can't feel it,’ they say, then laugh at their own words. Dian looks toward the crate by the hedge. It can stay there for this short shower. Zo stays close to the covered tray, with room for Dian beside them."
        "Zo and Dian shelter beside the covered tray."
        :after #("brace-crate-path")
        :pattern "wait beside the bird with ?thing")

      (Beat "choose-tray" "choose-tray" dian.id
        "You suggest moving the tray instead. Dian studies the hedge. ‘We can keep the cover on and set it on the dry patch there,’ she says. Zo would rather have the bird close, but agrees after looking at the firm rim. The tray is still on the mat; you and Dian make a little space to lift it together."
        "You chose to move the tray, but it is still on the mat."
        :after #("compare") :group "rain-choice"
        :pattern "choose the tray with ?thing")

      (Beat "shift-tray" "shift-tray" dian.id
        "You take one side of the tray and Dian takes the other. Together you carry it to the patch by the hedge and lower it carefully. The cover stays on the rim throughout the move. Zo follows the tray with their eyes. The crate remains on the mat, with a wide dry space beside it now."
        "You and Dian moved the covered tray to the hedge."
        :after #("choose-tray")
        :reveal #(#(tray hedge))
        :pattern "carry the tray with ?thing")

      (Beat "shelter-tray" "shelter-tray" zo.id
        "Zo steps onto the mat beside the crate, and Dian follows. Both fit without touching the canvas. Zo leans a little to see the cover by the hedge. ‘I know the bird's under there,’ they say, ‘but I still want to watch the edge.’ Dian makes room for them to keep that view while the rain taps on the crate."
        "Zo and Dian stepped onto the mat beside the crate."
        :after #("shift-tray")
        :reveal #(#(zo.id mat) #(dian.id mat))
        :pattern "make room beside the crate with ?thing")

      (Beat "brace-tray-path" "brace-tray-path" dian.id
        "A gust pushes against the covered tray by the hedge. You bring the wedge from the paving and set it against the tray's rim. Dian watches the cover settle again. ‘It's still on,’ she says, and Zo lets out a breath. The wedge sits beside the tray on the dry patch, not on the covered paper."
        "You placed the wedge against the tray by the hedge."
        :after #("shelter-tray")
        :reveal #(#(wedge hedge))
        :pattern "brace the tray outside with ?thing")

      (Beat "tray-end" "finish-tray" zo.id
        "Zo watches a drop run off the cover and into the hedge. ‘That one missed,’ they say. Dian smiles and shifts a boot away from the edge of the mat. The crate stays beside them under the canvas; the covered tray stays on its patch. Zo holds out a gloved hand to feel whether the rain is easing."
        "Zo and Dian shelter beside the crate while the bird stays covered by the hedge."
        :after #("brace-tray-path")
        :pattern "watch the rain with ?thing")

      (Beat "glove-talk" "glove-talk" zo.id
        "Zo rubs their gloved hands together. ‘They're warm now. They were on the hook at home before I brought them out.’ They hold up the gray wool for you to see, then curl their fingers again. ‘I thought I wouldn't need them. I didn't think about rain and standing still at the same time.’"
        "Zo explained why they brought their gloves."
        :after #("warm-hands")
        :pattern "ask ?thing about the wool")

      (Beat "bird-talk" "bird-talk" zo.id
        "‘I folded the wings twice,’ Zo says. ‘The first ones were too short, and it looked like a little box with a head.’ They spread their hands to show you the second shape. ‘I want to keep this one. If it gets wet, the folds might go soft before I can show anyone.’"
        "Zo described making the paper bird."
        :after #("spot")
        :pattern "ask ?thing about the bird")

      (Beat "cover-talk" "cover-talk" dian.id
        "Dian tells you she saw the cover lift when Zo's boot knocked the wedge away. ‘It settled again when I held it. A corner can move even when the rest looks still.’ She rubs a drop of rain from her sleeve. ‘I was watching that edge then; I didn't see what Zo wrote on the card.’"
        "Dian described what she saw when the wedge slipped."
        :after #("test-crate")
        :pattern "ask ?thing about the cover")

      (Beat "patch-talk" "patch-talk" dian.id
        "Dian points toward the hedge. ‘The patch is firm enough for either the crate or the tray. It isn't as wide as the mat, so I'd set only one of them there.’ She checks the way the rain falls past the canvas. ‘The hedge catches some drops, but I'd still keep the bird covered.’"
        "Dian described the patch by the hedge."
        :after #("compare")
        :pattern "ask ?thing about the hedge")

      (Beat "wedge-talk" "wedge-talk" zo.id
        "Zo looks at the little wedge. ‘I put that there to stop the tray sliding earlier. Then I forgot it was near my boot.’ They press a gloved thumb against a finger. ‘I thought a quick push would make the space bigger. Next time I'll look at what's beside my feet first.’"
        "Zo explained the mistake with the wedge."
        :after #("test-crate")
        :pattern "ask ?thing about the wedge")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {zo.id road.id dian.id road.id}
    :props {gloves.id crate
            mat road.id hedge road.id crate mat tray mat
            bird tray card tray cover road.id wedge mat}
    :local {
      mat (Entity "feature" "the sheltered mat" #("mat")
        "A small dry mat beneath a temporary canvas shelter.")
      hedge (Entity "feature" "the hedge patch" #("patch" "hedge")
        "A firm patch beside the hedge, with room for a crate or a tray.")
      crate (Entity "feature" "the wooden crate" #("crate")
        "A light wooden crate with open sides.")
      tray (Entity "feature" "the bird tray" #("tray")
        "A shallow tray with a firm rim.")
      bird (Entity "feature" "the paper bird" #("bird")
        "Zo's bird has thin folded paper wings.")
      card (Entity "feature" "the arrow card" #("card")
        "A small card with a blue chalk arrow.")
      cover (Entity "feature" "the loose cover" #("cover")
        "A light cover wide enough to rest on the tray's rim.")
      wedge (Entity "feature" "the wooden wedge" #("wedge")
        "A small wooden wedge with a flat side.")
    }
    :details {gloves.id "Zo's gray wool gloves are a light pair, ready to keep their hands warm."}
    :aliases {zo.id #("zo") dian.id #("dian") gloves.id #("gloves")}
    :fixtures [gloves.id mat hedge crate tray bird card cover wedge]
    :open-holders {mat "on" hedge "on" crate "on" tray "on"}
    :holder-covers {tray cover}
    :answers {"where are zos gloves" glove-place
              "where is the crate" crate-place
              "where is the wedge" wedge-place
              "where is the bird" bird-place
              "what does the arrow show" arrow-state
              "who is under the canvas" shelter-state}
    :village v))

(setv common
  #("spot the trouble with zo"
    "where are zos gloves"
    "offer the gloves to zo"
    "where are zos gloves"
    "what does the arrow show"
    "draw the cover with dian"
    "what does the arrow show"
    "where is the wedge"
    "test the crowded space with zo"
    "where is the wedge"
    "compare the two places with dian"))

(setv crate-route
  #("choose the crate with zo"
    "where is the crate"
    "clear the crate with dian"
    "where is the crate"
    "who is under the canvas"
    "make room beside the bird with zo"
    "who is under the canvas"
    "where is the wedge"
    "brace the tray inside with dian"
    "where is the wedge"
    "wait beside the bird with zo"))

(setv tray-route
  #("choose the tray with dian"
    "where is the bird"
    "carry the tray with dian"
    "where is the bird"
    "who is under the canvas"
    "make room beside the crate with zo"
    "who is under the canvas"
    "where is the wedge"
    "brace the tray outside with dian"
    "where is the wedge"
    "watch the rain with zo"))

(setv walkthroughs
  {"crate-end" (+ common crate-route)
   "tray-end" (+ common tray-route)})

(setv optional-common
  #("spot the trouble with zo"
    "ask zo about the bird"
    "read the arrow on card"
    "what does the arrow show"
    "where are zos gloves"
    "offer the gloves to zo"
    "where are zos gloves"
    "ask zo about the wool"
    "draw the cover with dian"
    "what does the arrow show"
    "where is the wedge"
    "test the crowded space with zo"
    "where is the wedge"
    "ask zo about the wedge"
    "ask dian about the cover"
    "compare the two places with dian"
    "ask dian about the hedge"))

(setv optional-walkthroughs
  {"crate-end" (+ optional-common crate-route)
   "tray-end" (+ optional-common tray-route)})
