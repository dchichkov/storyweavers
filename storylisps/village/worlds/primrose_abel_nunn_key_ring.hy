"Two Papers and Abel's Ring."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "abel-nunn-key-ring")
      abel (v.fact "abel-nunn")
      tari (v.fact "tari-day")
      blythe (v.fact "blythe-pope")
      home (v.fact "primrose-29-primrose-road")
      road (v.fact "primrose-road"))

(assert (= (ring.one "owner") abel.id))
(assert (and (= (ring.attribute "base") "steel")
             (= (ring.attribute "state") "ready")
             (ring.allowed? "shift" abel.id)))
(assert (and (= (get abel.fields "pronouns") "he")
             (= (get tari.fields "pronouns") "he")
             (= (get blythe.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("abel-nunn-key-ring" "abel-nunn" "tari-day"
                     "blythe-pope" "primrose-29-primrose-road" "primrose-road")
      tray "two-papers-tray"
      card "two-papers-milk-card"
      pattern "two-papers-pattern"
      board "two-papers-board"
      patch "two-papers-wet-patch"
      ledge "two-papers-dry-ledge"
      bowl "two-papers-bowl"
      sample "two-papers-sample")

(defn ring-place [w]
  (at-item w ring.id))

(defn card-place [w]
  (at-item w card))

(defn pattern-place [w]
  (at-item w pattern))

(defn milk-state [w]
  (cond
    (in "card-first" w.story)
      "The card reached Tari in time for the passing milk cart. He has the card."
    (in "pattern-first" w.story)
      "The milk cart passed before Tari got the card. The milk was not reserved."
    (in "choose-card" w.story)
      "You chose to send the card first, but it has not reached Tari yet."
    (in "choose-pattern" w.story)
      "You chose to secure the pattern first. The cart has not passed yet."
    True
      "The milk card has not been sent. Tari says the cart will not wait."))

(defn pattern-state [w]
  (cond
    (in "dry-pattern" w.story)
      "The pattern fell on the wet patch. Blythe lifted it onto the dry ledge; its edge has a dark mark."
    (in "card-first" w.story)
      "The pattern fell on the wet patch while you carried the card. Its edge is wet."
    (in "pattern-first" w.story)
      "The pattern is dry on the board, held by Abel's ring."
    (in "choose-pattern" w.story)
      "You chose to secure the pattern first, but it is still on the tray."
    (in "choose-card" w.story)
      "You chose to send the card first; the pattern is still on the tray."
    True
      "The pattern is on the tray. Its ink can run if the paper gets wet."))

(defn abel-state [w]
  (cond
    (in "weigh-errands" w.story)
      "Abel first wanted to save the pattern. After hearing about the cart and seeing the ink, he asked you to choose which errand comes first."
    (in "test-ink" w.story)
      "Abel has seen the ink run on Blythe's sample. He has not yet compared both errands with you."
    True
      "Abel wants to save Blythe's pattern first. He thinks the milk card can wait."))

(defn choice-state [w]
  (cond
    (in "card-first" w.story)
      "You sent the card first. The pattern fell on the wet patch."
    (in "pattern-first" w.story)
      "You secured the pattern first. The milk cart passed without the card."
    (in "choose-card" w.story)
      "You chose the card, but you have not carried it yet."
    (in "choose-pattern" w.story)
      "You chose the pattern, but you have not secured it yet."
    (in "weigh-errands" w.story)
      "You can send the milk card first or secure the pattern first."
    True
      "You have not yet compared the two errands with Abel."))

(setv story-type
  (connected-story
    "Two Papers and Abel's Ring"
    road.id
    "A gust lifts two papers from a tray on Primrose Road. Abel catches one edge with his sleeve; Blythe catches the other. Tari, both hands full of a milk crate, calls, ‘That card has to reach the cart!’ Abel's small key ring gleams in his hand. There is a wet patch beside the tray, a dry board nearby, and a bell ringing somewhere along the road."
    "Find out what each paper needs, then choose which errand to do first."
    {"milk-end" #("milk-reserved" "The milk is reserved. Blythe's marked pattern is drying on the ledge.")
     "pattern-end" #("pattern-dry" "The pattern is dry under Abel's ring. The milk card is too late for this cart.")}
    #(
      (Beat "steady-tray" "steady-tray" abel.id
        "You press the edge of the tray while Abel gets his sleeve clear. The two papers settle, though the tray still gives a little rattle in the breeze. ‘Thank you,’ he says quietly. ‘That one is Blythe's pattern. Save it first, I think. Tari's card can wait a moment.’ Tari shifts the crate against his coat and looks up the road."
        "You steadied the tray; Abel proposed saving the pattern first."
        :pattern "steady the tray with ?thing")

      (Beat "read-card" "read-card" tari.id
        "Tari tips his head toward the smaller paper. ‘Milk for the tea. The cart has to have that card before it passes, or there's no reservation.’ He keeps both hands under the crate. ‘I can pass the card to the driver if you bring it to me. I can't leave these bottles in the road.’ The card stays on the tray."
        "Tari explained why the milk card needs to reach the cart."
        :after #("steady-tray") :pattern "read the milk card with ?thing")

      (Beat "test-ink" "test-ink" blythe.id
        "Blythe points to a small sample beside the pattern. ‘Abel, you thought the ink had dried hard, didn't you? Try a drop.’ He touches the sample with a damp finger. A dark line runs into the paper. ‘Oh,’ he says. Blythe holds the sample up to the light. ‘The pattern has the same ink. I need those lines to mend a coat.’"
        "A wet finger made the ink run on Blythe's sample."
        :after #("steady-tray") :pattern "test the ink with ?thing")

      (Beat "hear-bell" "hear-bell" tari.id
        "The bell sounds again, closer now. Tari turns an ear toward it. ‘That's the milk cart. The driver takes the cards as he passes; he won't stop for a late one.’ A gust of air blows harder and lifts the corner of Blythe's pattern. Tari braces his crate. ‘I can see the bend from here. We have time for one quick thing before he comes past.’"
        "Tari heard the approaching cart and explained its deadline."
        :after #("read-card") :pattern "listen for the cart with ?thing")

      (Beat "weigh-errands" "weigh-errands" abel.id
        "Abel looks from the dark sample to the road. ‘I was wrong about the card having time. I don't want Blythe's work wet, either.’ He opens his hand to show his key ring. ‘I can weight the pattern on that board if you help me. Or you can bring the card to Tari. You saw both. Which should come first?’"
        "Abel changed his mind about the card and asked you to choose."
        :after #("test-ink" "hear-bell") :pattern "weigh the errands with ?thing")

      (Beat "ask-ring" "ask-ring" abel.id
        "Abel turns the small steel ring between his fingers. ‘These are my keys. They usually hang at home, but I brought them out with me.’ He smiles. ‘They're heavy enough to hold one edge of a sheet on a flat board. I'll handle them myself.’ The ring has a plain, round edge; there is no tag to catch on the paper."
        "Abel explained how he can use his own ring."
        :after #("steady-tray") :pattern "ask ?thing about the ring")

      (Beat "ask-work" "ask-work" abel.id
        "‘I work with watches,’ Abel says. ‘Little things can look quite steady until a hand or a breath sets them moving.’ He makes a small circle with his finger, then lets his hand fall. ‘That doesn't mean I can see what will happen to every bit of paper. Blythe knows her ink, and Tari knows when his cart comes.’"
        "Abel described the work that makes him watch small movements."
        :after #("steady-tray") :pattern "ask ?thing about his work")

      (Beat "ask-milk" "ask-milk" tari.id
        "‘The milk is for tea,’ Tari says. ‘I wanted to reserve it rather than hope there would be some left after the cart makes its other stops.’ He gives the crate a careful lift against his coat. ‘The bottles in here are going back with the driver. That is why my hands are busy, not why the card has to go today.’"
        "Tari explained the milk reservation and the bottles in his crate."
        :after #("read-card") :pattern "ask ?thing about the milk")

      (Beat "ask-pattern" "ask-pattern" blythe.id
        "Blythe draws a short line in the air with her finger. ‘The long line is the sleeve, and the little marks show where it joins. I'm mending a coat for the tea.’ She smiles at you. ‘I made a sample to try the ink before I trusted it. I should have tried water as well as waiting for it to dry.’"
        "Blythe described the coat pattern and her sample."
        :after #("test-ink") :pattern "ask ?thing about the coat")

      (Beat "study-water" "study-water" blythe.id
        "You point out the wet patch beside the tray. Blythe bends to see it and touches the paving beyond its edge. ‘There's dry stone here, but the dark part is still wet. A sheet could land right across both.’ She looks at the dry ledge as well. ‘That's a better place for paper that needs air, if we have to dry any.’"
        "Blythe identified the wet patch and a place to dry paper."
        :after #("steady-tray") :pattern "study the wet patch with ?thing")

      (Beat "ask-board" "ask-board" abel.id
        "Abel runs a finger along the board's smooth edge. ‘It lies flat, and the ring won't roll far on it. I could set the ring on the paper rather than on the bare board.’ He holds his fingers apart to show how much of an edge he means. ‘The rest of the pattern would still be visible. Blythe could read it.’"
        "Abel described using the flat board as a support."
        :after #("steady-tray") :pattern "ask ?thing about the board")

      (Beat "choose-card" "choose-card" abel.id
        "‘The card first,’ you say. Abel nods, though his eyes go to Blythe's pattern. ‘Then bring it to Tari. I'll keep hold of my keys.’ Tari turns toward you as far as the crate allows. The card and the pattern are still on the tray; nobody has moved either one. The cart bell is very close now."
        "You chose the milk card first; both papers remain on the tray."
        :after #("weigh-errands") :group "first-errand"
        :pattern "choose the milk card with ?thing")

      (Beat "card-first" "carry-card" tari.id
        "You lift the card from the tray and hurry it to Tari. He catches it between two fingers and passes it to the driver as the cart comes by. At that instant a gust takes the pattern. It slides off the tray and lands across the wet patch. Blythe reaches it too late to stop one edge getting wet."
        "The card reached the cart; the pattern fell on the wet patch."
        :after #("choose-card")
        :reveal #(#(card tari.id) #(pattern patch))
        :pattern "carry the milk card to ?thing")

      (Beat "dry-pattern" "lift-pattern" blythe.id
        "Blythe lifts the pattern by its dry corners while you clear the ledge. She lays the sheet there with its wet edge in the air. A dark mark has spread over one of the little joining marks. ‘The long line is still there,’ she says, leaning close. ‘I'll have to work out that mark again. The good thing is that the paper hasn't torn.’"
        "Blythe moved the wet pattern onto the dry ledge."
        :after #("card-first")
        :reveal #(#(pattern ledge))
        :pattern "lift the wet pattern with ?thing")

      (Beat "read-stain" "read-stain" blythe.id
        "Blythe holds the sample beside the dark mark without laying it on the damp sheet. ‘There: the same dark edge.’ She traces the lost mark in the air, then studies the marks that remain. ‘I can draw that part again, but I won't pretend I can read what ran away.’ You hold the sample for her while she makes a careful comparison."
        "Blythe compared the dark mark with the sample and found a lost mark."
        :after #("dry-pattern") :pattern "compare the stain with ?thing")

      (Beat "milk-end" "finish-milk" tari.id
        "Tari sets down the empty crate beside his feet and lets out a breath. ‘The driver got it. We'll have milk for tea.’ He looks toward Blythe's ledge. ‘And your line needs drawing again. I'm sorry about that.’ Blythe gives him a small nod. The pattern stays spread to dry; Abel keeps his keys in his hand."
        "The milk was reserved; the pattern with the dark mark remains on the ledge."
        :after #("read-stain") :pattern "finish the milk errand with ?thing")

      (Beat "choose-pattern" "choose-pattern" abel.id
        "‘The pattern first,’ you say. Abel holds his ring ready and looks to Blythe for the edge she wants weighted. Tari glances toward the bend; the bell is almost here. The pattern and the card remain on the tray for now. You have chosen what to do, but the sheet is not on the board yet."
        "You chose the pattern first; both papers remain on the tray."
        :after #("weigh-errands") :group "first-errand"
        :pattern "choose the pattern with ?thing")

      (Beat "pattern-first" "secure-pattern" abel.id
        "You lift the pattern to the board, and Abel sets his ring on its edge. The sheet stays flat when the gust comes. Tari calls to the driver, but his hands are full and the card is still on the tray. The cart passes the bend without it. ‘Too late for this one,’ Tari says, watching the bell move away."
        "The pattern is dry under the ring; the cart passed without the card."
        :after #("choose-pattern")
        :reveal #(#(pattern board) #(ring.id board))
        :pattern "secure the pattern with ?thing")

      (Beat "set-late-card" "shelve-card" tari.id
        "Tari sets the crate down, takes the card from the tray and places it in the empty bowl. ‘I'll ask about milk another way,’ he says. ‘This card didn't reach the cart, so it doesn't reserve anything.’ He turns it face up, where its writing can still be seen. The bell is faint now, beyond the bend."
        "Tari placed the late milk card in the bowl."
        :after #("pattern-first")
        :reveal #(#(card bowl))
        :pattern "set the late card aside with ?thing")

      (Beat "read-lines" "read-lines" blythe.id
        "Blythe leans over the board. The long sleeve line is clear, and the little joining marks are clear too. She holds one corner while a breeze tries to lift it; Abel's ring keeps the other edge flat. ‘Good. I can use every mark,’ she says. She does not pull the pattern out from under the ring."
        "Blythe read the dry pattern while the ring held it."
        :after #("set-late-card") :pattern "read the sleeve lines with ?thing")

      (Beat "pattern-end" "finish-pattern" blythe.id
        "Blythe looks up from the board. ‘I'll mend the coat from this, then.’ She looks toward Tari's bowl. ‘I wish the card had gone too.’ Tari gives the bowl a small tap. ‘I'll find out what else I can do about the milk.’ The pattern remains on the board, its edge held by Abel's small steel ring."
        "The dry pattern remains under the ring; the milk card is late."
        :after #("read-lines") :pattern "finish the pattern errand with ?thing")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {abel.id road.id tari.id road.id blythe.id road.id}
    :props {ring.id abel.id
            tray road.id card tray pattern tray board road.id
            patch road.id ledge road.id bowl road.id sample road.id}
    :local {
      tray (Entity "feature" "the paper tray" #("tray")
             "A shallow tray with room for two papers.")
      card (Entity "feature" "the milk card" #("milk card" "card")
             "A small card asking for milk for tea.")
      pattern (Entity "feature" "the coat pattern" #("coat pattern" "pattern")
                "A paper pattern with a long sleeve line and small joining marks.")
      board (Entity "feature" "the flat board" #("board")
              "A flat board with room for the pattern and a small weight.")
      patch (Entity "feature" "the wet patch" #("wet patch")
              "A dark patch of wet paving beside the tray.")
      ledge (Entity "feature" "the dry ledge" #("ledge")
              "A dry ledge where a sheet of paper can lie in the air.")
      bowl (Entity "feature" "the empty bowl" #("bowl")
             "A shallow bowl beside the tray.")
      sample (Entity "feature" "the ink sample" #("sample")
               "A small piece of paper with a dark ink line.")
    }
    :details {
      ring.id "A small, plain steel key ring with a round edge."
      abel.id "Abel Nunn speaks quietly and watches the papers closely."
      tari.id "Tari Day has a bright voice and a crate of bottles."
      blythe.id "Blythe Pope speaks in a warm voice and has an eye for the marks on her pattern."
      road.id "Paving runs past Abel's home. There is room beside the road for a tray and a flat board."
    }
    :aliases {abel.id #("abel") tari.id #("tari") blythe.id #("blythe")
              ring.id #("key ring" "ring")}
    :fixtures [ring.id tray card pattern board patch ledge bowl sample]
    :open-holders {tray "on" board "on" patch "on" ledge "on" bowl "in"}
    :answers {
      "where is abels key ring" ring-place
      "where is the milk card" card-place
      "where is the pattern" pattern-place
      "what happened to the milk" milk-state
      "what happened to the pattern" pattern-state
      "what did abel decide" abel-state
      "what is the choice" choice-state
    }
    :village v))

(setv common
  #("steady the tray with abel"
    "where is abels key ring"
    "where is the milk card"
    "where is the pattern"
    "read the milk card with tari"
    "test the ink with blythe"
    "listen for the cart with tari"
    "weigh the errands with abel"
    "what did abel decide"))

(setv walkthroughs
  {"milk-end"
    (+ common #("choose the milk card with abel"
                "what happened to the milk"
                "what happened to the pattern"
                "carry the milk card to tari"
                "where is abels key ring"
                "where is the milk card"
                "where is the pattern"
                "what happened to the milk"
                "what happened to the pattern"
                "lift the wet pattern with blythe"
                "compare the stain with blythe"
                "finish the milk errand with tari"))
   "pattern-end"
    (+ common #("choose the pattern with abel"
                "what happened to the milk"
                "what happened to the pattern"
                "secure the pattern with abel"
                "where is abels key ring"
                "where is the milk card"
                "where is the pattern"
                "what happened to the milk"
                "what happened to the pattern"
                "set the late card aside with tari"
                "read the sleeve lines with blythe"
                "finish the pattern errand with blythe"))})

(setv optional-walkthroughs
  {"milk-end"
    (+ common #("ask abel about the ring"
                "ask abel about his work"
                "ask tari about the milk"
                "ask blythe about the coat"
                "study the wet patch with blythe"
                "ask abel about the board"
                "choose the milk card with abel"
                "carry the milk card to tari"
                "lift the wet pattern with blythe"
                "compare the stain with blythe"
                "finish the milk errand with tari"))
   "pattern-end"
    (+ common #("ask abel about the ring"
                "ask tari about the milk"
                "study the wet patch with blythe"
                "choose the pattern with abel"
                "secure the pattern with abel"
                "ask blythe about the coat"
                "ask abel about his work"
                "ask abel about the board"
                "set the late card aside with tari"
                "read the sleeve lines with blythe"
                "finish the pattern errand with blythe"))})
