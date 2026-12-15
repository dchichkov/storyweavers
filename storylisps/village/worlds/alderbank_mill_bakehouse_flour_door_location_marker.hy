(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "mill-bakehouse-flour-door-location-marker")
      bakehouse (v.fact "mill-bakehouse")
      flour-door (v.fact "mill-bakehouse-flour-door")
      street (v.fact "miller-row")
      close (v.fact "alder-close")
      salim (v.fact "salim-dari")
      mara (v.fact "mara-venn")
      mina (v.fact "mina-dari")
      shelf "scene-flour-story-high-shelf"
      crate "scene-flour-story-crate"
      roof "scene-flour-story-roof"
      boat "scene-flour-story-boat"
      bird "scene-flour-story-paper-bird")

(assert (= (marker.one "owner") bakehouse.id))
(assert (and (= (marker.attribute "base") "wood")
             (marker.allowed? "shift" salim.id)
             (marker.allowed? "lend" salim.id)))
(assert (= (get flour-door.fields "access") "staff"))
(assert (and (= (get salim.fields "pronouns") "he")
             (= (get mara.fields "pronouns") "she")
             (= (get mina.fields "pronouns") "she")
             (in salim.id (mina.targets "parent"))))
(assert (and (= (street.attribute "access") "open")
             (in close.id (street.targets "joins"))
             (= (bakehouse.one "street") street.id)
             (in mara.id (bakehouse.targets "workers"))))

(setv entry-room street.id
      anchor-facts #("mill-bakehouse-flour-door-location-marker"
                     "mill-bakehouse" "mill-bakehouse-flour-door"
                     "miller-row" "alder-close" "salim-dari"
                     "mara-venn" "mina-dari"))

(defn marker-place [w]
  (at-item w marker.id))

(defn bird-place [w]
  (if (and (= (.get w.positions marker.id) crate)
           (= (.get w.positions bird) crate))
    "The paper bird is hidden under the marker on the crate."
    (at-item w bird)))

(defn cover-story [w]
  (cond
    (in "lift-marker" w.story)
      "Salim tried the marker as a weight. It hid the bird, so he lifted it again."
    (in "cover-bird" w.story)
      "Salim's marker is resting over the bird. The bird has disappeared from view."
    (in "fetch-marker" w.story)
      "Salim has brought the marker out, but he hasn't tried it on the bird."
    True
      "Salim hasn't brought the marker out or tried it on the bird."))

(defn bird-choice [w]
  (cond
    (in "roof-place" w.story)
      "The visitor chose the roof and landed the bird there."
    (in "boat-place" w.story)
      "The visitor chose the boat and settled the bird inside it."
    (in "roof-choice" w.story)
      "The roof was chosen, but the bird hasn't been moved there."
    (in "boat-choice" w.story)
      "The boat was chosen, but the bird hasn't been moved there."
    (in "offer-turn" w.story)
      "The roof and the boat are ready for a choice."
    True
      "The story hasn't reached its choice yet."))

(defn story-ending [w]
  (cond
    (in "roof-end" w.story)
      "The paper bird became the baker on the roof, calling for breakfast."
    (in "boat-end" w.story)
      "The paper bird became the baker in the boat, asking the water for breakfast."
    (in "roof-tale" w.story)
      "The baker is on the roof in Mina's story; the last line is still to come."
    (in "boat-tale" w.story)
      "The baker is in the boat in Mina's story; the last line is still to come."
    True
      "Mina's story doesn't have its ending yet."))

(defn story-start [w]
  (cond
    (in "offer-turn" w.story)
      "Mina has brought the little baker to a choice between a roof and a boat."
    (in "hear-turn" w.story)
      "The little baker has found a roof and a boat, but hasn't chosen either."
    (in "begin-tale" w.story)
      "Mina's little baker has asked a loaf for directions."
    True
      "Mina hasn't started the story yet."))

