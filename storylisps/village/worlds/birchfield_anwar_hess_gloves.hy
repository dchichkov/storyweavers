"Anwar's gloves become a hill in a story with two endings."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "anwar-hess-gloves")
      anwar (v.fact "anwar-hess")
      erin (v.fact "erin-cole")
      mae (v.fact "mae-cole")
      home (v.fact "birchfield-25-lime-fold")
      road (v.fact "lime-fold")
      press (v.fact "orchard-press")
      tray "glove-story-tray"
      stone "glove-story-stone"
      boat "glove-story-boat")

(assert (and (= (gloves.one "owner") anwar.id)
             (= (gloves.attribute "base") "wool")
             (= (get gloves.fields "portable") True)))
(assert (and (gloves.allowed? "shift" anwar.id)
             (gloves.allowed? "lend" anwar.id)))
(assert (and (= (get anwar.fields "pronouns") "he")
             (= (get mae.fields "pronouns") "she")
             (= (get erin.fields "pronouns") "she")
             (< (get erin.fields "age") (get mae.fields "age"))
             (< (get erin.fields "age") (get anwar.fields "age"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (get press.fields "access") "staff")
             (= (press.one "street") road.id)))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("anwar-hess-gloves" "anwar-hess" "erin-cole"
                     "mae-cole" "birchfield-25-lime-fold" "lime-fold"
                     "orchard-press"))

(defn glove-place [w]
  (at-item w gloves.id))

(defn boat-place [w]
  (at-item w boat))

(defn story-place [w]
  (cond
    (.get w.story "hill-end")
    "The king has a boat on his wool hill and a new way to wave."
    (.get w.story "harbor-end")
    "The king has a boat in the harbor and has learned to call from the shore."
    (.get w.story "hill-sail")
    "The boat has reached the wool hill. The king has not finished his story yet."
    (.get w.story "harbor-sail")
    "The boat has reached the harbor. The king has not finished his story yet."
    (.get w.story "correction")
    "Erin has corrected the uphill journey. The king is still waiting for an ending."
    (.get w.story "slide")
    "The boat slid down onto the stone; Anwar has just called that an uphill journey."
    (.get w.story "begin")
    "Anwar's little king wants a boat, though he has never seen one sail."
    True
    "Anwar has not started his story."))

(defn choice-state [w]
  (cond
    (.get w.story "choose-hill")
    "You chose the wool hill ending. The boat's position depends on whether you have moved it yet."
    (.get w.story "choose-harbor")
    "You chose the harbor ending. The boat's position depends on whether you have moved it yet."
    (.get w.story "offer-endings")
    "Mae offered a hill ending and a harbor ending. You have not chosen either."
    True
    "There is no ending to choose yet."))

(defn slide-state [w]
  (cond
    (.get w.story "correction")
    "Anwar tipped the tray and the boat slid down to the stone. Erin corrected his claim that it had sailed uphill."
    (.get w.story "slide")
    "Anwar tipped the tray and the boat slid down to the stone. He called it an uphill journey."
    True
    "Anwar has not tipped the tray."))

(defn glove-plan [w]
  (if (.get w.story "offer-wool")
      "Anwar set his own gloves on the tray for the story. He said you could move the paper boat onto them."
      "Anwar has not yet set his gloves out for the story."))

