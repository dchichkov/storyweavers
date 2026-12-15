"Two Taps at the Bend."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      shed (v.fact "whitepath-parcel-shed")
      street (v.fact "whitepath")
      road (v.fact "haw-lane")
      osman (v.fact "osman-yildiz")
      sena (v.fact "sena-yildiz")
      eva (v.fact "eva-piper"))

(assert (= (get shed.fields "access") "staff"))
(assert (= (shed.one "stewards") osman.id))
(assert (= (street.attribute "access") "open"))
(assert (in street.id (road.targets "joins")))
(assert (and (= (get osman.fields "pronouns") "he")
             (= (get sena.fields "pronouns") "she")
             (= (get eva.fields "pronouns") "she")))

(setv entry-room street.id
      anchor-facts #("whitepath-parcel-shed" "whitepath" "haw-lane"
                     "osman-yildiz" "sena-yildiz" "eva-piper")
      tray "bend-cue-tray"
      cloth "bend-cue-cloth"
      tin "bend-cue-tin"
      board "bend-cue-board"
      stand "bend-cue-stand")

(defn cloth-place [w] (at-item w cloth))
(defn tin-place [w] (at-item w tin))
(defn sena-place [w] (at-item w sena.id))

(defn cue-choice [w]
  (cond
    (in "sight-end" w.story)
      "Sena chose the raised cloth for this meeting. It remains on the stand."
    (in "sound-end" w.story)
      "Sena chose two taps for this meeting. The tin remains on the board."
    (in "sight-test" w.story)
      "Sena saw the raised cloth from the bend. She hasn't finished deciding."
    (in "sound-test" w.story)
      "Sena heard the two taps in the test. She hasn't finished deciding."
    (in "raise-cloth" w.story)
      "The cloth is raised, but Sena hasn't tested it from the bend yet."
    (in "set-tin" w.story)
      "The tin is on the board, but Sena hasn't tested the two taps yet."
    (in "choose-sight" w.story)
      "The visitor suggested the raised cloth. It hasn't been raised yet."
    (in "choose-sound" w.story)
      "The visitor suggested two taps on the tin. It hasn't been moved yet."
    True "They haven't chosen a new cue."))

(defn sound-history [w]
  (cond
    (in "sound-test" w.story)
      "Sena heard two taps from the bend in the later test. Earlier, she missed the covered tin."
    (in "compare-bend" w.story)
      "Sena missed the covered tin earlier. At the bend she heard a cart, but couldn't pick out Osman's first tap."
    (in "hear-sena" w.story)
      "Sena says she missed the tap through the cloth."
    (in "try-tap" w.story)
      "The covered tin made a dull sound. Sena hasn't yet said what she heard."
    True "Osman is waiting to try the tin. Sena says she missed his familiar tap."))

(defn shed-state [w]
  (if (in "shed-talk" w.story)
    "Osman said the shed is for staff. The people and their test things are outside."
    "The parcel shed is shut. The people and their test things are outside."))

(defn cloth-history [w]
  (cond
    (in "raise-cloth" w.story)
      "The visitor raised the cloth on the stand after first covering the tin with it."
    (in "uncover-tin" w.story)
      "The visitor took the cloth off the tin and returned it to the tray."
    (in "try-tap" w.story)
      "The visitor put the cloth over the tin; it is still there."
    True "The cloth is on the tray, beside the tin."))

