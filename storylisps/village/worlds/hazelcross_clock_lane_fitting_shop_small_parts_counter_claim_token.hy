"Two calls and a wooden claim."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      token (v.fact "clock-lane-fitting-shop-small-parts-counter-claim-token")
      shop (v.fact "clock-lane-fitting-shop")
      counter (v.fact "clock-lane-fitting-shop-small-parts-counter")
      lane (v.fact "clock-lane")
      crescent (v.fact "hazel-crescent")
      rosa (v.fact "rosa-dale")
      femi (v.fact "femi-blake")
      inez (v.fact "inez-vega"))

(assert (= (token.attribute "base") "wood"))
(assert (= (token.one "owner") shop.id))
(assert (token.allowed? "lend" rosa.id))
(assert (and (= (get rosa.fields "pronouns") "she")
             (= (get femi.fields "pronouns") "he")
             (= (get inez.fields "pronouns") "she")))
(assert (and (= (counter.one "building") shop.id)
             (= (lane.attribute "access") "open")
             (in crescent.id (lane.targets "joins"))))

(setv entry-room lane.id
      anchor-facts #("clock-lane-fitting-shop-small-parts-counter-claim-token"
                     "clock-lane-fitting-shop"
                     "clock-lane-fitting-shop-small-parts-counter"
                     "clock-lane"
                     "rosa-dale"
                     "femi-blake"
                     "inez-vega")
      shelf "turn-claim-keeper-shelf"
      start "turn-claim-start-patch"
      line "turn-claim-line"
      far "turn-claim-far-patch"
      tray "turn-claim-tray"
      red "turn-claim-red-chip"
      blue "turn-claim-blue-chip")

(defn token-place [w]
  (if (in "lend-token" w.story)
    (at-item w token.id)
    "The shop's claim token is on the keeper's high shelf at the Small Parts Counter."))

(defn line-story [w]
  (cond
    (in "finish-crossing" w.story)
      "In the counter test, red touched the line first; blue crossed it first. Both counters have now crossed."
    (in "slide-blue" w.story)
      "In the counter test, red touched the line first; blue then crossed while red was still at the line."
    (in "slide-red" w.story)
      "In the counter test, red has reached the line. Blue has not moved yet."
    (in "trace-line" w.story)
      "Inez has shown where touching the line and getting across it differ."
    True
      "Femi called himself the winner, but Inez says reaching the line could mean two things."))

(defn chosen-rule [w]
  (cond
    (in "choose-call" w.story)
      "For this turn, the first person to call after touching the line wins."
    (in "choose-crossing" w.story)
      "For this turn, the first person with a whole foot across the line wins."
    True
      "They have not chosen which new rule to use for this turn."))

(defn winner [w]
  (cond
    (in "award-femi" w.story)
      "Femi won by the first-call rule, and Rosa passed him the claim token."
    (in "award-inez" w.story)
      "Inez won by the whole-foot rule, and Rosa passed her the claim token."
    (in "choose-call" w.story)
      "The first-call rule makes Femi the winner. Rosa has not passed him the token yet."
    (in "choose-crossing" w.story)
      "The whole-foot rule makes Inez the winner. Rosa has not passed her the token yet."
    True
      "No winner has been settled under a new rule yet."))

(defn call-story [w]
  (if (in "compare-calls" w.story)
    "Femi called first, when his foot touched the line. Inez called after her whole foot crossed."
    "They have not yet compared when the calls came."))

