"A caught sheet changes Moss and Rin's morning with Stitch."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "maplefold-stitch-brush")
      moss (v.fact "moss-dan")
      rin (v.fact "rin-dan")
      stitch (v.fact "maplefold-stitch")
      home (v.fact "maplefold-23-red-sill")
      street (v.fact "red-sill"))

(assert (= (brush.one "owner") moss.id))
(assert (and (= (brush.one "used-with") stitch.id)
             (brush.allowed? "shift" moss.id)))
(assert (= (brush.attribute "base") "wood"))
(assert (and (= (get moss.fields "pronouns") "they")
             (= (get rin.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (in street.id (home.targets "street"))))

(setv entry-room street.id
      anchor-facts #("maplefold-stitch-brush" "moss-dan" "rin-dan"
                     "maplefold-stitch" "maplefold-23-red-sill" "red-sill")
      paper "stitch-caught-paper"
      tray "stitch-caught-tray"
      box "stitch-caught-box"
      patch "stitch-caught-patch"
      stone "stitch-caught-stone")

(defn brush-place [w] (at-item w brush.id))
(defn paper-place [w] (at-item w paper))
(defn box-place [w] (at-item w box))
(defn cat-place [w] (at-item w stitch.id))
(defn stone-place [w] (at-item w stone))

(defn moss-thought [w]
  (cond
    (.get w.story "test-paper")
    "Moss first thought the brush had bothered Stitch. After hearing the loose paper, they think its sudden sound may have surprised the cat."
    (.get w.story "spot-edge")
    "Moss first thought the brush had bothered Stitch. The caught paper gives them another idea, but they haven't heard it loose yet."
    True
    "Moss thinks the brush may have bothered Stitch, but they aren't sure."))

(defn paper-state [w]
  (cond
    (.get w.story "weight-paper")
    "The paper is on the tray, held by the small stone."
    (.get w.story "free-paper")
    "The paper is loose on the tray. Its edge can lift in the air."
    (.get w.story "spot-edge")
    "An edge of the paper is caught against the brush in Moss's hand."
    True
    "Moss has the paper. Its edge moved when Stitch stepped away."))

(defn box-state [w]
  (cond
    (.get w.story "box-rest")
    "Stitch stepped into the open box Rin set beside the path."
    (.get w.story "unfold-box")
    "Rin opened the box beside the path. Stitch hasn't stepped into it."
    True
    "Rin has a folded box; it isn't open beside the path yet."))

(setv story-type
  (connected-story
    "Stitch and the Caught Edge"
    street.id
    "A sharp flutter stops Moss's hand. Stitch steps away from the brush, its long tail low, and Rin says, ‘I didn't mean to make that noise!’ On the paved edge of Red Sill, Moss holds both the brush and a sheet of paper. Rin has a folded box. A small tray waits nearby, and the air keeps moving the paper's loose corner."
    "Find what made the sound, then help Moss and Rin make a different next move."
    {"tray-end" #("brush-on-tray" "The brush rests where Moss can see it, and Stitch stays beside them.")
     "box-end" #("stitch-in-box" "The brush is back at home, and Stitch rests in Rin's open box.")}
    #(
      (Beat "hear-moss" "hear-moss" moss.id
        "Moss keeps their hand still. ‘I was giving Stitch a brush, as usual. Then it stepped away. Perhaps the brush caught it.’ Their low voice is calm, but they turn the green wooden brush away from the cat. Rin watches the paper in the same hand. ‘It went like this,’ they say, making a quick sound with their lips."
        "Moss stopped brushing, wondering whether the brush had bothered Stitch."
        :pattern "hear ?thing call")

      (Beat "rin-straighten" "rin-straighten" rin.id
        "Rin reaches for the paper's free corner and tries to make it lie straight. The corner pulls tight instead, and the paper gives another dry crack. Stitch takes a small step farther from Moss. Rin lets go at once. ‘I thought it was only folded,’ they say. ‘I made the sound again.’ Moss closes their hand without pulling the sheet."
        "Rin pulled the corner; the paper cracked and Stitch stepped farther away."
        :after #("hear-moss")
        :pattern "watch ?thing straighten the paper")

      (Beat "spot-edge" "spot-edge" moss.id
        "You lean close to Moss's hand. A thin edge of paper is caught between the brush and their fingers; the rest can move in the air. Moss opens their fingers a little, and you can see the caught edge without pulling it. ‘Oh,’ they say. ‘I thought Stitch felt the brush. That paper might be what we heard.’"
        "The visitor found the paper edge caught against the brush."
        :after #("rin-straighten")
        :pattern "trace the caught edge with ?thing")

      (Beat "free-paper" "free-paper" moss.id
        "Moss holds the brush still while you slide the paper free. You lay the actual sheet flat on the tray, with its long edge facing the breeze. It makes a soft rustle but doesn't crack. Rin watches your hand. ‘That was the bit I pulled,’ they say. The brush stays in Moss's hand, away from Stitch."
        "The visitor freed the paper and placed it on the tray."
        :after #("spot-edge")
        :reveal #(#(paper tray))
        :pattern "free the paper beside ?thing")

      (Beat "test-paper" "test-paper" rin.id
        "You hold one end of the loose sheet while Rin lifts and releases the other. It rustles. When Rin holds a corner tight and lets the rest move, it makes the sharp sound again. Moss looks from the paper to Stitch. ‘I was too quick to blame the brush,’ they say. ‘That caught corner could have made the noise. Let's give Stitch a choice.’"
        "The paper test gave Moss a reason to change their mind."
        :after #("free-paper")
        :pattern "test the loose paper with ?thing")

      (Beat "unfold-box" "unfold-box" rin.id
        "Rin opens their folded box and sets it beside the path. Its sides stand up, although one corner leans a little. ‘A place for Stitch, if it wants one,’ they say. They leave the opening clear and don't lift the cat into it. Moss smiles at the uneven corner. The tray and its sheet remain nearby."
        "Rin opened the box and placed it beside the path."
        :after #("test-paper")
        :reveal #(#(box street.id))
        :pattern "unfold the box with ?thing")

      (Beat "weigh-plans" "weigh-plans" moss.id
        "Moss looks at Stitch, then at the box. ‘I could leave the brush on the tray for a moment, and offer one gentle stroke if Stitch comes near. Or I could take it back inside and let the box be enough for now.’ Rin wants the box used, but nods at both ideas. Moss waits for your suggestion; their hand hasn't moved."
        "Moss offered two ways to continue without moving the brush yet."
        :after #("unfold-box")
        :pattern "weigh the plans with ?thing")

      (Beat "choose-tray" "choose-tray" moss.id
        "You suggest leaving the brush on the tray and seeing whether Stitch comes close. Moss nods. ‘One stroke, only if it comes to me.’ Rin sits back on their heels to watch, keeping the box open. The brush is still in Moss's hand; choosing a place for it hasn't put it there. Stitch watches the little group from the paving."
        "The visitor suggested the tray and a possible gentle stroke."
        :after #("weigh-plans") :group "next-move"
        :pattern "suggest the tray to ?thing")

      (Beat "place-brush" "place-brush" moss.id
        "Moss lowers the brush onto the tray beside the sheet. Its green, plain wooden back shows against the pale paper, and the round edge faces outward. Moss moves their empty hand away. Stitch looks toward the tray but doesn't follow the hand. ‘Now it can see where the brush is,’ Rin says, in a voice nearly as low as Moss's."
        "Moss placed the actual brush on the tray."
        :after #("choose-tray")
        :reveal #(#(brush.id tray))
        :pattern "settle the brush with ?thing")

      (Beat "gentle-stroke" "gentle-stroke" moss.id
        "Stitch comes close enough to touch Moss's boot. Moss picks up the brush from the tray and offers their hand first. The cat stays there, so Moss gives its short gray coat one gentle stroke and stops. The cat purrs softly, and Rin grins without moving the box. Moss keeps the brush in their hand rather than starting another stroke."
        "Stitch approached; Moss picked up the brush and gave it one stroke."
        :after #("place-brush")
        :reveal #(#(brush.id moss.id))
        :pattern "offer one stroke with ?thing")

      (Beat "tray-end" "tray-end" moss.id
        "Moss puts the brush back on the tray, where its green back is visible beside the paper. Stitch stays by their boot, looking toward Rin's open box. ‘We can stop with one,’ Moss says. Rin points at the cat and whispers, ‘It came back.’ The breeze lifts the paper's edge; this time no corner is caught in Moss's hand."
        "The brush is visible on the tray after the single stroke."
        :after #("gentle-stroke")
        :reveal #(#(brush.id tray))
        :pattern "leave the brush out with ?thing")

      (Beat "choose-box" "choose-box" moss.id
        "You suggest putting the brush away and leaving Rin's box open. ‘For now,’ Moss says, and Rin's face lights up. Stitch looks at the box, then at the brush still in Moss's hand. Nobody has carried the brush inside yet. Rin puts a finger on the leaning corner to keep it open, then takes their hand away."
        "The visitor suggested putting the brush away and leaving the box open."
        :after #("weigh-plans") :group "next-move"
        :pattern "suggest the box to ?thing")

      (Beat "return-brush" "return-brush" moss.id
        "Moss takes their brush through the door of 23 Red Sill and puts it back on its hook. They return to the street and close the door behind them. Rin waits beside the open box, watching Stitch rather than reaching for it. ‘The paper can stay out here,’ Moss says. The tray has no brush on it now."
        "Moss returned the brush to its hook at home."
        :after #("choose-box")
        :reveal #(#(brush.id home.id))
        :pattern "return the brush with ?thing")

      (Beat "box-rest" "box-rest" rin.id
        "Rin taps the paving beside the box once and then holds still. Stitch walks over, puts its front feet inside, and steps all the way in. The leaning corner moves under its weight. Rin's mouth opens in a wide smile, but they don't touch the cat. Moss crouches nearby. ‘You made a good place to wait,’ they tell Rin."
        "Stitch stepped into Rin's open box."
        :after #("return-brush")
        :reveal #(#(stitch.id box))
        :pattern "invite stitch with ?thing")

      (Beat "box-end" "box-end" rin.id
        "Rin sits beside the box and watches one pointed ear turn toward Moss's voice. ‘It chose it!’ they say. Moss smiles. The brush is inside on its hook, while the box and its small gray cat remain outside with Rin. The paper lies on the tray; its loose edge makes a quiet sound in the moving air."
        "Stitch remains in the box while Rin sits beside it."
        :after #("box-rest")
        :pattern "sit beside the box with ?thing")

      (Beat "weight-paper" "weight-paper" rin.id
        "You pick up the small stone from the clear patch and set it on a corner of the paper. The sheet stays on the tray, but that corner no longer lifts. Rin presses another edge with one finger and lets it go. ‘This one still moves,’ they say. The stone is easy to see, and the tray has room beside it."
        "The visitor moved the stone onto the paper on the tray."
        :after #("free-paper")
        :reveal #(#(stone tray))
        :pattern "steady the paper with ?thing")

      (Beat "ask-noise" "ask-noise" rin.id
        "Rin shows you how they held the corner, with two fingers close together. ‘I pulled it because I wanted it straight. Then it went crack, and Stitch moved.’ They rub their fingers together. ‘I didn't know the other bit was stuck.’ Their small voice grows firmer on the last word; they are glad you looked before pulling again."
        "Rin described the pull they made and the sound they heard."
        :after #("rin-straighten")
        :pattern "ask ?thing about the crack")

      (Beat "ask-brush" "ask-brush" moss.id
        "‘It's Stitch's brush, and I look after it,’ Moss says. ‘The wood feels good in my hand. I keep it on a hook at home when I'm not using it.’ They make a small oval in the air with a finger. ‘I brought it out because Stitch was beside me. I didn't expect to bring the paper along too.’"
        "Moss described their brush and where they usually keep it."
        :after #("hear-moss")
        :pattern "ask ?thing about the green brush")

      (Beat "ask-box" "ask-box" rin.id
        "Rin points out the corner that didn't want to stand up. ‘I pushed here and it stayed, more or less.’ They trace an uneven line in the air. ‘I thought Stitch might like a place with sides. I like places with sides too.’ Moss says the box doesn't have to be neat to stand. Rin gives the corner a pleased look."
        "Rin explained why they opened the box and how its corner stands."
        :after #("unfold-box")
        :pattern "ask ?thing about the box corner")

      (Beat "ask-stitch" "ask-stitch" moss.id
        "‘Stitch likes to look before coming close,’ Moss says. ‘That doesn't tell us what it will do every time.’ They remember the small step away when the paper cracked. ‘I saw that step. I couldn't tell from the step alone whether it was the sound or the brush that bothered it.’ Rin says they saw the step too."
        "Moss distinguished the step they saw from its uncertain cause."
        :after #("rin-straighten")
        :pattern "ask ?thing about stitch stepping away")

      (Beat "ask-air" "ask-air" rin.id
        "Rin holds a palm up to the air. ‘It isn't a big wind,’ they say, ‘but it can move a little corner.’ They show you with their other hand, lifting two fingers and letting them fall. Moss watches the gesture. ‘And a small sound can seem big when it happens close to your ear,’ they say. Rin tries the gesture once more."
        "Rin and Moss spoke about the moving air and the sudden sound."
        :after #("hear-moss")
        :pattern "ask ?thing about the moving air")

      (Beat "ask-choice" "ask-choice" moss.id
        "‘I wanted to finish brushing,’ Moss says, ‘but finishing isn't the only thing I want.’ They glance at Rin, then at Stitch. ‘I want to leave room for what Stitch does next, and Rin wants to see whether the box is useful.’ Rin says, ‘It has a very good bottom.’ Moss laughs and agrees that a bottom is important."
        "Moss described their wish to watch Stitch as well as Rin's interest in the box."
        :after #("weigh-plans")
        :pattern "ask ?thing about waiting")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {moss.id street.id rin.id street.id stitch.id street.id}
    :props {brush.id moss.id
            paper moss.id
            tray street.id
            box rin.id
            patch street.id
            stone patch}
    :local {
      paper (Entity "feature" "the paper" #("paper" "sheet")
               "A light sheet with one loose edge.")
      tray (Entity "feature" "the small tray" #("tray")
              "A small tray with a flat surface.")
      box (Entity "feature" "Rin's box" #("box")
             "A small box with a corner that leans.")
      patch (Entity "feature" "the clear patch" #("patch")
               "A clear patch beside the paved path.")
      stone (Entity "feature" "the small stone" #("stone")
               "A small, smooth stone.")
      }
    :fixtures [brush.id stitch.id paper tray box patch stone]
    :open-holders {tray "on" box "in" patch "on"}
    :aliases {moss.id #("moss") rin.id #("rin") stitch.id #("stitch")
              brush.id #("brush")}
    :answers {
      "where is stitchs brush" brush-place
      "where is the paper" paper-place
      "where is the box" box-place
      "where is stitch" cat-place
      "where is the stone" stone-place
      "what does moss think" moss-thought
      "what happened to the paper" paper-state
      "what happened to the box" box-state}
    :village v))

(setv common #("hear moss call"
               "watch rin straighten the paper"
               "trace the caught edge with moss"
               "free the paper beside moss"
               "test the loose paper with rin"
               "unfold the box with rin"
               "weigh the plans with moss"))

(setv walkthroughs
  {"tray-end" (+ common
    #("suggest the tray to moss"
      "settle the brush with moss"
      "offer one stroke with moss"
      "leave the brush out with moss"))
   "box-end" (+ common
    #("suggest the box to moss"
      "return the brush with moss"
      "invite stitch with rin"
      "sit beside the box with rin"))})

(setv optional-walkthroughs
  {"tray-end" (+ common
    #("ask rin about the crack"
      "ask moss about the green brush"
      "ask rin about the box corner"
      "ask moss about stitch stepping away"
      "ask rin about the moving air"
      "ask moss about waiting"
      "steady the paper with rin"
      "suggest the tray to moss"
      "settle the brush with moss"
      "offer one stroke with moss"
      "leave the brush out with moss"))
   "box-end" (+ common
    #("ask rin about the crack"
      "ask moss about the green brush"
      "ask rin about the box corner"
      "ask moss about stitch stepping away"
      "ask rin about the moving air"
      "ask moss about waiting"
      "steady the paper with rin"
      "suggest the box to moss"
      "return the brush with moss"
      "invite stitch with rin"
      "sit beside the box with rin"))})
