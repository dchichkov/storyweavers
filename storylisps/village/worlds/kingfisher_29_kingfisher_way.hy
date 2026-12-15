"Two claims beside the gray door."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "kingfisher-29-kingfisher-way")
      street (v.fact "kingfisher-way")
      niall (v.fact "niall-price")
      zora (v.fact "zora-fay")
      sue (v.fact "sue-hale")
      curb "tin-claim-curb"
      board "tin-claim-board"
      tray "tin-claim-tray"
      tin "tin-claim-tin"
      paper "tin-claim-paper"
      card "tin-claim-card")

(assert (and (= (get home.fields "access") "family")
             (in niall.id (home.targets "residents"))))
(assert (and (= (street.attribute "access") "open")
             (= (home.one "street") street.id)))
(assert (and (= (get niall.fields "pronouns") "he")
             (= (get zora.fields "pronouns") "she")
             (= (get sue.fields "pronouns") "she")))
(assert (and (in zora.id (niall.targets "neighbor"))
             (in sue.id (niall.targets "neighbor"))))
(assert (and (in "zora-fay-pocket-tin" (zora.targets "owns"))
             (in "sue-hale-pocket-tin" (sue.targets "owns"))))

(setv entry-room street.id
      anchor-facts #("kingfisher-29-kingfisher-way" "kingfisher-way"
                     "niall-price" "zora-fay" "sue-hale"))

(defn tin-place [w]
  (at-item w tin))

(defn paper-place [w]
  (cond
    (is (.get w.positions paper) None)
      "The paper has not been found."
    (= (.get w.positions tin) niall.id)
      "The paper is inside the tin Niall holds; it is hidden from view."
    True (at-item w paper)))

(defn card-place [w]
  (at-item w card))

(defn evidence [w]
  (cond
    (in "read-paper" w.story)
      "The paper has a blue line and no name. Both Zora and Sue recognize that much, so it has not settled the claim."
    (in "open-tin" w.story)
      "A folded paper is inside. Its mark has not yet been checked."
    (in "turn-tin" w.story)
      "The tin has one scratch underneath. Both people expected that; neither claim has been proved."
    (in "sue-claim" w.story)
      "Both people expect a scratch under a tin like this one. The underside has not yet been checked."
    (in "compare-string" w.story)
      "Both Zora and Sue have used blue string on a pocket tin. The string alone cannot settle the claim."
    True
      "Niall has noticed blue string, but nobody has tested what it means."))

(defn promise [w]
  (if (in "remember-promise" w.story)
    "Niall remembered promising Zora and Sue that he would not open a found tin like theirs until both agreed. Turning it over was not part of that promise."
    "Niall has not yet recalled the promise about opening a found tin."))

(defn opening-permission [w]
  (cond
    (in "open-tin" w.story)
      "Both agreed, and the visitor opened the tin with Niall beside them."
    (and (in "invite-zora" w.story) (in "invite-sue" w.story))
      "Both have agreed that the visitor may open it with Niall beside them. It is still closed."
    (in "invite-zora" w.story)
      "Zora has agreed. Sue has not yet been asked."
    (in "invite-sue" w.story)
      "Sue has agreed. Zora has not yet been asked."
    True
      "Neither person has yet agreed to open this tin."))

(defn paper-mark [w]
  (cond
    (in "read-paper" w.story)
      "There is a blue line on the folded paper, but no name. Zora and Sue each remember using a line like it."
    (in "open-tin" w.story)
      "There is a folded paper in the tin. Its mark has not yet been checked."
    True
      "Nobody has seen a paper inside the closed tin."))

(defn plan [w]
  (cond
    (in "hand-tin" w.story)
      "Niall holds the tin. Zora and Sue have not settled who owns it."
    (in "slide-tin" w.story)
      "The tin is on the tray, where the two neighbors can see it."
    (in "choose-hand" w.story)
      "They chose Niall's hand for now; the tin has not been handed to him."
    (in "choose-tray" w.story)
      "They chose the tray for now; the tin has not been moved onto it."
    (in "weigh-choices" w.story)
      "They have discussed the tray and Niall's hand, but have not chosen."
    True
      "There is no agreed plan for the tin yet."))

(defn card-words [w]
  (cond
    (in "tray-card" w.story)
      "The card says the owner is not yet known. It is beside the tin on the tray."
    (in "hand-card" w.story)
      "The card says Niall is holding the tin while its owner is not yet known. It is on the board."
    True
      "No card has been written for the tin."))

