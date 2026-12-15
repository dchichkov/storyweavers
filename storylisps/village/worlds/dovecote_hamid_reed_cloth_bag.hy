"An apple, a damp fold, and Hamid's cloth bag."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "hamid-reed-cloth-bag")
      hamid (v.fact "hamid-reed")
      jo (v.fact "jo-reed")
      home (v.fact "dovecote-21-dove-street")
      street (v.fact "dove-street")
      road (v.fact "church-spinney")
      apple "reed-apple-apple"
      curb "reed-apple-curb"
      paper "reed-apple-paper"
      corner "reed-apple-corner"
      crate "reed-apple-crate"
      board "reed-apple-board")

(assert (and (= (bag.one "owner") hamid.id)
             (= (bag.one "kept-at") home.id)
             (bag.allowed? "shift" hamid.id)))
(assert (and (= (bag.attribute "base") "cloth")
             (= (bag.attribute "dry") "yes")
             (= (get bag.fields "use") "shop")))
(assert (and (= (get hamid.fields "pronouns") "he")
             (= (get jo.fields "pronouns") "they")
             (in hamid.id (jo.targets "parent"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("hamid-reed-cloth-bag" "hamid-reed" "jo-reed"
                     "dovecote-21-dove-street" "dove-street" "church-spinney"))

(defn bag-place [w] (at-item w bag.id))
(defn apple-place [w] (at-item w apple))
(defn paper-place [w] (at-item w paper))

(defn wet-state [w]
  (cond
    (in "ask-about-tea" w.story)
      "Jo remembers a little tea reaching the paper. The turned fold showed a wet patch."
    (in "turn-paper" w.story)
      "The underside of the paper has a wet patch. Jo has not yet said how it got there."
    True
      "The paper's upper side looks dry. Nobody has turned it over yet."))

(defn hamid-plan [w]
  (cond
    (in "choose-board" w.story)
      "Hamid chose the board for the apple and the crate for his bag. The choice itself did not move either one."
    (in "choose-hand" w.story)
      "Hamid chose to keep his bag in hand while Jo holds the apple. The choice itself did not move the apple."
    (in "show-corner" w.story)
      "Hamid no longer wants to put the damp paper back in his cloth bag. He is ready to consider another way."
    (in "routine" w.story)
      "Hamid wanted to put the apple and its paper back in his bag, as he usually would."
    True
      "Hamid has not yet explained what he meant to do with the apple."))

(defn jo-memory [w]
  (cond
    (in "ask-about-tea" w.story)
      "Jo remembers their cup touching the paper before the apple fell. They did not see the wet underside then."
    (in "turn-paper" w.story)
      "Jo saw the dry side before the fall and can now see that the other side is wet."
    (in "jo-saw" w.story)
      "Jo saw the paper slip from the bag and the apple come out. They saw only the dry upper side of the paper."
    True
      "Jo has not yet described what they saw."))

(setv story-type
  (connected-story
    "Hamid and the Wet Side of the Paper"
    street.id
    "An apple rolls over the paving on Dove Street. Hamid has stopped with his green cloth bag in his hand; a sheet of paper lies behind the apple. Jo is beside him, pointing at the low curb. ‘It's going that way!’ they say. A small crate and a dry board stand nearby, where Jo set them down before the apple fell."
    "Catch the apple, find out what is on the other side of its paper, and help Hamid choose what to do next."
    {"hand-end" #("apple-in-jos-hand" "Jo holds the apple, and Hamid keeps his bag in his hand.")
     "board-end" #("apple-on-the-board" "The apple rests on the dry board, and Hamid's bag rests on the crate.")}
    #((Beat "signal-jo" "signal-jo" jo.id
        "You point toward the apple and call, ‘Jo, watch which way it goes!’ Jo turns quickly, following the little green shape with their eyes. It rolls slowly enough for you to reach it, but it is heading for the edge of the paving. Hamid keeps hold of his bag and steps clear. ‘I'll give you room,’ he says, in a soft voice."
        "Jo watched the path of the apple while Hamid made room."
        :pattern "signal ?thing to watch")

      (Beat "catch-apple" "catch-apple" apple
        "You put a hand in the path of the apple and stop it at the low curb. It rocks once against your palm. Jo lets out a breath and crouches nearby, without taking it. ‘I thought it would go all the way across,’ they say. The apple stays at the curb when you lift your hand. Hamid looks down at it, then at the paper."
        "The visitor stopped the apple at the curb."
        :after #("signal-jo") :reveal #(#(apple curb))
        :pattern "catch ?thing by the curb")

      (Beat "routine" "hear-routine" hamid.id
        "Hamid lifts the mouth of his bag a little. ‘I usually wrap an apple in that paper and carry it home in here,’ he says. ‘I tipped the bag to find it, and the whole parcel slipped out.’ He had meant to put the apple straight back after catching it. The small bag is still in his hand; he has not put anything back yet."
        "Hamid explained his usual way of carrying the apple."
        :after #("catch-apple") :pattern "hear the usual way from ?thing")

      (Beat "jo-saw" "hear-fall" jo.id
        "Jo makes a little falling movement with one hand. ‘The paper came out first, then the apple. I saw the side facing up, and it looked dry.’ They glance at Hamid. ‘I was ready to say it was fine, but I didn't see underneath.’ The paper lies where it fell. Jo leaves it for you to reach and watches your hand instead."
        "Jo described the fall and the side of the paper they saw."
        :after #("catch-apple") :pattern "hear about the fall from ?thing")

      (Beat "turn-paper" "turn-paper" paper
        "You lift the paper onto the little crate and turn it over. A darker patch spreads across one folded corner. Jo leans close. ‘Oh. That wasn't on the side I saw.’ The paper makes a soft sound as you open the fold; it is damp there, though the upper side had looked dry. The apple remains at the curb, clear of the paper."
        "The visitor moved and turned the paper, showing a damp corner."
        :after #("routine" "jo-saw")
        :reveal #(#(paper crate) #(corner paper))
        :pattern "turn ?thing on the crate")

      (Beat "ask-about-tea" "trace-tea" jo.id
        "Jo presses their lips together, then points to the patch. ‘My tea! I had my cup by the parcel before Dad put it in the bag. My sleeve caught the cup. I thought I'd only spilled onto the paving.’ They had seen the dry side afterward and made a quick guess. Now they can see the wet fold and know that guess was wrong."
        "Jo connected the damp fold to their earlier spill."
        :after #("turn-paper") :pattern "trace the wet patch with ?thing")

      (Beat "show-corner" "show-corner" hamid.id
        "You point out the dark fold. Hamid bends to see it, and Jo tells him about the cup. He touches the dry edge, not the patch. ‘I was going to wrap the apple just as it was,’ he says. ‘I'm glad you turned it. I don't want damp paper inside the cloth bag.’ He lets the bag stay in his hand while he thinks."
        "Hamid saw the damp fold and changed his plan."
        :after #("ask-about-tea") :pattern "show the wet fold to ?thing")

      (Beat "discuss-options" "weigh-options" hamid.id
        "Hamid looks from Jo to the dry board. ‘We could leave the apple there while the paper gets some air. Or Jo could hold it, and I could keep the bag with me.’ Jo says they would like a hand free before long, but can hold the apple for a short walk. The crate is still under the paper. Neither plan has been carried out."
        "Hamid and Jo considered two ways to keep the apple apart from the damp paper."
        :after #("show-corner") :pattern "weigh the two ways with ?thing")

      (Beat "choose-hand" "choose-hand" hamid.id
        "You suggest that Jo hold the apple for the short walk. Hamid looks at Jo rather than reaching for it. ‘Would you mind?’ Jo holds out an empty hand and says, ‘Not if you take the paper, Dad.’ Hamid agrees. He keeps his bag in his other hand. The apple is still at the curb and the paper is still on the crate."
        "Hamid chose the hand plan; nothing moved yet."
        :after #("discuss-options") :group "apple-plan"
        :pattern "choose the hand plan with ?thing")

      (Beat "hand-apple" "hand-apple" jo.id
        "You pick up the apple and place it in Jo's open hand. Their fingers close around it, and they lift it away from the curb. ‘It's got a little grit on this side,’ they say, turning it so Hamid can see. The apple is no longer on the paving. Jo holds it without putting it against the damp paper or the cloth bag."
        "The visitor transferred the apple from the curb to Jo."
        :after #("choose-hand") :reveal #(#(apple jo.id))
        :pattern "give the apple to ?thing")

      (Beat "hand-paper" "hand-paper" hamid.id
        "Hamid takes the paper from the crate by a dry edge and holds it away from his bag. The damp corner hangs open. ‘I can carry this for now,’ he says. Jo shows him the little bit of grit on the apple, and he gives a quick smile. ‘We'll wipe that before we eat it.’ His bag stays in his other hand."
        "Hamid took the paper from the crate and kept it apart from his bag."
        :after #("hand-apple") :reveal #(#(paper hamid.id))
        :pattern "offer the paper to ?thing")

      (Beat "hand-end" "finish-hand" jo.id
        "Jo takes a careful step with the apple in their hand, then waits for Hamid. ‘I can do the short way,’ they say, ‘but you'll have to open the door.’ Hamid laughs softly and lifts the hand holding the paper. ‘I may need a moment.’ There is room to walk together, and the crate is clear where the paper had been."
        "Jo and Hamid set off with the apple and paper held separately."
        :after #("hand-paper") :pattern "finish the hand plan with ?thing")

      (Beat "choose-board" "choose-board" hamid.id
        "You suggest using the board, so Jo won't need to hold the apple. Hamid studies the space beside the crate. ‘Yes. I'll put my bag on the crate once the paper is off it.’ Jo offers to hold the paper by a dry edge. They have not picked it up yet, and the apple remains at the curb. Hamid keeps hold of his bag."
        "Hamid chose the board plan; nothing moved yet."
        :after #("discuss-options") :group "apple-plan"
        :pattern "choose the board plan with ?thing")

      (Beat "board-paper" "board-paper" jo.id
        "Jo takes the paper from the crate by a dry edge and holds it open. A small breeze lifts the damp corner, and they move their hand so it won't fold shut again. ‘There,’ they say. ‘I can hold this while you use the board.’ The crate is clear. Hamid keeps the bag in his hand, and the apple is still at the curb."
        "Jo took the damp paper off the crate."
        :after #("choose-board") :reveal #(#(paper jo.id))
        :pattern "pass the paper to ?thing")

      (Beat "board-apple" "board-apple" apple
        "You lift the apple from the curb and set it on the dry board. It rolls a little along the grain and stops against the raised edge. Jo bends to check it, keeping the paper in their hand. ‘That's better than trying to hold both,’ they say. Hamid brings the crate closer with his foot; he has not yet set down his bag."
        "The visitor moved the apple from the curb to the board."
        :after #("board-paper") :reveal #(#(apple board))
        :pattern "settle ?thing on the board")

      (Beat "board-bag" "board-bag" hamid.id
        "Hamid lowers his green cloth bag onto the clear crate. He places it with the opening toward him, apart from the paper Jo is holding. The gray trim rests against the wood. ‘Now I can get a cloth from my pocket and wipe the apple,’ he says, feeling for it. The apple remains visible on the board, and Jo keeps the damp fold open."
        "Hamid placed his bag on the clear crate."
        :after #("board-apple") :reveal #(#(bag.id crate))
        :pattern "invite ?thing to set the bag on the crate")

      (Beat "board-end" "finish-board" hamid.id
        "Hamid finds his little cloth and holds it ready, but does not sweep the apple off the board. Jo turns the paper so the breeze reaches the damp fold. ‘I thought we'd be on our way by now,’ they say. ‘I don't mind stopping here.’ Hamid smiles. ‘Nor do I. I can see what I'm doing on that board.’"
        "Hamid prepared to wipe the apple while it rested on the board."
        :after #("board-bag") :pattern "finish the board plan with ?thing")

      (Beat "bag-detail" "hear-bag" hamid.id
        "Hamid rubs a thumb along the gray trim of his bag. ‘It's light, and it fits my hand. I keep it on a hook at home, ready for the shop.’ He smiles at the apple. ‘That doesn't mean everything I put near it is ready too.’ He tells you about the hook from outside; nobody needs to go into the house to see it."
        "Hamid described his bag and where he usually keeps it."
        :after #("routine") :pattern "hear about the cloth bag from ?thing")

      (Beat "fall-detail" "recall-fall" jo.id
        "Jo shows you the angle at which the paper slipped, with one palm tipped over the other. ‘I saw the apple come out, but I didn't catch it. I was on the wrong side of Dad.’ They smile. ‘You were quicker.’ They are describing that first moment, not claiming that the apple is still where it was when it fell."
        "Jo recalled their view of the fall."
        :after #("jo-saw") :pattern "recall the falling parcel with ?thing")

      (Beat "cup-detail" "recall-cup" jo.id
        "‘I heard the cup tap the parcel,’ Jo says, ‘but I was looking at my sleeve. I saw the tea on the paving and thought that was all.’ They rub a finger across the back of their other hand. ‘I didn't turn the paper then. Next time I can look before I tell Dad it seems dry.’ Their voice has gone quiet, but they meet Hamid's eye."
        "Jo recalled why they missed the tea on the paper."
        :after #("ask-about-tea") :pattern "recall the cup with ?thing")

      (Beat "board-detail" "hear-board" jo.id
        "Jo tells you why they brought the board. ‘I wanted a flat place to sort a few things before we went in. Dad brought the little crate out for me.’ They point to the raised edge. ‘An apple can roll along it, but not off that end.’ Jo gives the board a little tap. The wood makes a clear, short sound."
        "Jo explained the board's raised edge."
        :after #("discuss-options") :pattern "hear about the board from ?thing"))
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {hamid.id street.id jo.id street.id}
    :props {bag.id hamid.id
            apple street.id curb street.id paper street.id corner None
            crate street.id board street.id}
    :local {apple (Entity "feature" "the apple" #("apple")
                   "A small green apple.")
            curb (Entity "feature" "the low curb" #("curb")
                  "The low edge of the paving.")
            paper (Entity "feature" "the paper wrapping" #("paper" "wrapping")
                   "A sheet of paper with folded edges.")
            corner (Entity "feature" "the damp corner" #("corner" "wet fold")
                    "A darker patch on a fold of the paper.")
            crate (Entity "feature" "the little crate" #("crate")
                   "A small wooden crate with a flat top.")
            board (Entity "feature" "the dry board" #("board")
                   "A dry board with a raised edge at one end.")}
    :fixtures [bag.id apple curb paper corner crate board]
    :open-holders {curb "on" crate "on" board "on" paper "on"}
    :aliases {hamid.id #("hamid") jo.id #("jo") bag.id #("cloth bag" "bag")}
    :answers {"where is the cloth bag" bag-place
              "where is the apple" apple-place
              "where is the paper" paper-place
              "what is wet" wet-state
              "what did hamid decide" hamid-plan
              "what did jo see" jo-memory}
    :village v))

(setv common
  #("signal jo to watch"
    "where is the apple"
    "catch apple by the curb"
    "where is the apple"
    "hear the usual way from hamid"
    "hear about the fall from jo"
    "where is the paper"
    "what is wet"
    "turn paper on the crate"
    "where is the paper"
    "what is wet"
    "trace the wet patch with jo"
    "what is wet"
    "what did hamid decide"
    "show the wet fold to hamid"
    "what did hamid decide"
    "weigh the two ways with hamid"))

(setv hand-route
  #("where is the apple"
    "what did hamid decide"
    "choose the hand plan with hamid"
    "what did hamid decide"
    "where is the apple"
    "give the apple to jo"
    "where is the apple"
    "where is the paper"
    "offer the paper to hamid"
    "where is the paper"
    "finish the hand plan with jo"))

(setv board-route
  #("where is the apple"
    "what did hamid decide"
    "choose the board plan with hamid"
    "what did hamid decide"
    "where is the paper"
    "pass the paper to jo"
    "where is the paper"
    "where is the apple"
    "settle apple on the board"
    "where is the apple"
    "where is the cloth bag"
    "invite hamid to set the bag on the crate"
    "where is the cloth bag"
    "finish the board plan with hamid"))

(setv walkthroughs
  {"hand-end" (+ common hand-route)
   "board-end" (+ common board-route)})

(setv optional-walkthroughs
  {"hand-end"
    (+ common
       #("hear about the cloth bag from hamid"
         "recall the falling parcel with jo"
         "recall the cup with jo"
         "hear about the board from jo"
         "what did jo see"
         "go to church spinney"
         "go to dove street")
       hand-route)
   "board-end"
    (+ common
       #("hear about the cloth bag from hamid"
         "recall the falling parcel with jo"
         "recall the cup with jo"
         "hear about the board from jo"
         "what did jo see"
         "go to church spinney"
         "go to dove street")
       board-route)})
