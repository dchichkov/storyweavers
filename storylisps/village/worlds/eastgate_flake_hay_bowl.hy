"Mel gives a small king two places to land."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bowl (v.fact "eastgate-flake-hay-bowl")
      lia (v.fact "lia-kent")
      mel (v.fact "mel-kent")
      flake (v.fact "eastgate-flake")
      home (v.fact "eastgate-25-milk-row")
      road (v.fact "milk-row"))

(assert (= (bowl.attribute "base") "clay"))
(assert (and (= (bowl.one "owner") lia.id)
             (= (bowl.one "used-with") flake.id)))
(assert (bowl.allowed? "shift" lia.id))
(assert (and (= (get lia.fields "pronouns") "she")
             (= (get mel.fields "pronouns") "they")
             (= (get flake.fields "pronouns") "it")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("eastgate-flake-hay-bowl" "lia-kent" "mel-kent"
                     "eastgate-flake" "eastgate-25-milk-row" "milk-row")
      table "flake-king-table"
      patch "flake-king-patch"
      hill "flake-king-hill"
      crown "flake-king-crown")

(defn bowl-place [w] (at-item w bowl.id))
(defn crown-place [w] (at-item w crown))

(defn crown-history [w]
  (+ (if (in "crown-slip" w.story)
       "Mel tried to stop the crown, but it slid off the table. "
       "Mel is trying to make the crown cross the table. ")
     (at-item w crown)))

(defn bowl-agreement [w]
  (if (in "lend-bowl" w.story)
    "Lia lent the empty bowl for this story and set it on the table. She plans to wipe it before Flake uses it for hay."
    "Lia hasn't yet offered the bowl for the story."))

(defn story-progress [w]
  (cond
    (in "hill-end" w.story) "The little king has a hill and a very small view."
    (in "boat-end" w.story) "The little king has a boat and a very slow journey."
    (in "hill-tale" w.story) "The king has made the climb up the hill. Lia still has a chance to answer him."
    (in "boat-tale" w.story) "The king has set sail. Lia still has a chance to answer him."
    (in "crown-hill" w.story) "The crown is on the hill; Mel hasn't told that ending yet."
    (in "crown-boat" w.story) "The crown is in the bowl; Mel hasn't told that ending yet."
    (in "choose-hill" w.story) "The hill ending was chosen, but the crown hasn't been set on the hill."
    (in "choose-boat" w.story) "The boat ending was chosen, but the crown hasn't been set in the bowl."
    (in "offer-endings" w.story) "Mel has offered a boat ending and a hill ending. Neither has been chosen."
    (in "tell-beginning" w.story) "Mel has begun the story of a king who wants his hay to come to him."
    True "Mel hasn't begun the story yet."))

(defn flake-answer [w]
  "Flake is at home. It is not taking part in the story on the street.")

(setv story-type
  (connected-story
    "Mel and the King of Hay"
    road.id
    "A paper crown darts across a little table on Milk Row. Mel reaches for it, misses, and cries, ‘Your feet, Your Majesty!’ Lia stands beside them with Flake's empty green hay bowl in her hands. Mel has been trying to tell a story with the crown, but the king is already going the wrong way."
    "Hear Mel's story and use the crown to give its little king an ending."
    {"boat-end" #("king-afloat" "The paper king sails in the green bowl.")
     "hill-end" #("king-on-hill" "The paper king looks out from the paper hill.")}
    #(
      (Beat "crown-slip" "rescue-crown" mel.id
        "You reach out as Mel does, but their sleeve brushes the crown first. It slips over the edge and lands on a clear patch beside the table. Mel looks at it. ‘I thought my sleeve would stop him.’ Lia looks down. ‘It gave him a very quick ride instead.’ Mel bends to see whether the paper has torn; it is still whole."
        "Mel's sleeve sent the crown from the table to the patch."
        :reveal #(#(crown patch))
        :pattern "rescue the crown with ?thing")

      (Beat "tell-beginning" "hear-beginning" mel.id
        "Mel gives a small cough. ‘Once there was a king who liked hay so much that he asked it to come to him. He sat on a chair and called, Hay! Hay!’ They pause for an answer. Lia says, ‘The hay was busy.’ Mel nods. ‘Exactly. It didn't move an inch. So the king had to go and find it himself.’"
        "Mel began the story of the king and his hay."
        :after #("crown-slip")
        :pattern "hear the king from ?thing")

      (Beat "lend-bowl" "invite-bowl" lia.id
        "Lia lifts the little green bowl. ‘Flake's hay bowl could be a boat, if it comes back to me afterward. It's empty now; I'll wipe it before Flake uses it.’ She sets it on the table beside Mel's paper hill. The clay gives a soft clink. ‘I brought it out to show Mel its shape, not to feed a king.’"
        "Lia lent the empty bowl for the story and placed it on the table."
        :after #("tell-beginning")
        :reveal #(#(bowl.id table))
        :pattern "invite ?thing to lend the bowl")

      (Beat "offer-endings" "offer-endings" mel.id
        "Mel points first to the bowl, then to the folded paper hill. ‘The king could sail in a green boat and ask the hay for a ride. Or he could climb the hill and call down to it.’ They look at you. ‘You decide where the crown goes. But tell me which ending you want before you move it, so I can get the words ready.’"
        "Mel offered two endings for the listener to choose."
        :after #("lend-bowl")
        :pattern "ask ?thing for the endings")

      (Beat "choose-boat" "choose-boat" mel.id
        "‘The boat,’ you say. Mel puts a hand to their ear. ‘I can hear a very small captain calling for a very large lunch.’ Lia turns her palm upward as if feeling a breeze. The crown is still on the patch. Mel asks you to set it in the bowl when you are ready; the king will not sail until you do."
        "The listener chose the boat ending."
        :after #("offer-endings") :group "king-ending"
        :pattern "choose the boat with ?thing")

      (Beat "crown-boat" "settle-crown" crown
        "You lift the paper crown from the patch and set it inside the oval bowl. It leans against the round edge. Mel gives a low whistle. ‘All aboard! There's room for the king, his feet, and perhaps one very thin sandwich.’ Lia looks into the bowl. ‘He'll have to share the sandwich with his feet.’ The paper stays where you put it."
        "The listener moved the crown from the patch into the bowl."
        :after #("choose-boat") :reveal #(#(crown bowl.id))
        :pattern "settle ?thing in the bowl")

      (Beat "boat-tale" "hear-boat" mel.id
        "Mel speaks in a deep voice. ‘The king sailed across a sea as green as a pea. On the far side he found the hay, which said, You could have walked around.’ Mel changes to a thin voice. ‘But then I wouldn't have had a boat,’ says the king. They make a tiny splash with their lips and nearly laugh before the king can answer."
        "Mel told the boat part of the king's story."
        :after #("crown-boat")
        :pattern "hear the boat tale from ?thing")

      (Beat "boat-answer" "answer-boat" lia.id
        "Lia bends toward the bowl. ‘Your Majesty, your boat has reached the shore. Are you coming out?’ In a small voice she answers herself: ‘Only if the shore comes a little closer.’ Mel presses their lips together, then gives up and laughs. Lia taps the table beside the bowl, leaving both bowl and crown where they are. ‘There. A polite shore.’"
        "Lia gave the king a shore that came to him."
        :after #("boat-tale")
        :pattern "invite ?thing to answer the king")

      (Beat "boat-end" "close-boat" mel.id
        "‘And so,’ Mel says, ‘the king went ashore without getting his feet wet. The hay told him he was not afraid. It also told him to carry his own lunch.’ They bow to you and to Lia. The crown rests inside the bowl, which stays on the table for the moment. Lia smiles at the little passenger and lets the bow last."
        "The boat story ended with the crown in the bowl."
        :after #("boat-answer")
        :pattern "close the boat tale with ?thing")

      (Beat "choose-hill" "choose-hill" mel.id
        "‘The hill,’ you say. Mel raises both hands over their head. ‘Then the king must climb the highest hill in all the land. It's nearly as high as my thumb.’ Lia looks at the folded paper and says the view will be excellent if the king stands up straight. The crown is still on the patch, waiting for you."
        "The listener chose the hill ending."
        :after #("offer-endings") :group "king-ending"
        :pattern "choose the hill with ?thing")

      (Beat "crown-hill" "perch-crown" crown
        "You lift the paper crown from the patch and set it on top of the folded hill. One point catches in a crease, and the crown stays upright. Mel leans down until their eyes are level with it. ‘He made it! He hasn't even asked for a chair yet.’ Lia looks at the empty bowl beside the hill. ‘Give him a minute.’"
        "The listener moved the crown from the patch onto the hill."
        :after #("choose-hill") :reveal #(#(crown hill))
        :pattern "perch ?thing on the hill")

      (Beat "hill-tale" "hear-hill" mel.id
        "Mel points to the crown. ‘From the top of the hill, the king could see the whole wide world. He could see one tree, two clouds, and the back of his own nose.’ They cross their eyes to show you. ‘Then the hay called up, Are you coming down? The king said, I would, but I'm still looking for my feet.’"
        "Mel told the hill part of the king's story."
        :after #("crown-hill")
        :pattern "hear the hill tale from ?thing")

      (Beat "hill-answer" "answer-hill" lia.id
        "Lia cups a hand around her mouth. ‘Your Majesty, I can see your feet from here!’ Mel speaks for the king: ‘Are they coming up?’ Lia shakes her head. ‘No, but one of them appears to be waving.’ Mel lifts one boot and gives it a careful wave. The crown stays caught in the paper crease, high above the empty bowl."
        "Lia called up to the king and found his feet."
        :after #("hill-tale")
        :pattern "invite ?thing to hail the king")

      (Beat "hill-end" "close-hill" mel.id
        "‘At last,’ Mel says, ‘the king found his feet and gave them thanks for coming along. The hay was so pleased that it gave him a whole blade to carry home.’ They bow, with one boot still lifted. The crown remains on the paper hill; the bowl beside it is empty. Lia gives the king a little wave and waits for Mel to put their foot down."
        "The hill story ended with the crown on the hill."
        :after #("hill-answer")
        :pattern "close the hill tale with ?thing")

      (Beat "slip-detail" "ask-slip" mel.id
        "‘I meant to catch the crown with my hand,’ Mel says. They show you how their sleeve came down ahead of their fingers. ‘It looked so easy when I tried it slowly. Then I went fast and my sleeve got there first.’ They pull the cuff back and try the motion in the air. Lia says, ‘A very useful sleeve, just not today.’"
        "Mel explained how their sleeve sent the crown over the edge."
        :after #("crown-slip")
        :pattern "ask ?thing about the slip")

      (Beat "king-detail" "ask-king" mel.id
        "Mel says the king was not always a king. ‘He used to be a piece of paper that wouldn't stay folded. I gave him a crown, and then he thought he was in charge of everything.’ They lower their voice. ‘Even the wind. He told it to blow the other way, but it didn't hear him over all the blowing.’"
        "Mel described the king's first argument with the wind."
        :after #("tell-beginning")
        :pattern "ask ?thing about the king")

      (Beat "bowl-detail" "ask-bowl" lia.id
        "‘The bowl is small enough for one hand,’ Lia says, holding her hand out to show you. ‘Flake uses it for hay. I like the way its round edge feels, and the green makes Mel think of a boat.’ She smiles. ‘I wouldn't make Flake eat a paper king, though. I'll wipe the bowl before it goes back to feeding.’"
        "Lia described Flake's bowl and her plan to wipe it."
        :after #("lend-bowl")
        :pattern "ask ?thing about the bowl")

      (Beat "flake-detail" "ask-flake" lia.id
        "‘Flake is at home,’ Lia says. ‘It likes hay more than it likes listening to kings.’ Mel says that is because Flake has never met this one. ‘Perhaps,’ Lia answers, ‘but I think the king would have to stop talking before it could get a word in.’ Mel tries to squeak like Flake, then covers their mouth when Lia raises an eyebrow."
        "Lia said Flake is at home and likes hay."
        :after #("lend-bowl")
        :pattern "ask ?thing about flake")

      (Beat "river-detail" "ask-river" mel.id
        "‘The sea in the story doesn't have to be wet,’ Mel says. ‘It could be a green table, or a green sky, or a bowl that the king thinks is a boat.’ They spread their hands wide, then bring them close together. ‘The king thinks everything is enormous. That makes it much easier for him to have an enormous adventure.’"
        "Mel described the king's very large imaginary sea."
        :after #("offer-endings")
        :pattern "ask ?thing about the sea")

      (Beat "voice-detail" "ask-voice" lia.id
        "Lia tries the king's voice, making it so low that the last word comes out as a cough. Mel gives her a quick bow. ‘Your Majesty, would you like some water?’ Lia accepts the offer with a nod and a straight face, then laughs. ‘I think your king needs a voice that doesn't get stuck halfway through asking for his lunch.’ Mel offers to teach her."
        "Lia tried the king's low voice."
        :after #("tell-beginning")
        :pattern "ask ?thing about the voice")

      (Beat "sound-detail" "ask-sound" mel.id
        "Mel demonstrates the sound of the king's feet: two fingertips tapping the table, followed by a much louder tap. ‘That last one is his crown falling over his eyes.’ Lia tries it with one finger. Her last tap is even louder. Mel looks at her. ‘Now his whole head has fallen over.’ For a moment neither of them can manage another tap."
        "Mel and Lia made the sound of the king's feet."
        :after #("offer-endings")
        :pattern "ask ?thing about the sound")
     )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {lia.id road.id mel.id road.id flake.id home.id}
    :props {bowl.id lia.id table road.id patch road.id hill table crown table}
    :local {table (Entity "feature" "the little table" #("table")
                    "A little table with a flat top, standing beside the path.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the table.")
            hill (Entity "feature" "the paper hill" #("hill")
                   "A folded paper hill with a crease at its top.")
            crown (Entity "feature" "the paper crown" #("crown")
                    "A small paper crown with points and a crooked fold.")}
    :details {road.id "Milk Row has a paved path and a low curb. A little table stands beside the path."
              home.id "The family home at 25 Milk Row."
              bowl.id "A small green clay bowl with a round edge and a plain face."
              lia.id "Lia speaks softly and has a quick smile."
              mel.id "Mel watches with a quick smile, ready to tell a story."
              flake.id "Flake is a small guinea with a white front and a black back."}
    :aliases {lia.id #("lia") mel.id #("mel") flake.id #("flake")
              bowl.id #("hay bowl" "bowl")}
    :fixtures [bowl.id table patch hill crown]
    :open-holders {table "on" patch "on" hill "on" bowl.id "in"}
    :answers {"where is the crown" crown-place
              "where is flakes hay bowl" bowl-place
              "what happened to the crown" crown-history
              "what did lia allow" bowl-agreement
              "what is the story" story-progress
              "where is flake" flake-answer}
    :village v))

(setv common
  #("rescue the crown with mel"
    "where is the crown"
    "where is flakes hay bowl"
    "hear the king from mel"
    "where is the crown"
    "where is flakes hay bowl"
    "invite lia to lend the bowl"
    "where is the crown"
    "where is flakes hay bowl"
    "ask mel for the endings"
    "what is the story"))

(setv boat-route
  #("choose the boat with mel"
    "where is the crown"
    "settle crown in the bowl"
    "where is the crown"
    "where is flakes hay bowl"
    "hear the boat tale from mel"
    "invite lia to answer the king"
    "close the boat tale with mel"))

(setv hill-route
  #("choose the hill with mel"
    "where is the crown"
    "perch crown on the hill"
    "where is the crown"
    "where is flakes hay bowl"
    "hear the hill tale from mel"
    "invite lia to hail the king"
    "close the hill tale with mel"))

(setv walkthroughs
  {"boat-end" (+ common boat-route)
   "hill-end" (+ common hill-route)})

(setv optional-walkthroughs
  {"hill-end"
   (+ common
      #("ask mel about the slip"
        "ask mel about the king"
        "ask lia about the bowl"
        "ask lia about flake"
        "ask mel about the sea"
        "ask lia about the voice"
        "ask mel about the sound")
      hill-route)})
