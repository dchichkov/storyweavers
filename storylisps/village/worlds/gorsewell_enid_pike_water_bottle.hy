"A paper arrow leads Lou to the wrong bottle."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "enid-pike-water-bottle")
      enid (v.fact "enid-pike")
      jemal (v.fact "jemal-kade")
      lou (v.fact "lou-hart")
      home (v.fact "gorsewell-31-well-steps")
      street (v.fact "well-steps")
      post "pike-arrow-post"
      arrow "pike-arrow-paper"
      card "pike-arrow-card"
      patch "pike-arrow-patch"
      tray "pike-arrow-tray")

(assert (and (= (bottle.one "owner") enid.id)
             (bottle.allowed? "shift" enid.id)))
(assert (= (bottle.attribute "base") "steel"))
(assert (and (= (get enid.fields "pronouns") "she")
             (= (get jemal.fields "pronouns") "he")
             (= (get lou.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("enid-pike-water-bottle" "enid-pike" "jemal-kade"
                     "lou-hart" "gorsewell-31-well-steps" "well-steps"))

(defn bottle-place [w]
  (at-item w bottle.id))

(defn arrow-place [w]
  (at-item w arrow))

(defn card-place [w]
  (at-item w card))

(defn lou-mistake [w]
  (cond
    (in "tell-mistake" w.story)
    "Lou followed the arrow because they thought it meant Enid's real bottle. They have since explained why they hurried."
    (in "spill-card" w.story)
    "Lou followed the arrow and pulled the card loose. They thought the arrow meant Enid's real bottle."
    (in "read-arrow" w.story)
    "Lou thinks the arrow may mean Enid's real bottle has gone somewhere."
    True "Lou has seen an arrow about a bottle, but has not yet explained what they think it means."))

(defn enid-wish [w]
  (cond
    (in "offer-bottle" w.story)
    "Enid is willing to use her bottle in the return trick now that she knows where it is and can watch it."
    (in "show-card" w.story)
    "Enid enjoyed the drawing, but does not yet want her real bottle used in a trick."
    (in "fetch-bottle" w.story)
    "Enid has brought her bottle out herself. She wants to know what the arrow was about."
    True "Enid wants to know why Lou is calling about her bottle."))

(defn return-plan [w]
  (cond
    (in "bottle-end" w.story)
    "Jemal has seen the card beside Enid's bottle on the tray."
    (in "arrow-end" w.story)
    "Jemal has found his own face on the card at the post."
    (in "card-to-tray" w.story)
    "The card is beside the bottle on the tray, ready for Jemal."
    (in "card-to-post" w.story)
    "The card is on the post, ready for Jemal; the arrow points toward it from the patch."
    (in "choose-bottle" w.story)
    "Lou chose the bottle and tray for the return trick."
    (in "choose-arrow" w.story)
    "Lou chose to turn the arrow around for the return trick."
    (in "draw-return" w.story)
    "Lou has drawn Jemal on the card. The group can choose where he will find it."
    (in "invite-jemal" w.story)
    "Jemal has agreed to a surprise. Lou is ready to make one for him."
    True "There is no return trick ready yet."))

(setv story-type
  (connected-story
    "Enid's Bottle and Jemal's Arrow"
    street.id
    "‘Enid, has your bottle gone?’ Lou calls across Well Steps. A paper arrow on a low post says THE BOTTLE WENT THIS WAY. Jemal is trying not to laugh, and Enid has stopped beside her front path with one hand on her bag. A folded card rests by the arrow. Lou looks ready to pull it free."
    "Find out what the arrow meant, then help Lou make a return trick for Jemal."
    {"bottle-end" #("bottle-surprise" "Enid's bottle and the open card remain together on the tray.")
     "arrow-end" #("arrow-surprise" "The arrow remains on the patch and the open card remains on the post.")}
    #(
      (Beat "read-arrow" "read-arrow" lou.id
        "You read the words with Lou. Their finger follows the arrow toward the low post, then stops at the folded card. ‘I saw the word bottle and thought of Enid,’ they say. ‘She was going to have a drink. Why would anyone send her bottle away?’ Jemal's mouth gives a little twitch, but he says nothing yet. The card stays where it is."
        "Lou took the arrow to mean Enid's real bottle."
        :pattern "read the arrow with ?thing")

      (Beat "ask-arrow" "ask-arrow" jemal.id
        "Jemal rubs his chin. ‘I put that arrow there for Enid,’ he admits. ‘I thought she'd follow it and find a little surprise at the post.’ He glances at Lou. ‘I didn't ask you to carry anything off, Lou.’ They look from the post to Enid's path. ‘Then why does it say the bottle went?’"
        "Jemal admitted that he made the arrow for Enid."
        :after #("read-arrow") :pattern "question ?thing about the arrow")

      (Beat "spill-card" "spill-card" lou.id
        "You follow Lou to the post. They pull at the folded card, expecting an answer inside, but it slips from their fingers and lands on the clear patch below. The paper opens a little. ‘Oh, that's not what I meant to do.’ Jemal bends to see it but does not pick it up. Enid steps closer, looking at the fallen card."
        "Lou pulled the card loose and it fell onto the patch."
        :after #("ask-arrow") :reveal #(#(card patch))
        :pattern "follow the arrow with ?thing")

      (Beat "fetch-bottle" "fetch-bottle" enid.id
        "‘My bottle?’ Enid says. ‘It was on my shelf when I came out.’ She goes back along her front path and returns with the blue bottle in her own hand. Its steel base catches a little light. ‘Here it is. I haven't had my drink yet, but it hasn't gone walking by itself.’ Lou lets out a long breath."
        "Enid brought her bottle from home and holds it."
        :after #("spill-card") :reveal #(#(bottle.id enid.id))
        :pattern "ask ?thing to find her bottle")

      (Beat "show-card" "show-card" enid.id
        "You show Enid the open edge of the card on the patch. Inside is Jemal's drawing of a blue bottle with a broad smile. She laughs, then looks at the bottle in her hand. ‘The picture can go on a journey. I'd rather my real bottle didn't. I didn't like hearing it might be missing before I'd even seen the joke.’"
        "Enid liked the drawing but did not want her bottle used in a trick."
        :after #("fetch-bottle") :pattern "show the fallen card to ?thing")

      (Beat "tell-mistake" "tell-mistake" lou.id
        "Lou crouches beside the card. ‘I thought I was helping,’ they say. ‘I saw Enid come out without a drink, then saw those words. I didn't stop to think the bottle on the card might be a picture.’ They look up at Jemal. ‘You meant to catch Enid. You caught me instead. I think you should give me a turn in return.’"
        "Lou explained why they followed the arrow and asked for a turn."
        :after #("show-card") :pattern "hear the wrong turn from ?thing")

      (Beat "invite-jemal" "invite-jemal" jemal.id
        "You ask Jemal if he would like a surprise back. ‘As long as you let me see it before the afternoon is over,’ he says. He turns toward the road and covers his eyes with one hand, leaving the other at his side. Lou smiles. ‘Don't look. We'll tell you when we're ready.’ Jemal gives a very careful nod."
        "Jemal agreed to a return surprise and turned away."
        :after #("tell-mistake") :pattern "invite ?thing to a surprise")

      (Beat "offer-bottle" "offer-bottle" enid.id
        "You ask Enid what would make the bottle part of the joke rather than a cause for concern. She looks at Jemal's little drawing and then at the bottle in her hand. ‘Now I know where mine is, and I can watch it. He has agreed to play, too. All right: I could set it on that tray, if Lou wants it there.’"
        "Enid changed her mind because she can see her bottle and Jemal agreed."
        :after #("invite-jemal") :pattern "ask ?thing what changed her mind")

      (Beat "draw-return" "draw-return" lou.id
        "Lou turns the card over on the patch and draws a small face on the back: Jemal's wide smile, with a question mark above it. Underneath they write JEMAL HAS BEEN LOOKING FOR JEMAL. ‘He'll look for a bottle and find himself,’ they say. ‘We could set this beside Enid's bottle, or turn his arrow around and send him to the post.’"
        "Lou drew Jemal on the other side of the card and proposed two places."
        :after #("offer-bottle") :pattern "draw the return with ?thing")

      (Beat "choose-bottle" "choose-bottle" lou.id
        "You point to the tray. Lou nods. ‘The real bottle will make him think he's found the answer. Then he can open the card.’ Enid says she will set her bottle there herself. For now she still holds it, and the card is still on the patch. Jemal keeps his hand over his eyes and hums a short, impatient tune."
        "Lou chose the bottle and tray; nothing has been moved yet."
        :after #("draw-return") :group "return-place"
        :pattern "choose the bottle surprise with ?thing")

      (Beat "set-bottle" "set-bottle" enid.id
        "Enid sets her blue bottle upright on the small tray. The steel base makes a soft click. She keeps a hand near it for a moment, then steps back where she can still see it. ‘There. It's not lost, and I know exactly who put it there.’ Lou points to an empty place beside it for the card."
        "Enid set her bottle on the tray."
        :after #("choose-bottle") :reveal #(#(bottle.id tray))
        :pattern "set the bottle on the tray with ?thing")

      (Beat "card-to-tray" "card-to-tray" lou.id
        "Lou lifts the card from the patch and folds it so the drawing of the bottle is outside. They set it beside Enid's real bottle, with Jemal's face hidden inside. ‘He'll think he's seen the whole thing,’ they whisper. Enid presses her lips together to hold back a laugh. The patch is clear where the card fell."
        "Lou moved the folded card from the patch to the tray."
        :after #("set-bottle") :reveal #(#(card tray))
        :pattern "set the card by the bottle with ?thing")

      (Beat "bottle-end" "finish-bottle" jemal.id
        "‘You can look now,’ you tell Jemal. He turns, sees the blue bottle and the drawing beside it, and gives Enid a confused smile. Then Lou asks him to open the card. His own face looks up at him. ‘I've been looking for me?’ he says. Enid laughs so hard she has to hold her bag against her side."
        "Jemal found his face beside Enid's bottle."
        :after #("card-to-tray") :pattern "show the tray surprise to ?thing")

      (Beat "choose-arrow" "choose-arrow" lou.id
        "You point to Jemal's arrow. Lou grins. ‘Let's send him after his own sign. He'll think it's still about the bottle.’ Enid keeps her bottle in her hand, and the card stays on the patch for now. Jemal's foot taps against the paving. ‘I'm not looking,’ he says, though nobody has claimed he was looking."
        "Lou chose the arrow and post; nothing has been moved yet."
        :after #("draw-return") :group "return-place"
        :pattern "choose the arrow surprise with ?thing")

      (Beat "turn-arrow" "turn-arrow" lou.id
        "Lou takes the paper arrow off the post and lays it on the clear patch, pointing back toward the post. They smooth one curling edge against the paving. ‘He put it up there for someone else,’ they whisper. ‘Now he'll have to follow it himself.’ Enid stands nearby with her bottle, watching the paper rather than Jemal."
        "Lou moved the arrow from the post to the patch."
        :after #("choose-arrow") :reveal #(#(arrow patch))
        :pattern "turn the arrow with ?thing")

      (Beat "card-to-post" "card-to-post" lou.id
        "Lou lifts the card from the patch and folds it with the bottle drawing outside. They rest it on the low post where the arrow used to be, leaving Jemal's face hidden within. ‘He'll see his bottle first,’ Lou says. Enid raises her own bottle a little. ‘His paper bottle,’ she whispers, and Lou nearly laughs aloud."
        "Lou moved the folded card from the patch to the post."
        :after #("turn-arrow") :reveal #(#(card post))
        :pattern "set the card on the post with ?thing")

      (Beat "arrow-end" "finish-arrow" jemal.id
        "You tell Jemal to open his eyes and follow his arrow. He takes two careful steps to the post and finds the folded card. ‘My bottle drawing?’ He opens it and stops at the face on the other side. Lou points at the words. Jemal looks up and laughs. ‘I didn't know I was the one I was looking for.’"
        "Jemal followed his arrow and found his own face."
        :after #("card-to-post") :pattern "show the arrow surprise to ?thing")

      (Beat "jemal-sketch" "hear-sketch" jemal.id
        "‘I drew that bottle this morning,’ Jemal tells you. ‘I was going to ask Enid if she'd seen where her bottle had gone, and point her at the arrow. Then she'd find a bottle with a face.’ He tips his head toward Lou. ‘I didn't think about who else might read the sign first. Lou was much quicker than I was.’"
        "Jemal explained the bottle drawing and his first plan."
        :after #("spill-card") :pattern "hear about the drawing from ?thing")

      (Beat "lou-hurry" "hear-hurry" lou.id
        "Lou rubs a thumb over the edge of their sleeve. ‘I saw the words before I saw Jemal trying not to laugh. I thought Enid might be looking for a drink, so I hurried over. Next time I'll ask what a sign means before I pull at the paper.’ Their smile returns. ‘But I still want Jemal to have his surprise.’"
        "Lou described what they saw before they followed the arrow."
        :after #("tell-mistake") :pattern "ask ?thing why they hurried")

      (Beat "enid-bottle" "hear-bottle" enid.id
        "Enid describes the bottle she brought from her shelf: blue, with a plain face and a steel base. ‘It's mine, and it's made for a drink,’ she says. ‘Jemal's drawing has given it more of a smile than it ever had.’ She makes the same broad face as the drawing, then laughs at her own attempt."
        "Enid described her bottle and Jemal's drawing."
        :after #("show-card") :pattern "hear about the bottle from ?thing")

      (Beat "road-detail" "notice-road" jemal.id
        "You point along Well Steps. Jemal lowers his voice. ‘That's where I was standing when I put up the arrow. I thought Enid would come along her path and see it from that side.’ He traces the direction in the air without touching the paper. ‘Lou came from the other way. I should have thought of that.’"
        "Jemal described where he stood when he put up the arrow."
        :after #("spill-card") :pattern "trace the road with ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {enid.id street.id jemal.id street.id lou.id street.id}
    :props {bottle.id home.id post street.id arrow post card post
            patch street.id tray street.id}
    :local {
      post (Entity "feature" "the low post" #("post")
        "A low post beside the paving has a flat top.")
      arrow (Entity "feature" "the paper arrow" #("arrow")
        "The paper arrow says THE BOTTLE WENT THIS WAY.")
      card (Entity "feature" "the folded card" #("card")
        "A small card made from folded paper.")
      patch (Entity "feature" "the clear patch" #("patch")
        "A clear patch of paving lies beside the post.")
      tray (Entity "feature" "the small tray" #("tray")
        "A small tray rests beside the public path.")
    }
    :fixtures [bottle.id post arrow card patch tray]
    :open-holders {post "on" patch "on" tray "on"}
    :aliases {enid.id #("enid") jemal.id #("jemal") lou.id #("lou")
              bottle.id #("bottle")}
    :answers {
      "where is enids bottle" bottle-place
      "where is the arrow" arrow-place
      "where is the card" card-place
      "what did lou think" lou-mistake
      "what does enid want" enid-wish
      "what is the return plan" return-plan
    }
    :village v))

(setv common #("read the arrow with lou"
               "question jemal about the arrow"
               "follow the arrow with lou"
               "ask enid to find her bottle"
               "show the fallen card to enid"
               "hear the wrong turn from lou"
               "invite jemal to a surprise"
               "ask enid what changed her mind"
               "draw the return with lou"))

(setv walkthroughs
  {"bottle-end"
   (+ common #("choose the bottle surprise with lou"
               "set the bottle on the tray with enid"
               "set the card by the bottle with lou"
               "show the tray surprise to jemal"))
   "arrow-end"
   (+ common #("choose the arrow surprise with lou"
               "turn the arrow with lou"
               "set the card on the post with lou"
               "show the arrow surprise to jemal"))})

(setv optional-walkthroughs
  {"bottle-end"
   (+ common #("choose the bottle surprise with lou"
               "set the bottle on the tray with enid"
               "set the card by the bottle with lou"
               "hear about the drawing from jemal"
               "ask lou why they hurried"
               "hear about the bottle from enid"
               "trace the road with jemal"
               "show the tray surprise to jemal"))
   "arrow-end"
   (+ common #("choose the arrow surprise with lou"
               "turn the arrow with lou"
               "set the card on the post with lou"
               "hear about the drawing from jemal"
               "ask lou why they hurried"
               "hear about the bottle from enid"
               "trace the road with jemal"
               "show the arrow surprise to jemal"))})
