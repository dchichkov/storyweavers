"A small change of view on Wren Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "ada-firth-key-ring")
      ada (v.fact "ada-firth")
      jules (v.fact "jules-penn")
      morgan (v.fact "morgan-dill")
      home (v.fact "alderbank-25-wren-lane")
      lane (v.fact "wren-lane")
      close (v.fact "alder-close")
      tray "firth-view-tray"
      screen "firth-view-screen"
      stand "firth-view-stand"
      bend "firth-view-bend")

(assert (and (= (ring.one "owner") ada.id)
             (ring.allowed? "shift" ada.id)))
(assert (= (ring.attribute "base") "steel"))
(assert (and (= (get ada.fields "pronouns") "she")
             (= (get jules.fields "pronouns") "he")
             (= (get morgan.fields "pronouns") "they")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (lane.attribute "access") "open")
             (in close.id (lane.targets "joins"))))

(setv entry-room lane.id
      anchor-facts #("ada-firth-key-ring" "ada-firth" "jules-penn"
                     "morgan-dill" "alderbank-25-wren-lane"
                     "wren-lane" "alder-close"))

(defn ring-place [w]
  (if (= (.get w.positions screen) tray)
    "Ada's key ring is on the tray, under the card. It isn't visible from outside."
    (at-item w ring.id)))

(defn screen-place [w]
  (at-item w screen))

(defn first-guess [w]
  (cond
    (in "sight" w.story)
    "The first view suggested a split. From the other side, the dark line proved to be the seam of the ring and its shadow."
    (in "discover" w.story)
    "The card has hidden the ring, so that view cannot settle whether the line is a split."
    (in "guess" w.story)
    "You suggested a split. Jules thought the dark line might be a shadow, but neither view has settled it yet."
    True
    "Ada has seen a dark line on her ring. Nobody has settled what it is."))

(defn card-result [w]
  (cond
    (in "uncover" w.story)
    "The card once covered the ring. You lifted it away, and the ring could be seen again."
    (in "shade" w.story)
    "The card is over the tray and hides the ring instead of making the line easier to see."
    True
    "The card has not yet been slid over the tray."))

(defn choice-state [w]
  (cond
    (in "hand-end" w.story) "Ada has her ring in her hand and is ready to go."
    (in "hand-view" w.story) "Ada has picked up the ring and turned it in her hand."
    (in "lift-ring" w.story) "Ada has picked up the ring; she has not yet turned it for the hand view."
    (in "choose-hand" w.story) "Ada has agreed to pick up the ring, but it is still on the tray."
    (in "tray-end" w.story) "The ring remains visible on the tray, with the card standing beside it."
    (in "tray-view" w.story) "The ring is on the tray and the card stands beside it; Jules has checked the outline."
    (in "stand-card" w.story) "The card stands beside the tray. The ring is still on the tray."
    (in "choose-tray" w.story) "They have chosen the tray view, but the card has not yet been stood up."
    True "No final view has been chosen."))

(defn seam-state [w]
  (if (in "sight" w.story)
    "From the side, the line was a seam with a shadow beside it. Ada's ring was still whole."
    "The first dark line has not yet been checked from the other side."))

