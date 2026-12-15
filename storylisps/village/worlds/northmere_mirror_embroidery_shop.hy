"An embroidery surprise takes an unexpected turn on Dock Leaf."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      shop (v.fact "mirror-embroidery-shop")
      street (v.fact "dock-leaf")
      turn (v.fact "mirror-turn")
      bryn (v.fact "bryn-lake")
      nell (v.fact "nell-lake")
      orla (v.fact "orla-finn"))

(assert (= (get shop.fields "access") "staff"))
(assert (shop.allowed? "manage" bryn.id))
(assert (= (shop.one "street") street.id))
(assert (in turn.id (street.targets "joins")))
(assert (and (= (get bryn.fields "pronouns") "they")
             (= (get nell.fields "pronouns") "she")
             (= (get orla.fields "pronouns") "she")))

(setv entry-room street.id
      anchor-facts #("mirror-embroidery-shop" "dock-leaf" "mirror-turn"
                     "bryn-lake" "nell-lake" "orla-finn")
      cloth "blue-surprise-cloth"
      patch "blue-surprise-patch"
      board "blue-surprise-board"
      crate "blue-surprise-crate"
      paper "blue-surprise-paper"
      packet "blue-surprise-packet")

(defn cloth-place [w]
  (at-item w cloth))

(defn paper-place [w]
  (at-item w paper))

(defn packet-place [w]
  (at-item w packet))

(defn chosen-plan [w]
  (cond
    (in "cloth-in-packet" w.story)
      "The folded cloth is in the open packet on the crate."
    (in "cloth-on-board" w.story)
      "The folded cloth is on the board, with its picture turned down."
    (in "choose-packet" w.story)
      "The packet is the choice. The cloth has not been moved into it yet."
    (in "choose-board" w.story)
      "The board is the choice. The cloth has not been moved onto it yet."
    (in "compare" w.story)
      "Bryn and Orla have compared the board and the packet. Neither has been chosen."
    True
      "There is no plan for the cloth yet."))

(defn nell-sight [w]
  (cond
    (in "slip" w.story)
      "Nell saw a blue corner fall. She has not seen the picture inside the fold."
    True
      "Nell can see Bryn holding a folded blue cloth. She has not seen its picture."))

(defn orla-knowledge [w]
  (cond
    (in "tell-orla" w.story)
      "Orla knows which edge is wet and that the picture must stay inside the fold. She does not know what the picture is."
    (in "paper-test" w.story)
      "Orla has seen the damp mark on the paper, but Bryn has not yet told her which side of the cloth to keep hidden."
    True
      "Orla has not been told what is inside Bryn's fold."))

(defn paper-history [w]
  (if (in "paper-test" w.story)
    "Orla laid her paper on the patch to test it. A dark mark showed up on the paper; she saw that the patch was damp."
    "Orla has not tested the patch with her paper."))

