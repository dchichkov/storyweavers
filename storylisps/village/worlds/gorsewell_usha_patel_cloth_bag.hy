"An interrupted rehearsal on Well Steps."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "usha-patel-cloth-bag")
      usha (v.fact "usha-patel")
      meera (v.fact "meera-patel")
      lou (v.fact "lou-hart")
      home (v.fact "gorsewell-23-well-steps")
      road (v.fact "well-steps")
      stool "knock-low-stool"
      tray "knock-blue-tray"
      tin "knock-small-tin")

(assert (and (= (bag.one "owner") usha.id)
             (= (bag.attribute "base") "cloth")
             (= (bag.attribute "loan") "ask")))
(assert (and (bag.allowed? "shift" usha.id)
             (bag.allowed? "lend" usha.id)))
(assert (and (= (get usha.fields "pronouns") "she")
             (= (get meera.fields "pronouns") "she")
             (= (get lou.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (bag.one "kept-at") home.id)))
(assert (and (= (road.attribute "access") "open")
             (in usha.id (lou.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("usha-patel-cloth-bag" "usha-patel" "meera-patel"
                     "lou-hart" "gorsewell-23-well-steps" "well-steps"))

(defn bag-place [w]
  (at-item w bag.id))

(defn tin-place [w]
  (if (in "find-tin" w.story)
    (at-item w tin)
    "The source of the knock has not been found yet."))

(defn fold-result [w]
  (cond
    (in "find-tin" w.story)
      "The fold didn't stop the knock. Usha found a small tin with a loose lid inside the bag."
    (in "fold-test" w.story)
      "The fold didn't stop the knock. Usha heard it again as she set the bag on the stool."
    (in "suggest-fold" w.story)
      "You suggested folding the top of the bag. Lou thinks the sound may still come through."
    True
      "Nobody has tried folding the bag yet."))

(defn listening-plan [w]
  (cond
    (in "quiet-end" w.story)
      "Meera has tried her line with the tin wrapped in the bag. Lou heard the quiet word."
    (in "sound-end" w.story)
      "Meera has tried her line with the tin as a cue. Lou heard the knock and the word after it."
    (in "choose-quiet" w.story)
      "You and Meera chose to quiet the tin and give the line room."
    (in "choose-sound" w.story)
      "You and Meera chose to try the knock as a cue."
    (in "compare" w.story)
      "Lou offered two ways to listen: use the knock, or quiet it."
    True
      "Meera wants Lou to hear the last word of her line."))

(defn lou-heard [w]
  (cond
    (in "quiet-end" w.story)
      "In the later try, Lou heard Meera's quiet word without the tin making a sound over it."
    (in "sound-end" w.story)
      "In the later try, Lou heard a knock first, then Meera's quiet word."
    (in "quiet-line" w.story)
      "In the later try, Lou heard the quiet word; they have not yet told Meera what they heard."
    (in "sound-line" w.story)
      "In the later try, Lou heard the knock and then Meera's word; they have not yet told her what they heard."
    (in "fold-test" w.story)
      "During the fold test, Lou heard the lid knock again. The later try has not happened."
    (in "catch-line" w.story)
      "At the first interruption, Lou missed Meera's last word."
    True
      "Lou heard a knock interrupt the rehearsal and missed Meera's last word."))

(defn loan-state [w]
  (if (in "borrow-bag" w.story)
    (+ "Usha agreed to lend you her bag for this try. " (bag-place w))
    (+ "Usha has not lent you the bag. " (bag-place w))))

(setv story-type
  (connected-story
    "Meera and the Knock Between Words"
    road.id
    "A small clack cuts across Meera's rehearsal on Well Steps. She stops with her mouth still open. Lou, her audience of one, says, ‘I missed the last word.’ Usha looks down at the cloth bag in her hand. Something in it has made the sound, but she doesn't yet know what."
    "Help Meera and Lou find a way to hear the line after the interruption."
    {"sound-end" #("knock-as-cue"
                   "The tin rests on the blue tray. Meera has a new cue, and Lou has heard the word after it.")
     "quiet-end" #("word-in-quiet"
                   "The tin rests in Usha's bag on the blue tray. Meera has heard her line without the knock.")}
    #(
      (Beat "catch-line" "catch-line" meera.id
        "Meera puts a hand to her mouth, then laughs. ‘That wasn't in my line. I was saying, “The wind is outside. Wait.”’ She says the last word again, very softly. Lou leans forward. Usha keeps hold of her brown cloth bag and listens too. Meera wants to know whether an audience can hear that small word without her having to shout it."
        "Meera repeated the missed word and named what she wants."
        :pattern "catch the missed line with ?thing")

      (Beat "suggest-fold" "suggest-fold" lou.id
        "You suggest folding the top of Usha's bag to stop the sound. Lou shakes their head. ‘That might keep a thing inside, but will it stop the thing knocking?’ Usha looks at the bag and says she would like to try before they decide. Meera agrees to wait for the result, although she keeps the last word ready on her tongue."
        "Lou wasn't sure about the visitor's idea; Usha agreed to test it."
        :after #("catch-line")
        :pattern "suggest a fold to ?thing")

      (Beat "fold-test" "fold-test" usha.id
        "Usha folds the top of her bag and holds it closed. ‘There. Shall I move it?’ She lowers it onto the low stool beside her. Clack. Lou's eyebrows rise; the folded top hasn't stopped the sound. Usha lets go of the bag, and it stays on the stool. Meera tries not to laugh, then does. ‘All right,’ Usha says, ‘Lou was right to ask.’"
        "The fold failed to stop the knock; Usha set the bag on the stool."
        :after #("suggest-fold")
        :reveal #(#(bag.id stool))
        :pattern "fold the bag with ?thing")

      (Beat "find-tin" "find-tin" usha.id
        "Usha opens the fold and reaches into her bag. She lifts out a small tin, its lid loose at one side, and sets it beside the bag on the stool. A touch makes the lid knock against the rim. Meera gives a little sigh. ‘I put my tin in there earlier and forgot to tell you.’ Usha smiles. ‘It has told us now, anyway.’"
        "Usha found Meera's tin with the loose lid and set it on the stool."
        :after #("fold-test")
        :reveal #(#(tin stool))
        :pattern "find the sound with ?thing")

      (Beat "borrow-bag" "borrow-bag" usha.id
        "You ask Usha whether you may use her bag for the next try. She passes it to you by its handles. ‘Yes, for the rehearsal. It's my shop bag, so I'd like it back afterward.’ The cloth is light in your hands. Meera watches the tin on the stool and wonders aloud whether the sound has to be a mistake every time."
        "Usha lent the visitor her bag for the rehearsal."
        :after #("find-tin")
        :reveal #(#(bag.id "pack"))
        :pattern "borrow the bag from ?thing")

      (Beat "try-pause" "try-pause" meera.id
        "Meera takes a breath and says the line once without touching the tin. She leaves a little space before ‘wait’. Lou catches the word this time but says the earlier knock is still in their head. ‘I kept expecting it,’ they say. Meera grins. ‘Then perhaps we can give it a place, or perhaps we can make a place without it.’"
        "Meera tried a pause; Lou was still expecting the knock."
        :after #("borrow-bag")
        :pattern "try the pause with ?thing")

      (Beat "compare" "compare" lou.id
        "Lou points first to the tin and then to the bag you are carrying. ‘We could make one knock on purpose and listen for the word after it. Or we could wrap the tin in the bag and let the word be the small sound.’ Meera likes both ideas. She asks you to pick one for this try; she won't move either thing just yet."
        "Lou offered a sound cue and a quieter try."
        :after #("try-pause")
        :pattern "weigh the two sounds with ?thing")

      (Beat "choose-sound" "choose-sound" meera.id
        "You suggest keeping the knock and giving it a place before the last word. Meera taps a finger against her own palm, counting the space she wants after it. ‘Not while I'm saying it,’ she says. Lou settles on the other side of the tray, ready to listen. The tin is still on the stool, and you still have Usha's bag."
        "Meera accepted the knock as a cue; neither object moved."
        :after #("compare")
        :group "listening-choice"
        :pattern "choose the knock with ?thing")

      (Beat "tap-tin" "tap-tin" tin
        "You tap the tin once. Its lid makes a sharp little clack, quite different from Meera's soft voice. You slide the tin from the stool onto the blue tray, where everyone can see it. ‘One knock, then a breath,’ Meera says, trying the count without speaking her line. Lou lifts a finger when they think the breath has had enough time."
        "The visitor sounded the tin and moved it onto the tray."
        :after #("choose-sound")
        :reveal #(#(tin tray))
        :pattern "tap the cue on ?thing")

      (Beat "park-sound-bag" "park-sound-bag" bag.id
        "You set Usha's bag on the low stool, away from the tin on the tray. The empty cloth settles into a soft brown shape. Usha nods; she can see where her bag is while Meera tries the sound. Meera asks you to give the tin one knock before her last word, not to follow her voice with a string of taps."
        "The visitor placed the bag on the stool for the sound try."
        :after #("tap-tin")
        :carry #(bag.id)
        :reveal #(#(bag.id stool))
        :pattern "settle the cue bag beside ?thing")

      (Beat "sound-line" "sound-line" meera.id
        "At Meera's nod, you give the tin one knock. She waits for the little sound to end, then says, ‘The wind is outside. Wait.’ Her last word is soft again. Lou doesn't answer at once; they are listening through the space after it. Usha holds up a hand, not to stop anyone, but because she almost spoke too soon herself."
        "Meera tried her line after a single knock."
        :after #("park-sound-bag")
        :pattern "sound the line with ?thing")

      (Beat "sound-end" "sound-end" lou.id
        "‘I heard it,’ Lou says. ‘The knock made me ready, but the word came after it, not on top of it.’ Meera repeats the space with a tap on her palm and smiles at the count. Usha reaches toward her bag but leaves it on the stool for the moment. The little tin catches the light on the blue tray."
        "Lou heard Meera's word after the knock."
        :after #("sound-line")
        :pattern "hear the cue with ?thing")

      (Beat "choose-quiet" "choose-quiet" meera.id
        "You suggest giving the word a quiet space instead. Meera nods and rubs her palms together. ‘I want to see if Lou can hear it when there isn't another sound to wait for.’ Usha agrees that you may use the bag to wrap the tin for this try. The tin remains on the stool; you haven't wrapped it yet."
        "Meera accepted the quiet try; neither object moved."
        :after #("compare")
        :group "listening-choice"
        :pattern "choose the quiet with ?thing")

      (Beat "wrap-tin" "wrap-tin" tin
        "You lift the tin from the stool and tuck it into Usha's bag, with cloth around its loose lid. A small turn of the bag makes a dull sound instead of a clack. Meera tips her head. ‘I can hardly hear that.’ Lou asks for one more gentle turn, then nods. The tin stays inside the bag you are carrying."
        "The visitor wrapped the tin in the bag."
        :after #("choose-quiet")
        :carry #(bag.id)
        :reveal #(#(tin bag.id))
        :pattern "wrap the loose lid of ?thing")

      (Beat "park-quiet-bag" "park-quiet-bag" bag.id
        "You place Usha's bag on the blue tray, with the tin still tucked inside it. The handles fall to either side, and the tray gives no knock. Usha moves a little closer, pleased to have her bag in sight. Meera stands where she stood before, but this time Lou isn't looking at the stool, waiting for the lid to sound."
        "The visitor placed the bag and wrapped tin on the tray."
        :after #("wrap-tin")
        :carry #(bag.id)
        :reveal #(#(bag.id tray))
        :pattern "settle the quiet bag on ?thing")

      (Beat "quiet-line" "quiet-line" meera.id
        "Meera takes her breath and says, ‘The wind is outside. Wait.’ The last word is so soft that Usha leans toward her. There is no clack from the tray. A step sounds farther along the street, and Lou waits until it has passed before answering. Meera holds still, watching their face rather than saying the word a second time."
        "Meera tried her line with the tin wrapped."
        :after #("park-quiet-bag")
        :pattern "give the quiet line with ?thing")

      (Beat "quiet-end" "quiet-end" lou.id
        "‘Wait,’ Lou says back to Meera, just as softly. She breaks into a smile. ‘You got it!’ Usha touches one handle of her bag and thanks you for lending a hand. The tin remains tucked in the cloth on the tray. Meera tries the word once more to herself, pleased by how little air it takes when everyone is listening."
        "Lou heard Meera's quiet word without the knock over it."
        :after #("quiet-line")
        :pattern "hear the quiet with ?thing")

      (Beat "line-story" "line-story" meera.id
        "Meera explains that her line is about someone waiting inside while the wind moves outside. ‘The person doesn't know who's coming. I don't want “wait” to sound cross. It's more like making room for someone.’ She tries the word with a smile and then without one. ‘Those don't sound quite the same, do they?’ she asks, interested in the difference."
        "Meera explained the feeling she wants in her line."
        :after #("catch-line")
        :pattern "ask ?thing about the waiting word")

      (Beat "fold-witness" "fold-witness" lou.id
        "Lou describes what they heard during Usha's test. ‘The top was folded, and then there was still that clack when she lowered the bag. I couldn't see what made it from where I was.’ They make the sound once with their tongue and laugh at their not very good copy. ‘Mine is softer. The first one cut right across Meera's voice.’"
        "Lou described the sound they heard during the fold test."
        :after #("fold-test")
        :pattern "ask ?thing about the fold test")

      (Beat "tin-story" "tin-story" meera.id
        "Meera says she slipped the tin into Usha's bag earlier because her own hands were full. ‘I meant to take it out before we began. I didn't notice that the lid was loose.’ She presses her lips together, then adds, ‘I'm glad we found it. I was beginning to think I'd made that noise in the middle of my word.’"
        "Meera explained how her tin came to be in the bag."
        :after #("find-tin")
        :pattern "ask ?thing about the little tin")

      (Beat "bag-story" "bag-story" usha.id
        "Usha tells you she usually keeps the little cloth bag at home on a hook, ready for the shop. ‘It's light, and I can hold the handles even when I've got something in my other hand.’ She smooths her sleeve. ‘I don't mind lending it when someone asks. I do like knowing who has it and what they want to try.’"
        "Usha explained why she likes her light shop bag."
        :after #("borrow-bag")
        :pattern "ask ?thing about her shop bag")

      (Beat "audience-wish" "audience-wish" lou.id
        "‘I like being the audience,’ Lou says. ‘I get to tell Meera what reached me, not what she meant me to hear.’ They make a small space between their hands. ‘Sometimes I need that much time after a sound before I can give the next one my attention.’ Meera tries the space with a breath and asks Lou to keep listening."
        "Lou explained how they listen as Meera's audience."
        :after #("compare")
        :pattern "ask ?thing about being the audience")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {usha.id road.id meera.id road.id lou.id road.id}
    :props {bag.id usha.id stool road.id tray road.id tin None}
    :local {stool (Entity "feature" "the low stool" #("stool")
                          "A low stool brought outside for the rehearsal.")
            tray (Entity "feature" "the blue tray" #("tray")
                         "A blue tray beside the rehearsal space.")
            tin (Entity "feature" "the small tin" #("tin")
                        "Meera's small tin has a loose lid.")}
    :fixtures [bag.id stool tray tin]
    :open-holders {stool "on" tray "on" bag.id "in"}
    :aliases {usha.id #("usha") meera.id #("meera") lou.id #("lou")
              bag.id #("bag" "cloth bag")}
    :answers {"where is ushas bag" bag-place
              "where is the tin" tin-place
              "why did the fold fail" fold-result
              "what is the listening plan" listening-plan
              "what did lou hear" lou-heard
              "what did usha lend" loan-state}
    :village v))

(setv common
  #("catch the missed line with meera"
    "suggest a fold to lou"
    "where is ushas bag"
    "why did the fold fail"
    "fold the bag with usha"
    "where is ushas bag"
    "why did the fold fail"
    "where is the tin"
    "find the sound with usha"
    "where is the tin"
    "where is ushas bag"
    "borrow the bag from usha"
    "where is ushas bag"
    "try the pause with meera"
    "weigh the two sounds with lou"))

(setv sound-route
  #("where is the tin"
    "what is the listening plan"
    "choose the knock with meera"
    "where is the tin"
    "what is the listening plan"
    "tap the cue on tin"
    "where is the tin"
    "where is ushas bag"
    "settle the cue bag beside bag"
    "where is ushas bag"
    "sound the line with meera"
    "what did lou hear"
    "hear the cue with lou"))

(setv quiet-route
  #("where is the tin"
    "what is the listening plan"
    "choose the quiet with meera"
    "where is the tin"
    "what is the listening plan"
    "wrap the loose lid of tin"
    "where is the tin"
    "where is ushas bag"
    "settle the quiet bag on bag"
    "where is ushas bag"
    "give the quiet line with meera"
    "what did lou hear"
    "hear the quiet with lou"))

(setv optional-talk
  #("ask meera about the waiting word"
    "ask lou about the fold test"
    "ask meera about the little tin"
    "ask usha about her shop bag"
    "ask lou about being the audience"))

(setv walkthroughs
  {"sound-end" (+ common sound-route)
   "quiet-end" (+ common quiet-route)})

(setv optional-walkthroughs
  {"sound-end" (+ common optional-talk sound-route)
   "quiet-end" (+ common optional-talk quiet-route)})
