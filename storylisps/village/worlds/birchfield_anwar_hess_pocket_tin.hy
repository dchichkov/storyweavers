"A folded paper, a green tin, and a call that can wait."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "anwar-hess-pocket-tin")
      anwar (v.fact "anwar-hess")
      naji (v.fact "naji-hess")
      mae (v.fact "mae-cole")
      home (v.fact "birchfield-25-lime-fold")
      street (v.fact "lime-fold")
      press (v.fact "orchard-press")
      ledge "tin-call-ledge"
      tray "tin-call-tray"
      paper "tin-call-paper"
      lid "tin-call-lid")

(assert (and (= (tin.one "owner") anwar.id)
             (tin.allowed? "shift" anwar.id)))
(assert (and (= (tin.attribute "base") "tin")
             (= (tin.attribute "loan") "ask")))
(assert (and (= (get anwar.fields "pronouns") "he")
             (= (get naji.fields "pronouns") "he")
             (= (get mae.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (street.attribute "access") "open")))
(assert (and (= (get press.fields "access") "staff")
             (press.allowed? "manage" mae.id)
             (= (press.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("anwar-hess-pocket-tin" "anwar-hess" "naji-hess"
                     "mae-cole" "birchfield-25-lime-fold" "lime-fold"
                     "orchard-press"))

(defn tin-place [w] (at-item w tin.id))
(defn paper-place [w] (at-item w paper))

(defn paper-story [w]
  (if (in "listen-naji" w.story)
    "Naji told you that he wrote a thank you for Anwar and has been practising reading it aloud. He wants to choose when Anwar hears it."
    "You know there is a folded paper in the tin, but you haven't heard whose paper it is or what is on it."))

(defn anwar-knowledge [w]
  (cond
    (in "claim-quietly" w.story)
      "Mae has told Anwar privately that Naji claims the paper. Anwar hasn't heard what is written on it."
    (in "tell-anwar" w.story)
      "With Naji's agreement, you told Anwar the paper is Naji's. Anwar hasn't heard what is written on it."
    True
      "Anwar knows there is a folded paper in his tin. He hasn't been told whose paper it is or what is written on it."))

(defn call-story [w]
  (cond
    (in "make-call" w.story)
      "Mae called that a folded paper had been found and asked its owner to speak to her quietly. She didn't call out a name or what the paper said."
    (in "offer-words" w.story)
      "You offered Mae a call about a found paper, without a name or a private detail. She hasn't called it yet."
    True
      "Mae hasn't made a public call about the paper."))

(defn choice-story [w]
  (cond
    (in "quiet-end" w.story)
      "Naji chose a quiet return. His folded paper is on the tray, and Anwar has his tin."
    (in "call-end" w.story)
      "Naji chose the public call. Anwar is staying beside the closed tin on the ledge; the folded paper remains inside."
    (in "choose-quiet" w.story)
      "Naji chose to have you tell Anwar privately whose paper it is."
    (in "choose-call" w.story)
      "Naji chose Mae's general call, giving anyone else who thinks the paper is theirs a chance to speak."
    True
      "Naji hasn't chosen how to settle the paper's return."))

(defn cover-story [w]
  (cond
    (= (.get w.positions lid) tin.id)
      "The lid is on the tin. The paper can't be seen through it."
    (= (.get w.positions lid) ledge)
      "The lid is on the ledge, off the tin."
    True
      "The lid's position is not clear."))

(setv story-type
 (connected-story
  "Naji and the Green Tin"
  street.id
  "‘Don't read it!’ Naji calls as Anwar comes along Lime Fold with a small green tin. Anwar stops. He had found a folded paper inside the tin at home and closed it again without reading. Mae, nearby, takes a breath to call out for its owner. Naji catches your sleeve. The tin stays in Anwar's hand."
  "Help Naji decide who needs to hear about the paper, and see the return through."
  {"quiet-end" #("paper-on-tray"
                 "The folded paper waits on the tray. Anwar keeps his tin, and Naji has time to choose when to read.")
   "call-end" #("tin-on-ledge"
                "The closed tin stays on the ledge with Anwar beside it. Mae's call gave another possible owner a chance to come forward.")}

  #((Beat "catch-call" "catch-call" mae.id
     "You lift a hand before Mae can call. She lets out her breath and smiles, a little red in the face. ‘I only heard there was a paper without an owner,’ she says. ‘I thought a call might find them quickly.’ Anwar keeps the tin closed. Naji's fingers are still on your sleeve, and he asks if he can speak to you first."
     "You stopped Mae before she called."
     :pattern "catch the call with ?thing")

    (Beat "listen-naji" "listen-naji" naji.id
     "Naji leans close enough that his low voice doesn't carry. He wrote a thank you for Anwar and has been practising reading it aloud. At home he slipped it into a green box, thinking the box was his. Now he sees it was Anwar's tin. ‘I want Dad to hear it from me,’ he says, ‘not from a call in the street.’"
     "Naji explained the paper and his mistake in private."
     :after #("catch-call") :pattern "listen close to ?thing")

    (Beat "ask-tin" "ask-tin" anwar.id
     "Anwar turns the small tin in his hand. Its green surface is plain and its round edge catches the light. ‘It was on my shelf,’ he says softly. ‘I brought it out when I found the paper. I saw it was folded, not what was written.’ He would like to return it without opening it in front of everyone."
     "Anwar described finding the paper in his own tin."
     :after #("listen-naji") :pattern "ask ?thing about his tin")

    (Beat "set-ledge" "set-ledge" anwar.id
     "You point out a clear ledge beside the public path. Anwar sets his closed tin there himself, where he can keep an eye on it and everyone has room to talk. The folded paper remains inside under the lid. Mae sets a small tray beside it. ‘There,’ she says. ‘We don't have to pass anything around while we decide.’"
     "Anwar placed his closed tin on the ledge."
     :after #("ask-tin") :reveal #(#(tin.id ledge))
     :pattern "set the tin on the ledge with ?thing")

    (Beat "correct-mae" "correct-mae" mae.id
     "You tell Mae quietly that you know whose paper it is, but that person wants a little time. Mae looks at the tin, then at you. ‘I thought nobody knew,’ she says. ‘That's why I was ready to call.’ She had guessed wrong. She still thinks a general call could let someone else speak up, if the owner wants one."
     "Mae learned that her guess was wrong."
     :after #("set-ledge") :pattern "correct the guess with ?thing")

    (Beat "choose-quiet" "choose-quiet" naji.id
     "You offer to tell Anwar privately that the paper is Naji's, without saying what is on it. Naji considers the tin and the people passing along the path. ‘Yes,’ he says. ‘Dad can know it's mine. I still want to do the reading myself.’ He doesn't touch the tin. The lid stays on, and the paper stays inside."
     "Naji chose a quiet return without giving away his words."
     :after #("correct-mae") :group "return-choice"
     :pattern "choose a quiet return with ?thing")

    (Beat "tell-anwar" "tell-anwar" anwar.id
     "You draw Anwar a little aside and tell him that Naji wrote the paper. You don't tell him what Naji wrote or why. Anwar glances at his boy, then keeps his voice low. ‘All right. He can have it back folded.’ Naji gives a small nod. Mae waits by the ledge without asking to hear the paper."
     "Anwar learned privately that the paper is Naji's."
     :after #("choose-quiet") :pattern "tell the owner quietly to ?thing")

    (Beat "open-tin" "open-tin" anwar.id
     "At Naji's nod, Anwar lifts the lid and rests it on the ledge. Inside, the paper is folded so that no writing shows. Anwar keeps his hands at the edge of the tin. ‘You can slide it out for him,’ he tells you. The tin itself stays on the ledge; Naji watches the paper rather than looking at Anwar."
     "Anwar opened his tin without opening the folded paper."
     :after #("tell-anwar") :reveal #(#(lid ledge))
     :pattern "open the tin with ?thing")

    (Beat "slide-paper" "slide-paper" naji.id
     "Naji asks you to move the folded paper onto the tray. You slide it across without opening it. It makes a small dry sound against the tray, and no writing shows. Naji rests a finger beside it, not on the fold. ‘Now I can pick my own time,’ he says. Anwar waits with the open tin on the ledge."
     "You moved Naji's folded paper onto the tray."
     :after #("open-tin") :reveal #(#(paper tray))
     :pattern "slide the folded paper for ?thing")

    (Beat "quiet-end" "quiet-end" anwar.id
     "Anwar puts the lid back on his tin and picks it up. The folded paper remains on the tray for Naji. Mae turns away as Naji moves closer to it. ‘I nearly made a very big sound over a small paper,’ she says. Naji grins. ‘You can make a big sound when I'm ready to read it.’"
     "Anwar closed and took his tin; the paper remains on the tray."
     :after #("slide-paper") :reveal #(#(lid tin.id) #(tin.id anwar.id))
     :pattern "close the tin with ?thing")

    (Beat "choose-call" "choose-call" naji.id
     "Naji asks for Mae's call, as long as she says neither his name nor anything about the writing. ‘I know it's mine,’ he says, ‘but she thought it might be someone else's. A call gives anyone who thinks so a chance to ask.’ He is willing to wait a little longer. The closed tin and its paper remain on the ledge."
     "Naji chose a general call and a longer wait."
     :after #("correct-mae") :group "return-choice"
     :pattern "choose a general call with ?thing")

    (Beat "offer-words" "offer-words" mae.id
     "You suggest the words: ‘A folded paper has been found. Please ask me quietly.’ Mae tries them under her breath. ‘No name, no reading, and no green tin in the call,’ she says. Naji agrees to those words. Anwar keeps watch beside the ledge. Mae has not called yet; she waits for you to give her the sign."
     "You gave Mae a call that leaves out the private detail."
     :after #("choose-call") :pattern "offer the words to ?thing")

    (Beat "make-call" "make-call" mae.id
     "You nod, and Mae calls down the path: ‘A folded paper has been found. Please ask me quietly.’ Her warm voice carries farther than Naji's. A passer looks over, then walks on. Mae waits, listening. She doesn't name Naji or say what is on the paper. The tin stays closed on the ledge while Anwar stands beside it."
     "Mae made the agreed general call."
     :after #("offer-words") :pattern "signal the call to ?thing")

    (Beat "claim-quietly" "claim-quietly" naji.id
     "After a little wait, no one else has come to ask. You stand with Naji as he tells Mae quietly that the paper is his. He doesn't tell her what is written on it. Mae passes his claim to Anwar in a low voice. ‘I'm glad I asked instead of guessing again,’ she says. The tin is still closed."
     "Naji claimed the paper privately after the call."
     :after #("make-call") :pattern "make the quiet claim with ?thing")

    (Beat "call-end" "call-end" anwar.id
     "Naji asks Anwar to leave the tin closed for a little longer. He wants to stay and practise his first words under his breath before he takes the paper. Anwar agrees and remains beside the ledge. Mae listens to the street rather than to Naji. The wait is longer than a direct return, but another person claiming it had a chance to speak."
     "Anwar stays by the closed tin while Naji prepares."
     :after #("claim-quietly") :pattern "leave the closed tin with ?thing")

    (Beat "writing-detail" "writing-detail" naji.id
     "Naji tells you why he wanted to practise. ‘I can write it, but when I say it, the words come out too fast.’ He had tried once at home and stopped halfway, with a laugh at himself. He wants the thank you to sound like him, not like something called down the street. He asks you to keep its words to yourself."
     "Naji explained why he was practising."
     :after #("listen-naji") :pattern "ask ?thing about the reading")

    (Beat "shelf-detail" "shelf-detail" anwar.id
     "Anwar describes the shelf at home and the small tin he keeps there. ‘I know the feel of it even when I don't see it,’ he says, making a round shape with his hand. He found the folded paper when he opened the tin. He closed it again rather than unfold a note that might belong to someone else."
     "Anwar described how he found the paper."
     :after #("ask-tin") :pattern "ask ?thing about the shelf")

    (Beat "call-detail" "call-detail" mae.id
     "Mae explains why a call first seemed useful. People can hear it without having to come close, and the owner can choose to answer. ‘But I was going to say more than I knew,’ she admits. ‘A paper isn't a message for the whole street just because I can raise my voice.’ She rubs one hand over her sleeve."
     "Mae explained her first thought about a call."
     :after #("catch-call") :pattern "ask ?thing about calling")

    (Beat "fold-detail" "fold-detail" anwar.id
     "Anwar remembers seeing the paper's fold when he first opened the tin at home. ‘I could see a corner, not the words,’ he says. He demonstrates with his fingers, leaving a narrow gap between them. ‘I didn't open it to find out more.’ He is clear about what he saw then, rather than guessing what might be visible now."
     "Anwar described what he saw at home."
     :after #("ask-tin") :pattern "ask ?thing what he saw")

    (Beat "mistake-detail" "mistake-detail" naji.id
     "Naji describes the moment at home when he chose the wrong green box. He was thinking about the first line of his thank you, not looking closely at the box. ‘I should have looked,’ he says, then pulls a face. ‘I didn't even know Dad had found the paper until he came out with the tin.’ His voice drops on the last words."
     "Naji explained how he put the paper in the wrong box."
     :after #("listen-naji") :pattern "ask ?thing about the wrong box")

    (Beat "time-detail" "time-detail" mae.id
     "Mae says a quick answer isn't always the only useful one. A general call takes time, but it can give someone you haven't thought of a chance to respond. A private word can be quicker when the right person is already here. ‘I nearly chose for everyone,’ she says. ‘I'm glad Naji gets to choose what happens next.’"
     "Mae compared a call with a private word."
     :after #("correct-mae") :pattern "ask ?thing about the wait"))

  :rooms [street.id home.id press.id]
  :closed [home.id press.id]
  :cast {anwar.id street.id naji.id street.id mae.id street.id}
  :props {tin.id anwar.id ledge street.id tray street.id paper tin.id lid tin.id}
  :local {ledge (Entity "feature" "the low ledge" #("ledge")
                  "A low ledge beside the public path, with a clear top.")
          tray (Entity "feature" "the small tray" #("tray")
                 "A small tray beside the ledge.")
          paper (Entity "feature" "the folded paper" #("paper")
                  "A folded piece of paper. Its writing doesn't show while it is folded.")
          lid (Entity "feature" "the tin lid" #("lid")
                "The lid of Anwar's small green tin.")}
  :details {tin.id "Anwar's small oval tin is green and plain, with a dull surface and a round edge."}
  :aliases {anwar.id #("anwar") naji.id #("naji") mae.id #("mae")
            tin.id #("tin" "pocket tin")}
  :fixtures [tin.id ledge tray paper lid]
  :open-holders {ledge "on" tray "on" tin.id "in"}
  :holder-covers {tin.id lid}
  :answers {"where is anwars tin" tin-place
            "where is the folded paper" paper-place
            "what did naji write" paper-story
            "what does anwar know" anwar-knowledge
            "what did mae call" call-story
            "what did naji choose" choice-story
            "where is the lid" cover-story}
  :village v))

(setv common
  #("catch the call with mae"
    "listen close to naji"
    "ask anwar about his tin"
    "where is anwars tin"
    "where is the folded paper"
    "set the tin on the ledge with anwar"
    "where is anwars tin"
    "where is the folded paper"
    "correct the guess with mae"))

(setv walkthroughs
  {"quiet-end"
   (+ common
      #("choose a quiet return with naji"
        "tell the owner quietly to anwar"
        "where is the lid"
        "open the tin with anwar"
        "where is the lid"
        "where is the folded paper"
        "slide the folded paper for naji"
        "where is the folded paper"
        "where is anwars tin"
        "close the tin with anwar"
        "where is anwars tin"
        "where is the folded paper"))
   "call-end"
   (+ common
      #("choose a general call with naji"
        "offer the words to mae"
        "what did mae call"
        "signal the call to mae"
        "what did mae call"
        "make the quiet claim with naji"
        "what does anwar know"
        "leave the closed tin with anwar"
        "where is anwars tin"
        "where is the folded paper"))})

(setv optional-walkthroughs
  {"quiet-end"
   (+ #("catch the call with mae"
        "ask mae about calling"
        "listen close to naji"
        "ask naji about the reading"
        "ask naji about the wrong box"
        "ask anwar about his tin"
        "ask anwar about the shelf"
        "ask anwar what he saw"
        "set the tin on the ledge with anwar"
        "correct the guess with mae"
        "ask mae about the wait")
      #("choose a quiet return with naji"
        "tell the owner quietly to anwar"
        "open the tin with anwar"
        "slide the folded paper for naji"
        "close the tin with anwar"))
   "call-end"
   (+ #("catch the call with mae"
        "listen close to naji"
        "ask anwar about his tin"
        "set the tin on the ledge with anwar"
        "correct the guess with mae")
      #("choose a general call with naji"
        "offer the words to mae"
        "signal the call to mae"
        "make the quiet claim with naji"
        "ask mae about calling"
        "ask naji about the wrong box"
        "ask anwar what he saw"
        "leave the closed tin with anwar"))})
