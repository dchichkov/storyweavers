"Ron Ford's boots and Erin Muir's sign need the same brush."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "maplefold-31-red-sill-doormat")
      home (v.fact "maplefold-31-red-sill")
      street (v.fact "red-sill")
      ron (v.fact "ron-ford")
      erin (v.fact "erin-muir")
      brush "sill-promise-brush"
      sign "sill-promise-sign"
      scrap "sill-promise-scrap"
      tray "sill-promise-tray"
      stand "sill-promise-stand")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "kept-at") home.id)
             (not (mat.allowed? "shift" ron.id))))
(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get ron.fields "pronouns") "he")
             (= (get erin.fields "pronouns") "she")))
(assert (and (= (ron.one "home") home.id)
             (in ron.id (erin.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("maplefold-31-red-sill-doormat"
                     "maplefold-31-red-sill"
                     "red-sill"
                     "ron-ford"
                     "erin-muir"))

(defn brush-place [w]
  (at-item w brush))

(defn sign-place [w]
  (at-item w sign))

(defn mat-place [w]
  (at-item w mat.id))

(defn sign-state [w]
  (if (in "try-bristles" w.story)
    (+ "A corner tore when the bristles caught the paper. "
       (at-item w scrap) " " (at-item w sign))
    (+ "The sign has not been brushed. " (at-item w sign))))

(defn erin-plan [w]
  (cond
    (in "erin-brush" w.story)
      "Erin changed her mind about brushing the paper and used the brush on her boots instead."
    (in "change-mind" w.story)
      "Erin no longer wants the brush on the sign. She would like it for her boots after Ron has used it."
    (in "try-bristles" w.story)
      "Erin has seen the torn corner, but has not yet said what she wants to do next."
    (in "promise-erin" w.story)
      "Erin asked to use the brush on the sign after Ron had finished with it."
    True
      "Erin has not yet made her request for the brush."))

(defn ron-use [w]
  (if (in "ron-brush" w.story)
    "Ron used the brush on his boots outside."
    (if (in "promise-ron" w.story)
      "Ron asked to use the brush on his boots, but has not used it yet."
      "Ron has not yet asked for the brush.")))

(defn brush-plan [w]
  (cond
    (in "loan-brush" w.story)
      "Erin agreed to lend the brush to Ron for longer."
    (in "station-brush" w.story)
      "Erin agreed to leave the brush on the street tray for now."
    (in "erin-return" w.story)
      "Erin offered a longer loan to Ron or a place for the brush on the tray."
    True
      "Erin has not yet offered the two places for the brush."))

(setv story-type
  (connected-story
    "The Corner the Brush Caught"
    street.id
    "A gust lifts a paper sign off a tray on Red Sill. Ron catches one edge with his boot; Erin catches the other with a mittened hand. ‘Don't let it go into the road!’ she calls. A small brush sticks out of her pocket. Ron has grit on his boots and wants that brush before he goes home. Erin wants it afterward, for the sign."
    "Keep the promise about the brush, and help Ron and Erin find a place for it afterward."
    {"loan-end" #("brush-with-ron" "Ron has the brush on loan. Erin's sign stands outside, with its small torn corner visible.")
     "tray-end" #("brush-on-tray" "The brush rests on the street tray. Erin's sign stands outside, with its small torn corner visible.")}
    #(
      (Beat "steady-sign" "steady-sign" erin.id
        "You catch the middle of the sign before the gust can fold it around Ron's boot. Erin laughs once, short and surprised, and the two of you lay the paper on her low street tray. Ron takes his foot away. ‘A good catch,’ he says quietly. A little grit falls from the edge of his boot onto the paving."
        "You and Erin caught the sign and placed it on the tray."
        :reveal #(#(sign tray))
        :pattern "steady the sign with ?thing")

      (Beat "promise-ron" "promise-ron" ron.id
        "Ron looks down at the grit. ‘May I use Erin's brush first? I want to clean my boots before I go in.’ He remembers the plain oval coir mat just inside his home; he would rather not carry more grit onto it. You promise to help him borrow the brush. He leaves the mat where it is and waits outside with you."
        "Ron asked to use the brush first, before going home."
        :after #("steady-sign")
        :pattern "hear the first request from ?thing")

      (Beat "promise-erin" "promise-erin" erin.id
        "Erin draws the little brush from her pocket but keeps it in her hand. ‘After Ron, please. I thought I'd brush the dust off this sign before I stand it up.’ She points to the paper, not the tray. You promise to bring the same brush back for her turn. Ron nods; he has no wish to keep her waiting all afternoon."
        "Erin asked for the brush after Ron, planning to brush the sign."
        :after #("promise-ron")
        :pattern "hear the later request from ?thing")

      (Beat "borrow-brush" "borrow-brush" erin.id
        "Erin offers you the brush handle first. Its short bristles are darker at their tips, and they spring back when your thumb passes over them. ‘It's mine,’ she says, ‘but you can carry it between us.’ You take it. Ron holds one boot out, ready, while Erin leans over the tray and notices a dusty line along the sign's edge."
        "Erin lent you her brush to carry between the two people."
        :after #("promise-erin")
        :reveal #(#(brush "pack"))
        :pattern "borrow the brush from ?thing")

      (Beat "try-bristles" "try-bristles" erin.id
        "‘That edge looks sturdy,’ Erin says. Before Ron takes his turn, she asks you to try one light stroke at the bottom of the sign. The bristles catch. A corner tears away with a dry little sound and lands on the tray. Erin's hand stops in the air. ‘Oh. I was wrong about that paper.’ You still have the brush."
        "The brush caught the sign, and a corner was torn off."
        :after #("borrow-brush")
        :carry #(brush)
        :reveal #(#(scrap tray))
        :pattern "try the bristles with ?thing")

      (Beat "change-mind" "change-mind" erin.id
        "Erin bends close to the torn edge. The paper is thinner than she thought, and the bristles have pulled a small strand out of the corner. ‘Not on the sign again,’ she says. Then she taps grit from her own boot. ‘May I use the brush on this after Ron instead? I still need my turn, just for something else.’ You agree."
        "Erin changed her request from the sign to her own boots."
        :after #("try-bristles")
        :pattern "ask about the torn corner with ?thing")

      (Beat "ron-brush" "ron-brush" ron.id
        "You hand Ron the brush. He sits on the low edge of the tray's support and brushes each boot over the paving, with small firm strokes. Grit ticks down between the stones. ‘That's better,’ he says, looking at the clean edges. He holds the brush by its handle when he is done; he hasn't yet passed it back to you."
        "Ron used the brush on his boots and holds it."
        :after #("change-mind")
        :carry #(brush)
        :reveal #(#(brush ron.id))
        :pattern "offer the brush to ?thing")

      (Beat "ron-return" "ron-return" ron.id
        "Ron offers the handle back. You take the brush, and he sets both feet on the paving. ‘I nearly asked to keep it right away,’ he says, with a quick smile. ‘But Erin asked for it too.’ His boots are clean enough for his walk home. The doormat is inside; neither of you has moved it or brought it out."
        "Ron returned the brush for Erin's turn."
        :after #("ron-brush")
        :reveal #(#(brush "pack"))
        :pattern "receive the brush from ?thing")

      (Beat "erin-brush" "erin-brush" erin.id
        "You pass the brush to Erin. She lifts one boot, then the other, and brushes away the grit at the edges. ‘Much better for this than paper,’ she says. She does not touch the sign with the bristles. The torn corner is still on the tray, and the sign is still readable. Erin keeps the brush in her hand for a moment."
        "Erin used the brush on her boots instead of the sign."
        :after #("ron-return")
        :carry #(brush)
        :reveal #(#(brush erin.id))
        :pattern "bring the brush to ?thing")

      (Beat "erin-return" "erin-return" erin.id
        "Erin hands the brush back to you. ‘Ron could borrow it a little longer, if he wants it for another day. Or we could leave it on this tray while I finish with the sign.’ Ron says he would be glad of the loan, but the tray is all right too. Erin owns the brush and is happy with either plan."
        "Erin offered a longer loan or a place on the tray."
        :after #("erin-brush")
        :reveal #(#(brush "pack"))
        :pattern "receive the brush back from ?thing")

      (Beat "loan-choice" "loan-choice" erin.id
        "You suggest the longer loan. Erin looks across at Ron. ‘Yes, take it until you're done with it,’ she says. Ron's face lights up; he had been wondering how to clean the edges of another pair of boots. The brush is still in your hand. Erin points to the small stand beside the tray, where her sign can be seen."
        "Erin agreed to lend the brush to Ron; you still carry it."
        :after #("erin-return")
        :group "brush-place-choice"
        :pattern "choose the longer loan with ?thing")

      (Beat "loan-brush" "loan-brush" ron.id
        "You place the handle in Ron's hand. He closes his fingers around it and turns it so the bristles face away from his coat. ‘I'll bring it back to Erin,’ he says. He remains on the street for the moment, holding the brush himself. The tray is clear of the brush, though the sign and its torn corner are still there."
        "You gave the brush to Ron on loan."
        :after #("loan-choice")
        :carry #(brush)
        :reveal #(#(brush ron.id))
        :pattern "lend the brush to ?thing")

      (Beat "loan-display" "loan-display" erin.id
        "You lift one edge of the sign while Erin takes the other. Together you set it on the small display stand. The missing corner leaves a gap at the bottom, but the words face the street. Ron holds the brush clear of the paper. ‘There's room for the corner on the tray,’ Erin says, leaving the little scrap where it fell."
        "You and Erin moved the sign from the tray to the display stand."
        :after #("loan-brush")
        :reveal #(#(sign stand))
        :pattern "raise the sign with ?thing")

      (Beat "loan-end" "loan-end" ron.id
        "Ron looks at the sign, then at the brush in his hand. ‘I'll keep the bristles away from paper,’ he says, and Erin gives him a wide smile. His boots make a clean, quiet sound as he takes a step toward home. He pauses to let a passerby read the sign before going any farther."
        "Ron has the brush on loan, and the sign is on the stand."
        :after #("loan-display")
        :pattern "finish the loan with ?thing")

      (Beat "tray-choice" "tray-choice" erin.id
        "You suggest leaving the brush on the tray. ‘That works,’ Erin says. ‘I can find it when I've finished here.’ Ron gives the handle one last look, then nods. ‘I'll ask another time.’ Nobody moves the brush yet; it remains in your hand. Erin slides her fingers under the sign, ready to lift it when there is room."
        "Erin agreed to leave the brush on the tray; you still carry it."
        :after #("erin-return")
        :group "brush-place-choice"
        :pattern "choose the tray with ?thing")

      (Beat "station-brush" "station-brush" erin.id
        "You lay the brush on the near side of the tray, away from the paper. Erin turns the handle a little so it won't roll against the torn edge. The bristles point out toward the street. Ron can see where the brush is, but does not take it. Erin keeps one hand on the sign against another small breeze."
        "You placed Erin's brush on the street tray."
        :after #("tray-choice")
        :carry #(brush)
        :reveal #(#(brush tray))
        :pattern "rest the brush beside ?thing")

      (Beat "tray-display" "tray-display" erin.id
        "Erin asks you to take the other side of the sign. You lift it clear of the tray together and set it on the display stand. She angles it toward the street, where the words catch the light. The brush stays on the tray beside the torn corner. Ron steps back to see the sign without standing in anyone's way."
        "You and Erin moved the sign to the display stand, leaving the brush on the tray."
        :after #("station-brush")
        :reveal #(#(sign stand))
        :pattern "set the sign upright with ?thing")

      (Beat "tray-end" "tray-end" erin.id
        "Erin reads the sign from a few steps away and gives a satisfied nod. ‘The corner can stay there until I decide what to do with it.’ Ron points out a passerby reading the words too. The brush rests within Erin's reach on the tray, rather than going home with him. He waves and starts toward his own door."
        "The sign is on the stand and the brush is on the tray."
        :after #("tray-display")
        :pattern "finish the display with ?thing")

      (Beat "mat-memory" "mat-memory" ron.id
        "Ron describes the mat he saw inside: tan coir, with a round edge and no mark on its plain face. ‘It was dry when I came out,’ he says. He glances toward his home but doesn't claim he can see the mat from the street. He would rather wipe clean boots on it than bring the grit inside first."
        "Ron described the doormat as he saw it earlier."
        :after #("promise-ron")
        :pattern "ask about the mat with ?thing")

      (Beat "scrap-detail" "scrap-detail" erin.id
        "Erin points to the little torn corner. A few paper strands stand up where the bristles caught. ‘I thought the edge was thick all the way through,’ she says. ‘It isn't.’ The scrap is too small to cover the gap by itself, and she doesn't try to hide what happened. She can still read the words on the larger piece."
        "Erin explained what the torn corner showed her."
        :after #("try-bristles")
        :pattern "study the torn paper with ?thing")

      (Beat "timing-detail" "timing-detail" ron.id
        "Ron smiles at the two of you. ‘When I asked, I needed the brush before I went in. Erin asked for it afterward. I didn't know what she wanted to brush until she told us.’ He rubs his thumb along a boot seam. ‘It's useful to hear the other half of a plan, even when the first half sounds simple.’"
        "Ron recalled the order in which the two requests were made."
        :after #("promise-erin")
        :pattern "ask about the timing with ?thing")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {ron.id street.id erin.id street.id}
    :props {mat.id home.id
            brush erin.id
            sign street.id
            scrap None
            tray street.id
            stand street.id}
    :local {brush (Entity "item" "the small brush" #("brush")
                          "A small brush with short bristles that spring back.")
            sign (Entity "feature" "the paper sign" #("sign")
                         "A paper sign with words large enough to read from the street.")
            scrap (Entity "feature" "the torn corner" #("corner" "scrap")
                          "A small corner of paper with loose strands along one edge.")
            tray (Entity "feature" "the street tray" #("tray")
                         "A low tray with room for a sign and a small brush.")
            stand (Entity "feature" "the display stand" #("stand")
                          "A small stand that can hold a sign facing the street.")}
    :fixtures [mat.id sign scrap tray stand]
    :open-holders {tray "on" stand "on"}
    :aliases {ron.id #("ron")
              erin.id #("erin")
              mat.id #("doormat" "mat")}
    :answers {"where is the brush" brush-place
              "where is the sign" sign-place
              "where is the doormat" mat-place
              "what happened to the sign" sign-state
              "what did erin decide" erin-plan
              "has ron used the brush" ron-use
              "what is the plan for the brush" brush-plan}
    :village v))

(setv common
  #("steady the sign with erin"
    "where is the sign"
    "where is the brush"
    "hear the first request from ron"
    "hear the later request from erin"
    "borrow the brush from erin"
    "where is the brush"
    "what happened to the sign"
    "try the bristles with erin"
    "what happened to the sign"
    "ask about the torn corner with erin"
    "what did erin decide"
    "where is the brush"
    "offer the brush to ron"
    "where is the brush"
    "has ron used the brush"
    "receive the brush from ron"
    "where is the brush"
    "bring the brush to erin"
    "where is the brush"
    "what did erin decide"
    "receive the brush back from erin"
    "where is the brush"))

(setv walkthroughs
  {"loan-end"
   (+ common
      #("choose the longer loan with erin"
        "where is the brush"
        "lend the brush to ron"
        "where is the brush"
        "where is the sign"
        "raise the sign with erin"
        "where is the sign"
        "finish the loan with ron"))
   "tray-end"
   (+ common
      #("choose the tray with erin"
        "where is the brush"
        "rest the brush beside erin"
        "where is the brush"
        "where is the sign"
        "set the sign upright with erin"
        "where is the sign"
        "finish the display with erin"))})

(setv optional-walkthroughs
  {"loan-end"
   (+ common
      #("ask about the mat with ron"
        "study the torn paper with erin"
        "ask about the timing with ron"
        "choose the longer loan with erin"
        "what is the plan for the brush"
        "lend the brush to ron"
        "where is the brush"
        "raise the sign with erin"
        "where is the sign"
        "finish the loan with ron"))
   "tray-end"
   (+ common
      #("ask about the mat with ron"
        "study the torn paper with erin"
        "ask about the timing with ron"
        "choose the tray with erin"
        "what is the plan for the brush"
        "rest the brush beside erin"
        "where is the brush"
        "set the sign upright with erin"
        "where is the sign"
        "finish the display with erin"))})
