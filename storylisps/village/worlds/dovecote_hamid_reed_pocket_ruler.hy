"An uncertain ruler and a scrap of paper on Dove Street."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ruler (v.fact "hamid-reed-pocket-ruler")
      hamid (v.fact "hamid-reed")
      nell (v.fact "nell-reed")
      jo (v.fact "jo-reed")
      home (v.fact "dovecote-21-dove-street")
      street (v.fact "dove-street")
      spinney (v.fact "church-spinney")
      tray "flying-fold-tray"
      patch "flying-fold-patch"
      paper "flying-fold-paper")

(assert (and (= (ruler.one "owner") hamid.id)
             (ruler.allowed? "shift" hamid.id)))
(assert (and (= (ruler.attribute "base") "wood")
             (= (ruler.attribute "mark") "none")
             (= (ruler.attribute "face") "plain")))
(assert (and (= (get hamid.fields "pronouns") "he")
             (= (get nell.fields "pronouns") "she")
             (= (get jo.fields "pronouns") "they")))
(assert (= (get home.fields "access") "family"))
(assert (in spinney.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("hamid-reed-pocket-ruler" "hamid-reed" "nell-reed"
                     "jo-reed" "dovecote-21-dove-street" "dove-street"
                     "church-spinney"))

(defn ruler-place [w]
  (at-item w ruler.id))

(defn paper-state [w]
  (cond
    (in "paper-away" w.story)
      (if (in "read-paper" w.story)
        "The paper blew away. You saw a pencil oval and two short lines on it, but no name."
        "The paper blew away before you read it. You don't know what was on it.")
    (in "steady-tray" w.story)
      (if (in "read-paper" w.story)
        "The paper is on the tray. You saw a pencil oval and two short lines, but no name."
        "The paper is open to view on the tray. You haven't read it.")
    True
      "A corner of paper shows under the ruler on the tray; its face is hidden."))

(defn claim-state [w]
  (cond
    (in "test-ruler" w.story)
      "Nell's first guess was that the ruler was hers. Hamid knows he owns a similar one. The plain face and rounded edge haven't settled which ruler they are looking at."
    (and (in "nell-claim" w.story) (in "hamid-claim" w.story))
      "Nell thinks the ruler may be one she borrowed. Hamid owns a similar ruler and is not sure whether this is it."
    (in "nell-claim" w.story)
      "Nell thinks the ruler may be one she borrowed. You haven't yet heard Hamid's account."
    True
      "Nell has just called the ruler hers. You haven't asked what she means."))

(defn plan-state [w]
  (cond
    (in "hand-finish" w.story)
      "Hamid holds the ruler while Nell goes with him."
    (in "tray-finish" w.story)
      "The ruler is on the tray, with Nell and Jo staying nearby."
    (in "hand-turn" w.story)
      "Hamid holds the ruler; he has turned it in his hand."
    (in "hand-lift" w.story)
      "Hamid has picked up the ruler. He hasn't yet turned it over."
    (in "tray-wait" w.story)
      "The ruler is on the tray, and Nell has agreed to wait beside it."
    (in "tray-place" w.story)
      "The ruler is on the tray. Nell hasn't yet agreed to wait beside it."
    (in "choose-hand" w.story)
      "The plan is for Hamid to hold the ruler. It is still on the patch."
    (in "choose-tray" w.story)
      "The plan is to leave the ruler in view on the tray. It is still on the patch."
    (in "compare-plans" w.story)
      "Hamid and Nell are thinking about his hand or the tray. The ruler is still on the patch."
    True
      "No plan for the ruler has been chosen."))

(defn test-state [w]
  (cond
    (in "test-ruler" w.story)
      "The face and back are plain, and the edge is rounded. Those details fit Hamid's memory but could fit another ruler too."
    True
      "The face and back haven't yet been compared with the two accounts."))

(defn witness-state [w]
  (if (in "jo-witness" w.story)
    "Jo saw the ruler on the tray before it tipped. They didn't see who put it there."
    "You haven't asked Jo what they saw before the tray tipped."))

(setv story-type
  (connected-story
    "The Gray Ruler and the Flying Fold"
    street.id
    "A gray ruler slides across a tray on Dove Street and catches on its raised edge. A corner of paper shows beneath it. Nell reaches out. ‘That's mine,’ she says. Hamid stops her with a soft ‘Wait.’ Jo holds the tilting tray against the breeze, looking from one of them to the other. The pavement is dry, but the paper is beginning to lift."
    "Help the three of them test the claim and decide where the ruler should rest."
    {"hand-finish" #("ruler-in-hamids-hand"
                     "Hamid and Nell set off together, with the ruler in his hand.")
     "tray-finish" #("ruler-on-the-tray"
                     "The ruler stays in view on the tray, with Nell and Jo beside it.")}
    #(
      (Beat "nell-claim" "hear-nell" nell.id
        "‘I borrowed a gray ruler and meant to return it,’ Nell says. ‘When I saw that one, I thought I'd found it.’ She lets her hand fall without touching it. Hamid has gone very still. Jo keeps the tray level as the paper corner gives a little flick in the breeze. Nell looks at Hamid. ‘You have one like it too, don't you?’"
        "Nell explained why she first thought the ruler was hers."
        :pattern "ask ?thing about the ruler")

      (Beat "steady-tray" "steady-tray" jo.id
        "You catch the rim of the tray while Jo braces the other side. Hamid lifts the ruler clear of the paper and lays it on a dry patch of pavement beside you. The paper opens on the tray, showing a pencil shape. ‘Quick,’ Jo says, holding the rim with both hands. ‘I can't hold the paper as well.’ The breeze moves its edge."
        "Hamid moved the ruler to the patch, leaving the paper visible."
        :after #("nell-claim")
        :reveal #(#(ruler.id patch))
        :pattern "steady the tray with ?thing")

      (Beat "read-paper" "read-paper" paper
        "You bend close before the paper can fold again. There is a pencil oval with two short lines beside it. The oval could be a tracing of a rounded end, but there is no name and no writing to say whose ruler made it. Jo leans over your shoulder. ‘I thought it was a label,’ they say. ‘It's not much of one.’"
        "You saw the pencil oval and lines before the paper blew away."
        :after #("steady-tray")
        :pattern "study ?thing before it blows")

      (Beat "paper-away" "catch-paper" jo.id
        "Jo tries to catch the paper by one corner. Their fingers press the corner down, but the other edge lifts; the sheet folds over their hand and blows away across the street. Jo makes a grab at the air in surprise and misses. ‘I thought that would hold it,’ they say. The ruler stays where Hamid laid it, away from the moving paper."
        "Jo's attempt to catch the paper failed and it blew away."
        :after #("steady-tray")
        :reveal #(#(paper None))
        :pattern "catch the paper with ?thing")

      (Beat "hamid-claim" "hear-hamid" hamid.id
        "Hamid pushes his glasses up with one finger. ‘I have a wooden pocket ruler. Gray, plain, rounded at the end. I usually keep it on a hook at home.’ He looks at the one on the pavement, then at Nell. ‘That sounds like it, but I didn't see it come out. I don't want to say I did just because I want it back.’"
        "Hamid described his ruler without claiming to have seen this one fall."
        :after #("nell-claim")
        :pattern "ask ?thing what he remembers")

      (Beat "test-ruler" "test-ruler" hamid.id
        "You ask Hamid to turn the ruler so you can compare both sides with what he remembers. He turns it on the patch: the face and back are plain, and the edge is rounded. Nell crouches for a closer view. ‘I was too quick,’ she says. ‘Gray isn't a name.’ Hamid agrees the shape fits his memory, but not his alone."
        "The plain sides and rounded edge matched Hamid's account but did not prove identity."
        :after #("paper-away" "hamid-claim")
        :pattern "compare both sides with ?thing")

      (Beat "jo-witness" "hear-jo" jo.id
        "Jo points to the tray. ‘I saw the ruler there before it started to slide. I didn't see anyone put it there.’ They press their palms together, as if holding the tray again. ‘I nearly said Hamid brought it out, because his bag was nearby. But I didn't actually see that.’ Hamid gives them a quick smile and waits for Nell."
        "Jo separated what they saw from what they nearly assumed."
        :after #("paper-away")
        :pattern "ask ?thing what they saw")

      (Beat "compare-plans" "compare-plans" jo.id
        "Jo points first to Hamid's open hand, then to the empty part of the tray. ‘It could go with him, or stay here where we can all see it.’ Nell wants time to remember where she borrowed her ruler. Hamid would rather not leave a useful thing on the pavement. Neither reaches for it. The ruler remains on the dry patch."
        "Jo offered Hamid's hand and the tray as different places for the ruler."
        :after #("test-ruler")
        :pattern "compare the choices with ?thing")

      (Beat "choose-hand" "choose-hand" hamid.id
        "You suggest that Hamid hold the ruler while he and Nell talk on the way. He nods. Nell agrees to go with him; she would rather keep asking than leave with the wrong ruler herself. Hamid bends a little, ready to pick it up, but waits for you to move back from the patch. The ruler has not moved yet."
        "Hamid and Nell chose his hand; the ruler remained on the patch."
        :after #("compare-plans")
        :group "ruler-choice"
        :pattern "suggest the hand to ?thing")

      (Beat "hand-lift" "lift-ruler" hamid.id
        "You give Hamid room. He picks the ruler up from the patch and holds it flat in his hand, the gray side against his palm. Nell watches without reaching across him. ‘I can still ask about it,’ she says. ‘Of course,’ he replies. The dry patch is bare now. Hamid keeps the ruler in his hand rather than putting it in a pocket."
        "Hamid lifted the ruler from the patch into his hand."
        :after #("choose-hand")
        :reveal #(#(ruler.id hamid.id))
        :pattern "make room for ?thing to lift it")

      (Beat "hand-turn" "turn-ruler" hamid.id
        "Hamid turns his hand so Nell can see the back once more. The plain gray surface catches the soft light; neither finds a name on it. ‘I wish I'd asked when I borrowed the other one,’ Nell says. Hamid smiles. ‘We can ask now.’ He closes his fingers around the ruler again, and Jo steps back from the tray."
        "Hamid showed Nell the back while keeping hold of the ruler."
        :after #("hand-lift")
        :pattern "ask ?thing to turn it")

      (Beat "hand-finish" "finish-hand" hamid.id
        "Nell falls into step beside Hamid, still trying to remember where she borrowed the other ruler. He holds the gray one in his hand so she can point out any detail she recalls. Jo sets the empty tray upright and calls after them, ‘Ask me if you need me.’ Hamid raises his free hand, and Nell laughs at a name she has just remembered."
        "Hamid carried the ruler in his hand while Nell went with him."
        :after #("hand-turn")
        :pattern "walk with the ruler beside ?thing")

      (Beat "choose-tray" "choose-tray" nell.id
        "You suggest the tray, where the ruler can stay in view while Nell thinks. She likes that better than either of them walking away with a guess. Hamid agrees to move it there himself, and Jo offers to stay beside the tray. For now the ruler is still on the patch. Nell points to the clear middle of the tray."
        "They chose the tray; the ruler remained on the patch."
        :after #("compare-plans")
        :group "ruler-choice"
        :pattern "suggest the tray to ?thing")

      (Beat "tray-place" "place-ruler" hamid.id
        "Hamid picks up the ruler and sets it in the middle of the tray. It lies flat, with both rounded ends visible against the wood. Jo steadies the rim until he has taken his hand away. ‘There,’ he says. ‘Now you can look without either of us holding it.’ The patch on the pavement is empty, and Nell comes closer to the tray."
        "Hamid moved the ruler from the patch onto the tray."
        :after #("choose-tray")
        :reveal #(#(ruler.id tray))
        :pattern "ask ?thing to set it on the tray")

      (Beat "tray-wait" "wait-tray" nell.id
        "Nell stands beside the tray with Jo. ‘I'll stay while I think,’ she says. ‘I don't want someone else to see it here and think it has been left here for good.’ Jo turns the tray a little so both of them can see the ruler without reaching over it. Hamid stays nearby. The ruler remains flat on the tray, not in anyone's hand."
        "Nell agreed to wait beside the visible ruler."
        :after #("tray-place")
        :pattern "ask ?thing to wait by the tray")

      (Beat "tray-finish" "finish-tray" jo.id
        "Jo holds the tray steady while Nell tries a name aloud, then shakes her head and tries another. Hamid waits with them. The ruler stays in the middle of the tray, where all three can see it. ‘I'll know who to ask in a minute,’ Nell says. Jo smiles. ‘Take two. I'm not in a hurry to catch any more paper.’"
        "The ruler remained visible on the tray while the three stayed nearby."
        :after #("tray-wait")
        :pattern "leave the ruler in view with ?thing")

      (Beat "nell-memory" "recall-nell" nell.id
        "Nell rubs her forehead. ‘I remember borrowing a ruler, and I remember it was gray. When this one slid, I put those two things together too fast.’ She gives a short laugh. ‘I can't even tell you yet where I borrowed it. That's the part I need to remember, not just the color.’ Her voice is quiet, but she meets your eyes."
        "Nell explained the gap in her first guess."
        :after #("nell-claim")
        :pattern "ask ?thing about her first guess")

      (Beat "jo-paper" "recall-paper" jo.id
        "‘I pinched one corner and left the rest free,’ Jo says, showing you with two fingers. ‘The breeze got under the other side.’ They look across the street, where the paper went out of sight. ‘I was trying to keep it here, not send it away.’ They hold their hands apart for a moment, then tuck them into their pockets."
        "Jo explained how the paper slipped from their fingers."
        :after #("paper-away")
        :pattern "ask ?thing about the flying paper")

      (Beat "hamid-hook" "hear-hook" hamid.id
        "Hamid describes the hook where he usually keeps his pocket ruler at home. ‘It's easy to reach when I need to measure something. If it isn't there, I notice the empty place before I remember where I last used it.’ He raises and lowers his shoulders a little. ‘That tells me where I like to keep mine. It doesn't tell me where this one came from today.’"
        "Hamid described his usual hook without treating it as proof about today's ruler."
        :after #("hamid-claim")
        :pattern "ask ?thing about the hook")

      (Beat "nell-measure" "hear-measure" nell.id
        "‘A plain ruler can be useful to more than one person,’ Nell says. ‘I use measurements for stems, and Hamid has his own work. I should have asked what he remembered before I reached out.’ She holds up two fingers a short distance apart. ‘A color can help you find a thing. It doesn't always tell you whose thing you've found.’"
        "Nell explained why a familiar color was not enough."
        :after #("test-ruler")
        :pattern "ask ?thing about measuring")

      (Beat "patch-detail" "read-patch" patch
        "You crouch by the dry patch. The paving is firm, with a pale line between two stones and a little grit caught in the line. It is close enough to the tray for everyone to see. Jo taps the edge of a stone with a boot. ‘That part of the street isn't wet, anyway,’ they say, and move their foot aside."
        "You looked closely at the dry patch beside the tray."
        :after #("steady-tray")
        :pattern "study the paving at ?thing")
      )
    :rooms [street.id spinney.id home.id]
    :closed [home.id]
    :cast {hamid.id street.id nell.id street.id jo.id street.id}
    :props {ruler.id tray tray street.id patch street.id paper tray}
    :local {tray (Entity "feature" "the shallow tray" #("tray")
                         "A shallow wooden tray with a raised rim.")
            patch (Entity "feature" "the dry patch" #("patch")
                          "A dry patch of paving beside the tray.")
            paper (Entity "feature" "the paper impression" #("paper" "impression")
                          "A pencil oval and two short lines appear on the paper. There is no name.")}
    :fixtures [ruler.id tray patch paper]
    :open-holders {tray "on" patch "on"}
    :holder-covers {tray ruler.id}
    :aliases {hamid.id #("hamid") nell.id #("nell") jo.id #("jo")
              ruler.id #("ruler" "pocket ruler")}
    :answers {"where is the ruler" ruler-place
              "what happened to the paper" paper-state
              "who claims the ruler" claim-state
              "what is the plan" plan-state
              "what did the test show" test-state
              "what did jo see" witness-state}
    :village v))

