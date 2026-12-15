"Kit's missing arrow makes a show on Wren Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "four-wren-lane-doormat")
      home (v.fact "four-wren-lane")
      street (v.fact "wren-lane")
      kit (v.fact "kit-vale")
      ida (v.fact "ida-vale"))

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.attribute "face") "plain")
             (= (mat.attribute "back") "plain")))
(assert (and (= (mat.one "owner") home.id)
             (not (mat.allowed? "shift" kit.id))))
(assert (= (get home.fields "access") "family"))
(assert (and (= (home.one "street") street.id)
             (= (street.attribute "access") "open")))
(assert (and (= (get kit.fields "pronouns") "he")
             (= (get ida.fields "pronouns") "she")))

(setv entry-room street.id
      anchor-facts #("four-wren-lane-doormat" "four-wren-lane"
                     "wren-lane" "kit-vale" "ida-vale")
      sheet "arrow-show-sheet"
      table "arrow-show-table"
      stand "arrow-show-stand"
      tray "arrow-show-tray"
      pointer "arrow-show-pointer"
      strip "arrow-show-strip")

(defn sheet-place [w]
  (at-item w sheet))

(defn sheet-side [w]
  (cond
    (in "fold-crease" w.story)
      "The sheet is folded with the arrow inside. The outside is plain."
    (in "turn-flip" w.story)
      "The arrow side faces out on the stand."
    (in "reverse" w.story)
      "The plain back faces up. The arrow is on the other side."
    (in "uncover" w.story)
      "The arrow side faces up on the table."
    True
      "The plain back faces up. Kit's arrow is on the other side."))

(defn arrow-state [w]
  (cond
    (in "fold-crease" w.story)
      "The arrow is inside the fold, not rubbed off."
    (in "turn-flip" w.story)
      "The arrow is visible on the stand."
    (in "reverse" w.story)
      "The arrow is underneath the plain back."
    (in "uncover" w.story)
      "The arrow is visible on the table."
    True
      "Kit turned the sheet before you arrived. The arrow is underneath."))

(defn show-plan [w]
  (cond
    (in "fold-end" w.story)
      "The folded sheet is on the tray, with the arrow inside."
    (in "turn-end" w.story)
      "The sheet is on the stand with the arrow facing out."
    (in "fold-slide" w.story)
      "Kit moved the folded sheet to the tray."
    (in "fold-crease" w.story)
      "Kit folded the sheet on the table; it has not gone to the tray yet."
    (in "turn-flip" w.story)
      "The arrow faces out on the stand."
    (in "turn-mount" w.story)
      "The plain back faces out on the stand."
    (in "choose-fold" w.story)
      "Kit chose a fold. The sheet has not been folded yet."
    (in "choose-turn" w.story)
      "Ida chose a turn. The sheet has not been moved to the stand yet."
    (in "plan" w.story)
      "Kit and Ida have two ideas: turn the sheet on the stand or fold it for the tray."
    True
      "There isn't a show plan yet."))

(defn mat-memory [w]
  (if (in "remember" w.story)
    "Kit remembers that both sides of the doormat were plain when he saw them inside."
    "Kit has not yet told you what he remembers about the doormat."))

(defn ida-answer [w]
  (if (in "disagree" w.story)
    "Ida did not want to use the doormat. She suggested trying Kit's sheet instead."
    "Ida has not yet answered the suggestion about the doormat."))

