"A gray pair catches at the edge of East Avenue."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "faris-moss-gloves")
      faris (v.fact "faris-moss")
      reem (v.fact "reem-moss")
      home (v.fact "eastgate-21-east-avenue")
      street (v.fact "east-avenue")
      patch "moss-glove-patch"
      tray "moss-glove-tray"
      cloth "moss-glove-cloth"
      card "moss-glove-card")

(assert (and (= (gloves.attribute "base") "wool")
             (= (gloves.attribute "hue") "gray")
             (= (gloves.attribute "mark") "none")
             (= (gloves.attribute "tag") "none")))
(assert (and (= (gloves.one "owner") faris.id)
             (gloves.allowed? "shift" faris.id)
             (not (gloves.allowed? "shift" reem.id))))
(assert (and (= (get faris.fields "pronouns") "he")
             (= (get reem.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("faris-moss-gloves" "faris-moss" "reem-moss"
                     "eastgate-21-east-avenue" "east-avenue"))

(defn glove-place [w]
  (at-item w gloves.id))

(defn cloth-place [w]
  (at-item w cloth))

(defn tray-contents [w]
  (+ "On the tray: "
     (if (= (.get w.positions cloth) tray) "the gray cloth; " "")
     (if (= (.get w.positions gloves.id) tray) "the gloves; " "")
     (if (= (.get w.positions card) tray) "the waiting card; " "")
     (if (not (or (= (.get w.positions cloth) tray)
                  (= (.get w.positions gloves.id) tray)
                  (= (.get w.positions card) tray)))
       "nothing yet."
       "there is still room at the edge.")))

(defn reem-sighting [w]
  (cond
    (in "rethink" w.story)
      "Reem saw gray at her pocket earlier. The cloth explains that sight, but it does not tell her where her own gloves are."
    (in "pocket" w.story)
      "Reem saw gray at her pocket earlier. The gray cloth is out now; she has not yet said what she makes of it."
    (in "claim" w.story)
      "Reem thought the gray at her pocket might have been her gloves. She has not checked the pocket."
    True
      "Reem saw something gray at her pocket, but has not yet explained why it matters."))

(defn faris-memory [w]
  (if (in "last-seen" w.story)
    "Faris remembers taking his gray gloves from the hook. He cannot remember whether he returned them before coming out."
    "Faris has not yet told you where he last remembers his gloves."))

(defn pair-choice [w]
  (cond
    (in "hand-end" w.story)
      "Faris has the pair with him. Reem knows the question of how they came to be outside is still open."
    (in "hand-move" w.story)
      "Faris is holding the pair. He chose to keep them with him for now."
    (in "hand-choice" w.story)
      "Faris chose to hold the pair, but has not picked them up yet."
    (in "tray-end" w.story)
      "The pair remains on the tray beside a separate waiting card."
    (in "tray-move" w.story)
      "Faris moved the pair onto the tray for now."
    (in "tray-choice" w.story)
      "Faris chose the tray, but the pair is still on the paving."
    (in "options" w.story)
      "Faris is deciding whether to hold the pair or leave it on the tray."
    True
      "Faris has not yet chosen what to do with the pair."))

(setv story-type
  (connected-story
    "Faris and the Gray at the Pocket"
    street.id
    "A gust slides a pair of gray gloves across the paving and stops them against Faris's boot. Reem reaches toward her coat pocket, then stops. ‘I saw gray there just now. Could those be mine?’ Faris looks down at his bare hands. ‘I have gray gloves too.’ A small wooden tray stands beside them on East Avenue. Neither has picked up the pair."
    "Help Faris and Reem test what they remember, then decide where the gloves should wait."
    {"hand-end" #("gloves-with-faris"
                   "Faris keeps the gloves with him as the wind moves along East Avenue.")
     "tray-end" #("gloves-on-tray"
                   "The gloves stay visible on the tray, with the waiting card beside them.")}
    #(
      (Beat "notice" "notice-pair" faris.id
        "Faris plants both boots beside the pair, not on it. ‘They came from over there,’ he says, pointing along the curb. ‘I didn't see who had them before the wind caught them.’ The wool is gray, and both gloves lie together on a clear patch of paving. Reem bends to look, keeping her hands in her coat pockets. Faris wants the gloves off the ground, but first he wants to know whose they might be."
        "Faris noticed the pair and wants to know whose it is."
        :pattern "catch the surprise with ?thing")

      (Beat "claim" "hear-claim" reem.id
        "‘I have gloves as well,’ Reem says. ‘A gray thing was coming out of my pocket when I turned. Then I saw these on the ground, so I thought I'd dropped mine.’ Faris looks from her pocket to the pair. ‘But mine are gray,’ he says softly. Reem nods. ‘Then gray alone won't tell us.’ She keeps her pocket closed while she thinks."
        "Reem explained why she thought the pair might be hers."
        :after #("notice")
        :pattern "ask ?thing about the pair")

      (Beat "last-seen" "hear-memory" faris.id
        "Faris rubs one bare hand with the other. ‘I took mine from the hook at home. I remember holding them. I don't remember if I put them back before we came out.’ He looks at Reem, then at the gloves. ‘I want them to be mine. My hands are cold.’ He does not reach for the pair; he is waiting to hear what she remembers too."
        "Faris remembered the hook but not where he left his gloves."
        :after #("claim")
        :pattern "ask ?thing where he last saw them")

      (Beat "compare" "compare-wool" reem.id
        "You crouch beside Reem and compare what each of them has said with what is on the paving. The pair is plain gray wool, with no name or tag to read. Faris knew the color, but Reem also saw something gray. ‘I was ready to say they were mine,’ Reem admits. ‘I only saw a corner, though. I didn't see a whole glove leave my pocket.’"
        "The plain pair and Reem's brief sight leave the claim uncertain."
        :after #("last-seen")
        :pattern "compare the wool with ?thing")

      (Beat "pocket" "empty-pocket" reem.id
        "You ask Reem to check the pocket she saw. She draws out a folded gray cloth and opens it over the tray. One corner has a narrow curl, rather like a glove finger when it is tucked away. ‘Oh,’ she says. She lays the cloth on the tray. The gloves stay where the wind left them; Faris leans closer to the cloth without touching the pair."
        "Reem took the gray cloth from her pocket and set it on the tray."
        :after #("compare")
        :reveal #(#(cloth tray))
        :pattern "ask ?thing to empty the pocket")

      (Beat "rethink" "rethink-sighting" reem.id
        "Reem folds the corner back with one finger. ‘That could be what I saw. I thought it was a glove because the pair was already on the ground when I looked down.’ She shakes her head at her own mistake. ‘I can't say I saw my gloves fall after all. I haven't checked where mine are.’ Faris gives her a quick smile, but he still watches the pair."
        "Reem took back her claim that she saw her gloves fall."
        :after #("pocket")
        :pattern "ask ?thing to rethink the sight")

      (Beat "options" "weigh-options" faris.id
        "Faris holds his hands out over the paving, then brings them back. ‘I remember my gloves, but I can't remember the last bit,’ he says. Reem offers the tray as a place to leave the pair visible while they think. Faris could also hold the gloves himself. ‘Either way, please don't tell me the gray corner proves everything,’ he says. ‘It only tells us about the corner.’"
        "Faris considered holding the gloves or leaving them visible on the tray."
        :after #("rethink")
        :pattern "weigh the two places with ?thing")

      (Beat "hand-choice" "choose-hand" faris.id
        "‘I'd like to hold them,’ Faris says. He curls his cold fingers into his palms. ‘They look like mine, and I remember taking mine from the hook. If we learn something else, I'll listen.’ Reem agrees that his memory gives him a reason to keep the pair near him. Faris has only made a choice; the gloves remain on the paving until he picks them up."
        "Faris chose to hold the pair; it is still on the paving."
        :after #("options")
        :group "glove-place-choice"
        :pattern "choose the hand with ?thing")

      (Beat "hand-move" "settle-hand" faris.id
        "At your word, Faris bends and gathers both gloves from the clear patch. He holds them together by their cuffs, close against his coat. The empty patch shows where they had stopped. ‘They're warm wool,’ he says, although his fingers are still cold. Reem watches him rather than reaching for the pair. The cloth she took from her pocket remains on the tray."
        "Faris picked up and holds the pair."
        :after #("hand-choice")
        :reveal #(#(gloves.id faris.id))
        :pattern "settle the gloves with ?thing")

      (Beat "hand-fit" "try-warmth" faris.id
        "Faris slips one glove onto his hand and bends his fingers. He holds the other in his bare hand. ‘It fits,’ he says in a pleased voice; then he glances at Reem. ‘But someone else's glove could fit me too, couldn't it?’ She nods. He keeps both gloves with him, one on and one in his hand. The fit has warmed him, not made him certain about the wind."
        "Faris tried one glove and kept the pair with him."
        :after #("hand-move")
        :pattern "try the warmth with ?thing")

      (Beat "hand-end" "finish-hand" reem.id
        "Reem gives the little tray a tap. ‘I'll remember that I saw the cloth, not a glove falling,’ she says. Faris tucks the glove he is holding against the one on his hand. ‘And I'll tell you if I remember putting mine back on the hook.’ He takes a careful step, pleased to have one warm hand. Reem leaves the cloth on the tray for the moment."
        "Faris keeps the pair while Reem remembers the corrected sight."
        :after #("hand-fit")
        :pattern "finish the hand plan with ?thing")

      (Beat "tray-choice" "choose-tray" faris.id
        "Faris looks at the tray, then down at the gloves. ‘Let's leave them where we can see them while we think,’ he says. ‘I want my gloves, but I don't remember putting them in my pocket.’ Reem shifts her folded cloth to one side of the tray to show him there is room. The pair is still on the paving; Faris has not lifted it yet."
        "Faris chose the tray; the pair is still on the paving."
        :after #("options")
        :group "glove-place-choice"
        :pattern "choose the tray with ?thing")

      (Beat "tray-move" "settle-tray" faris.id
        "Faris picks up both gloves by their cuffs and lays them side by side on the tray. The little patch of paving is clear again. The gray cloth rests at the other end, separate from the pair. ‘There,’ he says. ‘Now the wind can't send them along the curb so easily.’ Reem holds the tray steady until he has taken his hands away."
        "Faris moved the pair from the paving onto the tray."
        :after #("tray-choice")
        :reveal #(#(gloves.id tray))
        :pattern "settle the gloves on the tray with ?thing")

      (Beat "tray-card" "write-waiting-card" faris.id
        "Faris takes a small card from his pocket. At your suggestion, he writes ‘gray gloves’ and sets the card beside the pair, not on it. ‘That says what they are,’ he says, ‘not who dropped them.’ Reem reads it and smiles. The cloth is still at the other end of the tray, where its curled corner can be seen. Faris leaves the gloves untouched."
        "Faris placed a separate waiting card beside the gloves."
        :after #("tray-move")
        :reveal #(#(card tray))
        :pattern "write the waiting card with ?thing")

      (Beat "tray-end" "finish-tray" reem.id
        "Reem reads the card once more. ‘I can see why I got that corner wrong,’ she says, pointing at the cloth, ‘but I won't call it a falling glove again.’ Faris holds his hands together for warmth and leaves the pair on the tray. He still wants his gloves; for now he wants this pair to stay where both of them can see it."
        "The gloves remain visible beside the waiting card."
        :after #("tray-card")
        :pattern "finish the tray plan with ?thing")

      (Beat "hook-detail" "remember-hook" faris.id
        "‘The hook is where I keep them,’ Faris says. He holds one hand up at about the height of his shoulder. ‘I remember reaching there, and I remember the wool in my hands. I thought I could tell you the rest if I stood still, but I can't.’ His voice is quiet, and he seems glad you wait rather than filling in the missing part for him."
        "Faris described the part of his memory that remains clear."
        :after #("last-seen")
        :pattern "ask ?thing about the hook")

      (Beat "other-pair" "hear-other-pair" reem.id
        "Reem pats her coat without opening another pocket. ‘I do have gloves of my own. When I saw that gray corner I thought I knew what it was, but I didn't stop to check.’ She looks a little cross with herself, then laughs. ‘I can be quick when I ought to be slow.’ She does not claim to know where her own pair is now."
        "Reem said she has gloves but has not checked where they are."
        :after #("claim")
        :pattern "ask ?thing about her own gloves")

      (Beat "plain-detail" "hear-plain-detail" faris.id
        "Faris traces a small shape in the air. ‘Mine are plain. I don't have a name sewn on them,’ he says. He has been trying to remember a special mark that would settle the question, but none comes to him. ‘It would be nice if gray wool could talk.’ Reem laughs at that. Faris laughs too, then lets his hand fall back to his side."
        "Faris remembered that his gloves have no name on them."
        :after #("last-seen")
        :pattern "ask ?thing about a name")

      (Beat "corner-detail" "hear-corner" reem.id
        "Reem shows you with her thumb and finger how little of the gray thing she saw. ‘Only about this much, by the pocket opening. I turned, looked down, and saw the pair. My head put those two things I saw together before I thought about the space between them.’ She pauses. ‘I did see both things. I just didn't see one become the other.’"
        "Reem separated her sight of the corner from her sight of the pair."
        :after #("rethink")
        :pattern "ask ?thing about the corner")

      (Beat "warm-detail" "hear-warmth" faris.id
        "‘I like wool when the air is cold,’ Faris says. He blows gently on his fingertips. ‘I wanted an answer quickly because I wanted warm hands quickly.’ Reem asks whether he is cross with her for thinking the pair might be hers. ‘No,’ he says. ‘I thought I knew too.’ He gives his fingers another breath and grins at the little cloud."
        "Faris explained why he wanted a quick answer."
        :after #("last-seen")
        :pattern "ask ?thing about cold hands")

      (Beat "wait-detail" "hear-wait" reem.id
        "‘We have a little time,’ Reem says. She watches a leaf move along the curb and stop against a stone. ‘I don't want Faris to feel he has to say he remembers something he doesn't. And I don't want my guess to become a story about something I saw happen.’ She asks you to let him take his time with the choice."
        "Reem wants Faris to have time to decide."
        :after #("rethink")
        :pattern "ask ?thing about waiting")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {faris.id street.id reem.id street.id}
    :props {gloves.id patch
            patch street.id
            tray street.id
            cloth None
            card None}
    :local {patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the curb.")
            tray (Entity "feature" "the wooden tray" #("tray")
                   "A small wooden tray with a flat surface.")
            cloth (Entity "feature" "the pocket cloth" #("cloth")
                    "A folded gray cloth with a curling corner.")
            card (Entity "feature" "the waiting card" #("card")
                   "A small card. It says gray gloves.")}
    :details {gloves.id "A pair of plain gray wool gloves, without a name or tag."
              street.id "East Avenue is paved, with a low curb and a clear view along the street."
              home.id "The family home at 21 East Avenue."}
    :aliases {faris.id #("faris")
              reem.id #("reem")
              gloves.id #("gloves" "gray gloves")}
    :fixtures [gloves.id patch tray cloth card]
    :open-holders {patch "on" tray "on"}
    :answers {"where are the gloves" glove-place
              "where is the cloth" cloth-place
              "what is on the tray" tray-contents
              "what did reem see" reem-sighting
              "what does faris remember" faris-memory
              "what has faris chosen" pair-choice}
    :village v))

(setv common
  #("catch the surprise with faris"
    "ask reem about the pair"
    "ask faris where he last saw them"
    "compare the wool with reem"
    "where are the gloves"
    "where is the cloth"
    "what is on the tray"
    "ask reem to empty the pocket"
    "where are the gloves"
    "where is the cloth"
    "what is on the tray"
    "ask reem to rethink the sight"
    "weigh the two places with faris"))

(setv hand-route
  #("choose the hand with faris"
    "what has faris chosen"
    "where are the gloves"
    "settle the gloves with faris"
    "where are the gloves"
    "try the warmth with faris"
    "finish the hand plan with reem"))

(setv tray-route
  #("choose the tray with faris"
    "what has faris chosen"
    "where are the gloves"
    "what is on the tray"
    "settle the gloves on the tray with faris"
    "where are the gloves"
    "what is on the tray"
    "where are the gloves"
    "write the waiting card with faris"
    "where are the gloves"
    "what is on the tray"
    "finish the tray plan with reem"))

(setv extra
  #("ask faris about the hook"
    "ask reem about her own gloves"
    "ask faris about a name"
    "ask reem about the corner"
    "ask faris about cold hands"
    "ask reem about waiting"))

(setv walkthroughs
  {"hand-end" (+ common hand-route)
   "tray-end" (+ common tray-route)})

(setv optional-walkthroughs
  {"hand-end" (+ common extra hand-route)
   "tray-end" (+ common extra tray-route)})
