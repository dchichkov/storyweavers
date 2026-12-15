"A boat reaches the far end outside Mirror Embroidery Shop."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      key (v.fact "mirror-embroidery-shop-kit-bench-key")
      shop (v.fact "mirror-embroidery-shop")
      dock (v.fact "dock-leaf")
      turn (v.fact "mirror-turn")
      bryn (v.fact "bryn-lake")
      nell (v.fact "nell-lake"))

(assert (= (key.one "owner") shop.id))
(assert (and (= (key.attribute "base") "steel")
             (key.allowed? "shift" bryn.id)))
(assert (= (get shop.fields "access") "staff"))
(assert (and (= (get nell.fields "pronouns") "she")
             (= (get bryn.fields "pronouns") "they")
             (in bryn.id (nell.targets "parent"))))
(assert (and (= (dock.attribute "access") "open")
             (in turn.id (dock.targets "joins"))))

(setv entry-room dock.id
      anchor-facts #("mirror-embroidery-shop-kit-bench-key"
                     "mirror-embroidery-shop"
                     "dock-leaf"
                     "mirror-turn"
                     "bryn-lake"
                     "nell-lake")
      bench "local-boat-folding-bench"
      tray "local-boat-water-tray"
      near "local-boat-near-end"
      middle "local-boat-middle"
      far "local-boat-far-end"
      boat "local-boat-paper-boat"
      red "local-boat-red-end"
      cloth "local-boat-key-cloth"
      mat "local-boat-dry-mat"
      mark "local-boat-course-mark")

(defn boat-place [w]
  (at-item w boat))

(defn key-place [w]
  (at-item w key.id))

(defn boat-plan [w]
  (cond
    (in "lower-choice" w.story)
      "Nell chose to lower the bench. Turning the tray was not her choice."
    (in "turn-choice" w.story)
      "Nell chose to turn the tray. Lowering the bench was not her choice."
    (in "compare-plans" w.story)
      "Nell has heard both plans and has not chosen one yet."
    True
      "Nell has not chosen a plan for reaching the boat."))

(defn bench-state [w]
  (if (in "lower-bench" w.story)
    "Bryn lowered the folding bench. The tray is still on it."
    "The folding bench is still at the height at which Nell began."))

(defn nell-ability [w]
  (cond
    (in "sail-middle" w.story)
      "Nell pushed the boat to the middle herself and stopped it there."
    (in "park-boat" w.story)
      "Nell slid the boat back and lifted it onto the dry mat herself."
    (in "slide-back" w.story)
      "Nell has slid the boat back to the near end herself."
    (in "try-reach" w.story)
      "Nell pushed the boat herself, but could not reach it at the far end."
    (in "launch-boat" w.story)
      "Nell pushed the boat herself. It traveled to the far end."
    True
      "Nell has not tried the boat yet."))

(defn red-place [w]
  (at-item w red))

(defn course-state [w]
  (if (in "mark-course" w.story)
    "The chalk mark is on the bench beside the middle of the tray."
    "There is no chalk mark beside the tray yet."))