(setv story-type
  (connected-story
    "Bryn's Blue Corner"
    street.id
    "A blue corner jumps out of Bryn's hands in front of Mirror Embroidery Shop. Nell reaches for it, but Bryn says, ‘Wait!’ The folded cloth tips toward the paving. Orla turns at the sound. Behind them the shop's wide window shows the reflection of the pale street; its door is shut. Bryn has sewn a little boat for Nell and wants the picture to stay a surprise. Orla can't see the picture, and she doesn't yet know how to help."
    "Help Bryn and Orla get the fallen cloth off the damp patch without showing Nell the picture."
    {"board-end" #("blue-on-board" "The folded cloth rests on the board, its damp edge open to the air.")
     "packet-end" #("blue-in-packet" "The folded cloth rests inside the open packet on the crate.")}
    #((Beat "slip" "steady-cloth" bryn.id
       "You reach with Bryn for the blue corner. It slips between your fingers and lands on the paving with a soft clap. Bryn catches Nell before she can pick it up. ‘Oh, no. That was my best fold.’ The picture is still inside, but one edge of the cloth lies across a dark patch. Nell looks at your empty hand. ‘Did it run away?’"
       "The attempt missed; the folded cloth fell onto the patch."
       :reveal #(#(cloth patch))
       :pattern "steady the cloth with ?thing")
      (Beat "nell-waits" "invite-wait" nell.id
       "You ask Nell to stand with you while Bryn looks at the fallen cloth. She puts her boots together and peers around your elbow. ‘I saw blue,’ she says in her low voice. ‘Is it a boat?’

Bryn's quick smile gives nothing away. ‘You can guess, but please don't lift that corner yet.’ Nell agrees to wait, though she keeps watching the patch."
       "Nell agreed to wait without lifting the fold."
       :after #("slip") :pattern "invite ?thing to wait")
      (Beat "edge" "inspect-edge" bryn.id
       "Bryn crouches beside the cloth and touches only its outer hem. Their finger comes away dark with damp. The picture is still covered by the fold. ‘It wasn't wet in my hand,’ they say. ‘The paving looked dry from up there.’ Nell bends her knees to see the finger, and Bryn holds it up for her instead. She nods as if this is useful information."
       "Bryn found damp on the outer hem."
       :after #("nell-waits") :pattern "inspect the edge with ?thing")
      (Beat "offer" "welcome-help" orla.id
       "Orla steps closer, her voice soft. ‘I can help, if you tell me what to do. I don't need to see it.’

Bryn glances at Nell and then at the cloth. ‘I want to keep the picture a surprise.’ Orla nods, but she is looking at the paving, not the fold. ‘Then perhaps I should find out whether the ground is wet first.’"
       "Orla offered help without asking to see the picture."
       :after #("edge") :pattern "welcome help from ?thing")
      (Beat "paper-test" "test-paving" orla.id
       "Orla draws a piece of pale paper from her pocket and lays it on the patch beside the cloth. ‘That ought to give us a dry place,’ she says. When she lifts one corner, a dark square has come through.

‘No, that's backwards. The paper gets wet too.’ She leaves it beside the cloth so Bryn can see the mark. Nell points at it. ‘A little window!’"
       "Orla tested the patch; her paper picked up a damp mark."
       :after #("offer") :reveal #(#(paper patch))
       :pattern "test the paving with ?thing")
      (Beat "tell-orla" "share-directions" bryn.id
       "You suggest that Bryn tell Orla how to handle the cloth, without telling her what is sewn on it. Bryn points to the damp hem. ‘That edge needs air. The picture is inside; please keep the fold turned down.’ ‘Oh,’ says Orla. ‘I can do that.’ She keeps her eyes on the hem. Nell tries to see past her, but the blue fold stays closed."
       "Bryn gave Orla the handling directions, not the picture."
       :after #("paper-test") :pattern "share directions with ?thing")
      (Beat "compare" "weigh-places" orla.id
       "Orla points to a small board beside the shop and to the dry paper packet in her hand. The board would let the damp edge catch the air. The packet could sit on the crate and hold the fold together, but the edge would dry more slowly.

‘The packet sounds worse for drying,’ Bryn says. Orla answers, ‘Yes. It also keeps the fold from opening if the air moves it.’"
       "Orla compared the board's air with the shelter of the packet."
       :after #("tell-orla") :pattern "weigh the places with ?thing")

      (Beat "choose-board" "choose-air" bryn.id
       "You point to the board. Bryn looks at the damp edge and nods. ‘Air first, then. We can keep the picture turned down while it dries.’

Nell asks whether blue dries faster than red. ‘I don't know,’ Bryn says. ‘We can watch this edge and see what happens to it.’ The cloth remains on the patch while they make room beside the board."
       "Bryn chose the board; the cloth stayed on the patch."
       :after #("compare") :group "cloth-place-choice"
       :pattern "choose air with ?thing")
      (Beat "cloth-on-board" "lift-to-board" bryn.id
       "You take one outer corner while Bryn holds the other. Together you lift the folded cloth off the patch and lay it on the board, picture side down. The damp hem hangs over the near edge; the rest lies flat. Orla watches the fold rather than reaching across it. Nell sees blue cloth on the board but cannot see the stitches underneath."
       "You and Bryn moved the folded cloth onto the board."
       :after #("choose-board") :reveal #(#(cloth board))
       :pattern "lift the cloth to the board with ?thing")
      (Beat "board-fold" "tend-fold" bryn.id
       "A corner of the fold starts to rise. You hold the board steady while Bryn settles the corner back down, leaving the damp hem out in the air. They don't turn the cloth over.

‘That part can dry without Nell seeing it,’ Bryn says. Nell puts her chin in her hands. ‘I can watch the edge,’ she offers. ‘Just the edge.’"
       "Bryn settled the fold with the damp hem exposed."
       :after #("cloth-on-board") :pattern "tend the fold with ?thing")
      (Beat "board-end" "watch-edge" nell.id
       "Nell stands beside you and watches the dark edge against the board. A small part of it has already gone paler. She opens her mouth to ask another question, then presses her lips together and smiles.

Bryn sits on their heels beside her. ‘You may keep guessing,’ they say. ‘When it's dry, I'll show you the whole thing.’ Orla leaves them to their watch."
       "Nell watched the edge of the cloth on the board."
       :after #("board-fold") :pattern "watch the edge with ?thing")

      (Beat "choose-packet" "choose-shelter" bryn.id
       "You point to Orla's packet. Bryn considers the damp hem, then nods. ‘It will take longer to dry, but I won't have to keep catching the fold.’

Orla opens her hand so Bryn can see that the packet is dry inside. Nell leans toward it. ‘A house for blue?’ she asks. The cloth is still on the patch, not in the packet."
       "Bryn chose the packet; the cloth stayed on the patch."
       :after #("compare") :group "cloth-place-choice"
       :pattern "choose shelter with ?thing")
      (Beat "set-packet" "set-packet" orla.id
       "Orla opens the dry packet and sets it on the crate, well away from her wet test paper. Its mouth stays open, wide enough for the folded cloth.

‘This isn't a quick way to dry it,’ she says, ‘but the sides will help hold the fold.’ Bryn looks inside without putting the cloth there yet. Nell taps the side of the crate and waits."
       "Orla moved the open packet from her hand to the crate."
       :after #("choose-packet") :reveal #(#(packet crate))
       :pattern "set the packet on the crate with ?thing")
      (Beat "cloth-in-packet" "slide-into-packet" bryn.id
       "You hold the packet open while Bryn lifts the cloth by its outer corners. They slide the folded cloth inside, with the damp hem nearest the opening. The picture stays underneath.

Nell can see the blue edge in its paper house. Orla lets go of the crate. ‘There's room around that edge,’ she says. ‘Not as much air as on the board, but it isn't shut in tight.’"
       "Bryn moved the folded cloth into the open packet."
       :after #("set-packet") :reveal #(#(cloth packet))
       :pattern "slide the cloth into the packet with ?thing")
      (Beat "packet-end" "guard-surprise" nell.id
       "Nell looks into the packet from the side and sees only blue. ‘It's hiding well,’ she says. She puts one hand behind her back and keeps the other at her side.

Bryn smiles at Orla. ‘I can leave the fold here while we wait for the edge.’ Orla gives Nell a little bow. ‘A good house needs a good watcher.’ Nell stands taller."
       "Nell watched the folded cloth in its packet."
       :after #("cloth-in-packet") :pattern "guard the surprise with ?thing")

      (Beat "optional-guess" "trade-guesses" nell.id
       "Nell tells you her first guess was a boat because blue is the color of water. Now she thinks it might be a very small sky. ‘Or a big blue boot,’ she adds, looking down at her own.

Bryn laughs, but doesn't say which guess is right. Nell seems happy to have made them laugh and begins to think of another blue thing."
       "Nell offered more guesses without seeing the picture."
       :after #("compare") :pattern "trade guesses with ?thing")
      (Beat "optional-paper" "study-mark" orla.id
       "Orla describes the dark square that showed up when she put the paper on the patch. ‘I thought paper would give us a dry place. I forgot to ask what was under the paper.’ She makes a small square in the air with a finger. ‘That mark told me more than my first look did.’ Nell makes a square too, though hers comes out round."
       "Orla explained what her paper test showed."
       :after #("compare") :pattern "study the mark with ?thing")
      (Beat "optional-secret" "discuss-secret" bryn.id
       "Bryn lowers their voice while Nell is busy making shapes in the air. ‘I nearly told Orla nothing at all. Then she had to guess how to help.’

They point to their own sleeve. ‘She needed to know which edge was wet and which side to keep down. She didn't need the picture.’ Bryn looks over at Nell and raises a finger to their lips."
       "Bryn distinguished the handling directions from the surprise."
       :after #("compare") :pattern "discuss the secret with ?thing")
      (Beat "optional-board" "feel-board" orla.id
       "You touch a clear corner of the board. It feels smooth and dry under your fingers. Orla runs a finger along the edge and finds a little rough place.

‘We can use the broad middle,’ she says. ‘No need to pull anything across that corner.’ She leaves the board where it is. Nell tries the same clear corner and says it feels warm."
       "You and Orla felt the board's surface and edge."
       :after #("compare") :pattern "feel the board with ?thing")
      (Beat "optional-packet" "test-mouth" orla.id
       "Orla shows you how the mouth of the paper packet opens and how its sides stand when it is open. ‘Not a box,’ she says, ‘but enough to keep a fold together if we leave it alone.’ Nell makes a mouth with her hands. Orla makes hers wider, and Nell copies her. Bryn watches them for a moment and smiles at their silent conversation."
       "Orla showed how the sides of the packet can support a fold."
       :after #("compare") :pattern "test the packet mouth with ?thing")
      (Beat "optional-window" "find-window" nell.id
       "Nell points at the wide shop window. In the glass she can see Bryn, Orla, you, and a piece of the pale street. She stands on her toes to make herself taller in the reflection. ‘Can the window see the picture?’ she asks. Bryn turns toward the glass. ‘Not from there,’ they say. Nell drops back onto her heels, pleased with the answer."
       "Nell found the group's reflections in the shop window."
       :after #("compare") :pattern "find the window with ?thing"))
    :rooms [street.id turn.id shop.id]
    :closed [shop.id]
    :cast {bryn.id street.id nell.id street.id orla.id street.id}
    :props {cloth bryn.id patch street.id board street.id crate street.id
            paper orla.id packet orla.id}
    :local {cloth (Entity "feature" "the blue cloth" #("blue cloth" "cloth")
                   "A square of blue cloth with a hem and a folded corner.")
            patch (Entity "feature" "the dark patch" #("patch")
                   "A dark patch on the paving.")
            board (Entity "feature" "the small board" #("board")
                   "A small board beside the shop, with a broad middle and a rough corner.")
            crate (Entity "feature" "the wooden crate" #("crate")
                   "A wooden crate beside the shop.")
            paper (Entity "feature" "the pale paper" #("paper")
                   "A piece of pale paper with square corners.")
            packet (Entity "feature" "the paper packet" #("packet")
                    "A paper packet with sides that can stand open.")}
    :fixtures [cloth patch board crate paper packet]
    :open-holders {patch "on" board "on" crate "on" packet "in"}
    :aliases {bryn.id #("bryn") nell.id #("nell") orla.id #("orla")}
    :answers {"where is the blue cloth" cloth-place
              "where is the pale paper" paper-place
              "where is the paper packet" packet-place
              "what is the plan" chosen-plan
              "what did nell see" nell-sight
              "what does orla know" orla-knowledge
              "what happened to the paper" paper-history}
    :village v))

(setv common
  #("steady the cloth with bryn"
    "where is the blue cloth"
    "invite nell to wait"
    "inspect the edge with bryn"
    "welcome help from orla"
    "test the paving with orla"
    "share directions with bryn"
    "weigh the places with orla"))

(setv board-route
  #("choose air with bryn"
    "where is the blue cloth"
    "lift the cloth to the board with bryn"
    "where is the blue cloth"
    "tend the fold with bryn"
    "watch the edge with nell"))

(setv packet-route
  #("choose shelter with bryn"
    "where is the blue cloth"
    "set the packet on the crate with orla"
    "where is the blue cloth"
    "slide the cloth into the packet with bryn"
    "where is the blue cloth"
    "guard the surprise with nell"))

(setv walkthroughs
  {"board-end" (+ common board-route)
   "packet-end" (+ common packet-route)})

(setv optional-walkthroughs
  {"board-end"
   (+ common
      #("trade guesses with nell"
        "study the mark with orla"
        "discuss the secret with bryn"
        "feel the board with orla"
        "test the packet mouth with orla"
        "find the window with nell"
        "what does orla know"
        "what did nell see")
      board-route)})