(setv story-type
  (connected-story
    "Mina and the Baker Who Asked a Loaf"
    street.id
    "A paper bird tips forward on a crate outside the Mill Bakehouse. ‘That's the baker!’ Mina cries. Mara catches the edge of the crate before the bird can fall. Salim, beside them, looks at the bird and then at the blue trim of the bakehouse. ‘A very small baker,’ he says. Mina wants an audience. Mara wants the baker to get breakfast."
    "Listen to Mina's story and give its little baker a different ending."
    {"roof-end" #("baker-on-roof" "Mina says softly, ‘It still owes the roof a bun.’")
     "boat-end" #("baker-in-boat" "Mina says softly, ‘It'll need smaller oars.’")}
    #(
      (Beat "invite-mina" "invite-mina" mina.id
        "Mina bends over the paper bird. Its wings are no bigger than her hands, and one has a crooked fold. ‘It isn't really a bird,’ she says. ‘It's a baker who can't find breakfast.’ Mara looks surprised. ‘That sounds like a baker who means business.’ Mina grins and asks you to stay close enough to see the crate."
        "Mina presented her paper baker."
        :pattern "invite ?thing to begin")

      (Beat "begin-tale" "begin-tale" mina.id
        "Mina lowers her voice. ‘Once there was a baker who got up hungry. The baker asked a loaf, “Where's breakfast?” The loaf said, “You're standing on it.”’ Mara makes a small sound through her nose. ‘That's a good loaf,’ she says. Mina shakes her head. ‘No, it was a very cross loaf. It wanted the baker to get off.’"
        "Mina began the story of the hungry baker."
        :after #("invite-mina") :pattern "hear the loaf from ?thing")

      (Beat "fetch-marker" "fetch-marker" salim.id
        "The breeze lifts the bird's crooked wing. Salim says he can bring out the small wooden marker from the high shelf by the Flour Door. He goes inside and returns with it in his hand. ‘I can shift this one,’ he says. ‘It's the bakehouse marker, so I'll take it back afterward.’ Mina says it could be the moon in her story."
        "Salim brought the bakehouse marker outside."
        :after #("begin-tale") :reveal #(#(marker.id salim.id))
        :pattern "ask ?thing to bring the marker")

      (Beat "cover-bird" "cover-bird" salim.id
        "Salim sets the oval marker on the crate, thinking its weight will keep the paper bird from blowing away. The bird vanishes beneath the wood. Mina leans left, then right. ‘My baker has been eaten by the moon.’ Mara peers at the plain brown marker. ‘I didn't know the moon liked to eat.’ Salim's quick smile gives way to a confused look."
        "Salim covered the bird with the marker."
        :after #("fetch-marker") :reveal #(#(marker.id crate))
        :pattern "let ?thing steady the bird")

      (Beat "lift-marker" "lift-marker" salim.id
        "Salim lifts the marker into his hand. The bird is still on the crate, its crooked wing pressed flat. ‘That wasn't quite what I meant to do,’ he admits. Mina holds out a finger beside the bird without touching it. ‘The moon can eat a baker,’ she says, ‘but I need my baker back for the next bit.’"
        "Salim lifted the marker and uncovered the bird."
        :after #("cover-bird") :reveal #(#(marker.id salim.id))
        :pattern "ask ?thing to lift the moon")

      (Beat "fold-wing" "fold-wing" mina.id
        "Mina pinches the flattened wing and gives it a little fold. The paper bird stays on the crate, but its wing stands up again. ‘There. The baker has a very good hat now.’ Mara tilts her head to see it. ‘It looks like a wing.’ Mina answers, ‘The baker is very good at pretending to be a bird.’"
        "Mina raised the bird's folded wing."
        :after #("lift-marker") :pattern "help ?thing mend the wing")

      (Beat "hear-turn" "hear-turn" mina.id
        "Mina goes on. ‘The baker got off the loaf and went to find breakfast somewhere else. There was a roof on one side and a boat on the other. “Which way?” asked the baker.’ She points to a little cardboard roof and a paper boat beside the crate. ‘The baker is waiting. The loaf is waiting too, but it's still cross.’"
        "Mina brought the baker to the roof and the boat."
        :after #("fold-wing") :pattern "hear the next turn from ?thing")

      (Beat "offer-turn" "offer-turn" salim.id
        "Salim holds the marker at his side and looks from the little roof to the boat. ‘The moon says either way is possible,’ he says in a deep voice. Mara replies, ‘The moon has already had its breakfast.’ Mina laughs. She asks you to choose where the paper baker will go, then move the bird there yourself."
        "Mina invited the visitor to choose and move the bird."
        :after #("hear-turn") :pattern "invite ?thing to speak for the moon")

      (Beat "roof-choice" "roof-choice" mina.id
        "You offer the roof. Mina looks up at the bakehouse roof, then down at the little cardboard one. ‘The baker could call for breakfast from there,’ she says. ‘Perhaps someone will hear.’ She waits with her hands beside the crate. The bird is still where it was; you haven't landed it on the little roof yet."
        "The visitor chose the roof."
        :after #("offer-turn") :group "bird-destination"
        :pattern "offer the roof to ?thing")

      (Beat "roof-place" "roof-place" bird
        "You lift the paper bird from the crate and perch it on the cardboard roof. Its crooked wing points toward the sky. Mina crouches to see it from the side. ‘The baker has made the climb all the way up,’ she says. Mara cups a hand around her mouth. ‘Breakfast!’ she calls, and a passerby turns to look."
        "The visitor landed the bird on the roof."
        :after #("roof-choice") :reveal #(#(bird roof))
        :pattern "perch ?thing on the roof")

      (Beat "roof-tale" "roof-tale" mina.id
        "‘The baker called and called,’ Mina says. ‘At last the loaf called back, “I'm down here, and I'm still cross.”’ Mara laughs. Salim takes the marker inside to its high shelf and comes back to listen. Mina points at the bird on the little roof. ‘The baker didn't want to climb down without a proper answer.’"
        "Mina continued the roof story; Salim returned the marker."
        :after #("roof-place") :reveal #(#(marker.id shelf))
        :pattern "hear the roof tale from ?thing")

      (Beat "roof-end" "roof-end" mara.id
        "Mara gives the paper baker a small bow. ‘Breakfast is ready,’ she calls. ‘But you'll have to come down to eat it.’ Mina considers that. In her story the baker stays on the roof long enough to ask whether breakfast might come up instead. Mara presses her lips together, trying not to laugh at the very patient bird."
        "Mina finished the roof ending."
        :after #("roof-tale") :pattern "finish the roof tale with ?thing")

      (Beat "boat-choice" "boat-choice" mina.id
        "You offer the boat. Mina puts one hand over her mouth, thinking. ‘The baker could sail away and ask the water for breakfast.’ Mara says she has never heard water answer a baker. ‘Neither has this baker,’ Mina replies. The bird remains on the crate while she waits for you to place it in the little boat."
        "The visitor chose the boat."
        :after #("offer-turn") :group "bird-destination"
        :pattern "offer the boat to ?thing")

      (Beat "boat-place" "boat-place" bird
        "You lift the paper bird from the crate and settle it in the paper boat. The boat rocks once on the paving, then rests with the bird's crooked wing above its side. Mina kneels beside it. ‘The baker has sailed away,’ she says. Mara looks at the dry street. ‘A very quiet crossing.’ Mina nods. ‘The water is asleep.’"
        "The visitor placed the bird in the boat."
        :after #("boat-choice") :reveal #(#(bird boat))
        :pattern "settle ?thing in the boat")

      (Beat "boat-tale" "boat-tale" mina.id
        "‘The baker asked the water for breakfast,’ Mina says. ‘The water said nothing, because it was asleep. So the baker asked again, very quietly.’ Salim takes the marker inside to its high shelf and comes back to listen. Mara leans toward the little boat. ‘Did the water wake up?’ Mina shakes her head. ‘Not until the baker asked for a cup of tea.’"
        "Mina continued the boat story; Salim returned the marker."
        :after #("boat-place") :reveal #(#(marker.id shelf))
        :pattern "hear the boat tale from ?thing")

      (Beat "boat-end" "boat-end" mara.id
        "Mara asks what the water gave the baker. Mina looks into the paper boat as if the answer might be tucked under a wing. ‘A drop of tea,’ she says, ‘and a very small loaf. This loaf wasn't cross. It was asleep too.’ Mara nods without a smile. ‘A quiet breakfast, then.’ The little baker sits in the boat."
        "Mina finished the boat ending."
        :after #("boat-tale") :pattern "finish the boat tale with ?thing")

      (Beat "bird-detail" "bird-detail" mina.id
        "Mina shows you the fold she made for the bird's beak. ‘I wanted a baker with a big hat, but the paper kept looking like a bird. So I kept both.’ She makes a little bow with her head. ‘A bird can do the baking. It just has to be careful not to sit on the bread.’ Mara nods, pleased with the paper baker."
        "Mina explained her paper baker."
        :after #("invite-mina") :pattern "ask ?thing about the bird")

      (Beat "baker-detail" "baker-detail" mara.id
        "Mara says, ‘I know what it's like to be hungry near bread. The hard part is waiting when the smell gets to you first.’ She pretends to address the little baker. ‘If a loaf talks back, though, I'd give it a little room.’ Mina says the cross loaf in her story has never once asked for room in a polite way."
        "Mara gave the little baker some advice."
        :after #("begin-tale") :pattern "ask ?thing about the baker")

      (Beat "wood-detail" "wood-detail" salim.id
        "Salim describes the small marker: plain on both sides, brown wood with a gray edge. ‘The round edge feels good in the hand,’ he says. ‘I work with wood, so I notice that sort of thing.’ Mina asks whether the moon has a round edge too. ‘The part I can see does,’ he says, ‘but I haven't held it yet.’"
        "Salim described the wooden marker."
        :after #("fetch-marker") :pattern "ask ?thing about the wood")

      (Beat "mistake-detail" "mistake-detail" mara.id
        "Mara remembers leaning over the crate when Salim put down the marker. ‘I could see the wood, but not even the tip of a wing. For a moment I thought the bird had fallen off the other side.’ Salim says he thought the same thing. Mina gives them both a stern look. ‘The moon was sitting on the evidence.’"
        "Mara described what she saw during Salim's mistake."
        :after #("lift-marker") :pattern "ask ?thing about the mistake")

      (Beat "ending-detail" "ending-detail" mina.id
        "Mina says an ending doesn't have to make the baker full. ‘I like it when there's still a little question left. Then I can tell the story again and give the baker something else.’ Mara asks whether the cross loaf might get an ending too. Mina thinks about it. ‘Maybe. But first it has to say please.’"
        "Mina explained what she likes in an ending."
        :after #("hear-turn") :pattern "ask ?thing about endings")
    )
    :rooms [street.id close.id flour-door.id]
    :closed [flour-door.id]
    :cast {salim.id street.id mara.id street.id mina.id street.id}
    :props {marker.id shelf
            shelf flour-door.id
            crate street.id
            roof street.id
            boat street.id
            bird crate}
    :local {
      shelf (Entity "feature" "the high shelf" #("high shelf")
                    "A high shelf by the Flour Door, inside the bakehouse.")
      crate (Entity "feature" "the small crate" #("crate" "small crate")
                    "A small crate outside the bakehouse, with a flat top.")
      roof (Entity "feature" "the cardboard roof" #("roof" "cardboard roof")
                   "A little folded cardboard roof beside the crate.")
      boat (Entity "feature" "the paper boat" #("boat" "paper boat")
                   "A little paper boat resting on the paving.")
      bird (Entity "feature" "the paper bird" #("bird" "paper bird")
                   "A small folded paper bird with a crooked wing. In Mina's story it is a baker.")}
    :fixtures [marker.id shelf crate roof boat bird]
    :open-holders {shelf "on" crate "on" roof "on" boat "in"}
    :holder-covers {crate marker.id}
    :aliases {salim.id #("salim") mara.id #("mara") mina.id #("mina")
              marker.id #("marker" "location marker")}
    :answers {"where is the marker" marker-place
              "where is the paper bird" bird-place
              "what did salim try" cover-story
              "which place was chosen" bird-choice
              "how does the story end" story-ending
              "what is mina telling" story-start}
    :village v))

(setv common
  #("invite mina to begin"
    "hear the loaf from mina"
    "where is the marker"
    "ask salim to bring the marker"
    "where is the marker"
    "where is the paper bird"
    "let salim steady the bird"
    "where is the paper bird"
    "ask salim to lift the moon"
    "where is the paper bird"
    "help mina mend the wing"
    "hear the next turn from mina"
    "invite salim to speak for the moon"
    "which place was chosen"))

(setv roof-route
  #("offer the roof to mina"
    "which place was chosen"
    "where is the paper bird"
    "perch paper bird on the roof"
    "where is the paper bird"
    "where is the marker"
    "hear the roof tale from mina"
    "where is the marker"
    "finish the roof tale with mara"))

(setv boat-route
  #("offer the boat to mina"
    "which place was chosen"
    "where is the paper bird"
    "settle paper bird in the boat"
    "where is the paper bird"
    "where is the marker"
    "hear the boat tale from mina"
    "where is the marker"
    "finish the boat tale with mara"))

(setv walkthroughs
  {"roof-end" (+ common roof-route)
   "boat-end" (+ common boat-route)})

(setv optional-common
  #("invite mina to begin"
    "ask mina about the bird"
    "hear the loaf from mina"
    "ask mara about the baker"
    "go to alder close"
    "go to miller row"
    "where is the marker"
    "ask salim to bring the marker"
    "where is the marker"
    "ask salim about the wood"
    "where is the paper bird"
    "let salim steady the bird"
    "what did salim try"
    "where is the paper bird"
    "ask salim to lift the moon"
    "where is the paper bird"
    "ask mara about the mistake"
    "help mina mend the wing"
    "hear the next turn from mina"
    "ask mina about endings"
    "invite salim to speak for the moon"
    "which place was chosen"))

(setv optional-walkthroughs
  {"roof-end" (+ optional-common roof-route)
   "boat-end" (+ optional-common boat-route)})