(setv story-type
  (connected-story
    "Nell and the Far End of the Boat"
    dock.id
    "A little paper boat darts across a tray of water outside Mirror Embroidery Shop. It stops at the far end, just as Nell reaches for it—then Bryn catches the tray before it can slide. Nell laughs, but she wants the next turn to be hers. A folding kit bench stands on the paving; Bryn has brought it and the tray outside for this short game."
    "Find out what Nell can do, then help her choose a way to play her next turn."
    {"mat-end" #("boat-on-mat" "The boat rests on Nell's dry mat, and the lowered bench is beside her.")
     "water-end" #("boat-in-water" "The boat floats in the middle of the turned tray, beside Nell's chalk mark.")}
    #(
      (Beat "invite-play" "invite-play" nell.id
        "Nell puts a finger beside her little paper boat. ‘Watch this. I can make it go without a hand on it all the way.’ Bryn steadies the folding bench with one hand and smiles at her. The tray is shallow, with a red end and a plain end. The boat is at the end nearest Nell, ready for another push."
        "Nell is ready to show her game."
        :pattern "invite ?thing to play")

      (Beat "launch-boat" "launch-boat" nell.id
        "Nell gives the boat a quick push. It glides across the water, taps the red end and stays there. ‘Oh!’ she says. ‘That was too much.’ Bryn had thought it would stop in the middle; they catch the tray as the water rocks against its sides. The boat has gone farther than either of them meant, but Nell made it move without help."
        "Nell pushed the boat to the far end."
        :after #("invite-play")
        :reveal #(#(boat far))
        :pattern "watch ?thing launch the boat")

      (Beat "try-reach" "try-reach" nell.id
        "Nell stretches over the tray, standing on her toes. Her fingertip makes a small ring in the water, but the boat is still beyond it. She tries from the side too, then puts both feet flat. ‘I can't get it that way,’ she says. Bryn starts to reach across for her, but Nell shakes her head. ‘I want another turn myself.’"
        "Nell tried to reach the boat and could not."
        :after #("launch-boat")
        :pattern "ask ?thing to reach the boat")

      (Beat "suggest-key" "suggest-key" bryn.id
        "You suggest that Bryn might hook the boat back with the bench key. Bryn closes their hand around the small key. ‘I'd rather not use it in the water. It is for adjusting the kit bench.’ They look at Nell. ‘We could change the bench or turn the tray instead.’ Nell watches the red end, thinking about where it might go."
        "Bryn declined to use the key as a hook."
        :after #("try-reach")
        :pattern "suggest the key to ?thing")

      (Beat "compare-plans" "compare-plans" nell.id
        "Nell points first at the bench and then at the tray. Bryn explains that they can use the key to lower the folding bench, so Nell can reach farther over the water. Or you can turn the tray, bringing its red end toward her. ‘Then I can push it again,’ Nell says. She wants to choose, rather than have someone reach in for her."
        "Nell heard two ways to bring the boat within reach."
        :after #("suggest-key")
        :pattern "compare the two plans with ?thing")

      (Beat "lower-choice" "lower-choice" nell.id
        "‘The bench,’ Nell says. She holds her hands apart to show how much lower she wants it. Bryn offers to make the adjustment with the key; Nell wants to try reaching only after they have finished. The boat stays at the red end of the tray while you make room beside the bench. Choosing the lower bench has not moved it yet."
        "Nell chose to have the bench lowered."
        :after #("compare-plans")
        :group "boat-plan"
        :pattern "choose the lower bench with ?thing")

      (Beat "lower-bench" "lower-bench" bryn.id
        "Bryn supports the tray, fits the small steel key to the folding bench and lowers the top a little. The water rocks, but the boat remains at the red end. They set the key on a dry cloth at the side of the bench. ‘Try now, Nell,’ they say, taking their hands away from the boat. The bench is lower than it was."
        "Bryn lowered the bench and set the key on the cloth."
        :after #("lower-choice")
        :reveal #(#(key.id cloth))
        :pattern "ask ?thing to lower the bench")

      (Beat "slide-back" "slide-back" nell.id
        "Nell reaches over the lower edge. This time her finger touches the boat. She draws it slowly across the water, stopping once when it begins to turn. ‘I have it!’ she says, and brings it right to the near end. Bryn keeps their hands at their sides. A drop hangs from Nell's fingertip before falling back into the tray."
        "Nell slid the boat from the far end to the near end."
        :after #("lower-bench")
        :reveal #(#(boat near))
        :pattern "ask ?thing to slide the boat back")

      (Beat "park-boat" "park-boat" nell.id
        "Nell lifts the boat by its folded sides and sets it on the dry mat beside the tray. She presses one corner gently against the mat. ‘It can rest while I think of a new trip,’ she says. Bryn sees a wet line on her finger and offers the edge of their sleeve. Nell wipes her finger there and studies the paper boat."
        "Nell moved the boat from the water to the dry mat."
        :after #("slide-back")
        :reveal #(#(boat mat))
        :pattern "ask ?thing to park the boat")

      (Beat "mat-end" "finish-mat" nell.id
        "Nell makes a little harbor with her hands around the mat, without touching the boat again. ‘Next time it can go to the other end and come back,’ she says. Bryn smiles. ‘You found a way to bring it back today.’ The boat rests in the open on the mat, and the key lies on its cloth beside the lowered tray."
        "Nell left the boat on the dry mat."
        :after #("park-boat")
        :pattern "finish the harbour game with ?thing")

      (Beat "turn-choice" "turn-choice" nell.id
        "‘Turn it,’ Nell says. ‘I want the red end here.’ She points to the edge nearest her, and you agree to turn the tray while Bryn holds the bench steady. Nell keeps her hands clear for the moment. The boat is still at the far end; it will not come closer until the tray is actually turned."
        "Nell chose to turn the tray."
        :after #("compare-plans")
        :group "boat-plan"
        :pattern "choose the turning tray with ?thing")

      (Beat "turn-tray" "turn-tray" bryn.id
        "You take the sides of the tray and turn it slowly while Bryn steadies the bench. Water laps against the edge. The red end, with the boat still beside it, comes around to Nell. ‘There it is!’ she says. The plain end is now farther from her. Bryn keeps the key in their hand; the bench has not been lowered."
        "The turned tray brought the red end and boat near Nell."
        :after #("turn-choice")
        :reveal #(#(red near) #(boat near))
        :pattern "turn the water tray with ?thing")

      (Beat "mark-course" "mark-course" nell.id
        "Nell points halfway along the tray. ‘Can I stop it there?’ You make a small chalk mark on the bench beside that place, where she can see it without putting chalk in the water. Bryn holds the bench while you mark. Nell brings her finger close to the boat, then waits until you have moved your hand away."
        "The visitor marked the middle beside the tray."
        :after #("turn-tray")
        :reveal #(#(mark bench))
        :pattern "mark the middle with ?thing")

      (Beat "sail-middle" "sail-middle" nell.id
        "Nell nudges the boat more gently this time. It turns a little, then glides toward the chalk mark. She touches the water just ahead of it, and the boat slows beside the mark. ‘Middle!’ she says. Bryn laughs with her. She has made the boat move and stop without either of you taking it from the water."
        "Nell sailed the boat from the near end to the middle."
        :after #("mark-course")
        :reveal #(#(boat middle))
        :pattern "ask ?thing to sail to the middle")

      (Beat "water-end" "finish-water" nell.id
        "Nell bends to see the boat beside the chalk mark. ‘That's its stop,’ she says, keeping her finger above the water. Bryn lets go of the bench and looks from the mark to the boat. The red end of the tray is nearest Nell now, and the boat floats in the middle. Nell watches a little ring grow and disappear."
        "Nell left the boat floating at the middle."
        :after #("sail-middle")
        :pattern "finish the middle game with ?thing")

      (Beat "launch-memory" "recall-launch" nell.id
        "‘It went fast because I pushed it fast,’ Nell says. She shows you the quick movement in the air, keeping her finger away from the tray. ‘I thought it would stop sooner.’ Bryn nods. They had thought so too, before the boat reached the red end. Nell makes a much smaller movement in the air and smiles at the difference."
        "Nell described her first push."
        :after #("launch-boat")
        :pattern "ask ?thing about the first push")

      (Beat "reach-memory" "recall-reach" nell.id
        "Nell holds out one arm and looks along it. ‘My finger went in, but it didn't touch the boat,’ she says of her first try. She spreads the fingers of her other hand. ‘I wanted to do it, not just watch.’ Bryn listens without finishing the sentence for her. Nell drops her arms and looks back at the little tray."
        "Nell described her first reach."
        :after #("try-reach")
        :pattern "ask ?thing about the first reach")

      (Beat "key-detail" "describe-key" bryn.id
        "‘The key is small and plain,’ Bryn says. ‘It's steel, and it fits the adjustment on the kit bench. I can move it when I need it.’ They rub a thumb against a fingertip as if turning the key. ‘A hook might have caught the paper, but I didn't want to use this one for that.’ Nell says, ‘It might have made a hole.’"
        "Bryn explained the bench key and their objection."
        :after #("suggest-key")
        :pattern "ask ?thing about the bench key")

      (Beat "bench-detail" "describe-bench" bryn.id
        "Bryn taps one side of the folding bench. ‘This one can be adjusted with the key,’ they say. ‘The tray is light enough for me to support while I do it.’ Nell puts a hand beside the dry mat and measures the space with her fingers. Bryn waits while she does it, then asks what she thinks would give her a better reach."
        "Bryn described the folding bench."
        :after #("compare-plans")
        :pattern "ask ?thing about the folding bench")

      (Beat "boat-detail" "describe-boat" nell.id
        "‘It's paper,’ Nell says. ‘I folded the sides up with Bryn. The red end of the tray is where it went on my first push.’ She makes a narrow shape with both hands. ‘It can be a little boat or a big boat. Today it's big enough for me.’ Bryn asks who is aboard. ‘Me,’ Nell says, ‘and a biscuit.’"
        "Nell described her paper boat."
        :after #("launch-boat")
        :pattern "ask ?thing about the paper boat")

      (Beat "bryn-memory" "recall-surprise" bryn.id
        "‘I thought the first push would take it only halfway,’ Bryn says. ‘I was wrong. I nearly reached in before Nell told me she wanted to try.’ They glance at her and add, ‘I'm glad she said it.’ Nell makes her quick push again in the air. Bryn moves a finger along beside hers, then stops short and laughs at their own guess."
        "Bryn remembered their mistaken guess."
        :after #("try-reach")
        :pattern "ask ?thing what surprised them")
     )
    :rooms [dock.id turn.id shop.id]
    :closed [shop.id]
    :cast {bryn.id dock.id nell.id dock.id}
    :props {key.id bryn.id
            bench dock.id
            tray bench
            near tray
            middle tray
            far tray
            boat near
            red far
            cloth bench
            mat bench
            mark None}
    :local {bench (Entity "feature" "the folding bench" #("bench" "kit bench")
                    "A folding kit bench with room for a shallow tray and a dry mat.")
            tray (Entity "feature" "the water tray" #("tray")
                   "A shallow tray of water, with one red end and one plain end.")
            near (Entity "feature" "the near end" #("near end")
                   "The end of the water nearest Nell.")
            middle (Entity "feature" "the middle of the tray" #("middle")
                     "The water halfway between the ends of the tray.")
            far (Entity "feature" "the far end" #("far end")
                  "The end of the water most distant from Nell.")
            boat (Entity "feature" "the paper boat" #("boat")
                   "A little boat with folded paper sides.")
            red (Entity "feature" "the red end" #("red end")
                  "The red end of the water tray.")
            cloth (Entity "feature" "the key cloth" #("cloth")
                    "A small dry cloth at the side of the bench.")
            mat (Entity "feature" "the dry mat" #("mat")
                  "A small mat beside the tray.")
            mark (Entity "feature" "the chalk mark" #("chalk mark" "mark")
                   "A small chalk mark beside the middle of the tray.")}
    :fixtures [key.id bench tray near middle far boat red cloth mat mark]
    :open-holders {bench "on" tray "in" near "on" middle "on" far "on"
                   cloth "on" mat "on"}
    :aliases {bryn.id #("bryn")
              nell.id #("nell")
              key.id #("bench key" "key")}
    :answers {"where is the boat" boat-place
              "where is the bench key" key-place
              "what did nell choose" boat-plan
              "what can nell do" nell-ability
              "how high is the bench" bench-state
              "where is the red end" red-place
              "is there a course mark" course-state}
    :village v))

(setv common
  #("invite nell to play"
    "where is the boat"
    "watch nell launch the boat"
    "where is the boat"
    "ask nell to reach the boat"
    "suggest the key to bryn"
    "compare the two plans with nell"))

(setv lower-route
  #("choose the lower bench with nell"
    "where is the bench key"
    "how high is the bench"
    "ask bryn to lower the bench"
    "where is the bench key"
    "how high is the bench"
    "where is the boat"
    "ask nell to slide the boat back"
    "where is the boat"
    "ask nell to park the boat"
    "where is the boat"
    "finish the harbour game with nell"))

(setv turn-route
  #("choose the turning tray with nell"
    "where is the boat"
    "where is the red end"
    "turn the water tray with bryn"
    "where is the boat"
    "where is the red end"
    "is there a course mark"
    "mark the middle with nell"
    "is there a course mark"
    "where is the boat"
    "ask nell to sail to the middle"
    "where is the boat"
    "finish the middle game with nell"))

(setv extra
  #("ask nell about the first push"
    "ask nell about the first reach"
    "ask bryn about the bench key"
    "ask bryn about the folding bench"
    "ask nell about the paper boat"
    "ask bryn what surprised them"
    "go to mirror turn"
    "go to dock leaf"))

(setv walkthroughs
  {"mat-end" (+ common lower-route)
   "water-end" (+ common turn-route)})

(setv optional-walkthroughs
  {"mat-end" (+ common extra lower-route)
   "water-end" (+ common extra turn-route)})
