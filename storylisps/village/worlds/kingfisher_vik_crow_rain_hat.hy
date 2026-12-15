"Two short folds under a gray rain hat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "vik-crow-rain-hat")
      vik (v.fact "vik-crow")
      tara (v.fact "tara-crow")
      zora (v.fact "zora-fay")
      home (v.fact "kingfisher-25-willow-run")
      street (v.fact "willow-run")
      vik-pronoun (get vik.fields "pronouns")
      tara-pronoun (get tara.fields "pronouns")
      zora-pronoun (get zora.fields "pronouns")
      stone "crow-hat-scene-stone"
      stool "crow-hat-scene-stool"
      paper "crow-hat-scene-paper")

(assert (and (= (hat.one "owner") vik.id)
             (hat.allowed? "shift" vik.id)
             (hat.allowed? "lend" vik.id)))
(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.attribute "hue") "gray")
             (= (hat.attribute "mark") "none")))
(assert (= (tara.one "parent") vik.id))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (street.attribute "access") "open")
             (in "dock-end" (street.targets "joins"))))
(assert (and (= vik-pronoun "he")
             (= tara-pronoun "she")
             (= zora-pronoun "she")))

(setv entry-room street.id
      anchor-facts #("vik-crow-rain-hat" "vik-crow" "tara-crow"
                     "zora-fay" "kingfisher-25-willow-run" "willow-run"))

(defn hat-place [w]
  (at-item w hat.id))

(defn paper-place [w]
  (if (in "find-paper" w.story)
    (at-item w paper)
    "You haven't found the yellow paper yet."))

(defn zora-belief [w]
  (cond
    (in "reconsider" w.story)
    "Zora no longer claims the hat as hers. The paper makes her think it is probably Vik's, though she didn't see it leave his pouch."
    (in "zora-claim" w.story)
    "Zora thinks the hat might be hers. She knows that a gray hat on its own isn't enough to settle it."
    True
    "Zora thinks the hat might be hers, but she hasn't explained why yet."))

(defn tara-memory [w]
  (cond
    (in "read-folds" w.story)
    "Tara remembers wrapping Vik's hat in yellow paper with two short folds. The paper under the hat has those folds. Earlier she saw a gray shape fall near Zora, but not where it came from."
    (in "remember-wrap" w.story)
    "Tara remembers wrapping Vik's hat in yellow paper. Earlier she saw a gray shape fall near Zora, but not where it came from."
    (in "quick-name" w.story)
    "Tara saw a gray shape fall near Zora. She didn't see whose pouch or hand it came from."
    True
    "Tara hasn't yet said what she saw fall."))

(defn vik-offer [w]
  (cond
    (in "make-offer" w.story)
    "Vik offered either to hold the hat himself or to lend it to Zora for now."
    (in "check-pouch" w.story)
    "Vik found his pouch open, but hasn't yet made an offer about the hat."
    True
    "Vik hasn't yet checked his pouch or made an offer about the hat."))

(defn pouch-state [w]
  (if (in "check-pouch" w.story)
    "Vik found the mouth of his pouch open. He had thought it was shut; he couldn't find his hat inside."
    "Vik hasn't checked his pouch yet."))