(setv story-type
  (connected-story
    "Ada and the Line of Shadow"
    lane.id
    "‘Oh, is it split?’ Ada holds her small key ring up on Wren Lane. A dark line crosses one side. Jules leans in, but Morgan stands back beside a tray and a broad piece of card. Ada wants her ring ready to use; Jules wants a closer look. Morgan wants a view that doesn't depend on one patch of shade."
    "Help them test the line, then choose how to make one more clear view."
    {"hand-end" #("ring-in-hand" "Ada keeps her ring in her hand as she turns toward home.")
     "tray-end" #("ring-on-tray" "The ring remains on the tray for Ada to pick up when she is ready.")}
    #(
      (Beat "guess" "name-split" ada.id
        "You tell Ada the line looks like a split. ‘I don't think so,’ Jules says softly. ‘It could be the edge of a shadow.’ Ada turns the ring a little, but her fingers cover the line. ‘I'd rather know than guess,’ she says. Morgan points to the tray. ‘Put it against something plain, then let us look without chasing your hand.’"
        "The first guess met a different reading."
        :pattern "tell ?thing the ring is split")

      (Beat "display" "show-ring" ada.id
        "Ada sets her ring on the tray. It makes a small sound against the hard surface, then lies still. ‘There. It's mine, and I'll pick it up again,’ she says. The brown, dull ring is small against the pale tray. Jules bends over it, keeping his hands at his sides. Morgan moves the card close enough to cast a little shade."
        "Ada placed her ring on the tray."
        :after #("guess") :reveal #(#(ring.id tray))
        :pattern "ask ?thing to show the ring")

      (Beat "compare" "compare-line" jules.id
        "Jules points without touching. ‘From here the line is dark all the way across. I can see why you said split.’ He lowers his head, then straightens again. ‘But I can't see both edges from this place.’ Ada folds her arms. She wants an answer she can use, not a long game of guessing. Morgan offers you the broad card."
        "Jules described the first view without deciding."
        :after #("display")
        :pattern "compare the line with ?thing")

      (Beat "shade" "slide-card" screen
        "You slide the card across the tray, hoping to make the line easier to see. It goes farther than you meant. The card lies over the ring, and the little dark line vanishes with everything else. ‘That's a very good way to see nothing,’ Ada says, then laughs. Jules peers at the card's edge. The ring is underneath, not in his hand."
        "The card covered the ring."
        :after #("compare") :reveal #(#(screen tray))
        :pattern "slide ?thing over the tray")

      (Beat "discover" "notice-cover" morgan.id
        "Morgan crouches beside the tray. ‘I wanted less shade on the line, not the whole ring under a roof.’ They point to the card resting flat. Ada can no longer see the ring at all. Jules says he was about to call the dark patch a wider split; now he admits it was only the card. You can lift it away."
        "Morgan found the result of the card's position."
        :after #("shade")
        :pattern "notice the cover with ?thing")

      (Beat "uncover" "lift-card" screen
        "You lift the card off the tray and set it beside the stand. The ring appears where Ada left it. A thin line is visible again, though it still looks dark from the first side. ‘Better,’ Ada says. Morgan asks you to leave the ring where it is and come around the tray, rather than turn the ring to meet your eyes."
        "The ring became visible when the card moved away."
        :after #("discover") :reveal #(#(screen lane.id))
        :pattern "lift ?thing away from the tray")

      (Beat "sight" "change-view" morgan.id
        "You come around the tray with Morgan and look from the other side. The dark line narrows; a fine seam remains, with its shadow beside it. Jules joins you and gives a quiet ‘Oh.’ Ada smiles. ‘So it wasn't split after all.’ The ring has not moved during the check. From the first side, the same shadow can still look wider."
        "The changed sightline separated seam from shadow."
        :after #("uncover")
        :pattern "change the view with ?thing")

      (Beat "plans" "weigh-views" ada.id
        "Ada reaches toward the tray, then pauses. ‘I can pick it up and turn it in my hand. I'd like to feel the seam myself.’ Jules has another idea: stand the card beside the tray so its plain face makes the outline of the ring easier to see. Morgan leaves the choice to you and Ada. Neither plan has moved the ring yet."
        "Ada and Jules offered two further views."
        :after #("sight")
        :pattern "weigh the two views with ?thing")

      (Beat "choose-hand" "choose-hand-view" ada.id
        "You ask for Ada's hand view. ‘Yes,’ she says, opening her hand beside the tray. ‘I want to feel that join as well as see it.’ Jules steps back to give her room. Morgan watches from the side where the shadow looked narrow. Ada has not picked the ring up yet; it still rests on the tray."
        "Ada chose the hand view."
        :after #("plans") :group "firth-view-choice"
        :pattern "choose the hand view with ?thing")

      (Beat "lift-ring" "recover-ring" ada.id
        "Ada lifts her ring from the tray and rests it in her left hand. The pale tray is empty. She holds her palm near the others, but keeps the ring herself. ‘It's so light I nearly forgot it was there,’ she says. Jules watches her thumb stop just short of the join. She hasn't turned the ring over yet."
        "Ada picked up her ring."
        :after #("choose-hand") :reveal #(#(ring.id ada.id))
        :pattern "ask ?thing to lift her ring")

      (Beat "hand-view" "turn-in-hand" ada.id
        "Ada rolls the ring gently under her thumb. ‘There's the seam,’ she says. ‘I can feel a little change there, but the ring is whole.’ She turns her palm so Jules can see, then brings it back toward herself. Morgan notes that her hand makes a different shadow from the tray. Ada grins. ‘My fingers aren't covering it now, anyway.’"
        "Ada turned the ring and felt its seam."
        :after #("lift-ring")
        :pattern "watch the hand view with ?thing")

      (Beat "hand-end" "finish-hand-view" ada.id
        "Ada closes her fingers around the ring. ‘I'll take it with me. Thanks for asking me to look again.’ Jules gives the empty tray a little tap. ‘I nearly trusted that first dark line too.’ Morgan picks up the stand but leaves the card beside the tray. Ada turns toward home with her ring, and the others make room on the path."
        "Ada kept the ring in her hand."
        :after #("hand-view")
        :pattern "finish the hand view with ?thing")

      (Beat "choose-tray" "choose-tray-view" jules.id
        "You choose Jules's tray view. He smiles. ‘The plain card can stand behind it, not over it this time.’ Ada agrees to leave her ring on the tray while you set the card in the stand. Morgan points out the side from which the outline should show. For now the card is still beside the stand, and the ring hasn't moved."
        "They chose the tray view."
        :after #("plans") :group "firth-view-choice"
        :pattern "choose the tray view with ?thing")

      (Beat "stand-card" "stand-card-up" screen
        "You set the card upright in the stand beside the tray. Its pale face is behind the small ring from Jules's side, rather than on top of it. The ring stays where Ada put it. ‘That's the space I meant,’ Jules says. Morgan shifts a step to see around the card. Ada bends low enough to look across the tray."
        "The card now stands beside the visible ring."
        :after #("choose-tray") :reveal #(#(screen stand))
        :pattern "stand ?thing beside the tray")

      (Beat "tray-view" "check-outline" jules.id
        "Jules looks across the tray at the ring against the card. Its oval outline is easy to follow. He points to the join, then moves his finger away so Ada can see it too. ‘The shadow still changes if I move,’ he says. ‘The edge doesn't open.’ Ada nods and asks him to leave the ring there a moment longer."
        "Jules checked the outline against the upright card."
        :after #("stand-card")
        :pattern "check the outline with ?thing")

      (Beat "tray-end" "finish-tray-view" ada.id
        "Ada takes one last look across the tray. ‘I like that I can see the whole shape at once,’ she says. She leaves the ring there for the moment and straightens her back. Jules keeps the card upright, and Morgan steps aside so Ada has a clear path to the tray when she is ready to pick up her ring."
        "The ring remains visible on the tray."
        :after #("tray-view")
        :pattern "finish the tray view with ?thing")

      (Beat "seam-talk" "ask-seam" jules.id
        "Jules holds a finger and thumb a little apart. ‘A join can make a line even when the two sides still meet,’ he says. ‘And a shadow can make that line look wider.’ He speaks softly, as if testing the words himself. ‘I shouldn't call either one a split just because it looks dark from where I'm standing.’"
        "Jules explained why the first line was uncertain."
        :after #("compare")
        :pattern "ask ?thing about a seam")

      (Beat "hook-talk" "ask-hook" ada.id
        "‘At home I keep the ring on a hook,’ Ada says. ‘Today I brought it out with me.’ She curls a finger as though lifting something from the hook. ‘It's small enough to miss if I put it among a lot of other things. That's why I like a plain place for it when I need to see it.’"
        "Ada described where she keeps the ring at home."
        :after #("display")
        :pattern "ask ?thing about the hook")

      (Beat "shade-talk" "ask-shade" morgan.id
        "Morgan puts a hand above the tray without touching it. ‘When the card lay across there, I saw the card, not the ring. For a moment I thought the dark edge was part of the ring too.’ They lift their hand again. ‘Moving a shade can help, but only if there's still a view through to the thing you want to see.’"
        "Morgan described the earlier covered view."
        :after #("discover")
        :pattern "ask ?thing about the shade")

      (Beat "bend-view" "pace-bend" bend
        "You walk a little way along Alder Close and look back toward the bend. The view of the tray is lost from here; even a small turn in the road changes what can be seen. Steps sound on the paved street. You walk back to the junction to look again, knowing that this distant view cannot tell you anything about the fine line."
        "The bend gave no view of the fine line."
        :after #("sight")
        :pattern "pace the bend by ?thing")

      (Beat "jules-talk" "ask-first-view" jules.id
        "Jules smiles at Ada. ‘You asked whether it was split, and I wanted to tell you at once. Then I saw how little I could actually see.’ Ada answers, ‘I was ready to believe the first answer too.’ He rubs his hands together. ‘I'm glad we tried another place before either of us made up a better story for that line.’"
        "Jules remembered his first uncertainty."
        :after #("plans")
        :pattern "ask ?thing about his first view")
    )
    :rooms [lane.id close.id home.id]
    :closed [home.id]
    :cast {ada.id lane.id jules.id lane.id morgan.id lane.id}
    :props {ring.id ada.id tray lane.id screen lane.id stand lane.id bend close.id}
    :local {
      tray (Entity "feature" "the pale tray" #("tray")
             "A pale tray with a flat surface.")
      screen (Entity "feature" "the broad card" #("card")
               "A broad, plain piece of card.")
      stand (Entity "feature" "the card stand" #("stand")
              "A small stand that can hold the card upright.")
      bend (Entity "feature" "the bend" #("bend")
             "The turn between Alder Close and Wren Lane.")}
    :fixtures [ring.id tray screen stand bend]
    :open-holders {tray "on" stand "in"}
    :holder-covers {tray screen}
    :aliases {ada.id #("ada") jules.id #("jules") morgan.id #("morgan")
              ring.id #("ring" "key ring")}
    :answers {"where is adas ring" ring-place
              "where is the card" screen-place
              "what was the first guess" first-guess
              "what happened to the card" card-result
              "which view was chosen" choice-state
              "what is the line" seam-state}
    :village v))

(setv common
  #("tell ada the ring is split"
    "where is adas ring"
    "ask ada to show the ring"
    "where is adas ring"
    "compare the line with jules"
    "where is the card"
    "slide card over the tray"
    "where is the card"
    "where is adas ring"
    "notice the cover with morgan"
    "where is the card"
    "lift card away from the tray"
    "where is the card"
    "where is adas ring"
    "change the view with morgan"
    "weigh the two views with ada"))

(setv hand-route
  #("choose the hand view with ada"
    "where is adas ring"
    "ask ada to lift her ring"
    "where is adas ring"
    "watch the hand view with ada"
    "finish the hand view with ada"))

(setv tray-route
  #("choose the tray view with jules"
    "where is the card"
    "stand card beside the tray"
    "where is the card"
    "check the outline with jules"
    "finish the tray view with ada"))

(setv walkthroughs
  {"hand-end" (+ common hand-route)
   "tray-end" (+ common tray-route)})

(setv optional-walkthroughs
  {"hand-end"
   (+ common
      #("ask jules about a seam"
        "ask ada about the hook"
        "ask morgan about the shade"
        "ask jules about his first view"
        "go to alder close"
        "pace the bend by bend"
        "go to wren lane")
      hand-route)
   "tray-end"
   (+ common
      #("ask jules about a seam"
        "ask ada about the hook"
        "ask morgan about the shade"
        "ask jules about his first view"
        "go to alder close"
        "pace the bend by bend"
        "go to wren lane")
      tray-route)})