(setv story-type
 (connected-story
  "The King Who Sailed Uphill"
  road.id
  "A paper boat bumps a stone on a wooden tray, and Erin gives a sudden laugh. Anwar stands beside her on Lime Fold with his green gloves in his hand. Mae has brought the tray out for a little story; she wants to hear one before she and Erin go on. Anwar looks at the boat and says, ‘I know a king who would be very cross with that stone.’"
  "Hear Anwar's story, help Erin correct its journey, and give the little king an ending."
  {"hill-end" #("hill-ending" "The paper boat stays on the wool hill, and the king has a new way to wave.")
   "harbor-end" #("harbor-ending" "The paper boat stays in the harbor, and the king calls from the shore.")}
  #(
    (Beat "begin" "begin-tale" anwar.id
     "‘Once there was a king,’ Anwar says softly, ‘who wore his crown to bed in case a story in his sleep needed a king.’ Erin presses her lips together. ‘One morning he wanted a boat. He had a stone, a crown, and a very loud voice, but no idea what a boat did.’ Mae leans closer. ‘That sounds like enough for a story,’ she says."
     "Anwar began the story of a king who wanted a boat."
     :pattern "invite ?thing to tell a story")

    (Beat "offer-wool" "offer-wool" anwar.id
     "Anwar sets his green wool gloves side by side on the tray. ‘These can be the king's hill. I brought them out from home, and I'll take them back afterward.’ He touches the paper boat. ‘You may move the boat onto my gloves for this story if you choose. Please leave the gloves for me to handle.’ Erin says the hill looks rather warm for a king."
     "Anwar set out his gloves and offered them as a hill for the boat."
     :after #("begin")
     :reveal #(#(gloves.id tray))
     :pattern "invite ?thing to make a hill")

    (Beat "slide" "tilt-voyage" anwar.id
     "Anwar lifts one edge of the tray to show the king's boat sailing. The paper boat slides down and lands on the flat stone. He lowers the tray again, grinning. ‘There! It sailed all the way uphill.’ Mae makes a small sound behind her hand. Erin looks from the stone to the gloves, then back at Anwar. Her eyebrows go up."
     "Anwar tipped the tray; the boat slid onto the stone."
     :after #("offer-wool")
     :reveal #(#(boat stone))
     :pattern "watch the voyage with ?thing")

    (Beat "correction" "correct-voyage" erin.id
     "‘Down the hill,’ Erin says. Her voice is quiet, but she points from the higher edge to the stone. ‘You lifted that end. The boat went down, not up.’ Anwar looks at the tray, then at her finger. ‘A king's hill can be confusing,’ he says. ‘Even to the person holding it.’ Erin laughs. ‘Even more so for him.’ Mae asks whether the king noticed."
     "Erin corrected Anwar's claim about the boat's direction."
     :after #("slide")
     :pattern "hear the correction from ?thing")

    (Beat "offer-endings" "offer-endings" mae.id
     "Mae looks at the stone, thinking. ‘The king could ask for his boat to come up the wool hill. Then he could wave from it. Or the boat could go to the harbor beside the hill, and he could call to it from shore.’ She smiles at you. ‘You're listening. Which ending would you like to make?’ The boat remains on the stone."
     "Mae offered a hill ending and a harbor ending."
     :after #("correction")
     :pattern "hear the endings from ?thing")

    (Beat "choose-hill" "choose-hill" erin.id
     "‘The hill,’ you tell Erin. She nods at the little paper boat. ‘Then the king must ask in a polite voice. He can't just shout at it and expect it to climb.’ Anwar puts a hand over his heart and gives a small bow. ‘I shall do my best king voice.’ Nothing on the tray moves while you decide what the king should do."
     "The visitor chose the hill ending; the boat has not moved."
     :after #("offer-endings") :group "ending-choice"
     :pattern "choose the hill ending with ?thing")

    (Beat "hill-sail" "sail-hill" boat
     "You lift the paper boat from the stone and set it on Anwar's gloves. It settles in the soft green wool. Anwar speaks in a grand voice: ‘Boat, would you please come up my hill?’ Erin answers for the boat, ‘I already did. You could say thank you.’ Mae laughs so hard that her glasses slip down her nose."
     "The visitor moved the boat from the stone onto the gloves."
     :after #("choose-hill")
     :reveal #(#(boat gloves.id))
     :pattern "sail ?thing onto the wool hill")

    (Beat "hill-wave" "hill-wave" mae.id
     "Mae lifts one finger like a very small king. ‘He gets into the boat and waves to his people,’ she says. Erin lifts two fingers. ‘Both hands. He is very happy.’ Anwar tries a great sweeping wave and nearly knocks his own bare head with his arm. He lowers it and gives the little king a much smaller, careful wave instead."
     "Mae and Erin gave the king a wave from his boat at the top of the hill."
     :after #("hill-sail")
     :pattern "give the hill king a wave with ?thing")

    (Beat "hill-end" "finish-hill" anwar.id
     "Anwar looks at the boat resting on his gloves. ‘The king thanked his boat,’ he says, ‘and waved with both hands until his crown fell over his eyes.’ Erin supplies a muffled royal voice: ‘I can still see all of you!’ Mae asks how many fingers she is holding up. Erin calls, ‘Six!’ Mae is holding up one. The boat stays on the wool hill."
     "The hill story ended with the boat on Anwar's gloves."
     :after #("hill-wave")
     :pattern "finish the hill story with ?thing")

    (Beat "choose-harbor" "choose-harbor" erin.id
     "‘The harbor,’ you tell Erin. She looks at the open part of the tray beside the gloves. ‘Then the king can stay on the hill and call down. The boat doesn't have to come to him.’ Anwar makes a little face. ‘A king who has to wait?’ Mae says, ‘A king can learn.’ The boat remains on the stone for now."
     "The visitor chose the harbor ending; the boat has not moved."
     :after #("offer-endings") :group "ending-choice"
     :pattern "choose the harbor ending with ?thing")

    (Beat "harbor-sail" "sail-harbor" boat
     "You lift the paper boat off the stone and set it on the open tray beside Anwar's gloves. Mae calls that place the harbor. Anwar cups his hands. ‘Boat! Boat!’ Erin answers in a small voice, ‘I'm right here. You don't need to shout.’ Anwar tries again, almost too softly to hear. Mae bends down as if listening to the harbor."
     "The visitor moved the boat from the stone to the tray harbor."
     :after #("choose-harbor")
     :reveal #(#(boat tray))
     :pattern "sail ?thing into the harbor")

    (Beat "harbor-call" "harbor-call" mae.id
     "Mae gives the king a voice as soft as Anwar's. ‘Good morning, boat. Is there room for one more?’ Erin answers, ‘Yes, but leave the crown on shore. It takes up a whole seat.’ Anwar pretends to lift a very heavy crown from his head. ‘All right,’ he says. ‘But if it rolls away, will somebody please tell it to wait?’"
     "Mae gave the king a quiet call to the boat in the harbor."
     :after #("harbor-sail")
     :pattern "give the harbor king a call with ?thing")

    (Beat "harbor-end" "finish-harbor" anwar.id
     "‘The king left his crown on shore,’ Anwar says, ‘and the boat waited while he came down the hill.’ Erin adds, ‘The crown didn't wait. It rolled after him, calling, “I want a seat!”’ Mae offers her palm to catch the unseen crown. Anwar gives it a polite bow. The paper boat stays in the harbor beside the wool hill."
     "The harbor story ended with the boat on the tray."
     :after #("harbor-call")
     :pattern "finish the harbor story with ?thing")

    (Beat "king-detail" "king-detail" anwar.id
     "Anwar says the king has a crown with a point for every time he has said, ‘I am the king.’ ‘That must be a big crown,’ Mae says. ‘It is,’ says Anwar. ‘He once tried to wear it through a doorway and had to go in sideways.’ Erin tries a sideways step and gives the doorway an imaginary bow."
     "Anwar described the king's very large crown."
     :after #("begin")
     :pattern "ask ?thing about the crown")

    (Beat "boat-detail" "boat-detail" erin.id
     "Erin points out the folds in the paper boat. ‘Mae made it from one sheet. I pressed the last fold with my thumbnail.’ Mae says her first boat had one end much bigger than the other. ‘That one went round in a circle,’ Erin says. She turns one finger in the air, then lets it stop without touching the boat."
     "Erin described making the paper boat with Mae."
     :after #("begin")
     :pattern "ask ?thing about the paper folds")

    (Beat "voice-detail" "voice-detail" mae.id
     "Mae says she likes the way Anwar makes a king sound as if he is telling a secret. ‘A loud king is easy,’ she says. ‘A quiet king makes me come closer to hear what funny thing he'll say.’ Anwar tries to say ‘I am the king’ without moving his lips. Erin watches his face and says, ‘You look like a fish.’"
     "Mae explained why she likes Anwar's quiet king voice."
     :after #("begin")
     :pattern "ask ?thing about the king voice")

    (Beat "wool-detail" "wool-detail" anwar.id
     "Anwar says the gloves are his, and the wool keeps his hands warm. The green is plain, with gray trim. ‘I thought they would make a fine hill because the boat is so small,’ he says. ‘I didn't think a real king would fit.’ Erin holds up one finger for the king and says, ‘This one would. He takes very small steps.’"
     "Anwar described his wool gloves and his idea for the hill."
     :after #("offer-wool")
     :pattern "ask ?thing about the wool")

    (Beat "slide-detail" "slide-detail" erin.id
     "Erin shows the direction of the earlier slide with her hand, high at one end and low at the other. ‘The boat went this way. I saw it land on the stone.’ She doesn't touch the tray. Anwar watches her hand and says, ‘I was busy making a king face. I missed the best part.’ Erin says, ‘I can make a king face too.’"
     "Erin described the direction she saw the boat slide."
     :after #("correction")
     :pattern "ask ?thing about the slide")

    (Beat "mistake-detail" "mistake-detail" mae.id
     "Mae says she saw Anwar lift the edge of the tray and heard him call the slide an uphill journey. ‘I was trying not to laugh before Erin could tell him,’ she says. Anwar gives her a look of great disappointment. ‘My own audience!’ Mae replies, ‘You still have an audience. We just know which way is down.’"
     "Mae described what she saw during Anwar's mistake."
     :after #("correction")
     :pattern "ask ?thing about the mistake")

    (Beat "king-wish" "king-wish" erin.id
     "Erin says the king wanted a boat because he had seen a picture of one and liked the little flag. ‘He thought he could stand in it and tell the water where to go,’ she says. Anwar considers this. ‘Did the water listen?’ ‘No,’ Erin says. ‘It was a picture.’ Mae has to turn away for a moment as she laughs."
     "Erin added a reason for the king's wish."
     :after #("correction")
     :pattern "ask ?thing why the king wanted a boat")

    (Beat "king-habit" "king-habit" anwar.id
     "Anwar says his king once gave a speech to a row of boots because he thought they were waiting to hear him. ‘They were very good listeners,’ he says. ‘Not one of them left.’ Erin asks whether the boots gave him a clap. Anwar looks down at his own boots. ‘Only when he put them on the wrong feet and tried to walk.’"
     "Anwar added the king's speech to the boots."
     :after #("correction")
     :pattern "ask ?thing about the boots")

    (Beat "ending-detail" "ending-detail" mae.id
     "Mae says she offered the hill and the harbor because the same boat could make either story. ‘A small change can give the king a different problem,’ she says. Erin points to the paper folds and gives a tiny bow like a king. ‘And the boat gets a say in both.’ Anwar agrees that the boat has been much more polite than the king."
     "Mae explained why she offered two endings."
     :after #("offer-endings")
     :pattern "ask ?thing about the two endings")
   )
  :rooms [road.id home.id press.id]
  :closed [home.id press.id]
  :cast {anwar.id road.id erin.id road.id mae.id road.id}
  :props {gloves.id anwar.id tray road.id stone tray boat tray}
  :local {tray (Entity "feature" "wooden tray" #("tray")
                      "A small wooden tray with room for a paper boat and a pair of gloves.")
          stone (Entity "feature" "flat stone" #("stone")
                       "A flat stone resting on the tray.")
          boat (Entity "feature" "paper boat" #("boat")
                      "A small boat folded from paper. Erin pressed its last fold.")}
  :fixtures [gloves.id tray stone boat]
  :open-holders {tray "on" stone "on" gloves.id "on"}
  :aliases {anwar.id #("anwar") erin.id #("erin") mae.id #("mae")
            gloves.id #("gloves")}
  :answers {"where are the gloves" glove-place
            "where is the boat" boat-place
            "what is happening in the story" story-place
            "which ending did i choose" choice-state
            "what happened to the boat" slide-state
            "what did anwar offer" glove-plan}
  :village v))

(setv common
 #("invite anwar to tell a story"
   "where are the gloves"
   "where is the boat"
   "invite anwar to make a hill"
   "where are the gloves"
   "where is the boat"
   "watch the voyage with anwar"
   "where is the boat"
   "what happened to the boat"
   "hear the correction from erin"
   "hear the endings from mae"
   "which ending did i choose"))

