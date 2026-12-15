"Zaki and Safa make a return trick on Nettle End."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "mika-north-cloth-bag")
      mika (v.fact "mika-north")
      jay (v.fact "jay-north")
      safa (v.fact "safa-ames")
      zaki (v.fact "zaki-ames")
      home (v.fact "coppermead-27-nettle-end")
      street (v.fact "nettle-end")
      road (v.fact "pond-walk")
      mat "north-trick-cloth"
      tray "north-trick-tray"
      bird "north-trick-bird"
      napkin "north-trick-napkin")

(assert (and (= (bag.one "owner") mika.id)
             (= (bag.attribute "base") "cloth")
             (bag.allowed? "shift" mika.id)))
(assert (and (= (get mika.fields "pronouns") "they")
             (= (get jay.fields "pronouns") "they")
             (= (get safa.fields "pronouns") "she")
             (< (get safa.fields "age") (get jay.fields "age"))))
(assert (and (in mika.id (jay.targets "parent"))
             (in mika.id (zaki.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("mika-north-cloth-bag" "mika-north" "jay-north"
                     "safa-ames" "zaki-ames" "coppermead-27-nettle-end"
                     "nettle-end"))

(defn bag-place [w]
  (at-item w bag.id))

(defn napkin-place [w]
  (at-item w napkin))

(defn bird-place [w]
  (setv place (.get w.positions bird))
  (cond
    (= place bag.id)
      "The paper bird is inside Mika's bag, out of sight."
    (and (= place tray) (= (.get w.positions napkin) tray))
      "The paper bird is on the tray, under Zaki's napkin."
    (= place tray)
      "The paper bird is visible on the tray."
    (= place "pack")
      "You're carrying the paper bird."
    True "The paper bird isn't visible here."))

(defn zaki-belief [w]
  (cond
    (in "see-paper" w.story)
      "Zaki has seen the fold and knows the bird is paper."
    (in "safa-corrects" w.story)
      "Zaki thought a live bird was in the bag. Safa said she saw Jay fold a paper one; Zaki hasn't seen it yet."
    (in "catch-sound" w.story)
      "Zaki thinks there may be a live bird in the bag and has set down his napkin."
    True
      "Zaki has just heard the sound and thinks a bird is in the bag."))

(defn safa-saw [w]
  (if (in "safa-corrects" w.story)
    "Earlier, Safa saw Jay fold a bird from paper. She couldn't see inside the closed bag when she corrected Zaki."
    "Safa hasn't said what she saw yet."))

(defn return-plan [w]
  (cond
    (in "tray-end" w.story)
      "Jay has seen the paper bird appear from under the napkin."
    (in "uncover-bird" w.story)
      "The napkin has come away, and Jay can see the bird on the tray."
    (in "cover-bird" w.story)
      "The bird is under the napkin. Zaki's plan is to make it appear on the tray."
    (in "choose-tray" w.story)
      "Zaki has chosen the tray trick. The bird hasn't been covered yet."
    (in "bag-end" w.story)
      "Jay has heard the return sound. The bird is inside the bag on the tray."
    (in "hide-bird" w.story)
      "The bird is in the bag. Zaki's plan is to make Jay hear the bag sing."
    (in "choose-bag" w.story)
      "Zaki has chosen the singing bag trick. The bird hasn't been moved yet."
    (in "make-plan" w.story)
      "Zaki has two ideas for Jay: a singing bag or a bird that appears on the tray. He hasn't chosen yet."
    True
      "Zaki hasn't made a return plan yet."))

(setv story-type
  (connected-story
    "Safa and the Singing Bag"
    street.id
    "Brrp! A sound comes from Mika's green cloth bag on Nettle End. Zaki stops so suddenly that his napkin slips from his hand. ‘There's a bird in there!’ he says. Jay's mouth opens, then closes. Mika looks from the bag to Jay, while Safa holds up one small hand. The bag rests on a square of cloth beside a low tray."
    "Find out what made the sound, then help Zaki and Safa make a return trick for Jay."
    {"bag-end" #("singing-bag" "The bag rests on the tray, with the paper bird inside.")
     "tray-end" #("appearing-bird" "The paper bird rests in view on the tray beside Mika's bag.")}

    #((Beat "catch-sound" "catch-sound" zaki.id
       "Zaki catches the napkin before it reaches the paving, then lays it beside the tray. ‘Mika, don't go to the shop yet. We should see what got into your bag.’ His voice is warm, but he looks worried. Mika keeps a hand near the green handle. Jay makes a small sound behind their hand, and Safa looks at them both."
       "Zaki stopped Mika and set down his napkin."
       :reveal #(#(napkin street.id))
       :pattern "catch the sound with ?thing")

      (Beat "safa-corrects" "safa-corrects" safa.id
       "‘Dad, it's paper,’ Safa says. ‘I saw Jay fold it.’ Zaki blinks. He had been ready to fetch a cloth for a live bird, and now his napkin is on the paving for nothing. Safa points toward Jay, not into the bag. ‘I saw the fold earlier. I can't see it in there now.’ Zaki asks Jay whether she's right."
       "Safa corrected Zaki and said what she had seen."
       :after #("catch-sound")
       :pattern "hear the correction from ?thing")

      (Beat "jay-explains" "jay-explains" jay.id
       "Jay's face goes pink. ‘I meant Mika to hear it. I made the sound myself, and the bird was going to be the surprise.’ They look at Zaki. ‘Sorry. I didn't think you'd stop them going to the shop.’ Mika smiles at Jay, then at Zaki. ‘I heard you, but I didn't know what was in my bag either.’"
       "Jay admitted making the sound for Mika."
       :after #("safa-corrects")
       :pattern "hear the bird story from ?thing")

      (Beat "show-bird" "show-bird" mika.id
       "Mika opens their bag and lifts out a small folded paper bird. Its wings spring a little as they set it on the tray. ‘Jay asked me to carry something for a surprise,’ they say. ‘I didn't look inside.’ The bag stays on the square of cloth. Zaki bends over the tray, still half expecting the bird to move."
       "Mika moved the paper bird from their bag to the tray."
       :after #("jay-explains")
       :reveal #(#(bird tray))
       :pattern "invite ?thing to show the bird")

      (Beat "see-paper" "see-paper" zaki.id
       "You point out the fold under the bird's wing. Zaki bends closer and gives a short laugh. ‘I was going to rescue a piece of paper! Safa, you were right.’ He doesn't touch the bird; one wing is standing on a fine crease. Jay tries the sound again, very softly, and this time Zaki hears where it comes from."
       "Zaki saw the paper fold and heard Jay make the sound."
       :after #("show-bird")
       :pattern "show the fold to ?thing")

      (Beat "make-plan" "make-plan" zaki.id
       "‘My turn,’ Zaki says, with a smile at Safa. Jay agrees to turn away while he makes a surprise. Zaki offers two ideas: make Mika's bag sing again, or cover the bird and make it appear on the tray. Safa likes both, but wants Jay to know the bag is Mika's and hasn't been lost. Mika agrees to help."
       "Zaki designed two possible surprises for Jay in return."
       :after #("see-paper")
       :pattern "make a return plan with ?thing")

      (Beat "choose-bag" "choose-bag" zaki.id
       "You point to Mika's bag. Zaki puts a finger to his lips. ‘The singing bag, then. We'll let Jay hear it, and Mika can show where the paper bird went.’ Safa offers to watch Jay's face. Mika nods but leaves both the bag and the bird where they are. Jay is still turned away, counting paving stones."
       "Zaki chose the singing bag; neither object has moved."
       :after #("make-plan") :group "return-choice"
       :pattern "choose the singing bag with ?thing")

      (Beat "hide-bird" "hide-bird" mika.id
       "Mika lifts the paper bird from the tray and slips it into their cloth bag. The green sides fall together around it. ‘There,’ they whisper, keeping the handle on the square of cloth. Safa watches Jay, who is very busy counting and has reached a number much larger than the stones beside them. Zaki presses his lips together to keep quiet."
       "Mika moved the bird from the tray into their bag."
       :after #("choose-bag")
       :reveal #(#(bird bag.id))
       :pattern "invite ?thing to hide the bird")

      (Beat "make-chirp" "make-chirp" mika.id
       "At Mika's nod, you make a little brrp beside the bag. Jay stops counting. Zaki adds a second sound, much louder and rather like a boot with a squeak. Safa puts both hands over her mouth, but her laugh comes out between them. Mika keeps the bag still. Jay turns halfway around and asks, ‘Did my bird learn a new song?’"
       "The visitor and Zaki made sounds beside the bag."
       :after #("hide-bird")
       :pattern "chirp beside ?thing")

      (Beat "jay-guesses" "jay-guesses" jay.id
       "Jay turns all the way around. ‘That second bird sounds like Zaki,’ they say. Zaki puts a hand on his chest. ‘A very fine bird, thank you.’ Jay points at Mika's bag but doesn't open it. Safa tells them they can ask Mika to show the surprise. Jay grins at her. ‘You knew all along, didn't you?’"
       "Jay guessed who made the second sound."
       :after #("make-chirp")
       :pattern "invite a guess from ?thing")

      (Beat "bag-end" "bag-end" mika.id
       "Mika lifts their bag from the square of cloth and sets it on the tray. They open it enough for Jay to see the folded bird inside, then let the sides fall together again. ‘It's coming to the shop with me for now,’ they say. Jay gives the bag one last little brrp. Zaki answers with his boot and squeak song."
       "Mika placed the bag on the tray with the bird inside."
       :after #("jay-guesses")
       :reveal #(#(bag.id tray))
       :pattern "finish the singing trick with ?thing")

      (Beat "choose-tray" "choose-tray" zaki.id
       "You point to the tray. ‘A bird that appears,’ Zaki says. ‘We'll cover it with my napkin, then you can pull the napkin away.’ Safa asks Jay to keep counting for a little longer. Mika watches the bag while Zaki points out a corner of the napkin for you to hold. The bird is still in plain view."
       "Zaki chose the tray trick; the bird is still uncovered."
       :after #("make-plan") :group "return-choice"
       :pattern "choose the appearing bird with ?thing")

      (Beat "cover-bird" "cover-bird" zaki.id
       "You lift Zaki's napkin from the paving and spread it over the tray. The paper bird disappears beneath it, though one small point makes a peak in the cloth. ‘That's a very odd empty tray,’ Safa says. Zaki tries to flatten the peak with a look, not a hand. Mika holds back a laugh and keeps watch on Jay."
       "The visitor covered the bird on the tray with Zaki's napkin."
       :after #("choose-tray")
       :reveal #(#(napkin tray))
       :pattern "cover the bird with ?thing")

      (Beat "call-jay" "call-jay" jay.id
       "‘Ready!’ Safa calls. Jay turns and studies the napkin. ‘Is the bird under there?’ they ask. Zaki looks surprised in a way that makes Safa laugh again. ‘How could you ever know?’ Jay points to the little peak. ‘It has a beak, I think.’ The napkin stays in place; Jay waits for you to uncover the tray."
       "Jay guessed that the bird was under the napkin."
       :after #("cover-bird")
       :pattern "call the counter back with ?thing")

      (Beat "uncover-bird" "uncover-bird" zaki.id
       "You take the corner Zaki showed you and pull the napkin off the tray. The paper bird stands in the open, one wing a little bent but still raised. You lay the napkin back on the paving. Zaki gives the bird a low bow. ‘It came into view exactly where you said it would.’ Jay gives him a bow in return."
       "The visitor uncovered the bird and set the napkin beside the tray."
       :after #("call-jay")
       :reveal #(#(napkin street.id))
       :pattern "uncover the bird with ?thing")

      (Beat "tray-end" "tray-end" jay.id
       "Jay leans close to the bird without moving it. ‘Next time I'll make a flatter beak,’ they say. ‘Then your napkin won't tell on it.’ Safa prefers the point: she says it made the guessing fun. Mika leaves their bag on the square of cloth for the moment, and Zaki reaches for his napkin with a smile."
       "Jay saw the bird appear; it remains on the tray."
       :after #("uncover-bird")
       :pattern "finish the appearing trick with ?thing")

      (Beat "safa-memory" "safa-memory" safa.id
       "‘Jay folded the wings first,’ Safa says. She shows you with her hands, pressing one palm against the other. ‘Then the beak. I thought it was a boat until they turned it over.’ She is pleased that she knew what it was. What she saw was the folding earlier, not a view through the sides of Mika's bag."
       "Safa described seeing Jay fold the bird."
       :after #("safa-corrects")
       :pattern "ask ?thing about the folding")

      (Beat "jay-paper" "jay-paper" jay.id
       "Jay says the bird began as a scrap of paper they had in a pocket. ‘I wanted something that could sit in the bag without making a mess. Then I thought of the sound.’ They make a tiny brrp into their sleeve. ‘That one was supposed to be a surprise too, but I think everyone knows how I do it now.’"
       "Jay explained why they folded a paper bird."
       :after #("jay-explains")
       :pattern "ask ?thing about the paper")

      (Beat "mika-bag" "mika-bag" mika.id
       "‘It's my shopping bag,’ Mika says. They describe the plain green cloth and the gray trim, and run a finger along an imaginary round edge. ‘I brought it out for the shop. Jay asked if I would carry a surprise in it, so I agreed not to look.’ Their quiet voice lifts at the end. ‘I didn't expect it to sing.’"
       "Mika described their bag and the surprise they agreed to carry."
       :pattern "ask ?thing about the green bag")

      (Beat "zaki-sound" "zaki-sound" zaki.id
       "Zaki presses his lips together and tries Jay's sound. It comes out as a long squeak. ‘Perhaps I should stick to cooking,’ he says. He tries once more, making Safa laugh, then gives up. ‘I really did think I heard a bird. I should have asked Jay before I told Mika to stop.’ Jay offers him a very short lesson."
       "Zaki recalled his mistake and tried Jay's sound."
       :after #("see-paper")
       :pattern "ask ?thing to try the sound")

      (Beat "safa-trick" "safa-trick" safa.id
       "Safa says a good surprise needs someone who wants to play. ‘Jay said yes,’ she adds, and points toward them. She likes the sound of a bird as well as the sight of one as it appears. ‘The best bit is when they guess and we have to tell them they're right.’ Zaki says he will try not to laugh too soon."
       "Safa explained what she wants from the return trick."
       :after #("make-plan")
       :pattern "ask ?thing about a good surprise")

      (Beat "mika-shop" "mika-shop" mika.id
       "Mika says the shop can wait a little. ‘I came out with my bag ready, and then it made that noise.’ They glance at Jay with a quick smile. ‘I like a surprise when I know it's a game. I also like being able to find my bag when I need it.’ Safa points at the green cloth, proud."
       "Mika made time for the game before shopping."
       :pattern "ask ?thing about the shop"))

    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {mika.id street.id jay.id street.id safa.id street.id zaki.id street.id}
    :props {bag.id mat mat street.id tray street.id bird bag.id napkin zaki.id}
    :local {mat (Entity "feature" "square of cloth" #("cloth" "square")
                  "A square of cloth spread beside the tray.")
            tray (Entity "feature" "low tray" #("tray")
                   "A low tray beside the square of cloth.")
            bird (Entity "item" "paper bird" #("bird")
                   "A small bird folded from paper, with a pointed beak.")
            napkin (Entity "item" "Zaki's napkin" #("napkin")
                     "Zaki's soft cloth napkin.")}
    :fixtures [bag.id mat tray bird napkin]
    :open-holders {mat "on" tray "on"}
    :holder-covers {tray napkin}
    :aliases {mika.id #("mika") jay.id #("jay") safa.id #("safa")
              zaki.id #("zaki") bag.id #("bag" "cloth bag")}
    :answers {"where is the bag" bag-place
              "where is the napkin" napkin-place
              "where is the bird" bird-place
              "what did zaki believe" zaki-belief
              "what did safa see" safa-saw
              "what is the return trick" return-plan}
    :village v))

(setv common
  #("catch the sound with zaki"
    "hear the correction from safa"
    "hear the bird story from jay"
    "invite mika to show the bird"
    "show the fold to zaki"
    "make a return plan with zaki"))

(setv bag-route
  #("choose the singing bag with zaki"
    "invite mika to hide the bird"
    "chirp beside mika"
    "invite a guess from jay"
    "finish the singing trick with mika"))

(setv tray-route
  #("choose the appearing bird with zaki"
    "cover the bird with zaki"
    "call the counter back with jay"
    "uncover the bird with zaki"
    "finish the appearing trick with jay"))

(setv walkthroughs
  {"bag-end" (+ common bag-route)
   "tray-end" (+ common tray-route)})

(setv optional-walkthroughs
  {"bag-end"
    (+ common
       #("where is the bird"
         "ask safa about the folding"
         "ask jay about the paper"
         "ask mika about the green bag"
         "ask zaki to try the sound"
         "ask safa about a good surprise"
         "ask mika about the shop"
         "go to pond walk"
         "go to nettle end")
       bag-route)
   "tray-end"
    (+ common
       #("what did zaki believe"
         "ask safa about the folding"
         "ask jay about the paper"
         "ask mika about the green bag"
         "ask zaki to try the sound"
         "ask safa about a good surprise"
         "ask mika about the shop"
         "go to pond walk"
         "go to nettle end")
       tray-route)})