(setv story-type
  (connected-story
    "Rosa's Token at the Line" lane.id
    "‘I won!’ Femi calls. Inez stops with one foot beyond a chalk line and turns back. ‘You touched it,’ she says. ‘I got across it.’ On the pavement outside the fitting shop, Rosa looks from one neighbour to the other. A small game has suddenly become a very loud question."
    "Help the neighbors test the turn they disagree about, choose a clear rule and give the borrowed claim token to its winner."
    {"award-femi" #("first-call-winner" "Femi holds the borrowed token. He and Rosa will take it back to the shop after the game.")
     "award-inez" #("whole-foot-winner" "Inez holds the borrowed token. She and Rosa will take it back to the shop after the game.")}
    #(
      (Beat "hear-claim" "hear-claim" femi.id
        "Femi points at the chalk. ‘My shoe got there first. I called it, too.’ He smiles, then sees no smile on Inez's face. They had agreed that the first person to reach the line would win, but neither said whether a touch was enough. ‘I thought it was,’ he says, a little less loudly. Rosa offers them two small counters to show the turn again."
        "Femi claimed the turn before the meaning of reaching was clear."
        :pattern "hear the claim from ?thing")

      (Beat "trace-line" "trace-line" inez.id
        "Inez runs a finger beside the white line, not over it. ‘My whole foot went past here before his did. That's what I meant by reach.’ Femi looks at the narrow strip. ‘I stopped when my toe touched. I thought the turn was over.’ Inez nods. She wants the turn settled, not simply played again until somebody gets tired."
        "Inez showed the difference between touching and crossing."
        :after #("hear-claim") :pattern "trace the line with ?thing")

      (Beat "slide-red" "slide-red" femi.id
        "Femi slides the red counter from the start patch to the chalk line. Its edge touches the white but doesn't pass it. ‘That's my foot when I called,’ he says. ‘I stopped there because I thought I'd won.’ The counter makes a small scrape on the pavement. Inez watches its edge and says he has set it where she remembers."
        "Femi moved the red counter to the line."
        :after #("trace-line") :reveal #(#(red line))
        :pattern "slide the red chip with ?thing")

      (Beat "slide-blue" "slide-blue" inez.id
        "Inez slides the blue counter past the line and onto the far patch. Red is still touching the chalk. ‘I was still moving when he called,’ she says. ‘Then my foot was all the way over.’ Femi leans down to see the gap between blue and the white line. ‘Oh. I stopped before you got there, but you went farther.’"
        "Inez moved blue across while red remained at the line."
        :after #("slide-red") :reveal #(#(blue far))
        :pattern "slide the blue chip with ?thing")

      (Beat "finish-crossing" "finish-crossing" red
        "At Femi's nod, you slide the red counter across as well. It comes to rest beside blue, beyond the chalk. ‘That's where I put my foot after Inez spoke,’ he says. The two counters finish in the same place, but they didn't get there in the same order. Inez taps the pavement beside blue. ‘That is the bit I wanted you to see.’"
        "The visitor moved red across after blue."
        :after #("slide-blue") :reveal #(#(red far))
        :pattern "finish the crossing with ?thing")

      (Beat "compare-calls" "compare-calls" inez.id
        "‘You called as soon as you touched,’ Inez tells Femi. ‘I called after my foot was over.’ He agrees. His first shout was not a sign that his whole foot had crossed. Rosa gives a soft laugh. ‘Then the first call and the first whole foot point to different people as the winner.’ Femi's smile returns. ‘That's a much better puzzle than a shouting match.’"
        "They agreed Femi called first and Inez crossed first."
        :after #("finish-crossing") :pattern "compare the calls with ?thing")

      (Beat "lend-token" "lend-token" rosa.id
        "You ask Rosa whether the shop's claim token could mark the winner for this turn. She has permission to lend it. ‘For the game, yes. Then it goes back,’ she says. She goes into the fitting shop and returns with the small gray wooden token from the keeper's shelf. Its plain face catches little light. She keeps it in her own hand for now."
        "Rosa fetched the shop's token for a temporary loan."
        :after #("compare-calls") :reveal #(#(token.id rosa.id))
        :pattern "ask ?thing to lend the token")

      (Beat "set-token" "set-token" rosa.id
        "Rosa sets the token on a little tray beside the chalk, where both players can see it. It is not a prize to keep: she will pass it to the winner for the rest of the game, then take it back to the shop with that person. Femi bends to look at its plain oval face. ‘No arrow telling us which rule to pick,’ he says."
        "Rosa placed the borrowed token on the tray."
        :after #("lend-token") :reveal #(#(token.id tray))
        :pattern "set the token by ?thing")

      (Beat "weigh-rules" "weigh-rules" femi.id
        "Femi holds his hands on either side of the chalk. ‘We could say the first call after touching wins. That would be me. Or we could say the first whole foot across wins. That would be Inez.’ Inez agrees that both are clear. Rosa asks you to choose one for this turn; the players will use it instead of their unclear old wording."
        "The players offered two clear rules with a different winner for each."
        :after #("set-token") :pattern "weigh the rules with ?thing")

      (Beat "choose-call" "choose-call" femi.id
        "You choose the first call after a touch. Femi lets out a quick breath. ‘Then my call counts,’ he says. Inez looks once more at the chips and nods: she remembers him calling while his toe was at the line. The token remains on the tray. Rosa hasn't handed it over; there is still a question about the call to settle aloud."
        "The visitor chose the first-call rule; the token stayed on the tray."
        :after #("weigh-rules") :group "turn-rule"
        :pattern "choose the first call with ?thing")

      (Beat "call-detail" "call-detail" femi.id
        "‘I did touch before I called,’ Femi says, pointing to the line rather than moving a counter. ‘I didn't just shout from the start.’ Inez agrees. She heard him at the chalk, before her own call. He admits that his first claim was too quick under their old words. ‘I was right about my call, not about what we'd agreed.’"
        "Femi showed that his first call followed a touch."
        :after #("choose-call") :pattern "settle the first call with ?thing")

      (Beat "call-accept" "call-accept" inez.id
        "Inez gives the tray a little room. ‘I wanted the whole foot to count, but you chose the call, and Femi made the first one after touching. Give it to him.’ Her voice is quiet, though her words are firm. Femi thanks her. The blue counter is still across the line, and she leaves it there as a reminder of what happened."
        "Inez accepted Femi as winner under the chosen call rule."
        :after #("call-detail") :pattern "accept the call result with ?thing")

      (Beat "award-femi" "award-femi" rosa.id
        "Rosa lifts the wooden token from the tray and passes it to Femi. He closes his fingers around the small token, then opens his hand to show Inez its unmarked face. ‘A very great prize,’ he says. Inez laughs. ‘Don't lose it before we get to the shop.’ Rosa stays beside him; the loan lasts only until they return it."
        "Rosa transferred the token from the tray to Femi."
        :after #("call-accept") :reveal #(#(token.id femi.id))
        :pattern "award the token to femi with ?thing")

      (Beat "choose-crossing" "choose-crossing" inez.id
        "You choose the first whole foot across. Inez looks down at blue, then at Femi. ‘That makes it my turn,’ she says. He gives her a small bow. The token is still on the tray; the choice itself hasn't moved it. Rosa asks them to be sure about the order before she gives the shop's token to either player."
        "The visitor chose the whole-foot rule; the token stayed on the tray."
        :after #("weigh-rules") :group "turn-rule"
        :pattern "choose the whole foot with ?thing")

      (Beat "crossing-detail" "crossing-detail" inez.id
        "Inez points to the space beyond the chalk. ‘My foot was all the way here while his toe was still touching the line.’ Femi agrees; he had stopped at his call. She doesn't move either counter. ‘You called before me,’ she adds, ‘but that isn't the rule we just picked.’ Rosa turns the tray so its plain token faces them both."
        "Inez showed that her whole foot crossed first."
        :after #("choose-crossing") :pattern "settle the crossing order with ?thing")

      (Beat "crossing-accept" "crossing-accept" femi.id
        "Femi rubs a little chalk from his shoe. ‘I thought stopping at the line was enough. It wasn't, under this rule.’ He asks Rosa to give the token to Inez. ‘Next time, let's say which side of the line we mean before we start.’ Inez smiles. ‘And I won't wait until the end to ask what you mean by reach.’"
        "Femi accepted Inez as winner under the chosen crossing rule."
        :after #("crossing-detail") :pattern "accept the crossing result with ?thing")

      (Beat "award-inez" "award-inez" rosa.id
        "Rosa lifts the wooden token from the tray and passes it to Inez. Inez turns the oval token over in her hand. Both sides are plain. ‘I was hoping for a picture of a very fast foot,’ she says. Femi offers to walk with her and Rosa when they return it. For now she holds it, with a thumb resting on its smooth edge."
        "Rosa transferred the token from the tray to Inez."
        :after #("crossing-accept") :reveal #(#(token.id inez.id))
        :pattern "award the token to inez with ?thing")

      (Beat "token-history" "token-history" rosa.id
        "‘It belongs to the fitting shop,’ Rosa says. ‘At the Small Parts Counter it is used for a claim. I can lend it, and I asked that it come back after the game.’ She describes the high shelf where she found it, then smiles. ‘The wood is light, but I still wouldn't want to leave it out here overnight.’"
        "Rosa explained the owner, use and temporary loan of the token."
        :after #("lend-token") :pattern "ask ?thing about the wooden disc")

      (Beat "inez-memory" "inez-memory" inez.id
        "Inez holds her hand above the chalk. ‘When I crossed, Femi's foot was still at the line. I saw that before I turned to speak to him.’ She shows the order with two fingers in the air rather than touching the chips. ‘I didn't see what he meant by reaching, though. I only knew what I meant.’"
        "Inez separated what she saw from what she had assumed."
        :after #("slide-blue") :pattern "ask ?thing what she saw")

      (Beat "femi-memory" "femi-memory" femi.id
        "Femi gives a short laugh at himself. ‘I heard my own call and stopped looking at my foot. That's why I thought the turn was finished.’ He remembers Inez calling after him, but he agrees that her whole foot was across before his. ‘A loud call is easy to notice. It doesn't tell you where the other foot is.’"
        "Femi explained why his first claim was mistaken."
        :after #("compare-calls") :pattern "ask ?thing about his call")

      (Beat "tray-detail" "tray-detail" rosa.id
        "Rosa says she chose the tray so the small token would be easy for both players to see before the handover. ‘It has no mark to say who should get it. That's up to the rule you choose.’ She brushes a little chalk from the tray's edge. The fitting shop's token is for a claim, not for keeping as a game prize."
        "Rosa explained the tray and the plain face of the token."
        :after #("set-token") :pattern "ask ?thing about the tray")
     )
    :rooms [lane.id crescent.id]
    :cast {rosa.id lane.id femi.id lane.id inez.id lane.id}
    :props {token.id shelf
            shelf None
            start lane.id line lane.id far lane.id tray lane.id
            red start blue start}
    :local {shelf (Entity "feature" "the keeper shelf" #("keeper shelf")
                    "A high shelf at the Small Parts Counter, kept for the shop.")
            start (Entity "feature" "the start patch" #("start patch")
                    "A small patch of pavement used for the counter test.")
            line (Entity "feature" "the chalk line" #("line" "chalk line")
                   "A white line across the pavement.")
            far (Entity "feature" "the far patch" #("far patch")
                  "The pavement beyond the chalk line.")
            tray (Entity "feature" "the small tray" #("tray")
                   "A little tray beside the chalk.")
            red (Entity "feature" "the red chip" #("red chip")
                  "A red counter used to show Femi's foot.")
            blue (Entity "feature" "the blue chip" #("blue chip")
                   "A blue counter used to show Inez's foot.")}
    :fixtures [token.id shelf start line far tray red blue]
    :open-holders {start "on" line "on" far "on" tray "on"}
    :aliases {rosa.id #("rosa") femi.id #("femi") inez.id #("inez")
              token.id #("claim token" "token")}
    :answers {"where is the claim token" token-place
              "what happened at the line" line-story
              "which rule is chosen" chosen-rule
              "who wins" winner
              "what happened to the calls" call-story
              "where is the red chip" (fn [w] (at-item w red))
              "where is the blue chip" (fn [w] (at-item w blue))}
    :village v))

(setv common
  #("hear the claim from femi"
    "trace the line with inez"
    "where is the red chip"
    "slide the red chip with femi"
    "where is the red chip"
    "where is the blue chip"
    "slide the blue chip with inez"
    "where is the blue chip"
    "where is the red chip"
    "finish the crossing with red chip"
    "where is the red chip"
    "compare the calls with inez"
    "where is the claim token"
    "ask rosa to lend the token"
    "where is the claim token"
    "where is the claim token"
    "set the token by rosa"
    "where is the claim token"
    "weigh the rules with femi"))

(setv walkthroughs
  {"award-femi"
    (+ common #("choose the first call with femi"
                "settle the first call with femi"
                "accept the call result with inez"
                "where is the claim token"
                "award the token to femi with rosa"
                "where is the claim token"))
   "award-inez"
    (+ common #("choose the whole foot with inez"
                "settle the crossing order with inez"
                "accept the crossing result with femi"
                "where is the claim token"
                "award the token to inez with rosa"
                "where is the claim token"))})

(setv optional-walkthroughs
  {"award-femi"
    (+ common #("ask inez what she saw"
                "ask femi about his call"
                "ask rosa about the wooden disc"
                "ask rosa about the tray"
                "choose the first call with femi"
                "settle the first call with femi"
                "accept the call result with inez"
                "where is the claim token"
                "award the token to femi with rosa"
                "where is the claim token"))
   "award-inez"
    (+ common #("ask inez what she saw"
                "ask femi about his call"
                "ask rosa about the wooden disc"
                "ask rosa about the tray"
                "choose the whole foot with inez"
                "settle the crossing order with inez"
                "accept the crossing result with femi"
                "where is the claim token"
                "award the token to inez with rosa"
                "where is the claim token"))})
