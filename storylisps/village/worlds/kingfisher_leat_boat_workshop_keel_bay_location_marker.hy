"Fia's Near Berth"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "leat-boat-workshop-keel-bay-location-marker")
      workshop (v.fact "leat-boat-workshop")
      bay (v.fact "leat-boat-workshop-keel-bay")
      street (v.fact "kingfisher-way")
      beni (v.fact "beni-saab")
      fia (v.fact "fia-saab")
      rami (v.fact "rami-saab"))

(assert (and (= (marker.one "owner") workshop.id)
             (= (marker.one "kept-at") bay.id)))
(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "hue") "blue")
             (marker.allowed? "shift" beni.id)))
(assert (and (= (get workshop.fields "access") "staff")
             (= (get bay.fields "access") "staff")))
(assert (and (= (street.attribute "access") "open")
             (in "leat-road" (street.targets "joins"))))
(assert (and (= (get beni.fields "pronouns") "he")
             (= (get fia.fields "pronouns") "she")
             (= (get rami.fields "pronouns") "he")
             (in beni.id (fia.targets "parent"))))

(setv entry-room street.id
      anchor-facts #("leat-boat-workshop-keel-bay-location-marker"
                     "leat-boat-workshop" "leat-boat-workshop-keel-bay"
                     "kingfisher-way" "beni-saab" "fia-saab" "rami-saab")
      board "near-berth-board"
      middle "near-berth-middle"
      near "near-berth-near"
      far "near-berth-far"
      boat "near-berth-boat"
      sheet "near-berth-sheet"
      tray "near-berth-tray"
      bead "near-berth-bead"
      card "near-berth-card"
      arrow "near-berth-arrow")

(defn marker-place [w] (at-item w marker.id))
(defn boat-place [w] (at-item w boat))
(defn sheet-place [w] (at-item w sheet))
(defn arrow-place [w]
  (if (in "find-arrow" w.story)
    (at-item w arrow)
    "The arrow hasn't been uncovered yet."))

(defn turn-state [w]
  (cond
    (in "move-near" w.story) "Fia has taken her turn and moved the boat to the near berth."
    (in "accept-far" w.story) "Fia accepted the far berth as her turn."
    (in "rebuild-turn" w.story) "It was Fia's turn when the sheet fell. She had said near."
    True "The players haven't yet put together whose turn was interrupted."))

(defn mistake-state [w]
  (cond
    (in "move-near" w.story)
      "Rami moved the boat to the far berth by mistake. After it was returned to the middle, Fia moved it to the near berth."
    (in "restore-boat" w.story)
      "Rami moved the boat to the far berth by mistake. He has since returned it to the middle."
    (in "wrong-turn" w.story)
      "Rami moved the boat from the middle to the far berth, thinking it was his turn."
    True "Rami hasn't moved the boat since the sheet fell."))

(defn game-state [w]
  (cond
    (in "find-arrow" w.story) "Fia has one point, and the arrow under the far berth is visible for the next round."
    (in "move-near" w.story) "Fia chose the near berth for one point; the far berth is clear, but the arrow hasn't been uncovered yet."
    (in "accept-far" w.story) "Fia accepted two points at the far berth. The boat still covers the arrow."
    True "The far berth is worth two points. The near berth is worth one and lets the player make an arrow visible for the next round."))

(defn witness-state [w]
  (if (in "hear-beni" w.story)
    "Beni heard Fia say near just before the sheet fell. He saw her reach toward the game, but he didn't see a move before the sheet covered it."
    "Beni hasn't yet said what he heard and saw."))

