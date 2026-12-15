"Enid returns a paper surprise on Well Steps."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "gorsewell-31-well-steps")
      street (v.fact "well-steps")
      enid (v.fact "enid-pike")
      jemal (v.fact "jemal-kade")
      lou (v.fact "lou-hart")
      patch "pike-surprise-patch"
      box "pike-surprise-box"
      tray "pike-surprise-tray"
      snail "pike-surprise-snail"
      card "pike-surprise-card")

(assert (= (get home.fields "access") "family"))
(assert (= (home.one "street") street.id))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get enid.fields "pronouns") "she")
             (= (get jemal.fields "pronouns") "he")
             (= (get lou.fields "pronouns") "they")))
(assert (and (in jemal.id (enid.targets "neighbor"))
             (in lou.id (enid.targets "neighbor"))
             (in "gorse-way" (street.targets "joins"))
             (in "haw-lane" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("gorsewell-31-well-steps" "well-steps" "enid-pike"
                     "jemal-kade" "lou-hart" "gorse-way" "haw-lane"))

(defn snail-place [w]
  (at-item w snail))

(defn card-place [w]
  (at-item w card))

(defn prediction [w]
  (cond
    (in "box-result" w.story)
      "You predicted that Jemal would lift the snail first. He read the card first instead."
    (in "tray-result" w.story)
      "You predicted that Jemal would read the card first. He did."
    (in "choose-box" w.story)
      "You predicted that Jemal would lift the snail before reading the card. He has not tried yet."
    (in "choose-tray" w.story)
      "You predicted that Jemal would read the card before touching the snail. He has not tried yet."
    True "You have not made a prediction yet."))

(defn jemal-sees [w]
  (cond
    (in "box-result" w.story)
      "Jemal read the card first, then lifted the snail from the box to the tray."
    (in "tray-result" w.story)
      "Jemal read the card first, then lifted the snail from the tray to the box."
    (in "count" w.story)
      "Jemal agreed to look away while the surprise is made. He has not seen the finished arrangement."
    True "Jemal has seen Enid mistake his paper snail for a real one. He has not been asked to look away yet."))

(defn enid-plan [w]
  (cond
    (in "box-result" w.story)
      "Enid's box plan has been tried. Jemal read before lifting, rather than lifting first."
    (in "tray-result" w.story)
      "Enid's tray plan has been tried. Jemal read before lifting, as you predicted."
    (in "choose-box" w.story)
      "Enid's box plan puts the snail on the box and the card on the tray. Choosing it did not move either thing."
    (in "choose-tray" w.story)
      "Enid's tray plan puts the snail on the tray and the card on the box. Choosing it did not move either thing."
    (in "plans" w.story)
      "Enid has offered a box plan and a tray plan. Neither has been chosen."
    (in "invent" w.story)
      "Enid wants to make Jemal a return surprise, but has not offered the two plans yet."
    True "Enid has not yet designed a return surprise."))

(defn first-surprise [w]
  (if (in "notice" w.story)
    "Enid says she first saw a dark curl and thought it was a real snail. Lou saw the paper before Enid did."
    "Enid has just jumped at a paper snail Jemal made for Lou. Lou laughs; Jemal looks at Enid."))

(setv story-type
 (connected-story
  "Enid and the Snail That Read"
  street.id
  "A snail sits on the paving outside 31 Well Steps. Enid jumps back from it; Lou laughs, then puts a hand over their mouth. Jemal says, ‘It was meant for Lou!’ The snail is folded paper. Enid looks from the curl of paper to Jemal, and her quick smile returns. ‘Oh, is that how we're playing?’"
  "Help Enid make a return surprise, predict what Jemal will do first, and see what happens."
  {"box-end" #("box-surprise" "The paper snail rests on the tray, and Enid has a new answer to her question.")
   "tray-end" #("tray-surprise" "The paper snail rests on the box, and Enid has a new answer to her question.")}
  #(
   (Beat "notice" "notice-snail" enid.id
    "Enid bends to look again. ‘I saw the dark curl and thought it was a snail. I nearly stepped right over it.’ Up close, the shell is a fold of paper, with two little points for eyes. She touches neither point. ‘I don't mind being taken in,’ she says. ‘But I'd like a turn at making Jemal wonder.’"
    "Enid wants a turn at making a surprise."
    :pattern "ask ?thing about the paper snail")

   (Beat "explain" "explain-trick" lou.id
    "Lou holds out their hands, with a smile still on their face. ‘Jemal put it there for me. I was meant to see it when I came along the street, but Enid came first.’ They saw the edge of the paper before Enid did. Jemal rubs his chin. ‘I thought the eyes were rather good,’ he says. Lou answers, ‘They are. That's the trouble.’"
    "Lou explains whom Jemal meant to surprise."
    :after #("notice") :pattern "hear ?thing explain the trick")

   (Beat "invent" "invent-return" enid.id
    "You invite Enid to make the return surprise. She lowers her voice. ‘I want him to find his own snail, but not quite where he expects it. And I want to know what he'll notice first.’ Lou points out a small box and a tray beside the paving. Enid looks at both, then at Jemal. ‘We'll need him to look away.’"
    "Enid begins to plan a return surprise."
    :after #("explain") :pattern "invite ?thing to invent a return")

   (Beat "count" "count-stones" jemal.id
    "You ask Jemal to face along the street and count the paving stones while Enid makes something for him. ‘A return trick? All right. I won't turn until you call me.’ He turns his back with an air of great care. ‘One, two, three,’ he begins, rather loudly. Enid gives Lou a look and waits for his counting to settle."
    "Jemal agrees to look away for the surprise."
    :after #("invent") :pattern "ask ?thing to count the stones")

   (Beat "folds" "study-folds" enid.id
    "You and Enid study the paper snail on the clear patch. The curled shell has a broad base, so it can sit without a hand holding it. The pointed eyes cast two small shadows. ‘I'd like to use his own work,’ Enid whispers. ‘Don't change the folds. He should know it as soon as he sees it.’"
    "Enid chooses to use Jemal's paper snail unchanged."
    :after #("count") :pattern "study the folds with ?thing")

   (Beat "box-test" "tap-box" lou.id
    "You tap the small box with Lou. It gives a dry wooden sound and stays steady on the paving. The tray beside it has a broad flat middle. Lou points to the bright card on the patch. ‘That will catch my eye before the little snail does,’ they whisper. Enid says, ‘Perhaps. Jemal's eyes aren't yours, though.’"
    "Lou and the visitor compare the box, tray, and bright card."
    :after #("folds") :pattern "tap the box with ?thing")

   (Beat "plans" "weigh-plans" enid.id
    "Enid makes two plans. The snail could sit on the box, with the bright card on the tray; you might predict Jemal will lift the snail before he reads. Or the snail could sit on the tray, with the card on the box; you might predict he'll read first. ‘Choose one,’ she whispers. ‘Then we'll find out, not just disagree.’"
    "Enid offers two arrangements and two predictions."
    :after #("box-test") :pattern "weigh the two plans with ?thing")

   (Beat "choose-box" "predict-lift" enid.id
    "You choose the box plan and predict that Jemal will lift the snail before reading the card. Enid looks surprised. ‘Even with that bright card? Good. We can see.’ She points to the top of the box and then to the tray. The snail and card are still on the paving patch; a prediction hasn't moved either one."
    "The visitor predicts Jemal will lift first and chooses the box plan."
    :after #("plans") :group "surprise-choice"
    :pattern "predict a lift first with ?thing")

   (Beat "box-snail" "set-box-snail" enid.id
    "You lift the paper snail by its broad base and set it on the box. The little points face the way Jemal will turn. Enid steadies the box with one hand until you let go. ‘There,’ she says softly. The snail stands on its own. Jemal is still counting, though he seems to have reached a very large number."
    "The visitor moves the snail from the patch to the box."
    :after #("choose-box") :reveal #(#(snail box))
    :pattern "set the snail on the box with ?thing")

   (Beat "box-card" "set-tray-card" lou.id
    "You carry the bright card from the patch to the tray and set it facing Jemal's side of the street. It says, ‘Not so fast, Jemal.’ Lou presses a corner flat, then takes their hand away. ‘He'll see those big letters,’ they whisper. Enid lets you keep your prediction. The snail remains on the box beside the tray."
    "The visitor moves the card from the patch to the tray."
    :after #("box-snail") :reveal #(#(card tray))
    :pattern "set the card on the tray with ?thing")

   (Beat "box-result" "try-box-surprise" jemal.id
    "You call Jemal to turn. His eyes go straight to the bright card. ‘Not so fast, Jemal,’ he reads; only then does he reach for the paper snail. He lifts it from the box and sets it on the tray beside the card. Your prediction was wrong. Enid laughs. ‘Lou was right about the letters. I wasn't sure at all.’"
    "Jemal reads first and moves the snail from box to tray."
    :after #("box-card") :reveal #(#(snail tray))
    :pattern "call ?thing to the box surprise")

   (Beat "box-end" "finish-box-surprise" enid.id
    "Enid leans over the tray without touching the snail. ‘You made it for Lou, and I saw it first. Now I made this for you, and you saw the card first.’ Jemal grins at the paper points. ‘Next time I'll make smaller letters.’ Lou says, ‘You didn't make these letters.’ Enid's laugh carries along the paving."
    "Enid enjoys the result with the snail visible on the tray."
    :after #("box-result") :pattern "share the box result with ?thing")

   (Beat "choose-tray" "predict-reading" enid.id
    "You choose the tray plan and predict that Jemal will read the card before touching the snail. Enid nods toward the box. ‘We'll give those letters a good place to be seen, then.’ She doesn't move anything yet. The snail and the card remain on the patch while Jemal counts on, facing away from all three of you."
    "The visitor predicts Jemal will read first and chooses the tray plan."
    :after #("plans") :group "surprise-choice"
    :pattern "predict a reading first with ?thing")

   (Beat "tray-snail" "set-tray-snail" enid.id
    "You lift the paper snail by its broad base and set it in the middle of the tray. Its little eyes point toward the box. Enid crouches for a closer look. ‘He may see the card above it first,’ she says, ‘but the snail is easy to reach.’ You take your hand away; the paper curl stands without it."
    "The visitor moves the snail from the patch to the tray."
    :after #("choose-tray") :reveal #(#(snail tray))
    :pattern "set the snail on the tray with ?thing")

   (Beat "tray-card" "set-box-card" lou.id
    "You bring the bright card from the patch and set it on the box, facing the way Jemal will turn. Its big letters say, ‘Not so fast, Jemal.’ Lou touches one corner to keep it flat while you place it. ‘Now he'll have to tell us what he actually did,’ they say. The paper snail stays on the tray."
    "The visitor moves the card from the patch to the box."
    :after #("tray-snail") :reveal #(#(card box))
    :pattern "set the card on the box with ?thing")

   (Beat "tray-result" "try-tray-surprise" jemal.id
    "You call Jemal to turn. ‘Not so fast, Jemal,’ he reads from the card on the box. Then he spots his snail on the tray, lifts it by the base, and sets it beside the card. Your prediction was right: he read before he touched the snail. ‘I was looking for a trick,’ he says. ‘I wasn't looking for a notice.’"
    "Jemal reads first and moves the snail from tray to box."
    :after #("tray-card") :reveal #(#(snail box))
    :pattern "call ?thing to the tray surprise")

   (Beat "tray-end" "finish-tray-surprise" enid.id
    "Enid looks at the snail beside the card. ‘You saw what I wanted you to see,’ she tells Jemal. ‘I didn't know if you would.’ He gives the little paper eyes a careful look. Lou says, ‘I still like the eyes best.’ Jemal gives the snail a bow. Enid tries to bow too, and all three of them laugh."
    "Enid enjoys the result with the snail visible on the box."
    :after #("tray-result") :pattern "share the tray result with ?thing")

   (Beat "first-look" "recall-first-look" enid.id
    "‘It was the dark curl that did it,’ Enid says, remembering her first look. ‘I didn't see the edge of the paper until Lou gave a laugh. I thought a real snail had come out onto the paving.’ She makes a small curl with one finger. ‘I was ready to give it room. Jemal can make a very good fold.’"
    "Enid describes what she saw in the first surprise."
    :after #("notice") :pattern "ask ?thing what she first saw")

   (Beat "paper-talk" "talk-paper" lou.id
    "Lou holds their hands apart to show the size of the folded shell. ‘The little points make you look at the front,’ they say. ‘The edge at the back gives the paper away, if you happen to see it.’ They smile at Enid. ‘I saw that edge. I didn't know she hadn't, not until she jumped.’"
    "Lou explains the paper edge they saw earlier."
    :after #("explain") :pattern "ask ?thing about the fold")

   (Beat "surprise-talk" "talk-surprises" jemal.id
    "Jemal says he likes a surprise best when the person who finds it can laugh too. ‘A paper snail seemed a good size for that. I didn't expect Enid to come along before Lou.’ He holds his hands up as if to show the size. ‘I had no idea those tiny eyes would work quite so well.’"
    "Jemal describes the surprise he intended for Lou."
    :after #("count") :pattern "ask ?thing about surprises")

   (Beat "house-talk" "talk-house" enid.id
    "Enid glances toward her home. The stone wall and blue trim catch the soft light; the wood door is shut. ‘I was just outside when I saw that curl,’ she says. ‘I'd come along here without thinking about a single snail at all.’ She smiles. ‘I think I'll look at the paving a little more closely next time.’"
    "Enid remembers where she first saw the paper curl."
    :after #("notice") :pattern "ask ?thing about her house")

   (Beat "seeing-talk" "talk-seeing" lou.id
    "Lou points along the paving. ‘A thing can be plain from one side and quite different from another. I saw paper; Enid saw a curl. We weren't looking from the same place.’ They tilt their head and smile. ‘That doesn't tell us what Jemal will look at first. He's got his own eyes and his own ideas.’"
    "Lou distinguishes their earlier view from Enid's."
    :after #("explain") :pattern "ask ?thing about seeing")
  )
  :rooms [street.id "gorse-way" "haw-lane" home.id]
  :closed [home.id]
  :cast {enid.id street.id jemal.id street.id lou.id street.id}
  :props {patch street.id box street.id tray street.id snail patch card patch}
  :local {
    patch (Entity "feature" "the clear paving patch" #("patch")
                  "A clear patch of paving beside the street.")
    box (Entity "feature" "the small box" #("box")
                "A steady wooden box with a flat top.")
    tray (Entity "feature" "the flat tray" #("tray")
                 "A tray with a broad flat middle.")
    snail (Entity "feature" "the paper snail" #("snail")
                  "A paper snail with a curled shell and two pointed eyes.")
    card (Entity "feature" "the bright card" #("card")
                 "A bright card with large letters: Not so fast, Jemal.")}
  :fixtures [patch box tray snail card]
  :open-holders {patch "on" box "on" tray "on"}
  :aliases {enid.id #("enid") jemal.id #("jemal") lou.id #("lou")}
  :answers {
    "where is the paper snail" snail-place
    "where is the bright card" card-place
    "what did i predict" prediction
    "what did jemal see" jemal-sees
    "what is enids plan" enid-plan
    "what happened first" first-surprise}
  :village v))

(setv common
 #("ask enid about the paper snail"
   "hear lou explain the trick"
   "invite enid to invent a return"
   "ask jemal to count the stones"
   "study the folds with enid"
   "tap the box with lou"
   "weigh the two plans with enid"))

(setv walkthroughs
 {"box-end"
  (+ common #("predict a lift first with enid"
              "set the snail on the box with enid"
              "set the card on the tray with lou"
              "call jemal to the box surprise"
              "share the box result with enid"))
  "tray-end"
  (+ common #("predict a reading first with enid"
              "set the snail on the tray with enid"
              "set the card on the box with lou"
              "call jemal to the tray surprise"
              "share the tray result with enid"))})

(setv optional-walkthroughs
 {"box-end"
  (+ common #("ask enid what she first saw"
              "ask lou about the fold"
              "ask jemal about surprises"
              "ask enid about her house"
              "ask lou about seeing"
              "predict a lift first with enid"
              "set the snail on the box with enid"
              "set the card on the tray with lou"
              "call jemal to the box surprise"
              "share the box result with enid"))
  "tray-end"
  (+ common #("ask enid what she first saw"
              "ask lou about the fold"
              "ask jemal about surprises"
              "ask enid about her house"
              "ask lou about seeing"
              "predict a reading first with enid"
              "set the snail on the tray with enid"
              "set the card on the box with lou"
              "call jemal to the tray surprise"
              "share the tray result with enid"))})
