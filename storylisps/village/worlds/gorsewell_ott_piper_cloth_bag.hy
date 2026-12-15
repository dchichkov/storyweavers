"A cloth bag and two neighbors on Whitepath."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "ott-piper-cloth-bag")
      ott (v.fact "ott-piper")
      eva (v.fact "eva-piper")
      osman (v.fact "osman-yildiz")
      home (v.fact "gorsewell-27-whitepath")
      street (v.fact "whitepath"))

(assert (and (= (bag.one "owner") ott.id)
             (= (bag.attribute "base") "cloth")
             (= (bag.attribute "trim") "gray")))
(assert (and (bag.allowed? "shift" ott.id)
             (bag.allowed? "take" ott.id)))
(assert (and (= (get ott.fields "pronouns") "he")
             (= (get eva.fields "pronouns") "she")
             (= (get osman.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in osman.id (eva.targets "neighbor"))
             (in bag.id (ott.targets "owns"))))

(setv entry-room street.id
      anchor-facts #("ott-piper-cloth-bag" "ott-piper" "eva-piper"
                     "osman-yildiz" "gorsewell-27-whitepath" "whitepath")
      patch "piper-bag-patch"
      tray "piper-bag-tray"
      notice "piper-bag-notice")

(defn bag-place [w]
  (at-item w bag.id))

(defn claim-state [w]
  (cond
    (in "recall-route" w.story)
    "Ott thinks the bag is his. Osman first thought it might be his, but now remembers leaving his own bag somewhere else. Neither memory tells them where this bag was every moment."
    (in "osman-claim" w.story)
    "Ott thinks the bag is his. Osman thinks it might be his too; he hasn't yet checked his memory of where he left his own bag."
    True
    "Ott has called the bag his. Osman hasn't yet said what he thinks."))

(defn witness-state [w]
  (if (in "eva-memory" w.story)
    "Eva saw Ott leave home with a cloth bag. She didn't watch it every moment afterward, so she can't say from that sight alone that this is the same bag."
    "Eva hasn't yet told you what she saw before the bag was found."))

(defn seam-state [w]
  (cond
    (in "turn-seam" w.story)
    "Osman thought a line was a tear. Turning the cloth showed him a seam; it doesn't settle whose bag this is."
    (in "compare-trim" w.story)
    "Ott has pointed out the gray trim. They haven't yet turned the cloth to check the line Osman noticed."
    True
    "They haven't yet compared the trim or checked the line in the cloth."))

(defn choice-state [w]
  (cond
    (in "keep-lift" w.story)
    "Ott has picked up the bag. He wants to keep it with him while they ask again."
    (in "wait-spread" w.story)
    "Ott has spread the bag on the tray. They plan to leave it visible while they ask again."
    (in "choose-keep" w.story)
    "They have chosen for Ott to keep the bag with him, but he hasn't picked it up yet."
    (in "choose-wait" w.story)
    "They have chosen to leave the bag visible on the tray, but it hasn't been moved there yet."
    (in "weigh-claims" w.story)
    "They have two plans, but haven't chosen one."
    True
    "They haven't settled on a plan for the bag."))

(defn notice-place [w]
  (at-item w notice))