(setv story-type
  (connected-story
    "The Two Folds on Willow Run"
    street.id
    "A gray rain hat rolls across Willow Run and stops on a low stone. Zora reaches it first. ‘That could be mine,’ she says. Vik puts a hand on his pouch. ‘Or mine.’ Tara looks from one to the other, then at the hat. A breeze lifts its round edge, and something yellow shows for an instant. Nobody has picked it up."
    "Find out what the people saw, test their claims, and help Vik decide what happens to the hat."
    {"keep-end" #("vik-holds-hat" "Vik holds the hat while he and Tara get ready to go home.")
     "lend-end" #("hat-on-stool" "The hat waits on the stool for Zora to borrow when she leaves.")}
    #(
      (Beat "quick-name" "try-name" tara.id
        "‘It fell by Zora, so it must be hers,’ Tara says. You ask whether she saw it leave Zora's hand. Tara's smile goes away. ‘No. I saw a gray thing roll behind her boot. I thought I knew what that meant.’ Her quick answer hasn't settled the matter. Zora lowers her hand without touching the hat."
        "Tara's first attempt to name the owner failed."
        :pattern "try to name the hat with ?thing")

      (Beat "check-pouch" "check-pouch" vik.id
        "Vik opens his pouch wide and feels along the bottom. ‘I thought I'd shut this,’ he says in his low voice. The mouth is open, and his hat isn't inside. He had put it there before coming out, but he can't say when it came out. He looks at the cap on the stone and keeps his hands to himself."
        "Vik found his pouch open and his hat absent."
        :after #("quick-name") :pattern "ask ?thing to check his pouch")

      (Beat "zora-claim" "hear-claim" zora.id
        "Zora points to the gray cap. ‘I have a rain hat, and I can't find it. When this came rolling past, I thought I'd dropped mine.’ She bends to look without lifting it. ‘Plain gray, no name. That's not much to go on, is it?’ She wants a hat for the rain, but she doesn't want to take Vik's by mistake."
        "Zora explained why the hat seemed likely to be hers."
        :after #("check-pouch") :pattern "hear the claim from ?thing")

      (Beat "remember-wrap" "recall-wrap" tara.id
        "Tara presses two fingers together. ‘Wait. I wrapped Dad's hat in a piece of yellow paper before he put it in his pouch. It kept the brim from catching on his other things.’ She saw the gray shape near Zora, not the inside of the pouch. ‘I didn't think about the paper until I saw that yellow bit move.’"
        "Tara remembered wrapping Vik's hat in yellow paper."
        :after #("zora-claim") :pattern "ask ?thing about the yellow bit")

      (Beat "find-paper" "ease-paper" hat.id
        "You lift the edge of the hat just enough to ease out a folded piece of yellow paper. It was caught underneath. You set the paper on Tara's folding stool and let the hat rest on the stone again. The paper has two short folds at one corner. Tara leans close, but waits before opening it. Zora watches the little corner lift in the breeze."
        "The visitor found paper under the hat and placed it on the stool."
        :after #("remember-wrap") :reveal #(#(paper stool))
        :pattern "ease the paper from under ?thing")

      (Beat "read-folds" "read-folds" tara.id
        "Before she touches the paper, Tara shows you how she folded the corner twice to keep the wrapping closed. Then she opens the piece on the stool. The two short folds match her hands. ‘I wrapped Dad's hat, not just any hat,’ she says. The paper is good evidence, though none of you watched the whole fall from the pouch."
        "Tara matched the folds to the paper she wrapped around Vik's hat."
        :after #("find-paper") :pattern "ask ?thing to show the folds")

      (Beat "reconsider" "weigh-evidence" zora.id
        "Zora takes a breath. ‘I was so ready to see my own hat that I didn't ask what Tara had really seen.’ She points to the folds. ‘I think this is probably Vik's. I'm not going to claim it just because it rolled past me.’ She still needs to find her own hat. Vik thanks her; the cap stays where it is."
        "Zora changed her mind after seeing Tara match the folds."
        :after #("read-folds") :pattern "weigh the evidence with ?thing")

      (Beat "make-offer" "offer-hat" vik.id
        "Vik looks from the hat to Zora. ‘I think it's mine too. I can pick it up and hold it, or I can lend it to you for now, Zora. I'd like it back afterward.’ Zora says she would welcome the loan. He asks you to help them choose; his offer hasn't moved the hat. Tara steadies the stool with one boot."
        "Vik offered to hold his hat or lend it to Zora."
        :after #("reconsider") :pattern "ask ?thing for an offer")

      (Beat "choose-keep" "choose-keep" vik.id
        "You suggest that Vik hold the hat himself while Zora looks for hers. Vik nods. ‘I want to keep it close until I can put it away.’ Zora accepts that; she can go on looking without taking this one. Nobody reaches for the cap yet. Tara moves her boot from the stool and gives Vik room at the stone."
        "Vik chose to hold the hat; it has not moved."
        :after #("make-offer") :group "hat-choice"
        :pattern "choose to keep the hat with ?thing")

      (Beat "lift-for-vik" "lift-for-vik" vik.id
        "At Vik's request, you lift the light nylon cap from the stone and hand it to him. He takes it by the round edge, then holds it against his coat rather than putting it in the open pouch. ‘There,’ he says. The stone is clear of the hat. Tara watches him close his fingers around the brim."
        "The visitor handed the hat to Vik."
        :after #("choose-keep") :reveal #(#(hat.id vik.id))
        :pattern "hand the hat to ?thing")

      (Beat "close-pouch" "close-pouch" vik.id
        "Vik brings the sides of his pouch together with his free hand. He gives the fastening a small tug, then another. ‘I was certain I'd done that before,’ he says. ‘This time I felt it catch.’ He keeps the hat in his other hand. Tara offers to carry the folding stool, and he makes room for her to lift it later."
        "Vik checked the pouch fastening while holding the hat."
        :after #("lift-for-vik") :pattern "check the pouch fastening with ?thing")

      (Beat "keep-end" "finish-keeping" vik.id
        "Vik turns toward the path home, the cap still in his hand. ‘I'll put it on its hook when we get in,’ he tells Tara. Zora gives him a quick wave and heads along the street to look for her own. Tara points out a loose corner on the pouch, and Vik catches it before it can open again."
        "Vik kept the hat in his hand."
        :after #("close-pouch") :pattern "finish the walk with ?thing")

      (Beat "choose-lend" "choose-lend" zora.id
        "You suggest accepting Vik's offer of a loan. Zora looks at him rather than reaching for the hat. ‘Just until I find mine?’ Vik nods. ‘Yes. Bring it back to me afterward.’ Zora says that will help if the rain starts. The cap remains on the stone while you make room on the stool for her to try it."
        "Zora accepted Vik's offer; the hat has not moved."
        :after #("make-offer") :group "hat-choice"
        :pattern "choose the loan with ?thing")

      (Beat "move-to-stool" "move-to-stool" vik.id
        "Vik asks you to move the cap. You pick it up by the edge and set it on the clear side of the folding stool, leaving the yellow paper where it is. The light cap settles with its brim facing Zora. Vik keeps the pouch out of the way. ‘Go on,’ he says. ‘You can see whether it fits before you borrow it.’"
        "The visitor moved the hat from the stone to the stool."
        :after #("choose-lend") :reveal #(#(hat.id stool))
        :pattern "move the hat to the stool for ?thing")

      (Beat "try-brim" "try-brim" zora.id
        "Zora lifts the cap from the stool and tries it on. She tips her head, then takes it off and holds it by the brim. ‘A little snug, but it'll do for the walk,’ she says. Tara grins at the shape it made over Zora's braid. Vik asks her not to stretch it, and Zora answers with a quick ‘I won't.’"
        "Zora tried the hat and now holds it."
        :after #("move-to-stool") :reveal #(#(hat.id zora.id))
        :pattern "try the brim with ?thing")

      (Beat "lend-end" "finish-lending" zora.id
        "Zora sets the cap back on the stool while she brings her coat together. ‘I'll take it when I go,’ she says. ‘And I'll bring it back to you, Vik.’ He gives her an easy nod. Tara holds the stool steady for a moment; the cap stays in view on its clear side, ready for Zora's walk."
        "Zora left the borrowed hat visible on the stool for the moment."
        :after #("try-brim") :reveal #(#(hat.id stool))
        :pattern "finish the loan with ?thing")

      (Beat "pouch-story" "hear-pouch-story" vik.id
        "Vik tells you that he put the wrapped hat in his pouch before he and Tara came out. ‘I wanted both hands free for the stool,’ he says. He had thought the fastening had caught. The breeze was enough to lift a loose edge of paper, but he didn't see the cap fall and can't say exactly when it left the pouch."
        "Vik described putting the wrapped hat in his pouch."
        :after #("check-pouch") :pattern "hear the pouch story from ?thing")

      (Beat "other-hat" "hear-other-hat" zora.id
        "‘I had my own rain hat earlier,’ Zora says. ‘I remember looking for it and not finding it, but I don't remember putting it down outside.’ She gives a little laugh. ‘I was hoping this would save me the rest of the search.’ She doesn't pretend that hoping tells her where her hat is, or whose cap she saw roll."
        "Zora described the gap in her memory of her own hat."
        :after #("zora-claim") :pattern "hear about the other hat from ?thing")

      (Beat "fold-story" "hear-fold-story" tara.id
        "Tara shows you the two small turns she made with her fingers. ‘One fold kept coming open, so I made another over it. Dad said the paper would be easy to take off again.’ She likes making a parcel that opens without tearing. She saw a gray shape by Zora's boot later, but didn't see it come out of anyone's pouch."
        "Tara explained how she made the two folds."
        :after #("read-folds") :pattern "hear the folding story from ?thing")

      (Beat "smooth-paper" "smooth-paper" tara.id
        "Tara asks you to help flatten the yellow paper. You each hold a corner, and together you smooth it on the stone. The two short folds remain easy to see. ‘I can use this again,’ she says, lifting her fingers as the breeze passes. The paper stays on the stone, with one corner turned back to keep it from lifting."
        "The visitor and Tara moved the paper to the stone and smoothed it."
        :after #("read-folds") :reveal #(#(paper stone))
        :pattern "smooth the paper with ?thing")

      (Beat "ask-zora-proof" "ask-zora-proof" zora.id
        "‘The folds don't let me see the fall,’ Zora says. ‘But Tara told us how she wrapped Vik's hat, and then showed us the same folds on the paper under this one. That's more than I had when I said it might be mine.’ She rubs her hands together. ‘I'd rather change my mind than make him lose his hat.’"
        "Zora explained why the folds changed her mind."
        :after #("reconsider") :pattern "ask ?thing about the folds")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {vik.id street.id tara.id street.id zora.id street.id}
    :props {hat.id stone stone street.id stool street.id paper None}
    :local {stone (Entity "feature" "the low stone" #("stone")
                    "A low, flat stone beside the paved street.")
            stool (Entity "feature" "the folding stool" #("stool")
                    "Tara's small folding stool has a flat top.")
            paper (Entity "feature" "the yellow paper" #("paper" "yellow paper")
                    "A piece of yellow paper with two short folds at one corner.")}
    :fixtures [hat.id stone stool paper]
    :open-holders {stone "on" stool "on"}
    :aliases {vik.id #("vik") tara.id #("tara") zora.id #("zora")
              hat.id #("rain hat" "hat")}
    :answers {"where is the rain hat" hat-place
              "where is the yellow paper" paper-place
              "what does zora believe" zora-belief
              "what did tara see" tara-memory
              "what did vik offer" vik-offer
              "what happened to the pouch" pouch-state}
    :village v))

(setv common
  #("try to name the hat with tara"
    "what did tara see"
    "ask vik to check his pouch"
    "hear the claim from zora"
    "ask tara about the yellow bit"
    "where is the rain hat"
    "where is the yellow paper"
    "ease the paper from under rain hat"
    "where is the rain hat"
    "where is the yellow paper"
    "ask tara to show the folds"
    "weigh the evidence with zora"
    "ask vik for an offer"))

(setv keep-route
  #("choose to keep the hat with vik"
    "where is the rain hat"
    "hand the hat to vik"
    "where is the rain hat"
    "check the pouch fastening with vik"
    "finish the walk with vik"))

(setv lend-route
  #("choose the loan with zora"
    "where is the rain hat"
    "move the hat to the stool for vik"
    "where is the rain hat"
    "try the brim with zora"
    "where is the rain hat"
    "finish the loan with zora"
    "where is the rain hat"))

(setv walkthroughs
  {"keep-end" (+ common keep-route)
   "lend-end" (+ common lend-route)})

(setv optional-walkthroughs
  {"keep-end" (+ common
    #("hear the pouch story from vik"
      "hear about the other hat from zora"
      "hear the folding story from tara"
      "where is the yellow paper"
      "smooth the paper with tara"
      "where is the yellow paper"
      "ask zora about the folds")
    keep-route)
   "lend-end" (+ common
    #("hear the pouch story from vik"
      "hear about the other hat from zora"
      "hear the folding story from tara"
      "where is the yellow paper"
      "smooth the paper with tara"
      "where is the yellow paper"
      "ask zora about the folds")
    lend-route)})
