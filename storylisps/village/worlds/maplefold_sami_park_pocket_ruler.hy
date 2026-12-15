"A blue ruler at the turn."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ruler (v.fact "sami-park-pocket-ruler")
      sami (v.fact "sami-park")
      lise (v.fact "lise-clay")
      home (v.fact "maplefold-27-elm-turn")
      street (v.fact "elm-turn")
      tray "sami-ruler-tray"
      board "sami-ruler-board"
      pad "sami-ruler-pad"
      card "sami-ruler-card")

(assert (= (ruler.one "owner") sami.id))
(assert (= (ruler.attribute "base") "wood"))
(assert (ruler.allowed? "shift" sami.id))
(assert (and (= (get sami.fields "pronouns") "he")
             (= (get lise.fields "pronouns") "she")))
(assert (and (= (home.one "street") street.id)
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("sami-park-pocket-ruler" "sami-park" "lise-clay"
                     "maplefold-27-elm-turn" "elm-turn"))

(defn ruler-place [w]
  (at-item w ruler.id))

(defn card-place [w]
  (at-item w card))

(defn prediction-state [w]
  (cond
    (in "turn-ruler" w.story)
      "You predicted a mark on the back. Sami turned the ruler: the back was plain."
    (in "predict-mark" w.story)
      "You predicted a mark on the back. Sami has not turned the ruler yet."
    True
      "You have not made a prediction about the back."))

(defn claim-state [w]
  (cond
    (in "admit-mistake" w.story)
      "Lise remembered a mark on the ruler she had in mind. She no longer thinks the blue color alone settles whose this is."
    (in "turn-ruler" w.story)
      "Lise saw the plain back, but has not yet explained what she remembers."
    (in "ask-lise" w.story)
      "Lise thinks the blue ruler might be hers. Sami thinks it might be his."
    True
      "Lise and Sami have not yet explained why the ruler looks familiar."))

(defn plan-state [w]
  (cond
    (in "hand-end" w.story)
      "Sami holds the ruler; the card on the tray says where to ask for it."
    (in "board-end" w.story)
      "The ruler and card are on the board for the moment."
    (in "hand-card" w.story)
      "Sami holds the ruler, and the card is on the tray."
    (in "board-card" w.story)
      "The ruler and card are on the board."
    (in "lift-ruler" w.story)
      "Sami has lifted the ruler. The card has not yet been written."
    (in "move-ruler" w.story)
      "Sami has moved the ruler to the board. The card has not yet been written."
    (in "choose-hand" w.story)
      "You chose Sami's hand, but he has not lifted the ruler from the tray."
    (in "choose-board" w.story)
      "You chose the board, but the ruler is still on the tray."
    (in "compare-plans" w.story)
      "Sami has offered to hold the ruler or leave it on the board. You have not chosen."
    True
      "There is no plan yet for where to leave the ruler."))

(defn hook-state [w]
  (if (in "ask-sami" w.story)
    "Sami said his ruler is usually kept on a hook at home. That memory does not by itself show who left this ruler outside."
    "Sami has not yet told you where he usually keeps his ruler."))

(setv story-type
 (connected-story
  "The Plain Blue Back" street.id
  "A small blue ruler lies in a tray on Elm Turn. Lise reaches for it, then stops as Sami says, ‘That could be mine.’ A light breeze lifts the corner of a pad beside the tray. Lise knows a blue ruler too. Neither has seen the other face of this one."
  "Test the two memories, then decide where the ruler should wait."
  {"hand-end" #("ruler-in-hand"
                "Sami holds the ruler while Lise reads the card. The tray stays out in the soft light.")
   "board-end" #("ruler-on-board"
                 "The ruler rests on the board beside the card. Lise stands where she can see both.")}

  #((Beat "ask-lise" "hear-lise" lise.id
     "Lise keeps her hand above the tray. ‘I thought I'd lost a little blue ruler,’ she says. ‘I had one with me when I was measuring a piece of wood. I remember a mark on its back.’ Sami bends to see the one in the tray. ‘Blue and small sounds like mine too,’ he says."
     "Lise and Sami both recognize the appearance of the ruler."
     :pattern "ask ?thing about the blue ruler")

    (Beat "ask-sami" "hear-sami" sami.id
     "‘Mine usually hangs on a hook at home,’ Sami says. ‘I brought it out, but I can't remember when I last had it in my hand.’ He points to the gray edge without touching it. ‘That looks right. Still, Lise could have a blue one too. Let's see what she remembers before I claim it.’"
     "Sami described his ruler and its usual hook."
     :after #("ask-lise") :pattern "ask ?thing about the hook")

    (Beat "predict-mark" "predict-mark" lise.id
     "You say you expect a mark on the back. Lise nods. ‘That's what I remember: a little dark mark, near one end.’ Sami squints at the face you can see. ‘This side is plain,’ he says. Neither of them has turned it over yet. The breeze settles, and the pad lies flat."
     "You predicted that the back would have a mark."
     :after #("ask-sami") :pattern "predict a mark with ?thing")

    (Beat "turn-ruler" "turn-ruler" sami.id
     "Sami lifts the ruler from the tray and turns it in his hand. The back is plain blue wood, with no little dark mark. ‘Oh,’ says Lise. She leans closer, then shakes her head. ‘I was so sure about that mark.’ Sami keeps the ruler in his hand while she has time to look."
     "Sami turned the ruler; its back was plain."
     :after #("predict-mark") :reveal #(#(ruler.id sami.id))
     :pattern "ask ?thing to turn the ruler")

    (Beat "admit-mistake" "hear-mistake" lise.id
     "‘I saw blue and thought it had to be the one I remembered,’ Lise says. ‘But that one had a dark mark. I shouldn't have reached for this before looking.’ She gives a short laugh at herself. ‘I still don't know where mine is. This is a better reason to keep looking than to stop.’"
     "Lise recognized that the remembered mark was missing."
     :after #("turn-ruler") :pattern "ask ?thing about the missing mark")

    (Beat "show-ruler" "show-ruler" sami.id
     "Sami sets the ruler back in the tray, plain side up. Its rounded edge catches the soft light, and the gray trim is easy to see against the tray. ‘I think it's mine,’ he says, ‘but I didn't see who left it here. We can make sure Lise knows where it goes next.’"
     "Sami returned the ruler to the visible tray."
     :after #("admit-mistake") :reveal #(#(ruler.id tray))
     :pattern "ask ?thing to set the ruler back")

    (Beat "compare-plans" "compare-plans" sami.id
     "Sami points to the tray and then to the low board beside it. ‘I can hold the ruler and leave a card here, or put it on the board with a card while we stay nearby.’ Lise wants time to think about her own missing ruler. She asks you to choose where this one waits."
     "Sami offered two places for the ruler to wait."
     :after #("show-ruler") :pattern "compare the plans with ?thing")

    (Beat "choose-hand" "choose-hand" sami.id
     "You choose Sami's hand. ‘All right,’ he says. ‘I'll hold it while Lise thinks, and we can leave a card on the tray so she knows where to ask.’ He does not lift it yet. Lise watches the ruler on the tray and moves the pad a little nearer to you."
     "You chose for Sami to hold the ruler."
     :after #("compare-plans") :group "waiting-place"
     :pattern "choose the hand with ?thing")

    (Beat "lift-ruler" "lift-ruler" sami.id
     "Sami picks up the ruler from the tray and holds it in his hand. The tray is empty except for a little dust. Lise looks at the place where the ruler was. ‘I can still ask you to show it to me,’ she says. ‘I don't need to decide anything else this minute.’"
     "Sami lifted the ruler from the tray."
     :after #("choose-hand") :reveal #(#(ruler.id sami.id))
     :pattern "ask ?thing to lift the ruler")

    (Beat "hand-card" "write-hand-card" sami.id
     "You take a card from the pad and write, ‘Ask Sami about the blue ruler.’ You place it on the tray where the ruler lay. Sami reads it over your shoulder. ‘Good. I can show it again if someone asks.’ Lise presses the card flat with a finger, then lets it go."
     "You left a card on the tray naming Sami."
     :after #("lift-ruler") :reveal #(#(card tray))
     :pattern "write the hand card with ?thing")

    (Beat "hand-end" "finish-hand" lise.id
     "Lise reads the card once more. ‘I'll look for the marked one,’ she says. ‘If I find it, I'll tell you both.’ Sami closes his fingers around the ruler without putting it in his pocket. A leaf lands beside the card. You brush the leaf away, leaving the words clear in the light."
     "Lise will look for the ruler she remembers."
     :after #("hand-card") :pattern "finish the hand plan with ?thing")

    (Beat "choose-board" "choose-board" lise.id
     "You choose the low board. Lise smiles. ‘Then I can look at it again while I think, without asking Sami to open his hand.’ Sami agrees to move it there. The ruler remains on the tray for now, plain side up, while you pull the pad closer and find a clear card."
     "You chose for the ruler to wait on the board."
     :after #("compare-plans") :group "waiting-place"
     :pattern "choose the board with ?thing")

    (Beat "move-ruler" "move-ruler" sami.id
     "Sami lifts the ruler and lays it on the low board. It makes a small wooden tap. Lise comes around to the other side and looks at the plain back again. ‘The mark I remember was quite dark,’ she says. The ruler is visible on the board; the tray where it was is empty."
     "Sami moved the ruler from the tray to the board."
     :after #("choose-board") :reveal #(#(ruler.id board))
     :pattern "ask ?thing to move the ruler")

    (Beat "board-card" "write-board-card" lise.id
     "You take a card from the pad and write, ‘Sami thinks this is his. Ask before moving it.’ You set the card on the board beside the ruler. Lise reads the words and shifts the card a little so it does not cover the blue wood. Sami can see both from the tray."
     "You left a card beside the ruler on the board."
     :after #("move-ruler") :reveal #(#(card board))
     :pattern "write the board card with ?thing")

    (Beat "board-end" "finish-board" sami.id
     "Sami stands beside the board while Lise looks along the rounded edge. ‘I won't need to hold it just now,’ he says. Lise points to the card. ‘And I won't mistake a blue color for a mark again today.’ The breeze lifts one corner of the card; she smooths it down beside the ruler."
     "Sami and Lise remain beside the ruler on the board."
     :after #("board-card") :pattern "finish the board plan with ?thing")

    (Beat "caliper-talk" "caliper-talk" lise.id
     "Lise holds her finger and thumb a small distance apart. ‘I use a caliper too,’ she says. ‘It's useful for measuring across a piece, but this is the little ruler I was thinking about.’ She looks at the tray. ‘A familiar color can make two different things seem much more alike than they are.’"
     "Lise spoke about measuring and the ruler she remembered."
     :after #("ask-lise") :pattern "ask ?thing about measuring")

    (Beat "hook-talk" "hook-talk" sami.id
     "‘The hook gives me a place to look first,’ Sami says. ‘It doesn't tell me where I put something after I took it down.’ He smiles at the pad lifting in the breeze and holds its edge for a moment. ‘I wish remembering the beginning of a day meant I could remember every bit after it.’"
     "Sami explained the limit of his memory about the hook."
     :after #("ask-sami") :pattern "ask ?thing about remembering")

    (Beat "witness-talk" "witness-talk" lise.id
     "‘When Sami turned it, I saw a plain back,’ Lise says. ‘Before that I saw only the blue face in the tray. I filled in the rest from what I remembered.’ She makes a little square in the air with her fingers. ‘The dark mark I had in mind was near the end, not hidden under my thumb.’"
     "Lise separated what she saw from what she remembered."
     :after #("turn-ruler") :pattern "ask ?thing what she saw"))

  :rooms [street.id home.id]
  :closed [home.id]
  :cast {sami.id street.id lise.id street.id}
  :props {ruler.id tray tray street.id board street.id pad street.id card None}
  :local {tray (Entity "feature" "the tray" #("tray")
                  "A shallow tray stands on a small table beside the street.")
          board (Entity "feature" "the low board" #("board")
                   "A low board stands beside the tray, with room for a ruler and a card.")
          pad (Entity "feature" "the card pad" #("pad")
                 "A pad of small cards lies beside the tray, with a pencil.")
          card (Entity "feature" "the card" #("card")
                  "A small card from the pad.")}
  :fixtures [ruler.id tray board pad card]
  :open-holders {tray "on" board "on"}
  :aliases {sami.id #("sami") lise.id #("lise") ruler.id #("ruler" "blue ruler")}
  :answers {"where is the ruler" ruler-place
            "where is the card" card-place
            "what did i predict" prediction-state
            "what does lise think" claim-state
            "what is the plan" plan-state
            "what did sami say about the hook" hook-state}
  :village v))

(setv common
 #("ask lise about the blue ruler"
   "where is the ruler"
   "ask sami about the hook"
   "predict a mark with lise"
   "where is the ruler"
   "ask sami to turn the ruler"
   "where is the ruler"
   "ask lise about the missing mark"
   "where is the ruler"
   "ask sami to set the ruler back"
   "where is the ruler"
   "compare the plans with sami"))

(setv hand-route
 #("choose the hand with sami"
   "where is the ruler"
   "ask sami to lift the ruler"
   "where is the ruler"
   "where is the card"
   "write the hand card with sami"
   "where is the card"
   "finish the hand plan with lise"))

(setv board-route
 #("choose the board with lise"
   "where is the ruler"
   "ask sami to move the ruler"
   "where is the ruler"
   "where is the card"
   "write the board card with lise"
   "where is the card"
   "finish the board plan with sami"))

(setv walkthroughs
 {"hand-end" (+ common hand-route)
  "board-end" (+ common board-route)})

(setv optional-walkthroughs
 {"hand-end" (+ common
                #("ask lise about measuring"
                  "ask sami about remembering"
                  "ask lise what she saw"
                  "what did i predict"
                  "what does lise think")
                hand-route)
  "board-end" (+ common
                 #("ask lise about measuring"
                   "ask sami about remembering"
                   "ask lise what she saw"
                   "what did sami say about the hook"
                   "what is the plan")
                 board-route)})