(setv opening-commands
  #("ask nell about the ruler"
    "where is the ruler"
    "what happened to the paper"
    "steady the tray with jo"
    "where is the ruler"
    "what happened to the paper"))

(setv common-tail
  #("catch the paper with jo"
    "what happened to the paper"
    "ask hamid what he remembers"
    "who claims the ruler"
    "compare both sides with hamid"
    "what did the test show"
    "compare the choices with jo"
    "what is the plan"))

(setv common (+ opening-commands common-tail))

(setv hand-route
  #("suggest the hand to hamid"
    "what is the plan"
    "where is the ruler"
    "make room for hamid to lift it"
    "where is the ruler"
    "what is the plan"
    "ask hamid to turn it"
    "walk with the ruler beside hamid"))

(setv tray-route
  #("suggest the tray to nell"
    "what is the plan"
    "where is the ruler"
    "ask hamid to set it on the tray"
    "where is the ruler"
    "what is the plan"
    "ask nell to wait by the tray"
    "leave the ruler in view with jo"))

(setv walkthroughs
  {"hand-finish" (+ common hand-route)
   "tray-finish" (+ common tray-route)})

(setv long-opening
  (+ opening-commands
     #("study the paper impression before it blows"
       "what happened to the paper")))

(setv long-tail
  #("ask jo what they saw"
    "what did jo see"
    "ask jo about the flying paper"
    "ask hamid about the hook"
    "ask nell about her first guess"
    "ask nell about measuring"
    "study the paving at the dry patch"))

(setv optional-walkthroughs
  {"hand-finish" (+ long-opening common-tail long-tail hand-route)
   "tray-finish" (+ long-opening common-tail long-tail tray-route)})
