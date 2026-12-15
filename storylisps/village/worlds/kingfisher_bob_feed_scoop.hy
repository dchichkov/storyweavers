"Mo's Fold and Bob's Scoop"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "kingfisher-bob-feed-scoop")
      liv (v.fact "liv-aster")
      mo (v.fact "mo-aster")
      beni (v.fact "beni-saab")
      bob (v.fact "kingfisher-bob")
      home (v.fact "kingfisher-23-leat-road")
      road (v.fact "leat-road")
      way (v.fact "kingfisher-way")
      drawing "bob-scoop-drawing"
      tray "bob-scoop-tray"
      cart "bob-scoop-cart"
      slate "bob-scoop-slate"
      grain "bob-scoop-grain-sack")

(assert (and (= (scoop.attribute "base") "tin")
             (= (scoop.attribute "loan") "ask")
             (= (get scoop.fields "slot") "shelf")))
(assert (and (= (scoop.one "owner") liv.id)
             (= (scoop.one "used-with") bob.id)
             (= (scoop.one "kept-at") home.id)))
(assert (and (scoop.allowed? "lend" liv.id)
             (scoop.allowed? "shift" liv.id)))
(assert (and (= (get liv.fields "pronouns") "she")
             (= (get mo.fields "pronouns") "they")
             (= (get beni.fields "pronouns") "he")
             (= (get bob.fields "pronouns") "it")))
