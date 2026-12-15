"A paper lead catches the wrong person."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lead (v.fact "kingfisher-nettle-lead")
      beni (v.fact "beni-saab")
      fia (v.fact "fia-saab")
      salma (v.fact "salma-saab")
      nettle (v.fact "kingfisher-nettle")
      home (v.fact "kingfisher-21-kingfisher-way")
      road (v.fact "kingfisher-way")
      loop-id "nettle-joke-paper-loop"
      board "nettle-joke-board"
      stand "nettle-joke-stand"
      tray "nettle-joke-tray"
      card "nettle-joke-card")

(assert (= (lead.one "owner") beni.id))
(assert (and (lead.allowed? "shift" beni.id)
             (= (lead.attribute "base") "nylon")))
(assert (and (= (nettle.one "owner") beni.id)
             (= (lead.one "used-with") nettle.id)))
(assert (and (= (home.one "street") road.id)
             (= (get home.fields "access") "family")
             (in "leat-road" (road.targets "joins"))))
(assert (and (= (get beni.fields "pronouns") "he")
             (= (get fia.fields "pronouns") "she")
             (= (get salma.fields "pronouns") "she")))

(setv entry-room road.id
      anchor-facts #("kingfisher-nettle-lead" "beni-saab" "fia-saab"
                     "salma-saab" "kingfisher-nettle"
                     "kingfisher-21-kingfisher-way" "kingfisher-way"))

(defn loop-place [w] (at-item w loop-id))
(defn lead-place [w] (at-item w lead.id))
(defn card-place [w] (at-item w card))

(defn mistake-state [w]
  (if (in "lift-loop" w.story)
    "Salma thought the red paper loop was Nettle's lead. When she picked it up, it bent in her hand."
    "Salma has called out about a red loop on the paving, but hasn't picked it up yet."))

(defn plan-state [w]
  (cond
    (in "choose-stand" w.story)
      "Salma chose to stand the loop around a card. She wants Fia to see the red shape first."
    (in "choose-tray" w.story)
      "Salma chose to lay the loop flat on a tray. The whole card can be seen at once."
    (in "compare" w.story)
      "Salma has two ideas: stand the loop around a card, or lay it flat beside one. She hasn't chosen yet."
    True "Salma hasn't chosen a return trick."))

(defn fia-state [w]
  (if (in "hear-fia" w.story)
    "Fia meant Beni to see the red loop and think he had left Nettle's lead on the paving. Salma saw it first."
    "Fia hasn't yet explained the red loop."))