(setv story-type
 (connected-story
  "Two Taps at the Bend"
  street.id
  "A tin goes clink, but Sena doesn't turn. She is already near the bend on Whitepath, and Osman has to call her back. ‘I missed your tap,’ she says. Outside the shut parcel shed, a red cloth and a little tin rest on a tray. Eva watches from beside a wooden stand. Osman wants a cue for meeting Sena; Sena wants one she can notice without watching him all the way."
  "Find out what Sena can notice at the bend, then make a sight or sound cue for this meeting."
  {"sight-end" #("cloth-at-the-bend" "The red cloth stays raised outside while Sena and Osman meet.")
   "sound-end" #("two-taps-at-the-bend" "The tin stays on its board outside, ready for two taps.")}

  #((Beat "try-tap" "try-tap" osman.id
     "You suggest a harder tap and fold the cloth over the tin to stop it rattling on the tray. Eva shakes her head. ‘That cloth may stop the sound as well.’ Osman taps through it. The knock is dull. Sena, a few paces away with her back turned, doesn't notice it. She turns only when Eva calls her name."
     "The covered tin failed to catch Sena's attention."
     :reveal #(#(cloth tin)) :pattern "try a louder tap with ?thing")

    (Beat "hear-sena" "hear-sena" sena.id
     "‘I heard Eva, not the tin,’ Sena says. She points at the cloth, then pulls a face. ‘I thought you were still getting ready.’ Osman gives the covered tin another gentle tap and listens to the soft thump. ‘Eva was right about that part,’ he says. Sena wants to try from the bend too, not just from beside the shed."
     "Sena reported missing the covered tap."
     :after #("try-tap") :pattern "ask ?thing what she heard")

    (Beat "uncover-tin" "uncover-tin" tin
     "You lift the cloth off the tin and lay it back on the tray. The metal gives a clear little clink when Osman touches it. ‘Much better here,’ he says. Sena looks toward Haw Lane. ‘Here isn't the bend, though.’ Eva holds the tray steady while you settle the cloth, leaving the tin uncovered beside it."
     "The cloth was returned to the tray."
     :after #("hear-sena") :reveal #(#(cloth tray))
     :pattern "uncover the tin beside ?thing")

    (Beat "send-sena" "send-sena" sena.id
     "Sena walks to Haw Lane, where it joins Whitepath, and turns toward the shed. She wants to see and hear what reaches her there. Osman stays beside the tray, and Eva stands by the small wooden stand. ‘Come and tell me what you notice,’ Sena calls to you. Her boots sound briefly on the paving as she goes."
     "Sena went to Haw Lane for a test."
     :after #("uncover-tin") :reveal #(#(sena.id road.id))
     :pattern "ask ?thing to wait at the bend")

    (Beat "compare-bend" "compare-bend" sena.id
     "From Haw Lane, Sena points back toward Whitepath. The tray is low, and she can't make out the little tin from here. A cart rattles past as Osman makes one tap; Sena hears the cart but can't pick out the tap. ‘I don't want to stand here guessing,’ she says. ‘I'd rather have something I can notice and answer.’"
     "Sena compared the low tin and the first tap from the bend."
     :after #("send-sena") :pattern "compare the bend with ?thing")

    (Beat "return-sena" "return-sena" sena.id
     "Sena walks back to the others on Whitepath. ‘The tin is too low for me to see from there,’ she tells Eva. ‘And one tap got lost in the cart noise.’ Osman doesn't put anything away. He asks you to come back too, so that all three of you can work out what to try next outside the shed."
     "Sena returned to Whitepath."
     :after #("compare-bend") :reveal #(#(sena.id street.id))
     :pattern "walk back with ?thing")

    (Beat "discuss-cue" "discuss-cue" eva.id
     "Eva holds up a corner of the red cloth without taking it from the tray. ‘A higher bit of red might be easier to see,’ she says. Osman points to the board. ‘Or the tin could stand on that. I could make two taps instead of one.’ Sena likes having a choice. She asks you to suggest one for a real test."
     "Eva and Osman offered different cues."
     :after #("return-sena") :pattern "discuss the next cue with ?thing")

    (Beat "choose-sight" "choose-sight" eva.id
     "You suggest raising the red cloth on the stand. Eva smiles. ‘Let it show above the tray, not hang down behind it.’ Osman agrees to leave the tin alone while you try. Sena wants to check the view herself. For now the cloth is still on the tray; the suggestion hasn't put it on the stand."
     "The visitor chose to try a sight cue."
     :after #("discuss-cue") :group "cue-choice"
     :pattern "suggest the red cue to ?thing")

    (Beat "raise-cloth" "raise-cloth" stand
     "You lift the cloth from the tray and fold one edge over the top of the stand. The red hangs on both sides and shows above the low tray. Eva steps back to let you see it. ‘That has a better chance,’ she says, though she won't guess what Sena can see from the bend. The tin remains on the tray."
     "The cloth moved from the tray to the stand."
     :after #("choose-sight") :reveal #(#(cloth stand))
     :pattern "raise the cloth on ?thing")

    (Beat "sight-test" "sight-test" sena.id
     "Sena walks toward the bend, looks back, and comes to the others again. ‘I saw red above the tray before I could see the tin,’ she says. Eva asks whether it was clear enough to notice without knowing just where to look. ‘Yes, when I looked back,’ Sena says. ‘If I'm facing the other way, I still need to turn.’"
     "Sena saw the raised cloth when she looked back."
     :after #("raise-cloth") :pattern "test the red cue with ?thing")

    (Beat "sight-end" "sight-end" osman.id
     "Osman lets the cloth stay up. Sena chooses to look back at the bend when she comes to meet him today; she doesn't have to keep watching all along the street. Eva straightens the edge where it hangs over the stand. ‘That little bit of red did it,’ she says. The uncovered tin stays beside the empty place on the tray."
     "The raised cloth remains as the chosen cue."
     :after #("sight-test") :pattern "settle on the red cue with ?thing")

    (Beat "choose-sound" "choose-sound" osman.id
     "You suggest setting the tin on the board and trying two taps. Osman nods. ‘Two, with a little space between them. I can do that without shouting.’ Eva would rather try the red cloth, but she wants to hear the test. The tin is still on the tray; no one has moved it merely by choosing."
     "The visitor chose to try a sound cue."
     :after #("discuss-cue") :group "cue-choice"
     :pattern "suggest the two taps to ?thing")

    (Beat "set-tin" "set-tin" board
     "You pick up the uncovered tin and set it in the middle of the wooden board. It makes a small clack against the wood. Osman puts one finger on the rim to steady it, then takes his hand away. The red cloth stays on the tray. Sena starts toward the bend, ready to listen for the two separate taps."
     "The tin moved from the tray to the board."
     :after #("choose-sound") :reveal #(#(tin board))
     :pattern "set the tin on ?thing")

    (Beat "sound-test" "sound-test" sena.id
     "Sena goes toward the bend and turns her back. Osman taps the tin twice, with a pause between. She raises two fingers and comes back with a smile. ‘I heard both that time.’ Eva says the board made a sharper sound from where she stood. Sena says there was no cart beside her for this test, so she can only tell them what happened now."
     "Sena heard two taps in the later test."
     :after #("set-tin") :pattern "test the two taps with ?thing")

    (Beat "sound-end" "sound-end" osman.id
     "Osman leaves the tin on the board and gives it two more taps, just as Sena heard them. She answers with two raised fingers. ‘I'll listen for those when we meet today,’ she says. Eva folds the edge of the red cloth on the tray. The stand remains bare; the tin and its board are the things ready for use."
     "The tin remains on the board for the chosen cue."
     :after #("sound-test") :pattern "settle on the two taps with ?thing")

    (Beat "shed-talk" "shed-talk" osman.id
     "Osman glances at the shed's shut wooden door. ‘I look after the parcel shed, but we don't need to go inside for this,’ he says. He points out the wide window and the low eaves above them. The tray and the little stand are outside on Whitepath. ‘Let's leave the door as it is and listen from out here.’"
     "Osman described the shed and kept the test outside."
     :pattern "ask ?thing about the shed")

    (Beat "eva-cloth" "eva-cloth" eva.id
     "‘I thought the cloth might quiet it,’ Eva says. ‘I didn't know how much until you tried.’ She rubs the edge of her sleeve between her fingers. ‘A fold can do more than one thing. It can stop a rattle, and it can stop a useful sound too.’ She grins at Osman. ‘You can tell me when one of my ideas goes wrong.’"
     "Eva described what she noticed about the covered tin."
     :after #("try-tap") :pattern "ask ?thing about the fold")

    (Beat "bend-detail" "bend-detail" sena.id
     "Sena describes her first look from Haw Lane. ‘The low tray was hard to pick out from there. I knew where the shed was, but I couldn't see the little tin.’ She cups a hand around one ear and laughs. ‘And that cart chose just the moment for a rattle.’ She is talking about the earlier test, not claiming the street will always sound that way."
     "Sena described what she noticed in the first bend test."
     :after #("compare-bend") :pattern "ask ?thing about the first view")

    (Beat "eva-red" "eva-red" eva.id
     "Eva explains why she offered the cloth. ‘Red is easy for me to pick out against the pale shed. A wide bit gives the eye more to find than the rim of a tin.’ She looks toward the bend. ‘Sena has to tell us what she can see, though. I won't decide that from here.’"
     "Eva explained her interest in the red cloth."
     :after #("discuss-cue") :pattern "ask ?thing why red")

    (Beat "osman-rhythm" "osman-rhythm" osman.id
     "Osman taps two fingers against his own palm: tap, pause, tap. ‘One sound can be almost anything,’ he says. ‘Two gives Sena a little more to listen for.’ He keeps his hands away from the tin while he talks. ‘I don't want to make a great noise. I just want her to know I'm here when we have arranged to meet.’"
     "Osman explained the two tap pattern."
     :after #("discuss-cue") :pattern "ask ?thing about the rhythm")

    (Beat "tray-detail" "tray-detail" tray
     "You run a finger along the edge of the tray. It is broad enough for the little tin and the folded cloth to rest side by side. Eva points to the bend. ‘It's useful for keeping things together here,’ she says, ‘but low things can be hard to pick out from farther away.’ The tray stays where it is."
     "The visitor considered the low tray."
     :after #("uncover-tin") :pattern "feel the edge of ?thing"))

  :rooms [street.id road.id shed.id]
  :closed [shed.id]
  :cast {osman.id street.id sena.id street.id eva.id street.id}
  :props {tray street.id cloth tray tin tray board street.id stand street.id}
  :local {tray (Entity "feature" "the low tray" #("tray")
                       "A broad low tray outside the parcel shed.")
          cloth (Entity "feature" "the red cloth" #("cloth")
                        "A piece of red cloth with soft folded edges.")
          tin (Entity "feature" "the little tin" #("tin")
                      "A little metal tin that can make a tap.")
          board (Entity "feature" "the wooden board" #("board")
                        "A flat wooden board outside the shed.")
          stand (Entity "feature" "the wooden stand" #("stand")
                        "A small stand with a top above the tray.")}
  :fixtures [tray cloth tin board stand]
  :open-holders {tray "on" tin "on" board "on" stand "on"}
  :aliases {osman.id #("osman") sena.id #("sena") eva.id #("eva")}
  :answers {"where is the cloth" cloth-place
            "where is the tin" tin-place
            "where is sena" sena-place
            "what is the cue" cue-choice
            "what did sena hear" sound-history
            "what happened to the cloth" cloth-history
            "what about the shed" shed-state}
  :village v))

(setv common
  #("ask osman about the shed"
    "where is the cloth"
    "try a louder tap with osman"
    "where is the cloth"
    "ask sena what she heard"
    "where is the cloth"
    "uncover the tin beside tin"
    "where is the cloth"
    "where is sena"
    "ask sena to wait at the bend"
    "where is sena"
    "go to haw lane"
    "compare the bend with sena"
    "where is sena"
    "walk back with sena"
    "where is sena"
    "go to whitepath"
    "discuss the next cue with eva"))

(setv walkthroughs
  {"sight-end"
   (+ common
      #("suggest the red cue to eva"
        "where is the cloth"
        "raise the cloth on stand"
        "where is the cloth"
        "test the red cue with sena"
        "settle on the red cue with osman"))
   "sound-end"
   (+ common
      #("suggest the two taps to osman"
        "where is the tin"
        "set the tin on board"
        "where is the tin"
        "test the two taps with sena"
        "settle on the two taps with osman"))})

(setv optional-walkthroughs
  {"sight-end"
   #("ask osman about the shed"
     "where is the cloth"
     "try a louder tap with osman"
     "where is the cloth"
     "ask eva about the fold"
     "ask sena what she heard"
     "where is the cloth"
     "uncover the tin beside tin"
     "where is the cloth"
     "feel the edge of tray"
     "where is sena"
     "ask sena to wait at the bend"
     "where is sena"
     "go to haw lane"
     "compare the bend with sena"
     "ask sena about the first view"
     "where is sena"
     "walk back with sena"
     "where is sena"
     "go to whitepath"
     "discuss the next cue with eva"
     "ask eva why red"
     "ask osman about the rhythm"
     "suggest the red cue to eva"
     "where is the cloth"
     "raise the cloth on stand"
     "where is the cloth"
     "test the red cue with sena"
     "what is the cue"
     "settle on the red cue with osman")})
