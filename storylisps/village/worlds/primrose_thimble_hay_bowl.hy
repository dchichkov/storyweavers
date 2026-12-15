"Zo's three centimetres"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bowl (v.fact "primrose-thimble-hay-bowl")
      dian (v.fact "dian-webb")
      zo (v.fact "zo-webb")
      thimble (v.fact "primrose-thimble")
      home (v.fact "primrose-25-violet-row")
      street (v.fact "violet-row")
      card "hay-bowl-card"
      patch "hay-bowl-patch"
      board "hay-bowl-board"
      corner "hay-bowl-corner"
      ledge "hay-bowl-ledge"
      ruler "hay-bowl-ruler"
      pencil "hay-bowl-pencil")

(assert (= (get dian.fields "pronouns") "she"))
(assert (= (get zo.fields "pronouns") "they"))
(assert (and (= (bowl.attribute "base") "clay")
             (= (bowl.one "owner") dian.id)
             (= (bowl.one "used-with") thimble.id)
             (bowl.allowed? "shift" dian.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("primrose-thimble-hay-bowl" "dian-webb" "zo-webb"
                     "primrose-thimble" "primrose-25-violet-row" "violet-row"))

(defn places [w]
  (+ (at-item w bowl.id) " " (at-item w card)))

(defn reading [w]
  (cond
    (in "read-clear" w.story)
      "From the near side, the mark reads thirteen centimetres. The raised edge hid the first digit from the other side."
    (in "repeat-reading" w.story)
      "The repeated reading is three centimetres from the far side. The full mark has not yet been read from the near side."
    True
      "Zo called out three centimetres from the far side. Nobody has repeated that reading yet."))

(defn plan [w]
  (cond
    (in "tray-end" w.story)
      "The card is a folded cradle, with the bowl resting on it."
    (in "fit-bowl" w.story)
      "The bowl is on the folded card. The cradle has not yet had its final test."
    (in "fold-cradle" w.story)
      "The card is folded at the corner; Dian has not yet set the bowl on it."
    (in "choose-cradle" w.story)
      "Zo chose a cradle with you. The card has not yet been folded for it."
    (in "pattern-end" w.story)
      "The folded card has the outline of the bowl and rests on the ledge. Dian has the bowl."
    (in "fold-pattern" w.story)
      "The card with the outline is folded on the ledge. Dian has the bowl."
    (in "lift-bowl" w.story)
      "Dian has lifted the bowl from the card. The card with the outline has not yet been folded."
    (in "trace-bowl" w.story)
      "The bowl is on the card, with an outline drawn around its base. Dian has not yet lifted it."
    (in "choose-pattern" w.story)
      "Dian chose an outline with you. It has not yet been drawn."
    (in "discuss-plans" w.story)
      "Zo wants a cradle; Dian wants an outline to keep. Neither has been chosen."
    True
      "No plan for the card has been chosen."))

(defn error-story [w]
  (cond
    (in "read-clear" w.story)
      "Earlier, Zo saw only the three at the far side of the raised edge. From the near side, the first number is visible too."
    (in "step-around" w.story)
      "Zo saw a three from the far side. You have stepped around the edge, but have not read the full mark yet."
    (in "repeat-reading" w.story)
      "Zo's first reading came out as three again when you tried it from the same side."
    True
      "Zo called out three. The first reading has not yet been repeated."))

(defn owner-answer [w]
  (+ "Dian owns the bowl and can shift it herself. "
     (at-item w bowl.id)))

(defn card-answer [w]
  (cond
    (in "fold-pattern" w.story)
      "The card has a drawn outline and is folded on the ledge."
    (in "trace-bowl" w.story)
      (+ "The card has the bowl's outline. " (at-item w card))
    (in "fold-cradle" w.story)
      (+ "The card has been folded into a cradle. " (at-item w card))
    True
      (+ "The card has not been made into either shape. " (at-item w card))))

(setv story-type
  (connected-story
    "Zo's Three Centimetres"
    street.id
    "‘Three centimetres!’ Zo calls. Dian holds Thimble's green hay bowl beside a ruler on a small board, and the bowl is plainly wider than that. Before either can disagree, a breeze sends their card sliding off the board onto the path. Zo reaches after it. Dian keeps hold of the bowl; Thimble is at home. The raised edge of the board stands between Zo and part of the ruler."
    "Catch the card, find out why the reading is so small, and help make something for the bowl."
    {"tray-end" #("card-cradle" "The bowl rests in the card cradle on the board.")
     "pattern-end" #("card-pattern" "Dian has the bowl, and the folded outline rests on the ledge.")}
    #(
      (Beat "catch-card" "catch-card" zo.id
        "You catch the card before the breeze can send it across the path. Zo presses one corner while you lay it flat on the board. It makes a dry tapping sound against the wood. ‘I was going to make something with that,’ they say. Dian moves her elbow clear, keeping the green bowl in her hand, and gives you a quick smile."
        "You caught the card and laid it on the board."
        :reveal #(#(card board))
        :pattern "catch the card with ?thing")

      (Beat "first-reading" "first-reading" zo.id
        "Zo points across the raised edge of the board. ‘I saw a three. I know how to read a ruler!’ Their finger stops short of the mark. Dian turns the bowl a little in her hand and says quietly, ‘That would be a very small bowl.’ Zo looks at the bowl, then at their own thumb, but does not take the number back yet."
        "Zo described the first reading."
        :after #("catch-card")
        :pattern "hear the number from ?thing")

      (Beat "show-bowl" "show-bowl" dian.id
        "Dian sets the bowl on the board beside the ruler, with its long oval side along the marks. The green clay makes a soft sound on the wood. ‘It's Thimble's hay bowl,’ she says. ‘I brought it out so we could make something the right size.’ She leaves the bowl where everyone can see it, with room for the card alongside."
        "Dian set the bowl beside the ruler."
        :after #("first-reading")
        :reveal #(#(bowl.id board))
        :pattern "set the bowl beside ?thing")

      (Beat "repeat-reading" "repeat-reading" zo.id
        "You stand where Zo stood and follow the ruler to the far end of the bowl. From here the raised edge cuts across the mark: you can see a three, just as they did. ‘There!’ Zo says, looking pleased. Dian holds her thumb beside the bowl without moving it. Her thumb is not much shorter than the number you have just read."
        "The same view produced the same small reading."
        :after #("show-bowl")
        :pattern "repeat the reading with ?thing")

      (Beat "compare-thumb" "compare-thumb" dian.id
        "Dian puts her thumb beside the visible part of the ruler and counts three centimetres. Then she holds it alongside the bowl. The bowl is much longer. ‘My thumb hasn't grown,’ she says. Zo laughs, then leans back for another look. The little number was not a good measure of the whole bowl, though it was really there to be seen."
        "The thumb comparison made the small reading doubtful."
        :after #("repeat-reading")
        :pattern "compare the thumb with ?thing")

      (Beat "step-around" "step-around" zo.id
        "You and Zo step around the end of the board. The raised edge no longer stands between your eyes and the far mark. Zo bends close, their yellow hair falling forward, and holds a finger above the ruler without touching it. ‘Oh,’ they say. From this side there is space to see the whole number; the bowl and card remain where they were."
        "You and Zo found a clear view around the edge."
        :after #("compare-thumb")
        :pattern "step around the edge with ?thing")

      (Beat "read-clear" "read-clear" zo.id
        "‘Thirteen,’ Zo says, this time slowly. The narrow first digit was behind the raised edge when they looked from the other side. They point to both digits for Dian. She bends to see and gives a little nod. ‘I nearly believed the three because you sounded so sure,’ she says. Zo grins. ‘I nearly did too.’"
        "The clear view showed thirteen centimetres."
        :after #("step-around")
        :pattern "read the whole mark with ?thing")

      (Beat "test-length" "test-length" dian.id
        "You show Dian the span from zero to thirteen on the ruler. She compares it with the bowl without shifting either one. The ends meet the marks closely enough for this piece of card. ‘It's the long way across,’ she says. ‘The other way is shorter.’ Zo runs a finger through the air along the oval and agrees not to call it a circle."
        "Dian compared the longer length with the bowl."
        :after #("read-clear")
        :pattern "test the long span with ?thing")

      (Beat "discuss-plans" "discuss-plans" zo.id
        "Zo wants to fold the card into a little cradle for the bowl. ‘It could sit there while we look at it,’ they say. Dian would rather draw around the bowl and keep the outline: she wants a shape she can use again without bringing the bowl out. There is one card. They ask you which thing you would like to help make."
        "Zo proposed a cradle and Dian proposed an outline."
        :after #("test-length")
        :pattern "weigh the two ideas with ?thing")

      (Beat "choose-cradle" "choose-cradle" zo.id
        "‘The cradle,’ you say. Zo puts both hands beside the card, but does not fold it yet. Dian looks at the blank card and then at the bowl. ‘All right. I won't have my outline today, but I can see how your cradle works.’ Zo asks you to hold one side while they make the first fold. The bowl stays beside the ruler."
        "You and Zo chose a cradle."
        :after #("discuss-plans")
        :group "card-choice"
        :pattern "choose the cradle with ?thing")

      (Beat "fold-cradle" "fold-cradle" zo.id
        "You slide the card to the folding corner of the board. Zo holds the middle while you fold up one long side, then you hold it while they fold the other. The card makes a crackle. Its two low sides lean a little inward, leaving a shallow space between them. ‘Not a boat,’ Zo says. ‘A place for one very important bowl.’"
        "You and Zo folded the card at the corner."
        :after #("choose-cradle")
        :reveal #(#(card corner))
        :pattern "fold the cradle with ?thing")

      (Beat "fit-bowl" "fit-bowl" dian.id
        "Dian lifts her bowl from beside the ruler and sets it on the folded card. The low sides touch the long edges of the bowl, while its round ends remain clear. Zo watches the card settle and keeps their hands back. ‘I thought it might be too narrow,’ Dian says. ‘It's close, but the base is resting on the card.’"
        "Dian set the bowl on the cradle."
        :after #("fold-cradle")
        :reveal #(#(bowl.id card))
        :pattern "fit the bowl with ?thing")

      (Beat "tap-cradle" "tap-cradle" zo.id
        "Zo gives the corner of the board a small tap. The card shifts a little against the wood, but the bowl stays in its shallow cradle. They look at Dian rather than tapping again. ‘It moved more than I expected.’ Dian presses the edge of the card flat against the corner. ‘It can sit here while we look, not while we carry it.’"
        "Zo tested the cradle with one small tap."
        :after #("fit-bowl")
        :pattern "tap the corner with ?thing")

      (Beat "tray-end" "tray-end" dian.id
        "Dian bends to look at the folds from the end. A thin line of green shows between the two raised sides. ‘I like being able to see the shape,’ she says. Zo holds a hand above the bowl as if showing a cake, and you both laugh. Dian leaves her bowl in the cradle on the board for the moment."
        "Dian left the bowl in the card cradle."
        :after #("tap-cradle")
        :pattern "finish the cradle with ?thing")

      (Beat "choose-pattern" "choose-pattern" dian.id
        "‘The outline,’ you say. Dian smiles at Zo. ‘Then I can take the shape with me, and the bowl can go back with me too.’ Zo looks at the card and agrees, though they had hoped to make the cradle. Nothing has been drawn yet. Dian points to the blank space beside the ruler and asks you to help with the pencil."
        "You and Dian chose an outline."
        :after #("discuss-plans")
        :group "card-choice"
        :pattern "choose the outline with ?thing")

      (Beat "trace-bowl" "trace-bowl" dian.id
        "Dian lifts the bowl onto the card and keeps it steady while you draw around its base. The pencil makes a faint scratch; at the far end you have to change hands to get past the raised edge. Zo watches the pencil come close to its starting point. ‘It isn't a perfect oval,’ they say. ‘It's the shape we could reach,’ Dian answers."
        "Dian set the bowl on the card while you drew around its base."
        :after #("choose-pattern")
        :reveal #(#(bowl.id card))
        :pattern "trace the base with ?thing")

      (Beat "lift-bowl" "lift-bowl" dian.id
        "Dian lifts the bowl from the card and holds it in both hands. The pencil line is visible now, with a small gap where the raised edge made your hand awkward. Zo points to the gap. ‘I thought you got all the way round.’ You can see the ends of the line, but you cannot quite claim they meet."
        "Dian lifted the bowl, revealing the gap in the outline."
        :after #("trace-bowl")
        :reveal #(#(bowl.id dian.id))
        :pattern "lift the bowl with ?thing")

      (Beat "fold-pattern" "fold-pattern" zo.id
        "You join the ends of the pencil line, then fold the card once outside the outline and set it on the dry ledge. Zo smooths the fold with the side of their hand. ‘Now the line can go with us,’ they say. Dian keeps the bowl in her hands. The card is no cradle, but its drawn shape is ready to use."
        "You completed the line and folded the card on the ledge."
        :after #("lift-bowl")
        :reveal #(#(card ledge))
        :pattern "fold the outline with ?thing")

      (Beat "pattern-end" "pattern-end" dian.id
        "Dian looks from the folded card to the bowl she holds. ‘I'll keep the outline for another day,’ she says. Zo points out the small place where you joined the line, and Dian can still see it clearly. The ledge keeps the card flat and dry for now. Zo asks whether they can make a cradle another time; Dian says yes."
        "Dian kept the outline available on the ledge."
        :after #("fold-pattern")
        :pattern "finish the outline with ?thing")

      (Beat "bowl-story" "bowl-story" dian.id
        "Dian tells you that the bowl is Thimble's and that she brought it outside herself. ‘The clay is light, but I still like to hold it with both hands,’ she says. Its green surface has a soft, dull look, and its edge is round. She smiles at the thought of Zo's tiny reading, then lets Zo tell that part."
        "Dian described Thimble's bowl."
        :after #("show-bowl")
        :pattern "hear about the bowl from ?thing")

      (Beat "mistake-story" "mistake-story" zo.id
        "‘I saw a three and stopped looking,’ Zo says. ‘From that side, I couldn't see the first number.’ They hold up one finger, then three. ‘I thought the edge was just part of the board. I didn't think about what was behind it.’ Dian says she had heard the number and nearly accepted it before comparing it with her thumb."
        "Zo described what the edge hid."
        :after #("read-clear")
        :pattern "hear about the hidden digit from ?thing")

      (Beat "shape-story" "shape-story" dian.id
        "Dian holds her hands apart to show the longer direction of the bowl, then brings them closer for the shorter one. ‘A single number won't draw the whole shape,’ she says. Zo makes an oval in the air and adds, ‘And a three won't fit either way.’ Dian laughs. She asks you to remember which way you measured when you talk about it later."
        "Dian distinguished the long and short directions of the bowl."
        :after #("test-length")
        :pattern "ask ?thing about the oval")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {dian.id street.id zo.id street.id}
    :props {bowl.id dian.id card patch patch street.id board street.id
            corner board ledge street.id ruler board pencil board}
    :local {
      card (Entity "feature" "the card" #("card") "A piece of card for Zo and Dian to work with.")
      patch (Entity "feature" "the path patch" #("patch") "A clear patch of the public path.")
      board (Entity "feature" "the small board" #("board") "A small board with a raised edge on one side.")
      corner (Entity "feature" "the folding corner" #("corner") "A clear corner of the board for folding card.")
      ledge (Entity "feature" "the dry ledge" #("ledge") "A dry ledge beside the board.")
      ruler (Entity "feature" "the ruler" #("ruler") "A ruler marked in centimetres.")
      pencil (Entity "feature" "the pencil" #("pencil") "A pencil beside the ruler.")}
    :details {bowl.id "A small green clay bowl with a round edge and an oval shape."
              street.id "The paved path of Violet Row runs past the houses. A small board stands outside, with a raised edge along one side."}
    :aliases {dian.id #("dian") zo.id #("zo") bowl.id #("bowl" "hay bowl")}
    :fixtures [bowl.id card patch board corner ledge ruler pencil]
    :open-holders {patch "on" board "on" corner "on" ledge "on" card "on"}
    :answers {"where are the bowl and card" places
              "what is the reading" reading
              "what is the plan" plan
              "what did zo see" error-story
              "who has the bowl" owner-answer
              "what happened to the card" card-answer}
    :village v))

(setv common
  #("catch the card with zo"
    "where are the bowl and card"
    "hear the number from zo"
    "where are the bowl and card"
    "set the bowl beside dian"
    "where are the bowl and card"
    "repeat the reading with zo"
    "compare the thumb with dian"
    "step around the edge with zo"
    "read the whole mark with zo"
    "test the long span with dian"
    "weigh the two ideas with zo"))

(setv walkthroughs
  {"tray-end"
    (+ common
       #("choose the cradle with zo"
         "where are the bowl and card"
         "fold the cradle with zo"
         "where are the bowl and card"
         "fit the bowl with dian"
         "where are the bowl and card"
         "tap the corner with zo"
         "finish the cradle with dian"))
   "pattern-end"
    (+ common
       #("choose the outline with dian"
         "where are the bowl and card"
         "trace the base with dian"
         "where are the bowl and card"
         "lift the bowl with dian"
         "where are the bowl and card"
         "fold the outline with zo"
         "where are the bowl and card"
         "finish the outline with dian"))})

(setv optional-walkthroughs
  {"tray-end"
    (+ common
       #("hear about the bowl from dian"
         "hear about the hidden digit from zo"
         "ask dian about the oval"
         "choose the cradle with zo"
         "where are the bowl and card"
         "fold the cradle with zo"
         "where are the bowl and card"
         "fit the bowl with dian"
         "where are the bowl and card"
         "what is the plan"
         "tap the corner with zo"
         "finish the cradle with dian"))
   "pattern-end"
    (+ common
       #("choose the outline with dian"
         "where are the bowl and card"
         "trace the base with dian"
         "where are the bowl and card"
         "lift the bowl with dian"
         "where are the bowl and card"
         "fold the outline with zo"
         "where are the bowl and card"
         "hear about the bowl from dian"
         "hear about the hidden digit from zo"
         "ask dian about the oval"
         "what happened to the card"
         "finish the outline with dian"))})