(assert (and (= (get home.fields "access") "family")
             (= (road.attribute "access") "open")
             (in way.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("kingfisher-bob-feed-scoop" "liv-aster" "mo-aster"
                     "beni-saab" "kingfisher-23-leat-road" "leat-road"
                     "kingfisher-way"))

(defn things-place [w]
  (+ (at-item w scoop.id) " " (at-item w drawing) " "
     (at-item w slate) " " (at-item w beni.id)))

(defn drawing-plan [w]
  (cond
    (in "rescue-fold" w.story)
      "Mo picked up the folded drawing. They want to give it to Liv themselves, later."
    (in "hear-mo" w.story)
      "Mo wants to give Liv the drawing later. The fold is still on the paving."
    True "A folded piece of paper has fallen on the paving. Mo has not yet explained it."))

(defn call-result [w]
  (cond
    (in "catch-beni" w.story)
      "Liv's call about the grain did not reach Beni. Later, his unfinished call carried only Mo's name to Liv."
    (in "test-call" w.story)
      "Liv called about the grain, but there has been no answer. The cart is between the two streets."
    True "Liv has not yet tried calling Beni about the grain."))

(defn choice-state [w]
  (cond
    (in "choose-loan" w.story)
      "Liv chose to lend the scoop for the grain. The choice itself did not hand it over."
    (in "choose-slate" w.story)
      "Mo chose a public message about the scoop, with no words about the drawing."
    (in "make-plans" w.story)
      "A loan and a public message are both possible. Nobody has chosen between them yet."
    True "There is not yet a plan for getting the message across."))

(defn public-message [w]
  (cond
    (in "display-slate" w.story)
      (+ "The message says scoop ready. " (at-item w slate))
    (in "write-slate" w.story)
      (+ "Mo wrote scoop ready. " (at-item w slate))
    (in "choose-slate" w.story)
      "Mo chose a short message, but it has not been written yet."
    True "There is no written public message."))

(defn scoop-plan [w]
  (+ (cond
       (in "receive-grain" w.story)
         "Beni received the scoop and filled it with grain from his sack. "
       (in "deliver-scoop" w.story)
         "The scoop was handed to Beni for the grain. "
       (in "lend-scoop" w.story)
         "Liv lent the scoop to the visitor. "
       (in "tray-end" w.story)
         "Liv set the scoop on the tray for Beni. "
       (in "choose-loan" w.story)
         "Liv agreed to lend the scoop, but that agreement did not move it. "
       True "Liv brought her scoop outside from its shelf. ")
     (at-item w scoop.id)))

(setv story-type
  (connected-story
    "Mo's Fold and Bob's Scoop"
    road.id
    "A folded piece of paper skips out of Mo's hand and lands beside Liv's boot. Mo makes a grab for it, bumps Liv's hand, and Bob's little tin scoop rings against the paving. Liv catches the scoop before it falls. Across the bend, Beni has grain for Bob, but a cart blocks the view between the streets. Mo looks at the fold. ‘Please, not yet,’ they whisper."
    "Help the neighbors deal with the grain without giving away Mo's surprise."
    {"hand-end" #("scoop-with-beni" "Beni has the filled scoop. Mo's folded drawing is still theirs to give.")
     "tray-end" #("scoop-on-tray" "The scoop is on the tray for Beni, and the public slate says only what he needs to know.")}
    #(
      (Beat "hear-mo" "hear-fold" mo.id
        "Mo crouches beside the paper but stops short of opening it. ‘It's Bob,’ they whisper. ‘I drew it for Liv. I want to give it to her myself, when I'm ready.’ Beni saw the picture earlier and liked it. Mo looks toward the bend. ‘He might tell her what it is. Could you help me get there first?’"
        "Mo wants their drawing of Bob to remain a surprise."
        :pattern "hear the secret from ?thing")

      (Beat "rescue-fold" "rescue-fold" mo.id
        "You stand between the fold and the breeze while Mo reaches down. They pick up the paper by its blank outside and tuck it into a pocket. Liv is busy holding the scoop steady and does not see the picture. ‘Thank you,’ Mo says, pressing the pocket flat. ‘Beni can know. I just don't want Liv to hear it as a shout.’"
        "Mo picked up the folded drawing and keeps it in their pocket."
        :after #("hear-mo")
        :reveal #(#(drawing mo.id))
        :pattern "shield the fold for ?thing")

      (Beat "liv-needs-grain" "hear-grain" liv.id
        "Liv turns the gray scoop in her hand. ‘I brought this out from its shelf for Bob's feed. Beni said he had some grain for us, but I can't see him round that cart.’ From inside the house comes a faint cluck. Liv smiles. ‘Bob knows the sound of this scoop. I don't want to keep it waiting.’"
        "Liv brought Bob's scoop outside and wants the grain Beni offered."
        :after #("rescue-fold")
        :pattern "hear the grain problem from ?thing")

      (Beat "test-call" "test-call" liv.id
        "Liv calls, ‘Beni, is the grain ready?’ A wheel clatters at the bend and her words disappear under it. She waits with one hand raised, but no answer comes. ‘I thought he was closer,’ she says. Mo shakes their head. From here the cart fills the gap between the streets; neither neighbour has a clear view of the other."
        "Liv's first call brought no answer across the obstructed bend."
        :after #("liv-needs-grain")
        :pattern "try a call with ?thing")

      (Beat "catch-beni" "catch-call" beni.id
        "On Kingfisher Way, Beni has one hand by his mouth. ‘Mo has—’ he calls, then stops when you wave. ‘I was going to tell Liv about the picture,’ he says. ‘I thought she'd like to hear.’ His voice has carried as far as Mo's name, but the cart and its clattering wheel have swallowed the rest. He looks at you, waiting."
        "Beni began a call about the picture but stopped before naming it."
        :after #("test-call")
        :pattern "catch the call from ?thing")

      (Beat "beni-options" "compare-options" beni.id
        "‘Oh,’ Beni says when you tell him Mo wants to give the drawing themselves. ‘I nearly gave it away.’ He lowers his hand. He has a small sack of grain here, but didn't hear Liv's call. He could fill her scoop if she lends it, or come to her if he sees a clear message. ‘Either way, no picture in the message,’ he says."
        "Beni accepts Mo's wish and offers grain or a walk to Liv."
        :after #("catch-beni")
        :pattern "compare the routes with ?thing")

      (Beat "make-plans" "make-plans" liv.id
        "Back on Leat Road, Liv listens to your account of the missed call. You leave out the drawing. ‘A loan would save Beni carrying his sack,’ she says. Mo points to a little slate. ‘Or I could write what he needs to know, and he could come here.’ Liv considers both. The scoop stays in her hand while they wait for your help."
        "Liv and Mo have two ways to reach Beni without announcing the drawing."
        :after #("beni-options")
        :pattern "weigh the two plans with ?thing")

      (Beat "fold-detail" "hear-fold-detail" mo.id
        "Mo shows you how they made the blank fold, using a finger against their sleeve rather than opening the paper. ‘This side goes over first, then this one. I wanted Liv to see Bob all at once.’ They smile. ‘I nearly opened it when it fell. I'm glad I didn't.’ They don't need to show you the drawing to explain the fold."
        "Mo described the fold without opening the drawing."
        :after #("rescue-fold")
        :pattern "ask ?thing about the fold")

      (Beat "scoop-detail" "hear-scoop-detail" liv.id
        "‘It's a small tin scoop, with a round edge,’ Liv says. ‘The gray is plain, so I can see if it needs a wipe.’ She explains that she keeps it on a shelf at home and uses it for Bob's feed. ‘If someone needs to borrow it, I'd like them to ask me first.’ She gives the little scoop a pleased glance."
        "Liv described her feed scoop and how she keeps it."
        :after #("liv-needs-grain")
        :pattern "ask ?thing about the tin scoop")

      (Beat "call-detail" "hear-call-detail" beni.id
        "Beni rubs an ear. ‘I didn't hear Liv calling about the grain. I heard a wheel and thought everyone was still waiting at home.’ He gives a short laugh. ‘Then I tried to make myself heard, and nearly said something Mo didn't want said.’ He remembers the two sounds separately: the wheel first, and his own unfinished call afterward."
        "Beni described what he heard before his unfinished call."
        :after #("catch-beni")
        :pattern "ask ?thing about the wheel")

      (Beat "picture-detail" "hear-picture-detail" mo.id
        "‘Bob has a long tail in my picture,’ Mo says quietly. ‘I made the gray on its back with the side of the pencil. The feet were hard. I kept making them too big.’ They hold up two fingers to show you the size they tried. ‘Beni saw it earlier and knew it was Bob straight away. I hope Liv does too.’"
        "Mo described making the picture and what Beni saw earlier."
        :after #("hear-mo")
        :pattern "ask ?thing about the picture")

      (Beat "choose-loan" "choose-loan" liv.id
        "You suggest taking the scoop to Beni so he can fill it from his sack. Liv nods. ‘Yes. I'll lend it to you for that, and Beni can fill it for Bob.’ Mo likes the plan too: the words about the picture can stay between them and Beni. Liv keeps the scoop in her hand for now. She has agreed, not yet passed it over."
        "Liv chose to lend the scoop; it has not moved."
        :after #("make-plans")
        :group "grain-route"
        :pattern "choose the loan with ?thing")

      (Beat "lend-scoop" "lend-scoop" liv.id
        "Liv offers you the handle. You take Bob's scoop, feeling the cool, light tin in your hand. ‘Please take it to Beni for the grain,’ she says. Mo steps aside to give you room and pats their pocket. The scoop is yours to carry for this errand; Liv has not given it away. The paving is clear where it rang."
        "Liv lent the actual scoop to the visitor for the grain."
        :after #("choose-loan")
        :reveal #(#(scoop.id "pack"))
        :pattern "ask ?thing to hand over the scoop")

      (Beat "deliver-scoop" "deliver-scoop" beni.id
        "You carry the scoop round the bend and offer its handle to Beni. He takes it in his broad hand, then looks back toward the cart. ‘Liv couldn't see me, and I couldn't hear her. This will do well.’ The scoop is with Beni now, not in your pack. He keeps its bowl level beside the closed grain sack."
        "The visitor handed Liv's scoop to Beni."
        :after #("lend-scoop")
        :carry #(scoop.id)
        :reveal #(#(scoop.id beni.id))
        :pattern "deliver the scoop to ?thing")

      (Beat "receive-grain" "receive-grain" beni.id
        "Beni opens the sack and dips the scoop into the grain. The grains make a soft, dry sound against the tin. He levels the top with his hand and folds the sack closed again. ‘There. I can carry this over without bringing the whole sack.’ He keeps the filled scoop in his hand, away from the edge of the cart."
        "Beni filled the scoop from his grain sack."
        :after #("deliver-scoop")
        :pattern "fill the scoop with ?thing")

      (Beat "hand-end" "finish-loan" beni.id
        "Beni lifts the scoop a little. ‘I'll take this straight to Liv for Bob,’ he says. He does not call across the bend. The grain is in the scoop, and the scoop remains in his hand. ‘And when Mo wants to show their picture, I'll let them do the showing.’ He waits for you to go first around the cart."
        "Beni holds the filled scoop and will bring it to Liv."
        :after #("receive-grain")
        :pattern "finish the handoff with ?thing")

      (Beat "choose-slate" "choose-slate" mo.id
        "You point to Mo's slate. They look pleased. ‘I can write scoop ready. That's all Beni needs.’ Liv agrees to wait here with the scoop while the message goes round the bend. Mo traces the two words in the air, then stops. The slate has not been brought out or written on yet, and Liv has not put the scoop down."
        "Mo chose a public message; the scoop has not moved."
        :after #("make-plans")
        :group "grain-route"
        :pattern "choose the slate with ?thing")

      (Beat "write-slate" "write-slate" mo.id
        "Mo brings out the small slate and chalks SCOOP READY in big white letters. They show it to you without holding it toward the bend. ‘No Bob picture, no secret,’ they say. You take the slate so you can carry it round the cart. A little chalk dust comes away on your thumb, but both words are clear."
        "Mo wrote the public message and gave the slate to the visitor."
        :after #("choose-slate")
        :reveal #(#(slate "pack"))
        :pattern "write the message with ?thing")

      (Beat "display-slate" "display-slate" beni.id
        "You carry the slate round the cart and set it on its flat top, with the words facing Beni. He leans close enough to read them. ‘Scoop ready. Good! I can come over.’ The chalk message says nothing about Mo's drawing. From this side of the cart Beni can see the slate; he could not see it where Mo wrote it."
        "The visitor placed the written slate on the cart for Beni."
        :after #("write-slate")
        :carry #(slate)
        :reveal #(#(slate cart))
        :pattern "show the slate to ?thing")

      (Beat "return-beni" "return-beni" beni.id
        "Beni folds the top of his grain sack and lifts it. ‘I'll bring the grain to Liv,’ he says. He walks round the cart and along to Leat Road. The slate remains on the cart, its two chalk words facing the place where he read them. You can follow him; the streets meet just beyond the cart."
        "Beni carried his grain sack to Leat Road; the slate remains on the cart."
        :after #("display-slate")
        :reveal #(#(beni.id road.id) #(grain road.id))
        :pattern "send the message home with ?thing")

      (Beat "tray-end" "finish-slate" liv.id
        "Beni arrives with the grain sack, and Liv sets Bob's scoop on the small tray beside her. ‘There you are,’ she says. Beni can fill it here. Mo catches your eye and smiles, one hand over their pocket. Liv notices the smile but not the folded picture. The scoop stays visible on the tray rather than going away in Beni's hand."
        "Liv placed the scoop on the tray for Beni to fill."
        :after #("return-beni")
        :reveal #(#(scoop.id tray))
        :pattern "finish at the tray with ?thing")
    )
    :rooms [road.id way.id home.id]
    :closed [home.id]
    :cast {liv.id road.id mo.id road.id beni.id way.id}
    :props {scoop.id liv.id drawing road.id tray road.id
            cart way.id slate None grain way.id}
    :local {
      drawing (Entity "feature" "the folded drawing" #("drawing" "fold")
        "A piece of paper folded with its blank side out.")
      tray (Entity "feature" "the small tray" #("tray")
        "A small tray beside the path, with a flat place for the scoop.")
      cart (Entity "feature" "the cart" #("cart")
        "A cart at the bend. Its high side blocks the view between the streets.")
      slate (Entity "item" "the message slate" #("slate")
        "A small slate with room for a short message.")
      grain (Entity "feature" "the grain sack" #("sack" "grain sack")
        "Beni's small sack of grain.")
    }
    :details {
      road.id "Leat Road is paved. A cart at the bend blocks the view toward Kingfisher Way."
      way.id "Kingfisher Way meets Leat Road at the bend. The cart stands on this side."
      home.id "The Asters' home stands on Leat Road."
      scoop.id "Bob's feed scoop is small, plain gray tin, with a round edge."
      liv.id "Liv Aster has a warm voice and brown curls."
      mo.id "Mo Aster has a quick smile and a quiet way of speaking."
      beni.id "Beni Saab speaks in a low voice and moves carefully."
    }
    :aliases {
      liv.id #("liv")
      mo.id #("mo")
      beni.id #("beni")
      scoop.id #("scoop" "feed scoop")
    }
    :fixtures [drawing tray cart grain]
    :open-holders {tray "on" cart "on"}
    :answers {
      "where are the things" things-place
      "where is bobs feed scoop" (fn [w] (at-item w scoop.id))
      "where is mos drawing" (fn [w] (at-item w drawing))
      "where is the slate" (fn [w] (at-item w slate))
      "where is beni" (fn [w] (at-item w beni.id))
      "what does mo want" drawing-plan
      "what happened to the call" call-result
      "which plan was chosen" choice-state
      "what does the public message say" public-message
      "what happened to the scoop" scoop-plan
    }
    :village v))

(setv q "where are the things"
      common #(
        "hear the secret from mo"
        q
        "shield the fold for mo"
        q
        "hear the grain problem from liv"
        "try a call with liv"
        q
        "go to kingfisher way"
        q
        "catch the call from beni"
        "compare the routes with beni"
        q
        "go to leat road"
        q
        "weigh the two plans with liv"
        q))

(setv walkthroughs {
  "hand-end" (+ common #(
    "choose the loan with liv"
    q
    "ask liv to hand over the scoop"
    q
    "go to kingfisher way"
    q
    "deliver the scoop to beni"
    q
    "fill the scoop with beni"
    q
    "finish the handoff with beni"))
  "tray-end" (+ common #(
    "choose the slate with mo"
    q
    "write the message with mo"
    q
    "go to kingfisher way"
    q
    "show the slate to beni"
    q
    "send the message home with beni"
    q
    "go to leat road"
    q
    "finish at the tray with liv"))
})

(setv optional-walkthroughs {
  "hand-end" (+ common #(
    "ask mo about the fold"
    "ask mo about the picture"
    "ask liv about the tin scoop"
    "choose the loan with liv"
    q
    "ask liv to hand over the scoop"
    q
    "go to kingfisher way"
    q
    "ask beni about the wheel"
    "deliver the scoop to beni"
    q
    "fill the scoop with beni"
    q
    "finish the handoff with beni"))
  "tray-end" (+ common #(
    "ask mo about the fold"
    "ask mo about the picture"
    "ask liv about the tin scoop"
    "choose the slate with mo"
    q
    "write the message with mo"
    q
    "go to kingfisher way"
    q
    "ask beni about the wheel"
    "show the slate to beni"
    q
    "send the message home with beni"
    q
    "go to leat road"
    q
    "finish at the tray with liv"))
})