(setv story-type
  (connected-story
    "The Blue String at Number Twenty Nine"
    street.id
    "A small tin rolls to a stop at the curb outside Niall's gray door. Blue string trails behind it. Niall reaches out, then Zora says, ‘That looks like mine.’ Sue comes up beside her. ‘It looks like mine too.’ The tin is closed; a low board and an empty tray stand on the public way nearby."
    "Test the two claims, remember Niall's promise, and decide where the tin should wait."
    {"tray-end" #("tin-on-tray" "The tin waits on the tray with a card beside it. Neither claim has been settled.")
     "hand-end" #("tin-with-niall" "Niall holds the tin, and a card on the board says where it is. Neither claim has been settled.")}
    #(
      (Beat "notice-tin" "notice-tin" niall.id
        "Niall stops with his hand over the tin. ‘Blue string,’ he says quietly. ‘Zora, didn't you tie yours like that? I nearly handed it straight to you.’ Zora nods, already reaching for the end of the string. Sue makes a small sound. The tin stays against the curb, just beyond all three pairs of boots."
        "Niall nearly gave the tin to Zora." :pattern "notice the tin with ?thing")

      (Beat "compare-string" "compare-string" sue.id
        "‘I use blue string too,’ Sue says. She holds two fingers apart to show how she ties it. Zora looks from Sue's fingers to the loose end and draws back her hand. Niall gives a short laugh. ‘I thought one bit of blue was enough.’ Sue shakes her head. ‘It's enough to make us look, not enough to say whose.’"
        "Sue showed why the string fits both claims."
        :after #("notice-tin") :pattern "compare the string with ?thing")

      (Beat "remember-promise" "remember-promise" niall.id
        "Niall presses a finger to his forehead. ‘I promised you both something. If I found a tin like yours, I wouldn't open it until you'd both agreed.’ Zora remembers: the two tins looked so much alike that an earlier mix up had worried them. Sue nods. Niall can help turn this one, but he cannot keep that promise by opening it alone."
        "Niall recalled his promise to both neighbors."
        :after #("compare-string") :pattern "recall the promise with ?thing")

      (Beat "zora-claim" "zora-claim" zora.id
        "‘I carry a little route paper in my tin,’ Zora says. ‘I want it back before I go out again.’ She points without touching. ‘Mine has a single scratch underneath. I made it on a rough stone, and I know the line runs across the bottom.’ Niall crouches for a better view, but the bottom is still against the curb."
        "Zora described the scratch she expects."
        :after #("remember-promise") :pattern "ask ?thing about her route tin")

      (Beat "sue-claim" "sue-claim" sue.id
        "Sue folds her hands. ‘There's a paper in mine too, with a line I drew. I keep a needle there, and I'd rather not lose it.’ She surprises Zora by describing one scratch across the bottom of her own tin. ‘I caught it on a stone as well.’ Zora's eyes open wider. ‘All right. Let's see what this one has.’"
        "Sue also expects a single scratch."
        :after #("zora-claim") :pattern "ask ?thing about her needle tin")

      (Beat "turn-tin" "turn-tin" niall.id
        "At your suggestion, Niall holds the board steady while you lift the closed tin from the curb and turn it over on the board. One scratch runs across its bottom. ‘Just as I said,’ Zora begins. Then she sees Sue pointing at the same line. Niall turns the tin upright again. His first guess has not passed the test."
        "The visitor moved and tested the closed tin."
        :after #("sue-claim") :reveal #(#(tin board))
        :pattern "turn the tin with ?thing")

      (Beat "invite-zora" "invite-zora" zora.id
        "Zora studies the closed lid. ‘I'd like to see the paper. You may open the tin with Niall beside you, if Sue agrees too.’ She keeps her hands at her sides. ‘A blue line would fit my route paper, though Sue says she has one as well. Please don't call it mine just because I want it to be.’"
        "Zora agreed to opening if Sue agrees too."
        :after #("turn-tin") :pattern "invite ?thing to agree to opening")

      (Beat "invite-sue" "invite-sue" sue.id
        "Sue bends near the board, then looks at Zora. ‘Yes. Let our visitor open it with Niall there. I want to know if there's a needle, but I won't take the tin on a guess.’ She smiles at her neighbor. ‘Your route can wait a moment longer, can't it?’ Zora answers, ‘A moment. Not all afternoon.’"
        "Sue agreed to the visitor opening the tin."
        :after #("turn-tin") :pattern "request opening consent from ?thing")

      (Beat "open-tin" "open-tin" niall.id
        "With both neighbors' agreement, you lift the lid while Niall steadies the board. A folded piece of paper rests inside. There is no needle beside it. Sue lets out a breath, but does not say that the tin must be Zora's: her needle could have fallen out earlier. The paper remains in the tin, with its folded side up."
        "The visitor opened the tin and found a folded paper."
        :after #("invite-zora" "invite-sue") :reveal #(#(paper tin))
        :pattern "open the tin with ?thing")

      (Beat "read-paper" "read-paper" zora.id
        "You lift one edge of the paper without taking it from the tin. A blue line runs across it; there is no name. ‘I mark a route like that,’ Zora says. Sue leans in. ‘And I mark a length of thread that way.’ Zora's quick smile disappears. ‘Then even this doesn't tell us.’ You fold the edge back as it was."
        "The paper's blue line fits both accounts."
        :after #("open-tin") :pattern "read the paper with ?thing")

      (Beat "weigh-choices" "weigh-choices" sue.id
        "Sue taps the empty tray. ‘It could wait here in the open while we think. I can see it from this side of the way.’ Niall offers his hand instead: he could hold it while they look for another sign. Zora likes having it in view, but does not object to Niall holding it. Both neighbors leave the decision to you."
        "The neighbors offered two places for the tin."
        :after #("read-paper") :pattern "weigh the two places with ?thing")

      (Beat "choose-tray" "choose-tray" sue.id
        "You choose the tray. Sue nods, pleased that she and Zora will be able to see the tin without either taking it. Niall clears a little space beside the tray with the side of his hand. ‘I'll write something for anyone who asks,’ he says. The tin is still on the board; choosing the tray has not moved it."
        "The visitor chose the tray."
        :after #("weigh-choices") :group "tin-place-choice"
        :pattern "choose the tray with ?thing")

      (Beat "slide-tin" "slide-tin" tin
        "You lift the open tin from the board and set it in the middle of the tray. The folded paper stays inside. The metal gives a light clink, and Sue turns the tray a little so both neighbors can see the blue string. Zora looks at the paper again but keeps her hands back. The board is clear of the tin."
        "The visitor moved the tin onto the tray."
        :after #("choose-tray") :reveal #(#(tin tray))
        :pattern "slide ?thing onto the tray")

      (Beat "tray-card" "tray-card" zora.id
        "Zora takes a small card from her pocket and writes while Niall holds it against the board. ‘Owner not yet known,’ she reads aloud. Sue likes the plain words. Zora sets the card beside the tin on the tray, not over the paper. A breeze lifts one corner; she turns the tray so the card rests against its raised edge."
        "Zora placed a card beside the tin."
        :after #("slide-tin") :reveal #(#(card tray))
        :pattern "write the tray card with ?thing")

      (Beat "tray-end" "tray-end" sue.id
        "Sue stands where she can see the tray and its card. ‘I'll wait here a little,’ she says. Zora steps beside her, looking for some mark they may have missed rather than reaching for the lid. Niall rests his hand on the empty board and smiles. ‘Two good memories and one scratch,’ he says. ‘I was much too quick with my hand.’"
        "The tin remains visible on the tray."
        :after #("tray-card") :pattern "finish the tray wait with ?thing")

      (Beat "choose-hand" "choose-hand" niall.id
        "You ask Niall to hold the tin for now. He opens his left hand, ready, but does not take it. ‘I'll stay here while you both think,’ he says. Sue agrees that he can hold it without deciding who owns it. Zora glances once more at the paper. The tin remains on the board until someone actually passes it to him."
        "The visitor chose Niall's hand."
        :after #("weigh-choices") :group "tin-place-choice"
        :pattern "choose the hand with ?thing")

      (Beat "hand-tin" "hand-tin" tin
        "You lift the tin from the board and pass it to Niall. He closes his fingers around the sides, keeping the paper inside. From where Zora and Sue stand, his hand hides the small tin. ‘I'm holding it, not claiming it,’ he says. Sue steps closer, satisfied that he has it; Zora asks for a card so its place is not forgotten."
        "The visitor passed the tin to Niall."
        :after #("choose-hand") :reveal #(#(tin niall.id))
        :pattern "give ?thing to niall")

      (Beat "hand-card" "hand-card" zora.id
        "Zora takes a small card from her pocket. She writes ‘Niall has the tin; owner not yet known’ and places it on the board. Niall keeps one hand around the tin and steadies the card with the other until Zora tucks its edge under the board's rim. Sue reads the words and nods. The card can be seen; the tin cannot."
        "Zora placed a card on the board."
        :after #("hand-tin") :reveal #(#(card board))
        :pattern "write the hand card with ?thing")

      (Beat "hand-end" "hand-end" sue.id
        "Sue looks at Niall's closed hand, then at the card. ‘I can ask you for another look if I remember something,’ she says. ‘Of course,’ he answers. Zora has another idea about her route paper and begins to tell Sue where she last wrote a line. Niall waits between them, holding the tin rather than giving it to either neighbor."
        "Niall keeps the tin while the neighbors think."
        :after #("hand-card") :pattern "finish the hand wait with ?thing")

      (Beat "string-memory" "string-memory" sue.id
        "‘I tied my string in a hurry,’ Sue says. ‘I thought I'd know it by the color. Then Zora showed me hers, and I saw how easy it would be to pick up the wrong one.’ She pinches her fingers together as if tying a knot. ‘I remember the blue. I don't remember the shape of the knot well enough to claim this tin.’"
        "Sue explained the limit of her memory."
        :after #("compare-string") :pattern "ask ?thing about the knot")

      (Beat "door-memory" "door-memory" niall.id
        "Niall glances toward the wooden door of number twenty nine. ‘I was on my way out when the tin came across the path. I saw it reach the curb, but I didn't see where it came from.’ He smiles at his neighbors. ‘I can remember the sound it made. That's not quite the same as knowing who dropped it.’"
        "Niall described what he saw earlier."
        :after #("notice-tin") :pattern "ask ?thing what he saw")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {niall.id street.id zora.id street.id sue.id street.id}
    :props {curb street.id board street.id tray street.id tin curb
            paper None card None}
    :local {
      curb (Entity "feature" "the curb" #("curb")
             "The low curb runs along the paved way.")
      board (Entity "feature" "the low board" #("board")
              "A low board stands beside the public way.")
      tray (Entity "feature" "the small tray" #("tray")
             "A small tray has a raised edge.")
      tin (Entity "feature" "the blue string tin" #("tin")
            "A small metal tin has blue string around it.")
      paper (Entity "feature" "the folded paper" #("paper")
              "A small piece of paper is folded in the tin.")
      card (Entity "feature" "the waiting card" #("card")
             "A small card carries a note about the tin.")}
    :fixtures [curb board tray tin paper card]
    :open-holders {curb "on" board "on" tray "on" tin "in"}
    :aliases {niall.id #("niall") zora.id #("zora") sue.id #("sue")}
    :answers {"where is the tin" tin-place
              "where is the paper" paper-place
              "where is the card" card-place
              "what do they know" evidence
              "what did niall promise" promise
              "who may open the tin" opening-permission
              "what is on the paper" paper-mark
              "what is the plan" plan
              "what is on the card" card-words}
    :village v))

(setv common
  #("notice the tin with niall"
    "compare the string with sue"
    "recall the promise with niall"
    "ask zora about her route tin"
    "ask sue about her needle tin"
    "where is the tin"
    "turn the tin with niall"
    "where is the tin"
    "invite zora to agree to opening"
    "request opening consent from sue"
    "where is the paper"
    "open the tin with niall"
    "where is the paper"
    "read the paper with zora"
    "weigh the two places with sue"))

(setv walkthroughs
  {"tray-end"
    (+ common
       #("choose the tray with sue"
         "where is the tin"
         "slide tin onto the tray"
         "where is the tin"
         "where is the card"
         "write the tray card with zora"
         "where is the card"
         "finish the tray wait with sue"))
   "hand-end"
    (+ common
       #("choose the hand with niall"
         "where is the tin"
         "give tin to niall"
         "where is the tin"
         "where is the card"
         "write the hand card with zora"
         "where is the card"
         "finish the hand wait with sue"))})

(setv optional-walkthroughs
  {"tray-end"
    (+ common
       #("ask sue about the knot"
         "ask niall what he saw"
         "what do they know"
         "choose the tray with sue"
         "where is the tin"
         "slide tin onto the tray"
         "where is the tin"
         "where is the card"
         "write the tray card with zora"
         "where is the card"
         "what is on the card"
         "finish the tray wait with sue"))
   "hand-end"
    (+ common
       #("choose the hand with niall"
         "where is the tin"
         "give tin to niall"
         "where is the tin"
         "where is the paper"
         "ask sue about the knot"
         "ask niall what he saw"
         "where is the card"
         "write the hand card with zora"
         "where is the card"
         "what is the plan"
         "finish the hand wait with sue"))})