(setv story-type
 (connected-story
  "Ott and the Bag That Turned Up Twice"
  street.id
  "A green cloth bag slides across the paving on Whitepath. Ott's boot stops it just before the curb. ‘My bag!’ he says. Osman bends toward it at the same moment. ‘Oh. I thought that was mine.’ Eva stands beside Ott, and a little gust lifts one gray edge. Nobody has picked the bag up yet."
  "Help the neighbors test what they remember, then choose where the bag should wait."
  {"keep-end" #("bag-with-ott" "Ott keeps the bag with him while the neighbors leave room to ask again.")
   "wait-end" #("bag-on-tray" "The bag stays visible on the tray beside a notice.")}

  #(
   (Beat "steady-bag" "steady-bag" ott.id
    "Ott crouches, his glasses slipping down his nose. You hold one corner against the paving while he gets his hands around the handles. He slides the bag onto a clear patch beside the path, where it stops moving. ‘I didn't mean to hit it with my boot,’ he says softly. A gray edge lies against the pale stone, and Osman takes his hand back."
    "Ott moved the bag onto the clear patch."
    :reveal #(#(bag.id patch))
    :pattern "steady the corner with ?thing")

   (Beat "osman-claim" "osman-claim" osman.id
    "‘I have a cloth bag too,’ Osman says. ‘I was looking for it, and then I saw this one. For a moment I was sure.’ He holds his hands apart, about the width of the bag. Ott watches them. ‘Mine is small,’ he says. Osman nods. ‘That could fit both of us. I haven't picked it up.’"
    "Osman explained why he thought the bag might be his."
    :after #("steady-bag")
    :pattern "hear the other claim from ?thing")

   (Beat "eva-view" "eva-view" eva.id
    "Eva crouches beside Ott, keeping her hands in her lap. ‘Green cloth, gray trim,’ she says. ‘That's what we can see. I know Ott has a bag, but I don't want to call this one his just because he wants it.’ Ott presses his lips together. Eva gives him a quick smile. ‘Let's see what each of us remembers.’"
    "Eva suggested comparing what each person remembers."
    :after #("osman-claim")
    :pattern "invite a closer look from ?thing")

   (Beat "compare-trim" "compare-trim" ott.id
    "Ott points to the gray trim without lifting the bag. ‘Mine has that round the edge,’ he says. He traces a little circle in the air. Osman leans closer. ‘I didn't remember the edge of mine at all. I was looking at the green.’ Ott looks pleased for a moment, then notices that Osman frowns at a line in the cloth."
    "Ott remembered gray trim, but Osman couldn't compare it."
    :after #("eva-view")
    :pattern "compare the edge with ?thing")

   (Beat "turn-seam" "turn-seam" osman.id
    "‘Is that a tear?’ Osman asks. With Ott holding one handle, you turn the edge over on the patch. The line continues neatly into the cloth: a seam, not a tear. Osman lets out a breath. ‘I was going to say my bag had a tear there. I think I was seeing what I wanted to see.’ The bag stays on the patch."
    "The supposed tear was a seam."
    :after #("compare-trim")
    :pattern "check the line with ?thing")

   (Beat "eva-memory" "eva-memory" eva.id
    "Eva looks toward the front path of 27 Whitepath. ‘I saw Ott leave with a cloth bag,’ she says. ‘He took it from the hook. Then I went back for my things, and I didn't see where he set it.’ Ott says he remembers carrying it outside, but not putting it down. Eva does not claim to have watched the whole time."
    "Eva saw Ott leave with a bag but lost sight of it."
    :after #("turn-seam")
    :pattern "ask what she saw from ?thing")

   (Beat "recall-route" "recall-route" osman.id
    "Osman closes his eyes. ‘I had my bag when I came out,’ he says. ‘Then I set it down while I spoke to a neighbour. That wasn't here.’ He opens his eyes and looks at the green cloth again. ‘I should go back and ask there. I can't be sure this isn't mine, but my first guess was too quick.’"
    "Osman recalled leaving his bag somewhere else."
    :after #("eva-memory")
    :pattern "trace the earlier route with ?thing")

   (Beat "weigh-claims" "weigh-claims" ott.id
    "Ott sits back on his heels. ‘I want to keep it,’ he says. Eva offers another idea: the low tray beside them could hold it in view while they ask again. Osman would rather go back along his route before anyone is quite certain. Ott can carry the bag with him, or move it onto the tray. He asks you which plan to try."
    "The neighbors considered carrying the bag or leaving it visible."
    :after #("recall-route")
    :pattern "weigh the two plans with ?thing")

   (Beat "choose-keep" "choose-keep" ott.id
    "You suggest that Ott keep the bag with him while Osman asks along his route. Ott nods at once. Eva says she will stay with him, and Osman agrees to come back with whatever he finds. ‘I can still be wrong,’ Ott says, looking at the gray edge. For now, though, nobody lifts the bag from the patch."
    "They chose for Ott to keep the bag; it hasn't moved."
    :after #("weigh-claims") :group "bag-plan"
    :pattern "choose the carrying plan with ?thing")

   (Beat "keep-lift" "keep-lift" ott.id
    "Ott gathers the two handles and lifts his cloth bag from the patch. It hangs from his hand, light enough that he can hold it clear of the ground. Eva watches the handles rather than reaching for them. Osman steps aside to give Ott room. The patch is empty now, and the low tray is still waiting beside the path."
    "Ott lifted the bag and holds it."
    :after #("choose-keep")
    :reveal #(#(bag.id ott.id))
    :pattern "lift the bag with ?thing")

   (Beat "keep-handles" "keep-handles" ott.id
    "Ott tries the handles in one hand, then brings them together with the other. ‘They fit,’ he says. He takes a short step beside Eva and stops, looking down at his boots. Eva asks if he wants her to carry anything. ‘No, I've got this,’ he says. Osman smiles, but waits for Ott to look up before speaking."
    "Ott settled the handles in his own hand."
    :after #("keep-lift")
    :pattern "settle the handles with ?thing")

   (Beat "keep-end" "keep-end" ott.id
    "Osman points back the way he came. ‘I'll ask where I stopped. If I find mine, I'll tell you.’ Ott keeps his hand through the handles and nods. Eva offers him her free hand; he takes it with his other one. Ott looks down at the bag and says quietly, ‘If it goes for another walk, it can take me.’"
    "Ott kept the bag while Osman went to ask."
    :after #("keep-handles")
    :pattern "finish the carrying plan with ?thing")

   (Beat "choose-wait" "choose-wait" ott.id
    "You suggest the tray, where everyone can see the bag while Osman asks along his route. Ott pauses, then says, ‘All right. I want to know if he finds his.’ Eva offers to help make a notice. Osman agrees to come back and tell them what he learns. The bag remains on the patch; choosing the tray has not moved it."
    "They chose the tray; the bag hasn't moved."
    :after #("weigh-claims") :group "bag-plan"
    :pattern "choose the waiting plan with ?thing")

   (Beat "wait-spread" "wait-spread" ott.id
    "Ott takes the handles and carries the bag the short distance to the low tray. You hold the tray steady while he spreads the green cloth on it, gray edge on top. The bag is no longer on the patch. ‘There,’ he says. Eva can see it from beside him, and Osman can see it as he turns toward the path."
    "Ott moved the bag from the patch onto the tray."
    :after #("choose-wait")
    :reveal #(#(bag.id tray))
    :pattern "spread the bag with ?thing")

   (Beat "write-notice" "write-notice" eva.id
    "Eva gives you a small card and a pencil. You write ‘Cloth bag found’ in large letters and leave room for someone to say where they last saw a bag. Eva sets the card beside the cloth on the tray. ‘We don't need to write a name as if we were sure,’ she says. Ott reads the words slowly, then nods."
    "A notice was placed beside the bag."
    :after #("wait-spread")
    :reveal #(#(notice tray))
    :pattern "write a notice with ?thing")

   (Beat "wait-end" "wait-end" osman.id
    "Osman reads the card, then looks toward the route he wants to try. ‘I'll come back and tell you what I find,’ he says. Ott leaves the bag on the tray beside the notice and stands close to Eva. Osman takes a step, checks his empty hands, and says quietly, ‘I do know where I left my hands, anyway.’"
    "The bag and notice remained visible on the tray."
    :after #("write-notice")
    :pattern "finish the waiting plan with ?thing")

   (Beat "ott-memory" "ott-memory" ott.id
    "Ott says he remembers the feel of the handles in his hand when he came out. ‘I was thinking about the shop,’ he says. ‘Then I saw something on the path, and I looked down.’ He can't remember setting his bag down. He rubs his thumb against his palm, trying the movement again, but doesn't pretend that it brings the rest back."
    "Ott described his memory of carrying a bag."
    :after #("eva-memory")
    :pattern "hear the handle memory from ?thing")

   (Beat "osman-mistake" "osman-mistake" osman.id
    "‘I saw that line and made a whole story out of it,’ Osman says. He draws a short line in the air with one finger. ‘I was so pleased to think I'd found my bag that I didn't turn the cloth first.’ He laughs once, softly. ‘A seam isn't much of a witness, is it?’ He leaves the question hanging."
    "Osman thought about mistaking the seam for a tear."
    :after #("turn-seam")
    :pattern "discuss the line with ?thing")

   (Beat "eva-edge" "eva-edge" eva.id
    "Eva says she knows cloth well enough to notice the gray trim, but an edge like that could be on more than one bag. ‘Ott's memory matters,’ she says. ‘So does the part he can't remember.’ She holds her fingers a little way apart. ‘A small space can be enough for a mistake, even when everyone is telling what is true.’"
    "Eva explained why the trim alone doesn't settle the claim."
    :after #("compare-trim")
    :pattern "ask about the trim from ?thing")

   (Beat "ott-shop" "ott-shop" ott.id
    "‘I like having a bag for the shop,’ Ott says. ‘It's small, so I can hold it myself.’ He opens and closes his hand as if feeling the handles again. ‘I don't like not knowing where I put things.’ Eva hears him and gives his shoulder a gentle squeeze. Ott gives her a quick smile, then looks back at you."
    "Ott explained why his shop bag matters to him."
    :after #("steady-bag")
    :pattern "ask about the shop bag from ?thing")

   (Beat "osman-return" "osman-return" osman.id
    "Osman says he wants to ask the neighbour he spoke to earlier, rather than guess what happened after he set his own bag down. ‘I might find it there, or I might only find another person who doesn't know,’ he says. ‘Either answer would be better than calling a seam a tear.’ He grins at Ott, who grins back."
    "Osman described what he hoped to learn along his route."
    :after #("recall-route")
    :pattern "ask about the return from ?thing")
   )

  :rooms [street.id home.id]
  :closed [home.id]
  :cast {ott.id street.id eva.id street.id osman.id street.id}
  :props {bag.id street.id patch street.id tray street.id notice None}
  :local {
    patch (Entity "feature" "the clear patch" #("patch")
           "A clear patch of paving beside the public path.")
    tray (Entity "feature" "the low tray" #("tray")
          "A low tray beside the path, wide enough for a small cloth bag.")
    notice (Entity "feature" "the notice" #("notice" "card")
            "A small card with room for a few large words.")}
  :details {
    street.id "Whitepath is paved and open, with a low curb and a grassy verge. A front path leads toward 27 Whitepath."
    home.id "A stone home with a wooden door and gray trim. Its front path meets Whitepath."
    bag.id "A small green cloth bag with gray trim, a plain face and back, and a round edge."
    ott.id "Ott Piper is small, with yellow curls and wire glasses. His voice is soft."
    eva.id "Eva Piper has gray hair and a low voice. She stands close to Ott."
    osman.id "Osman Yildiz has a quiet voice and an easy way of standing."}
  :aliases {ott.id #("ott") eva.id #("eva") osman.id #("osman")
            bag.id #("bag" "cloth bag")}
  :fixtures [bag.id patch tray notice]
  :open-holders {patch "on" tray "on"}
  :answers {
    "where is the bag" bag-place
    "who claims the bag" claim-state
    "what did eva see" witness-state
    "what happened to the line" seam-state
    "what have they decided" choice-state
    "where is the notice" notice-place}
  :village v))

(setv common
 #("steady the corner with ott"
   "hear the other claim from osman"
   "invite a closer look from eva"
   "compare the edge with ott"
   "check the line with osman"
   "ask what she saw from eva"
   "trace the earlier route with osman"
   "weigh the two plans with ott"))

(setv walkthroughs
 {"keep-end"
  (+ common
     #("choose the carrying plan with ott"
       "lift the bag with ott"
       "settle the handles with ott"
       "finish the carrying plan with ott"))
  "wait-end"
  (+ common
     #("choose the waiting plan with ott"
       "spread the bag with ott"
       "write a notice with eva"
       "finish the waiting plan with osman"))})

(setv optional-walkthroughs
 {"keep-end"
  (+ common
     #("hear the handle memory from ott"
       "discuss the line with osman"
       "ask about the trim from eva"
       "ask about the shop bag from ott"
       "ask about the return from osman"
       "choose the carrying plan with ott"
       "lift the bag with ott"
       "settle the handles with ott"
       "finish the carrying plan with ott"))
  "wait-end"
  (+ common
     #("choose the waiting plan with ott"
       "spread the bag with ott"
       "write a notice with eva"
       "hear the handle memory from ott"
       "discuss the line with osman"
       "ask about the trim from eva"
       "ask about the shop bag from ott"
       "ask about the return from osman"
       "finish the waiting plan with osman"))})