(setv story-type
 (connected-story
  "The Red Loop Returns"
  road.id
  "‘Beni, your lead!’ Salma points at a red loop on the paving. Fia puts a hand over her mouth. Beni stands with Nettle beside him, one hand at his side. On the grass verge are Fia's flat board, a low wooden stand and a tray. The afternoon air is warm, and a small breeze moves the edge of the loop."
  "Find out who was taken in, then help Salma make a return trick for Fia."
  {"stand-end" #("loop-standing" "The red loop stands around Salma's card on the low stand.")
   "tray-end" #("loop-flat" "The red loop lies flat beside Salma's card on the tray.")}
  #(
   (Beat "lift-loop" "hear-salma" salma.id
    "Salma bends and picks up the red loop. It folds against her fingers with a dry crackle. ‘Oh! Paper.’ She looks at Fia, then laughs at herself. ‘I was sure it was the lead from here.’ The loop has a crease now. Salma holds it carefully, with the bent side against her palm."
    "Salma took the paper loop for the lead by mistake and creased it."
    :reveal #(#(loop-id salma.id))
    :pattern "hear ?thing out")

   (Beat "hear-fia" "question-fia" fia.id
    "Fia lets her hand fall. ‘It was for Beni! I thought he'd see it and think he'd left the lead on the ground.’ She had folded the red paper into a loop before he came outside. Salma got there first. Fia looks at the crease and says, ‘I didn't think it would bend so easily.’"
    "Fia explained that her trick was meant for Beni."
    :after #("lift-loop")
    :pattern "question ?thing about the loop")

   (Beat "show-lead" "consult-beni" beni.id
    "Beni opens his hand enough to show the real lead. Its red nylon is light and its trim is gray; it has no mark on it. ‘I brought this out myself,’ he says in his low voice. Nettle stands beside him, looking toward Fia. The lead isn't attached; Beni keeps hold of it."
    "Beni showed that he has Nettle's nylon lead."
    :after #("hear-fia")
    :pattern "consult ?thing about the lead")

   (Beat "set-loop" "settle-loop" salma.id
    "Salma sets the paper loop on Fia's flat board, with the crease on top. The breeze lifts one edge, then lets it fall. ‘I'd like a turn,’ she says. Fia grins, but Salma holds up a finger. ‘A surprise, not a pull on anyone's things.’ Beni looks from the loop to the little stand."
    "Salma placed the creased paper loop on the board."
    :after #("show-lead")
    :reveal #(#(loop-id board))
    :pattern "settle the loop with ?thing")

   (Beat "compare" "weigh-ideas" salma.id
    "Salma asks Fia to close her eyes while she and the visitor make a surprise. Quietly, she offers two ideas: stand the loop around a card on the low stand, or lay it flat beside the card on the tray. ‘The flat one looks worse,’ she whispers, ‘but Fia could read every word at once.’"
    "Salma offered two ways to make the loop return while Fia closed her eyes."
    :after #("set-loop")
    :pattern "weigh the ideas with ?thing")

   (Beat "choose-stand" "choose-stand" salma.id
    "You point to the low stand. Salma nods and whispers, ‘The red shape first, then the words inside it.’ Beni turns a little so Fia can't see past him if she opens an eye too soon. Salma has only chosen the idea; the paper loop is still on the board."
    "Salma chose the standing surprise."
    :after #("compare") :group "return-choice"
    :pattern "choose the standing surprise with ?thing")

   (Beat "raise-loop" "raise-loop" salma.id
    "At Salma's nod, you lift the paper loop from the board and set it upright on the low stand. The crease makes one side lean. You turn that side toward the wooden support, and the loop stays up. Salma keeps her voice low. ‘Good. There's room inside it for my card.’"
    "The visitor stood the paper loop on the low stand."
    :after #("choose-stand")
    :reveal #(#(loop-id stand))
    :pattern "raise the paper loop with ?thing")

   (Beat "frame-card" "frame-card" salma.id
    "Salma takes a small card from her pocket and writes on it: ‘Hello, Fia. You caught me!’ She slips it inside the standing loop, where it rests on the stand. The red paper frames the words. Beni peers through the opening and smiles. ‘She'll see the loop before she sees who wrote that.’"
    "Salma placed her card inside the standing loop."
    :after #("raise-loop")
    :reveal #(#(card stand))
    :pattern "frame the card with ?thing")

   (Beat "stand-end" "unveil-stand" fia.id
    "‘Now,’ Salma says. Fia opens her eyes and sees the red loop standing on the low stand. She bends to read the card inside it. ‘I caught you, and you caught me looking!’ Salma laughs. The crease is still there, but the loop stays upright around the card as Fia reads it again."
    "Fia saw Salma's card with the standing loop around it."
    :after #("frame-card")
    :pattern "unveil the standing surprise to ?thing")

   (Beat "choose-tray" "choose-tray" salma.id
    "You point to the tray. Salma smiles. ‘Flat, then. She may think the loop has come to a bad end before she sees the card.’ Beni keeps Fia company while she waits with her eyes closed. Salma has chosen the idea, but the paper loop remains on the board for now."
    "Salma chose the flat surprise."
    :after #("compare") :group "return-choice"
    :pattern "choose the flat surprise with ?thing")

   (Beat "flatten-loop" "flatten-loop" salma.id
    "You lift the paper loop from the board and lay it flat on the tray. Its crease opens a little, though the red shape no longer stands like a lead. Salma looks pleased rather than sorry. ‘Now there's room beside it,’ she whispers. The tray keeps the paper off the grass."
    "The visitor laid the paper loop flat on the tray."
    :after #("choose-tray")
    :reveal #(#(loop-id tray))
    :pattern "flatten the paper loop with ?thing")

   (Beat "place-card" "place-card" salma.id
    "Salma takes a small card from her pocket and writes on it: ‘Hello, Fia. You caught me!’ She puts it beside the flattened loop on the tray. Nothing covers the words. Beni looks down and says softly, ‘She can read that from where she's standing.’ Salma gives the card a small straightening tap."
    "Salma placed her card beside the flat loop."
    :after #("flatten-loop")
    :reveal #(#(card tray))
    :pattern "place the card beside the loop with ?thing")

   (Beat "tray-end" "unveil-tray" fia.id
    "‘Now,’ Salma says. Fia opens her eyes and sees the flattened red loop. ‘Oh, I thought it had come apart!’ Then she reads the whole card from where she stands. She laughs and comes closer. The loop lies beside the card, and the crease is easy to see; the words are easy to see, too."
    "Fia saw the flat loop and read Salma's card at once."
    :after #("place-card")
    :pattern "unveil the flat surprise to ?thing")

   (Beat "fia-detail" "probe-fia" fia.id
    "Fia says she picked red paper because Beni's lead is red. ‘I didn't make a clip or anything. I thought a quick look would do it.’ She had hoped to hear Beni call out before she showed him the fold. Instead, Salma was the one who called. Fia gives her an open smile."
    "Fia described how she made the quick trick."
    :after #("hear-fia")
    :pattern "probe ?thing about the trick")

   (Beat "salma-detail" "hear-mistake" salma.id
    "‘I saw red on the paving and thought of the lead,’ Salma says. ‘Then I picked it up and felt the paper fold.’ She rubs her thumb against her finger, remembering the dry crackle. ‘I was ready to tell Beni he'd dropped it. Fia didn't even have to say a word.’"
    "Salma described the look and feel that changed her mind."
    :after #("lift-loop")
    :pattern "hear ?thing describe the mistake")

   (Beat "beni-detail" "compare-materials" beni.id
    "Beni says the real lead is nylon, not paper. ‘It has gray trim, too. I can see why a red loop might catch someone's eye, though.’ He speaks to Nettle, which turns its head toward him. ‘Fia was counting on a quick look, not a close one,’ he adds with a smile."
    "Beni compared the nylon lead with Fia's paper loop."
    :after #("show-lead")
    :pattern "compare the materials with ?thing")

   (Beat "salma-detail-plan" "invite-design" salma.id
    "Salma says she wants Fia to have a surprise she can enjoy even after she knows how it works. ‘A card gives her something to find or read. The loop can be part of it, crease and all.’ She speaks quietly, with a quick smile. ‘I don't need to make it look just like a lead.’"
    "Salma explained why she wants a card in the return trick."
    :after #("compare")
    :pattern "invite ?thing to explain her design")
  )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {beni.id road.id fia.id road.id salma.id road.id nettle.id road.id}
  :props {lead.id beni.id loop-id road.id board road.id stand road.id
          tray road.id card None}
  :local {loop-id (Entity "feature" "the red paper loop" #("paper loop" "loop")
                          "A loop of red paper, folded to hold its shape.")
          board (Entity "feature" "the flat board" #("board")
                        "Fia's flat board rests on the grass verge.")
          stand (Entity "feature" "the low stand" #("stand")
                        "A low wooden stand rests on the grass verge.")
          tray (Entity "feature" "the tray" #("tray")
                       "A shallow tray rests on the grass verge.")
          card (Entity "feature" "Salma's card" #("card")
                       "A small card with Salma's words for Fia.")}
  :fixtures [lead.id loop-id board stand tray card]
  :open-holders {board "on" stand "on" tray "on"}
  :aliases {beni.id #("beni") fia.id #("fia") salma.id #("salma")
            nettle.id #("nettle") lead.id #("lead" "nettles lead")}
  :answers {"where is the paper loop" loop-place
            "where is nettles lead" lead-place
            "where is the card" card-place
            "what did salma mistake" mistake-state
            "what did salma choose" plan-state
            "what did fia mean" fia-state}
  :village v))

(setv common
  #("hear salma out"
    "question fia about the loop"
    "consult beni about the lead"
    "settle the loop with salma"
    "weigh the ideas with salma")
  stand-route
  #("choose the standing surprise with salma"
    "raise the paper loop with salma"
    "frame the card with salma"
    "unveil the standing surprise to fia")
  tray-route
  #("choose the flat surprise with salma"
    "flatten the paper loop with salma"
    "place the card beside the loop with salma"
    "unveil the flat surprise to fia")
  longer-common
  #("hear salma out"
    "hear salma describe the mistake"
    "question fia about the loop"
    "probe fia about the trick"
    "consult beni about the lead"
    "compare the materials with beni"
    "settle the loop with salma"
    "weigh the ideas with salma"
    "invite salma to explain her design"))

(setv walkthroughs
  {"stand-end" (+ common stand-route)
   "tray-end" (+ common tray-route)}
  optional-walkthroughs
  {"stand-end" (+ longer-common stand-route)
   "tray-end" (+ longer-common tray-route)})
