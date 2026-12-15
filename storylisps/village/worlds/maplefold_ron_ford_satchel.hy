"A return trick on Red Sill."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "ron-ford-satchel")
      ron (v.fact "ron-ford")
      erin (v.fact "erin-muir")
      home (v.fact "maplefold-31-red-sill")
      street (v.fact "red-sill")
      road (v.fact "maple-drive")
      stand "sill-trick-stand"
      patch "sill-trick-patch"
      card "sill-trick-card")

(assert (= (satchel.one "owner") ron.id))
(assert (and (satchel.allowed? "shift" ron.id)
             (satchel.allowed? "lend" ron.id)))
(assert (and (= (satchel.attribute "base") "cloth")
             (= (satchel.attribute "face") "plain")))
(assert (and (= (get ron.fields "pronouns") "he")
             (= (get erin.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("ron-ford-satchel" "ron-ford" "erin-muir"
                     "maplefold-31-red-sill" "red-sill" "maple-drive"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn card-place [w]
  (if (and (= (.get w.positions card) stand)
           (= (.get w.positions satchel.id) stand))
    "The arrow card is under the satchel on the stand. You can't see it from outside."
    (at-item w card)))

(defn erin-view [w]
  (if (in "follow-arrow" w.story)
    "Erin saw the words and reached for the satchel. Ron meant the words for the card, not the bag."
    "Erin can see the arrow and the words on the card. She thinks Ron wants the satchel moved."))

(defn prediction [w]
  (cond
    (in "predict-hidden" w.story)
      "You predicted that Ron would lift the satchel when he couldn't see the card."
    (in "predict-patch" w.story)
      "You predicted that Ron would follow the arrow and expect to find the satchel by the patch."
    True "You haven't made a prediction about Erin's return trick."))

(defn ron-result [w]
  (cond
    (in "hidden-test" w.story)
      "Ron looked for the card, then lifted the satchel and found it underneath."
    (in "patch-test" w.story)
      "Ron followed the arrow and expected the satchel by the patch. It wasn't there."
    (in "ron-agrees" w.story)
      "Ron has agreed to turn away for Erin's trick. He hasn't seen its result."
    True "Ron hasn't seen Erin's return trick."))

(defn trick-plan [w]
  (cond
    (in "hidden-test" w.story)
      "Erin's card was hidden under the satchel. Ron lifted the bag and found it."
    (in "patch-test" w.story)
      "Erin's arrow led Ron to the empty patch, while the satchel stayed on the stand."
    (in "hide-card" w.story)
      "The card is under the satchel, ready for Ron to look."
    (in "point-card" w.story)
      "The card points across the patch, ready for Ron to look."
    (in "predict-hidden" w.story)
      "You chose the hiding trick, but the card hasn't been moved for it yet."
    (in "predict-patch" w.story)
      "You chose the arrow trick, but the card hasn't been moved for it yet."
    (in "erin-design" w.story)
      "Erin has offered a hiding trick and an arrow trick. Neither is set up yet."
    True "Erin hasn't offered a return trick yet."))

(setv story-type
  (connected-story
    "Ron's Arrow Takes Erin In"
    street.id
    "‘Take me,’ says a card laid across Ron's red satchel. Its arrow points down at the bag. On the public path outside 31 Red Sill, Erin bends toward it. ‘All right, Ron, where do you want it?’ Ron opens his mouth, then puts a hand over his smile. A little wooden stand holds the satchel; a clear patch of paving lies beside it."
    "Find out what Erin understood, then help her set a return trick for Ron."
    {"hidden-end" #("card-under-bag" "Ron holds his satchel. The arrow card is visible on the stand.")
     "patch-end" #("arrow-to-patch" "The satchel rests on the stand. The arrow card lies on the patch.")}
    #(
      (Beat "follow-arrow" "follow-arrow" erin.id
        "Erin sets the card on the stand and lifts the satchel before Ron can answer. ‘It's light,’ she says, turning toward him. Ron's smile goes. ‘Oh! I meant the card.’ Erin stops with the bag in her hands. The card's arrow lies beside the place where the satchel was; its words now point to nothing in particular."
        "Erin took the words to mean the satchel and lifted it."
        :reveal #(#(card stand) #(satchel.id erin.id))
        :pattern "follow the arrow with ?thing")

      (Beat "hear-mixup" "hear-mixup" ron.id
        "Ron rubs his chin. ‘I was setting that out for Tom. I wanted him to pick up the card and find the arrow pointing at my bag.’ He had hoped Tom would ask why a bag needed a message. ‘I didn't think someone would read it as a request to carry the bag.’ Erin's forehead creases. ‘Someone did.’"
        "Ron explained the trick he had intended for Tom."
        :after #("follow-arrow")
        :pattern "hear the mixup from ?thing")

      (Beat "return-satchel" "return-satchel" erin.id
        "Erin offers the satchel back by its firm grip. Ron takes it, and the red cloth folds softly against his sleeve. ‘I thought you needed a hand,’ she says. ‘I'm glad you were willing,’ he replies. ‘I should have said what I meant.’ The card stays on the stand, with the arrow and its two words showing."
        "Erin returned the satchel to Ron."
        :after #("hear-mixup")
        :reveal #(#(satchel.id ron.id))
        :pattern "return the satchel with ?thing")

      (Beat "reset-satchel" "reset-satchel" ron.id
        "Ron sets his satchel back on the little stand and lays the card across its plain face. The gray trim shows at either side of the paper. He steps back to see what Erin saw: the arrow above the bag and ‘take me’ above the arrow. ‘Yes,’ he says quietly. ‘I can see how you read that.’"
        "Ron replaced his satchel and the card on the stand."
        :after #("return-satchel")
        :reveal #(#(satchel.id stand) #(card satchel.id))
        :pattern "set the satchel with ?thing")

      (Beat "erin-design" "erin-design" erin.id
        "Erin grins. ‘Now let me have a turn. We could hide the card under the bag and see whether Ron lifts it to find the card. Or we could point the card at that empty patch and see whether he expects the bag there.’ She wants Ron to enjoy finding out, not to lose anything. She asks you which result you think will happen."
        "Erin designed two possible return tricks."
        :after #("reset-satchel")
        :pattern "invite a return from ?thing")

      (Beat "ron-agrees" "ron-agrees" ron.id
        "Ron hears that Erin wants to try a trick on him, but not which one. ‘Fair enough. I'll turn away while you set it up.’ He turns toward the street, his silver hair woven into a strand and resting against his coat. Erin waits with her hands at her sides. ‘Make a prediction first,’ she tells you. ‘Then we'll see what he actually does.’"
        "Ron agreed to turn away while Erin's trick is set up."
        :after #("erin-design")
        :pattern "invite a surprise for ?thing")

      (Beat "predict-hidden" "predict-hidden" erin.id
        "You predict that Ron will lift the satchel if the card seems to have gone. Erin nods. ‘Then let's give him an empty view of the top, and the card underneath.’ Ron remains turned toward the street, listening to footsteps rather than looking. The card is still across the satchel; your prediction alone hasn't moved it."
        "You predicted that Ron would lift the satchel to find the hidden card."
        :after #("ron-agrees")
        :group "return-choice"
        :pattern "predict a hidden card with ?thing")

      (Beat "hide-card" "hide-card" satchel.id
        "At Erin's invitation, you lift one edge of Ron's satchel just enough to slide the arrow card beneath it, then settle the bag back on the stand. The red cloth covers the card. ‘No card on top,’ Erin whispers, looking at the plain face. Ron still faces away. The bag hasn't left the stand, but the paper is out of sight."
        "You slid the card under the satchel."
        :after #("predict-hidden")
        :reveal #(#(card stand))
        :pattern "slide the arrow under ?thing")

      (Beat "hidden-test" "hidden-test" ron.id
        "‘Ready,’ Erin calls. Ron turns and looks at the bare face of his satchel. ‘You've taken the card away,’ he says. Then he lifts the bag by its grip. The arrow appears on the stand underneath. ‘Oh! I didn't look there first.’ Your prediction was right: he lifted the satchel, and the card is visible again."
        "Ron lifted the satchel and found the hidden card."
        :after #("hide-card")
        :reveal #(#(satchel.id ron.id))
        :pattern "test the hiding place with ?thing")

      (Beat "hidden-read" "hidden-read" ron.id
        "Ron leans close enough to read the card without setting down his bag. ‘Take me,’ he says. ‘This time I took the bag and found the card.’ Erin laughs. ‘And I didn't have to write anything new.’ Ron turns the satchel in his hand and looks at the plain red face that hid the paper so well."
        "Ron read the card after finding it beneath his satchel."
        :after #("hidden-test")
        :pattern "read the found arrow with ?thing")

      (Beat "hidden-end" "hidden-end" erin.id
        "Erin points at the card on the stand. ‘You thought it had gone. I thought your bag needed carrying. That seems fair.’ Ron gives a quick smile and keeps his satchel in his hand. ‘Next time I'll ask for what I want,’ he says. Erin offers him the card too, but leaves it on the stand for him to take."
        "Erin left the found card on the stand while Ron held his satchel."
        :after #("hidden-read")
        :pattern "finish the hiding trick with ?thing")

      (Beat "predict-patch" "predict-patch" erin.id
        "You predict that Ron will follow the arrow and expect his satchel by the empty patch. ‘Just as I thought the arrow meant the bag,’ Erin says. She asks him to keep facing away a little longer. The card is still on the satchel, and the satchel is still on the stand; neither has moved for this choice."
        "You predicted that Ron would expect the satchel by the patch."
        :after #("ron-agrees")
        :group "return-choice"
        :pattern "predict an empty patch with ?thing")

      (Beat "point-card" "point-card" card
        "You lift the card from the satchel and lay it at the edge of the clear patch, with the arrow pointing across the bare paving. Erin checks the direction from where Ron will turn. ‘There's nothing at the point,’ she says, pleased. The satchel remains on the stand behind the card. Ron hasn't looked around yet."
        "You moved the arrow card from the satchel to the patch."
        :after #("predict-patch")
        :reveal #(#(card patch))
        :pattern "point the patch arrow with ?thing")

      (Beat "patch-test" "patch-test" ron.id
        "‘Ready,’ says Erin. Ron turns toward the card. ‘You've put my satchel over there?’ He follows the arrow a step across the patch, then stops at the bare paving. When he turns his head, he sees the satchel still on the stand behind him. Erin laughs, and Ron laughs too. Your prediction was right about what he expected."
        "Ron followed the arrow and found the patch empty."
        :after #("point-card")
        :pattern "test the patch arrow with ?thing")

      (Beat "patch-read" "patch-read" ron.id
        "Ron crouches by the card and reads its two words again. ‘I thought the arrow was telling me where the bag had gone.’ He looks back at the stand, then down at the paper. Erin says, ‘I thought the words were telling me to carry it.’ Ron sits back on his heels and briefly salutes the arrow."
        "Ron read the arrow card beside the empty patch."
        :after #("patch-test")
        :pattern "read the patch arrow with ?thing")

      (Beat "patch-end" "patch-end" erin.id
        "Erin leaves the card on the paving for a moment, its arrow still pointing at the empty space. Ron stands beside her and looks from that point to his satchel on the stand. ‘A very good place for no bag,’ he says. ‘I chose it myself,’ Erin replies. He offers her a small bow, and she returns it."
        "Erin left the arrow on the patch and the satchel on the stand."
        :after #("patch-read")
        :pattern "finish the arrow trick with ?thing")

      (Beat "about-satchel" "about-satchel" ron.id
        "Ron describes his satchel with a hand curved in the air. ‘Small, red, and round at the edge. The cloth is plain on both sides, so a piece of paper shows up well against it.’ He likes the firm grip too. ‘I can carry it without looking for a handle.’ He smiles at the thought of the paper doing the looking instead."
        "Ron described his satchel."
        :after #("hear-mixup")
        :pattern "ask ?thing about the red cloth")

      (Beat "about-tom" "about-tom" ron.id
        "‘Tom notices small things,’ Ron says. ‘I thought he'd read the card and ask why I'd put an arrow on my satchel.’ He makes a little arrow in the air with one finger. ‘Then I was going to tell him the bag had written it.’ His quick smile returns. He admits he hadn't planned what to say if Tom believed him."
        "Ron explained the surprise he had planned for Tom."
        :after #("hear-mixup")
        :pattern "ask ?thing about the first trick")

      (Beat "about-reading" "about-reading" erin.id
        "Erin says she read the words before she looked closely at the arrow. ‘I saw Ron, his bag, and “take me”. I thought he wanted help.’ She taps her own sleeve. ‘I was already reaching when he spoke.’ She isn't cross, but she likes knowing exactly where her guess began. ‘The card didn't say whose hands it wanted.’"
        "Erin explained how she read the card."
        :after #("follow-arrow")
        :pattern "ask ?thing about the words")

      (Beat "about-return" "about-return" erin.id
        "‘A return trick needs a good end,’ Erin says. ‘Ron should get to find the answer, not spend all afternoon looking for something.’ She likes the way a small change can send a person's eyes in the wrong direction. ‘And he knows we're playing. I don't want him worrying about his bag while we're trying to make him laugh.’"
        "Erin explained what she wanted from the return trick."
        :after #("ron-agrees")
        :pattern "ask ?thing about a good surprise")

      (Beat "about-guessing" "about-guessing" ron.id
        "Ron folds his hands and considers your question. ‘A guess is more fun when I can find out whether it was right. If I only tell you afterward that I knew, you have to take my word for it.’ He looks pleased with that. ‘You can tell me what you expect before I look, and then watch what I do.’"
        "Ron welcomed a prediction that could be checked."
        :after #("ron-agrees")
        :pattern "ask ?thing about a guess")
      )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {ron.id street.id erin.id street.id}
    :props {satchel.id stand stand street.id patch street.id card satchel.id}
    :local {stand (Entity "feature" "the little stand" #("stand")
                    "A little wooden stand beside the public path.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the stand.")
            card (Entity "feature" "the arrow card" #("card" "arrow")
                   "A small card with an arrow and the words ‘take me’ on one face.")}
    :fixtures [satchel.id stand patch card]
    :open-holders {stand "on" patch "on" satchel.id "on"}
    :holder-covers {stand satchel.id}
    :aliases {ron.id #("ron") erin.id #("erin") satchel.id #("satchel")}
    :answers {"where is rons satchel" satchel-place
              "where is the arrow card" card-place
              "what did erin see" erin-view
              "what did i predict" prediction
              "what did ron do" ron-result
              "what is erins trick" trick-plan}
    :village v))

(setv q #("where is rons satchel")
      common
      (+ #("follow the arrow with erin") q
         #("go to maple drive") q
         #("go to red sill") q
         #("hear the mixup from ron") q
         #("return the satchel with erin") q
         #("set the satchel with ron") q
         #("invite a return from erin") q
         #("invite a surprise for ron") q))

(setv walkthroughs
  {"hidden-end"
   (+ common
      #("predict a hidden card with erin") q
      #("slide the arrow under satchel") q
      #("test the hiding place with ron") q
      #("read the found arrow with ron") q
      #("finish the hiding trick with erin") q)
   "patch-end"
   (+ common
      #("predict an empty patch with erin") q
      #("point the patch arrow with card") q
      #("test the patch arrow with ron") q
      #("read the patch arrow with ron") q
      #("finish the arrow trick with erin") q)})

(setv optional-walkthroughs
  {"hidden-end"
   (+ common
      #("ask ron about the red cloth"
        "ask ron about the first trick"
        "ask erin about the words"
        "ask erin about a good surprise"
        "ask ron about a guess"
        "predict a hidden card with erin"
        "what did i predict"
        "slide the arrow under satchel"
        "where is the arrow card"
        "test the hiding place with ron"
        "what did ron do"
        "read the found arrow with ron"
        "finish the hiding trick with erin"))
   "patch-end"
   (+ common
      #("ask erin about the words"
        "ask ron about the first trick"
        "predict an empty patch with erin"
        "what is erins trick"
        "point the patch arrow with card"
        "where is the arrow card"
        "test the patch arrow with ron"
        "ask ron about the red cloth"
        "ask erin about a good surprise"
        "ask ron about a guess"
        "what did ron do"
        "read the patch arrow with ron"
        "finish the arrow trick with erin"))})