(setv story-type
  (connected-story
    "Kit's Arrow on Wren Lane"
    street.id
    "Kit has turned a sheet over on a little table on Wren Lane, and his arrow has disappeared. He presses a finger to the blank paper. ‘It was right here!’ Ida leans close, her glasses catching the soft light. The sheet is Kit's, and the table, stand and tray are outside for a little show."
    "Find the arrow and help Kit and Ida make a show with a turn or a fold."
    {"turn-end" #("arrow-on-stand" "The arrow faces the street from the stand.")
     "fold-end" #("arrow-in-fold" "The folded sheet rests on the tray, with the arrow inside.")}
    #(
      (Beat "try-arrow" "trace-arrow" kit.id
        "You trace the place where Kit points. Your finger meets plain paper, not ink. Kit tries too, pressing so hard that the table gives a little squeak. ‘I thought I could feel it,’ he says, and lifts his hand. Nothing has come off on either finger. The arrow has not come into view, and the sheet stays where it is."
        "Kit's attempt to find the arrow on the plain side failed."
        :pattern "trace the missing arrow with ?thing")

      (Beat "remember" "recall-mat" kit.id
        "Kit thinks of the blue doormat at home. ‘It doesn't have an arrow either. I saw both sides when it was turned over inside.’ He draws an oval in the air. ‘Gray round edge, blue middle, nothing to read.’ He wants something to appear in the show, not just a blue shape. The doormat remains inside the house."
        "Kit remembered both plain sides of the doormat."
        :after #("try-arrow") :pattern "recall the doormat with ?thing")

      (Beat "disagree" "offer-mat" ida.id
        "You suggest bringing the doormat out and turning it for the show. Ida shakes her head. ‘No, let's leave that where it belongs. Kit's right: there isn't a pattern on either side to find.’ She taps the table beside the paper. ‘His sheet has two sides too. Could the arrow be on the one we can't see?’"
        "Ida declined the doormat idea and suggested trying the sheet."
        :after #("remember") :pattern "offer the doormat idea to ?thing")

      (Beat "uncover" "turn-to-arrow" kit.id
        "You hold one corner while Kit lifts the other. Together you turn the sheet over on the table. There is the arrow, blue and a little crooked, pointing toward Ida. Kit opens his mouth, then laughs. ‘I didn't lose it! I turned it away.’ Ida asks him to leave the ink side up long enough for her to see."
        "Kit and the visitor turned the sheet to show the arrow."
        :after #("disagree") :reveal #(#(sheet table))
        :pattern "turn the sheet with ?thing")

      (Beat "reverse" "hide-arrow" ida.id
        "Ida catches the edge and turns the sheet back over on the table. The arrow disappears again, though the paper has not left the table. Kit bends until his eyes are level with the edge. ‘It's underneath, not gone,’ he says. Ida smiles. ‘That little surprise might be worth showing someone who hasn't seen it yet.’"
        "Ida turned the sheet back to its plain side."
        :after #("uncover") :reveal #(#(sheet table))
        :pattern "hide the arrow with ?thing")

      (Beat "plan" "make-show-plan" kit.id
        "Kit points to the stand and then the tray. ‘We could turn it on the stand, so the arrow comes back in front of everyone. Or fold it with the arrow inside and let them guess where it went.’ Ida likes the first idea; Kit likes the second. They ask you to choose which show to make. Neither has moved the sheet."
        "Kit and Ida offered two different shows."
        :after #("reverse") :pattern "plan the little show with ?thing")

      (Beat "choose-turn" "choose-turn-show" ida.id
        "You choose Ida's turning show. She gives the stand a quick look and nods. ‘We'll start with the plain side facing out. Then we can turn the sheet and let the arrow answer for itself.’ Kit would rather make a fold, but he wants to see the turn too. The sheet is still plain side up on the table."
        "The turning show was chosen; the sheet has not moved."
        :after #("plan") :group "show-choice"
        :pattern "choose the turning show with ?thing")

      (Beat "turn-mount" "mount-plain-side" ida.id
        "You lift the sheet with Ida and set it on the stand, plain side facing the street. The stand holds the bottom edge; Ida steadies the top until it stops moving. Kit walks a little way back and squints. ‘I can't see any blue from here,’ he says. The arrow is on the back, facing Ida."
        "The sheet moved to the stand with its plain side out."
        :after #("choose-turn") :reveal #(#(sheet stand))
        :pattern "set the plain side up with ?thing")

      (Beat "turn-flip" "show-arrow" kit.id
        "Kit takes the top corners while you steady the stand. He turns the sheet around and settles it back against the support. The blue arrow points up. ‘There you are,’ he says, not quite under his breath. Ida steps to Kit's place and sees it from the street too. The sheet stays on the stand, arrow side out."
        "Kit turned the sheet on the stand to show the arrow."
        :after #("turn-mount") :reveal #(#(sheet stand))
        :pattern "show the arrow with ?thing")

      (Beat "turn-end" "finish-turn-show" ida.id
        "Ida stands to one side so she doesn't block the arrow. Kit gives the plain side a last glance from behind the stand, then goes back to the front. ‘I like it better when it comes back,’ he says. Ida lets him point out the blue mark. The sheet remains on the stand for their little show."
        "The turning show ends with the arrow visible on the stand."
        :after #("turn-flip") :pattern "finish the turning show with ?thing")

      (Beat "choose-fold" "choose-fold-show" kit.id
        "You choose Kit's folded show. He grins and puts his hands beside the sheet without touching it. ‘I'll put the arrow on the inside. Then the outside will be plain, even if someone looks at both sides.’ Ida gives him a questioning look. She still likes the turn, but she wants to see his idea. The sheet remains flat on the table."
        "The folded show was chosen; the sheet is still flat."
        :after #("plan") :group "show-choice"
        :pattern "choose the folded show with ?thing")

      (Beat "fold-crease" "fold-arrow-in" kit.id
        "Kit turns the sheet arrow side up, then brings its ends together over the ink. You hold the corners in line while he presses the fold with a finger. The outside is plain on both sides now. He peeps between the edges. ‘It's still in there,’ he says. The folded sheet is on the table, not yet on the tray."
        "Kit folded the arrow inside the sheet on the table."
        :after #("choose-fold") :reveal #(#(sheet table))
        :pattern "fold the arrow inside with ?thing")

      (Beat "fold-slide" "slide-fold" kit.id
        "You steady the tray while Kit slides the folded sheet onto it. The paper makes a small dry sound against the tray. Ida looks at the two plain outside faces, then at Kit. ‘You can turn this one and still not see it,’ she says. Kit holds the fold closed with one finger before letting it rest on the tray."
        "Kit moved the folded sheet to the tray."
        :after #("fold-crease") :reveal #(#(sheet tray))
        :pattern "slide the fold across with ?thing")

      (Beat "fold-end" "finish-fold-show" ida.id
        "Ida faces the tray from the street. ‘Where did the arrow go?’ she asks, as if she hadn't watched. Kit nearly answers, then catches himself. He points to the fold and invites her to guess. She says, ‘Inside?’ and he gives her a bright nod. The sheet stays folded on the tray, with the blue arrow hidden inside."
        "The folded show ends with the arrow hidden on the tray."
        :after #("fold-slide") :pattern "finish the folded show with ?thing")

      (Beat "ink-story" "ask-ink" kit.id
        "Kit tells you how he drew the arrow. ‘I wanted it to point the way to the show. Then I made the point too big, so I made the sides bigger too.’ He puts two fingers apart to show the width. He likes the crooked line now. ‘It looks as if it's trying very hard to point.’"
        "Kit described drawing his crooked blue arrow."
        :after #("try-arrow") :pattern "ask ?thing about the blue ink")

      (Beat "coir-story" "ask-coir" ida.id
        "Ida rubs a thumb against her sleeve as she remembers the doormat. ‘It's coir, with a firm grip. The blue is quiet, with no shine.’ She remembers the round edge too. ‘A plain thing can be just right where it is. For this show, though, Kit wants a mark that can go out of sight and come back.’"
        "Ida described the coir and plain blue surface of the doormat."
        :after #("remember") :pattern "ask ?thing about the coir")

      (Beat "surprise-story" "ask-surprise" kit.id
        "Kit says he was sure the arrow had come off when he first turned the sheet. ‘I even looked at my hand.’ He holds it up, fingers spread, and laughs at himself. ‘There was no blue on it.’ Now he wants the people watching to have a moment to guess before anyone tells them where the arrow is."
        "Kit described his first mistaken guess."
        :after #("uncover") :pattern "ask ?thing about his surprise")

      (Beat "wind-story" "ask-breeze" ida.id
        "A little breeze moves Ida's hair. She watches the paper for a moment and puts a hand near the table, without moving the sheet. ‘We can hold an edge while we work,’ she says. ‘I don't want our show to become a run down the lane.’ Kit says that might be a different show, and Ida laughs."
        "Ida noticed the breeze and offered to steady the paper."
        :after #("plan") :pattern "ask ?thing about the breeze")

      (Beat "audience-story" "ask-audience" kit.id
        "Kit tries two places for an audience, standing close to the table and then farther back on the paving. From farther away he has to raise his voice a little. ‘Can you see from there?’ he asks you. He decides to leave a space beside the table so someone can come closer without standing in front of everybody else."
        "Kit tried places for an audience on the public lane."
        :after #("plan") :pattern "ask ?thing about the audience")

      (Beat "pointer-out" "offer-pointer" ida.id
        "Ida takes a short pointing stick from her pocket and lays it on the table. ‘For the person who gets to ask the question,’ she says. Kit reaches for it, then stops and asks whether you would like that part. Ida lets the stick rest where either of you can reach it. It is not touching the sheet."
        "Ida put the pointing stick on the table."
        :after #("plan") :reveal #(#(pointer table))
        :pattern "ask ?thing for a pointer")

      (Beat "strip-out" "offer-strip" kit.id
        "Kit brings out a narrow blue strip of paper and sets it on the table. ‘This is the bit I tried the ink on,’ he says. The strip is blue all over, with no arrow. Ida holds it up beside her sleeve for a moment, then lets Kit put it back. He says it can help someone find their place beside the show."
        "Kit placed his blue test strip on the table."
        :after #("plan") :reveal #(#(strip table))
        :pattern "ask ?thing for the blue strip")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {kit.id street.id ida.id street.id}
    :props {mat.id home.id
            sheet table
            table street.id
            stand street.id
            tray street.id
            pointer ida.id
            strip kit.id}
    :local {sheet (Entity "feature" "the arrow sheet" #("sheet" "paper")
                    "A sheet of paper with a blue arrow on one side and a plain back.")
            table (Entity "feature" "the little table" #("table")
                    "A small table set outside for Kit and Ida's show.")
            stand (Entity "feature" "the paper stand" #("stand")
                    "A stand that can hold the sheet facing the street.")
            tray (Entity "feature" "the shallow tray" #("tray")
                    "A shallow tray with room for a folded sheet.")
            pointer (Entity "feature" "the pointing stick" #("pointer" "stick")
                    "A short stick for pointing during the show.")
            strip (Entity "feature" "the blue strip" #("strip")
                    "A narrow strip of paper, blue all over.")}
    :fixtures [mat.id sheet table stand tray pointer strip]
    :open-holders {table "on" stand "on" tray "on"}
    :aliases {kit.id #("kit") ida.id #("ida") mat.id #("doormat" "mat")}
    :answers {"where is the sheet" sheet-place
              "which side of the sheet is up" sheet-side
              "what happened to the arrow" arrow-state
              "what is the show plan" show-plan
              "what did kit remember" mat-memory
              "what did ida say" ida-answer
              "where is the doormat" (fn [w] (at-item w mat.id))
              "where is the pointer" (fn [w] (at-item w pointer))}
    :village v))

(setv common
  #("trace the missing arrow with kit"
    "what happened to the arrow"
    "recall the doormat with kit"
    "what did kit remember"
    "offer the doormat idea to ida"
    "what did ida say"
    "which side of the sheet is up"
    "turn the sheet with kit"
    "which side of the sheet is up"
    "hide the arrow with ida"
    "which side of the sheet is up"
    "plan the little show with kit"))

(setv walkthroughs
  {"turn-end"
    (+ common
      #("choose the turning show with ida"
        "what is the show plan"
        "where is the sheet"
        "set the plain side up with ida"
        "where is the sheet"
        "which side of the sheet is up"
        "show the arrow with kit"
        "which side of the sheet is up"
        "finish the turning show with ida"))
   "fold-end"
    (+ common
      #("choose the folded show with kit"
        "what is the show plan"
        "where is the sheet"
        "fold the arrow inside with kit"
        "which side of the sheet is up"
        "slide the fold across with kit"
        "where is the sheet"
        "what happened to the arrow"
        "finish the folded show with ida"))})

(setv optional-walkthroughs
  {"fold-end"
    (+ common
      #("ask kit about the blue ink"
        "ask ida about the coir"
        "ask kit about his surprise"
        "ask ida about the breeze"
        "ask kit about the audience"
        "where is the pointer"
        "ask ida for a pointer"
        "where is the pointer"
        "ask kit for the blue strip"
        "choose the folded show with kit"
        "fold the arrow inside with kit"
        "slide the fold across with kit"
        "finish the folded show with ida"))})