(setv walkthroughs
 {"hill-end"
  (+ common
   #("choose the hill ending with erin"
     "which ending did i choose"
     "where is the boat"
     "sail boat onto the wool hill"
     "where is the boat"
     "where are the gloves"
     "give the hill king a wave with mae"
     "finish the hill story with anwar"
     "what is happening in the story"))
  "harbor-end"
  (+ common
   #("choose the harbor ending with erin"
     "which ending did i choose"
     "where is the boat"
     "sail boat into the harbor"
     "where is the boat"
     "where are the gloves"
     "give the harbor king a call with mae"
     "finish the harbor story with anwar"
     "what is happening in the story"))})

(setv optional-walkthroughs
 {"hill-end"
  (+ common
   #("ask anwar about the crown"
     "ask erin about the paper folds"
     "ask mae about the king voice"
     "ask anwar about the wool"
     "ask erin about the slide"
     "ask mae about the mistake"
     "ask erin why the king wanted a boat"
     "ask anwar about the boots"
     "ask mae about the two endings"
     "choose the hill ending with erin"
     "where is the boat"
     "sail boat onto the wool hill"
     "where is the boat"
     "give the hill king a wave with mae"
     "finish the hill story with anwar"))
  "harbor-end"
  (+ common
   #("choose the harbor ending with erin"
     "where is the boat"
     "sail boat into the harbor"
     "where is the boat"
     "ask erin about the slide"
     "ask mae about the two endings"
     "ask anwar about the wool"
     "give the harbor king a call with mae"
     "finish the harbor story with anwar"))})