(setv story-type
 (connected-story
  "Fia's Near Berth" street.id
  "A gust drops a sheet of paper over Fia and Rami's little boat game on Kingfisher Way. ‘Wait!’ Fia says, but Rami has already reached for the boat under the paper. Beni, standing beside the game, catches the tray before it follows the sheet. The workshop door is behind him; the game is on the public street."
  "Find out whose turn the gust interrupted, then let Rami offer a way to resume."
  {"far-end" #("two-points" "The boat stays at the far berth, with Fia's bead beside it.")
   "near-end" #("arrow-found" "The boat rests at the near berth, and the arrow is ready for the next round.")}
  #(
   (Beat "lift-sheet" "lift-sheet" fia.id
    "You hold the corner while Fia lifts the sheet from the game. Under it, the little boat is still at the middle berth. Rami pulls his hand back with a smile. ‘I didn't get it yet.’ Fia lays the sheet on Beni's tray. ‘Good. I was saying something when the paper came down, and I want you to hear it.’"
    "Fia lifted the sheet; the boat is still in the middle."
    :reveal #(#(sheet tray))
    :pattern "lift the sheet with ?thing")
   (Beat "fetch-marker" "fetch-marker" beni.id
    "Beni glances at the workshop door. ‘I was going to wipe the Keel Bay marker and set it outside for a moment. Wait here; I'll fetch it.’ He goes inside and returns with the small blue wooden tag in his hand. Its gray trim catches the light. ‘The high shelf is its usual place. This one marks Keel Bay, not a score.’"
    "Beni brought the Keel Bay marker out from its shelf."
    :after #("lift-sheet") :reveal #(#(marker.id beni.id))
    :pattern "fetch the bay marker with ?thing")
   (Beat "set-marker" "set-marker" beni.id
    "Beni wipes the tag with his sleeve and sets it on the tray, clear of the paper. He turns its rounded end toward the workshop. ‘There. I can see which one it is while I'm out here.’ Fia points at the blue tag, then at the blue bead for the game. ‘Same colour, different job,’ Beni says with a smile."
    "Beni placed the marker on the tray."
    :after #("fetch-marker") :reveal #(#(marker.id tray))
    :pattern "set out the marker with ?thing")
   (Beat "wrong-turn" "wrong-turn" rami.id
    "Rami slides the game boat from the middle to the far berth. Its wooden bottom gives a little scrape. ‘Two points for me,’ he says. Fia's hand comes down beside the board. ‘No, you heard me! That was my turn.’ Rami looks from her hand to the boat. ‘I thought you said it was mine.’ Neither of them moves it again."
    "Rami moved the boat to the far berth by mistake."
    :after #("set-marker") :reveal #(#(boat far))
    :pattern "watch the move with ?thing")
   (Beat "fia-memory" "fia-memory" fia.id
    "‘I said near,’ Fia tells you. She points to the berth closest to her, not to the blue marker on the tray. ‘I wanted the arrow for the next round. Then Beni tapped the tray, and the paper came over the boat.’ She looks at Rami. ‘You can ask Beni. He was right here when I said it.’"
    "Fia recalled saying near before the sheet fell."
    :after #("wrong-turn") :pattern "hear the first words from ?thing")
   (Beat "hear-beni" "hear-beni" beni.id
    "Beni rests a finger on the edge of the tray. ‘I heard Fia say near. I tapped this because it was slipping, then the sheet flew over the game.’ His voice is low, but Rami bends close to listen. ‘I saw Fia reach out before that. I didn't see a move before the sheet covered the boat.’"
    "Beni recalled Fia saying near and reaching toward the game."
    :after #("fia-memory") :pattern "hear the tray tap from ?thing")
   (Beat "rami-memory" "rami-memory" rami.id
    "Rami pushes his glasses up. ‘I heard “here” when the tray made a clack. I thought Fia meant I should go. Then the paper came down, and I reached under it.’ He looks at the far berth. ‘I didn't get hold of the boat until you lifted the sheet. I was so ready to go that I moved it without asking again.’"
    "Rami explained why he thought it was his turn."
    :after #("hear-beni") :pattern "hear the clack from ?thing")
   (Beat "rebuild-turn" "rebuild-turn" board
    "You point to the middle berth, then to Fia. The boat was still in the middle when the sheet came up; Fia had said near before it fell. Rami's move came afterward. Fia nods. ‘That's it. I hadn't moved yet.’ Rami takes a breath. ‘Then I took your turn away. I'm sorry, Fia.’"
    "The players confirmed that Fia's turn was interrupted."
    :after #("rami-memory") :pattern "rebuild the turn with ?thing")
   (Beat "offer-ways" "offer-ways" fia.id
    "Fia taps the near berth. ‘One point here, and I get to make the arrow under the far berth visible for next time. Two points there, but the boat stays over the arrow.’ Rami offers to put the boat back, or to let her count his move as hers. Fia considers. ‘You choose what to offer. I'll tell you if I agree.’"
    "Fia explained the two berth choices and invited Rami to offer a way forward."
    :after #("rebuild-turn") :pattern "weigh the berths with ?thing")
   (Beat "offer-far" "offer-far" rami.id
    "Rami points to the boat without touching it. ‘Would you take the two points there as your turn? I know you wanted near. You don't have to say yes.’ Fia looks at the covered far berth, then at the blue bead. ‘I might like those two points,’ she says. The boat remains where Rami put it; she has not yet accepted."
    "Rami offered Fia the far berth without moving the boat."
    :after #("offer-ways") :group "resume-choice"
    :pattern "offer the far berth with ?thing")
   (Beat "accept-far" "accept-far" fia.id
    "‘All right. This time I'll count it as mine,’ Fia says. She picks up the blue bead from the tray and sets it beside the boat at the far berth. ‘Two points. But I don't get to see the arrow.’ Rami waits until her hand is clear before looking at the bead. The boat hasn't moved from his mistaken placement."
    "Fia accepted the far berth and placed her bead beside the boat."
    :after #("offer-far") :reveal #(#(bead far))
    :pattern "accept the far berth with ?thing")
   (Beat "move-card" "move-card" rami.id
    "Rami takes the score card from the tray and lays it beside the board. He points to the two marks for the far berth. ‘Those are yours, not mine.’ Fia checks the marks and gives a short nod. The boat covers the place where the arrow is hidden, so neither player turns it up for this round."
    "Rami moved the score card beside the board and gave Fia credit."
    :after #("accept-far") :reveal #(#(card street.id))
    :pattern "credit the two points with ?thing")
   (Beat "far-end" "finish-far" fia.id
    "Fia puts a finger beside the bead, not on the boat. ‘Next round I want a look under there,’ she says. Rami laughs. ‘Then I'll listen for near, not here.’ Beni keeps his blue marker on the tray while the two players make room around the card. Fia leaves her bead at the far berth for everyone to see."
    "Fia kept the far berth and its two points."
    :after #("move-card") :pattern "finish the far round with ?thing")
   (Beat "offer-reset" "offer-reset" rami.id
    "Rami holds both hands away from the board. ‘Can I put it back in the middle? Then you can have the turn I took.’ Fia looks at the far berth. ‘Yes. I still want near, even if it's only one point.’ Rami nods, but waits for you to clear the edge of the paper. The boat is still at the far berth."
    "Rami offered to restore the boat; Fia agreed."
    :after #("offer-ways") :group "resume-choice"
    :pattern "offer the middle berth with ?thing")
   (Beat "restore-boat" "restore-boat" rami.id
    "You hold the paper on the tray while Rami reaches across the board. He lifts the boat from the far berth and sets it back in the middle, with its bow toward Fia. The empty far berth shows a little edge of folded paper. ‘Your move,’ he says. His hand stays beside the board rather than on the boat."
    "Rami returned the boat to the middle berth."
    :after #("offer-reset") :reveal #(#(boat middle))
    :pattern "restore the boat with ?thing")
   (Beat "move-near" "move-near" fia.id
    "Fia slides the boat from the middle to the near berth. She takes the blue bead from the tray and sets it beside the boat. ‘One point,’ she says, ‘and now the far berth is clear.’ Rami leans over the board. ‘You gave up a point for that bit of paper?’ Fia smiles. ‘Wait till you see it.’"
    "Fia moved the boat and bead to the near berth."
    :after #("restore-boat") :reveal #(#(boat near) #(bead near))
    :pattern "sail to the near berth with ?thing")
   (Beat "find-arrow" "find-arrow" fia.id
    "You hold the board steady while Fia lifts the little folded edge at the far berth. A drawn arrow opens out, pointing toward the near side of the board. ‘That's where we start looking next round,’ she says. Rami bends closer. ‘Oh. I thought it was just a crease.’ Fia leaves the arrow open where both of them can see it."
    "Fia uncovered the arrow at the far berth."
    :after #("move-near") :reveal #(#(arrow far))
    :pattern "uncover the arrow with ?thing")
   (Beat "near-end" "finish-near" rami.id
    "Rami follows the arrow with one finger, stopping at the near side. ‘One point and a head start on looking. I see why you wanted it.’ Fia leaves the boat and bead at the near berth and keeps the arrow open. Beni's marker is still on the tray, quite separate from the little game. Rami asks Fia to start the next round."
    "Fia kept the near berth and uncovered the arrow."
    :after #("find-arrow") :pattern "finish the near round with ?thing")
   (Beat "marker-detail" "describe-marker" beni.id
    "Beni rubs his thumb and finger together, as though feeling the rounded edge of the tag again. ‘Plain on both sides, blue with gray trim. I keep it on the high shelf at Keel Bay when I'm done with it.’ He gives the game a glance. ‘A location marker tells me which place I'm working with. It doesn't tell us whose turn it is.’"
    "Beni described the marker and its usual shelf."
    :after #("fetch-marker") :pattern "ask ?thing about the blue tag")
   (Beat "fia-detail" "describe-wish" fia.id
    "Fia traces a short line in the air toward the near side. ‘I like finding out where to look next. Rami likes a big score right now.’ She laughs. ‘We both get to change our minds, though. A point is a point, and an arrow is only useful if we remember it when we play the next round.’"
    "Fia explained why the near berth interested her."
    :after #("fia-memory") :pattern "ask ?thing about the next round")
   (Beat "rami-detail" "describe-clack" rami.id
    "Rami taps his own boot with one finger: clack. ‘The tray made a sound just there. I heard one word through it and filled in the rest myself.’ He gives Fia an awkward smile. ‘I was already reaching before I knew what she meant. I didn't even see where her hand was pointing before the sheet fell.’"
    "Rami recalled the sound and his own early reach."
    :after #("rami-memory") :pattern "ask ?thing about the sound")
   (Beat "board-detail" "describe-game" board
    "The little board has three berth spaces in a line. The middle is a starting place; the near and far ones are the choices for a turn. A bead can sit beside the boat without covering it. The folded paper at the far berth is part of the game, while Beni's blue wooden tag has a different use altogether."
    "The board has a middle berth and two others for points."
    :after #("lift-sheet") :pattern "study the berths on ?thing")
  )
  :rooms [street.id workshop.id bay.id]
  :closed [workshop.id bay.id]
  :cast {beni.id street.id fia.id street.id rami.id street.id}
  :props {marker.id bay.id board street.id middle board near board far board
          boat middle sheet board tray street.id bead tray card tray arrow None}
  :local {
    board (Entity "feature" "the game board" #("board" "game")
      "A small board with three berth spaces in a line.")
    middle (Entity "feature" "the middle berth" #("middle berth" "middle")
      "The starting berth at the middle of the board.")
    near (Entity "feature" "the near berth" #("near berth" "near")
      "A berth on Fia's side of the board.")
    far (Entity "feature" "the far berth" #("far berth" "far")
      "A berth at the far end of the board.")
    boat (Entity "feature" "the game boat" #("boat" "game boat")
      "A little wooden boat for the berth game.")
    sheet (Entity "feature" "the paper sheet" #("sheet" "paper")
      "A light sheet of paper, easily caught by a gust.")
    tray (Entity "feature" "the tray" #("tray")
      "Beni's tray has room for the paper and the small game pieces.")
    bead (Entity "feature" "the blue bead" #("bead" "blue bead")
      "A blue bead used to mark a berth in the game.")
    card (Entity "feature" "the score card" #("card" "score card")
      "A card with marks for the game's points.")
    arrow (Entity "feature" "the paper arrow" #("arrow" "paper arrow")
      "A drawn arrow on a small piece of folded paper.")
  }
  :fixtures [marker.id board middle near far boat sheet tray bead card arrow]
  :open-holders {board "on" middle "on" near "on" far "on" tray "on"}
  :holder-covers {board sheet far boat}
  :aliases {beni.id #("beni") fia.id #("fia") rami.id #("rami")
            marker.id #("bay marker" "marker" "blue tag")}
  :details {street.id "Kingfisher Way is paved, with the workshop beside the street."
            workshop.id "The stone workshop has a wide window and a wooden door."
            bay.id "Keel Bay is inside the workshop."}
  :answers {"where is the marker" marker-place
            "where is the boat" boat-place
            "where is the sheet" sheet-place
            "where is the arrow" arrow-place
            "whose turn was interrupted" turn-state
            "what did rami do" mistake-state
            "what can fia gain" game-state
            "what did beni hear" witness-state}
  :village v))

(setv common
  #("lift the sheet with fia"
    "fetch the bay marker with beni"
    "set out the marker with beni"
    "watch the move with rami"
    "hear the first words from fia"
    "hear the tray tap from beni"
    "hear the clack from rami"
    "rebuild the turn with board"
    "weigh the berths with fia"))

(setv walkthroughs
  {"far-end"
   (+ common #("offer the far berth with rami"
               "accept the far berth with fia"
               "credit the two points with rami"
               "finish the far round with fia"))
   "near-end"
   (+ common #("offer the middle berth with rami"
               "restore the boat with rami"
               "sail to the near berth with fia"
               "uncover the arrow with fia"
               "finish the near round with rami"))})

(setv optional-walkthroughs
  {"near-end"
   (+ #("lift the sheet with fia saab"
        "study the berths on game board"
        "fetch the bay marker with beni saab"
        "ask beni about the blue tag"
        "set out the marker with beni"
        "watch the move with rami saab"
        "hear the first words from fia"
        "ask fia about the next round"
        "hear the tray tap from beni"
        "hear the clack from rami"
        "ask rami about the sound"
        "rebuild the turn with board"
        "weigh the berths with fia")
      #("offer the middle berth with rami"
        "restore the boat with rami"
        "sail to the near berth with fia"
        "uncover the arrow with fia"
        "finish the near round with rami"))})
