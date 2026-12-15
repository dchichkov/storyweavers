"Two Endings on Copper Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tag (v.fact "bell-play-shed-chalk-crate-stock-tag")
      shed (v.fact "bell-play-shed")
      crate (v.fact "bell-play-shed-chalk-crate")
      road (v.fact "copper-way")
      ren (v.fact "ren-tan")
      mika (v.fact "mika-north")
      ula (v.fact "ula-dunn"))

(assert (= (get ren.fields "pronouns") "he"))
(assert (and (= (get mika.fields "pronouns") "they")
             (= (get ula.fields "pronouns") "she")))
(assert (and (= (tag.attribute "base") "wood")
             (= (tag.attribute "mark") "none")
             (= (tag.one "owner") shed.id)
             (= (tag.one "kept-at") crate.id)))
(assert (and (tag.allowed? "take" ren.id)
             (tag.allowed? "lend" ren.id)
             (tag.allowed? "shift" ren.id)
             (= (get shed.fields "access") "staff")
             (= (get crate.fields "access") "staff")))
(assert (and (= (road.attribute "access") "open")
             (in shed.id (road.targets "buildings"))
             (= (shed.one "street") road.id)
             (in mika.id (ren.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("bell-play-shed-chalk-crate-stock-tag"
                     "bell-play-shed" "bell-play-shed-chalk-crate"
                     "copper-way" "ren-tan" "mika-north" "ula-dunn")
      sheet "bell-tale-sheet"
      stand "bell-tale-stand"
      tray "bell-tale-tray"
      pebble "bell-tale-pebble"
      bell-paper "bell-tale-bell-paper"
      boat-paper "bell-tale-boat-paper"
      chalk "bell-tale-chalk")

(defn tag-place [w]
  (if (and (= (.get w.positions tag.id) tray)
           (= (.get w.positions sheet) tray))
    "The play sheet covers the stock tag on the tray."
    (at-item w tag.id)))

(defn pebble-place [w]
  (at-item w pebble))

(defn ending-voice [w]
  (cond
    (in "bell-told" w.story) "Ula has told her bell ending."
    (in "boat-told" w.story) "Mika has told their boat ending."
    (in "bell-choice" w.story) "The bell ending is chosen. Ula has not told it yet."
    (in "boat-choice" w.story) "The boat ending is chosen. Mika has not told it yet."
    True "No ending has been chosen or told yet."))

(defn sheet-state [w]
  (cond
    (in "uncover" w.story)
      "Ren uncovered the stock tag and put the play sheet back on the stand."
    (in "cover" w.story)
      "Ula folded the play sheet over the stock tag on the tray."
    (in "catch" w.story)
      "Ren caught the play sheet and put it on the stand."
    True "The play sheet is loose on Copper Way."))

(defn correction [w]
  (cond
    (in "uncover" w.story)
      "Ren explained that the cream wooden piece is the Chalk Crate stock tag, not a spare sign. Ula's sheet had covered it."
    (in "cover" w.story)
      "Ula has covered the wooden piece. Ren has not yet explained why it matters."
    (in "set-tag" w.story)
      "Ula thinks the wooden piece might be a spare sign. Ren has not yet put her right."
    True "Ren has not yet had to explain the wooden piece to Ula."))

(defn choices [w]
  (if (in "draw" w.story)
    "The bell paper stands for Ula's ending; the boat paper stands for Mika's."
    "The two papers for the endings have not been laid out yet."))

(setv story-type
  (connected-story
    "The Bell, the Boat, and Ren's Tag"
    road.id
    "A sheet of writing slides across Copper Way toward a damp patch. Ula reaches for it and misses. Mika catches their breath; Ren points to a low wooden stand beside the pavement. The three have been making up a story, but Ula and Mika both want the last word. You are their audience, and the wind has given you something to do before the ending."
    "Save the play sheet, find a way to choose an ending, and hear the chosen voice."
    {"bell-end" #("bell-ending" "The pebble stays on the bell paper while Ula's last sound hangs in the air.")
     "boat-end" #("boat-ending" "The pebble stays on the boat paper while Mika's last words leave the boat afloat.")}
    #(
      (Beat "catch" "catch-sheet" ren.id
        "You catch the sheet by one dry corner before it reaches the damp patch. Ren holds the little stand steady while you lay the sheet on top. The paper gives one last flap, then rests. ‘That was the whole play,’ Mika says, with a quick smile. Ula taps the stand. ‘We still don't have the end. Mine has a bell in it.’"
        "The play sheet is on the stand."
        :reveal #(#(sheet stand))
        :pattern "catch the sheet with ?thing")

      (Beat "fetch" "fetch-tag" ren.id
        "Ren says he has something to check at the shed before the play goes on. He goes inside and comes back with the Chalk Crate stock tag in his hand. ‘It's meant for the high shelf,’ he says. Ula catches a glimpse of cream wood and smiles. ‘A little sign? We could use that for the end.’ Ren asks for a moment to set it down."
        "Ren brought the stock tag from the Chalk Crate."
        :after #("catch")
        :reveal #(#(tag.id ren.id))
        :pattern "ask ?thing to fetch the tag")

      (Beat "set-tag" "set-stock-tag" ren.id
        "Ren puts the small oval tag on the tray. Its plain cream face catches the soft light. ‘I wanted to see it properly,’ he says. Ula bends over the tray, then looks toward the loose sheet on the stand. ‘That paper will blow away again,’ she says. Mika keeps a hand near the stand, but Ula is already reaching for the sheet."
        "Ren set the stock tag on the tray."
        :after #("fetch")
        :reveal #(#(tag.id tray))
        :pattern "ask ?thing to set the tag")

      (Beat "cover" "cover-stock-tag" ula.id
        "Ula folds the play sheet over the cream wooden piece, meaning to keep the paper flat. ‘There. A little weight underneath,’ she says. Then she tries to point out the sign she thought she saw. The sheet hides it completely. Mika lifts one eyebrow. Ula looks from the folded paper to the tray and says, ‘Oh. Where did the sign go?’"
        "Ula covered the stock tag with the play sheet."
        :after #("set-tag")
        :reveal #(#(sheet tray))
        :pattern "cover the tag with ?thing")

      (Beat "uncover" "uncover-stock-tag" ren.id
        "Ren lifts the sheet off the tray and puts it back on the stand. The oval tag appears again. ‘It's the Chalk Crate stock tag, Ula, not a spare sign,’ he says softly. ‘I brought it out to check it, not to write an ending on it.’ Ula looks at the plain face. ‘I hid the very thing I wanted to see. Sorry, Ren.’"
        "Ren uncovered the tag and corrected Ula."
        :after #("cover")
        :reveal #(#(sheet stand))
        :pattern "ask ?thing what is wrong")

      (Beat "draw" "draw-endings" mika.id
        "Mika sets two small papers on the pavement and leaves a piece of chalk on the tray. On one paper they draw a bell; on the other, a boat. ‘The boat can carry the last word away,’ they say. Ula points to the bell. ‘Or the bell can call it back.’ Neither paper has a pebble on it yet."
        "Mika laid out the bell and boat papers."
        :after #("uncover")
        :reveal #(#(bell-paper road.id) #(boat-paper road.id) #(chalk tray))
        :pattern "lay out the endings with ?thing")

      (Beat "plan" "settle-choice" ren.id
        "Ren points to a smooth pebble beside the stand. ‘Our audience can choose. Put it on the bell for Ula, or on the boat for Mika.’ Ula starts to speak, then closes her mouth with a smile. Mika waits beside the drawings. The pebble is still on the pavement; Ren looks at you rather than making the choice himself."
        "Ren offered the audience a pebble choice."
        :after #("draw")
        :pattern "settle the choice with ?thing")

      (Beat "bell-choice" "choose-bell" ula.id
        "You tell Ula you want the bell ending. Her low voice rises on a pleased ‘Yes!’ Mika smiles, though they glance once at the boat. Ren points to the pebble and then to the bell paper. Saying which ending you want has not moved the pebble; Ula waits for you to show the choice on the pavement."
        "The bell ending was chosen; the pebble has not been moved."
        :after #("plan")
        :group "ending-choice"
        :pattern "choose the bell with ?thing")

      (Beat "bell-vote" "place-bell-pebble" ula.id
        "You lift the pebble and set it in the middle of the bell drawing. The paper dips under its weight and stays flat. Ula crouches to see it, her glasses catching the light. ‘That's a clear bell,’ she says. Mika moves their foot away from the papers and makes room for Ula to speak. The boat paper remains empty."
        "The pebble is on the bell paper."
        :after #("bell-choice")
        :reveal #(#(pebble bell-paper))
        :pattern "press the pebble onto the bell with ?thing")

      (Beat "bell-told" "tell-bell-ending" ula.id
        "Ula gives a little cough. ‘The little bell rang once, and the lost words stopped running. They came back over the hill, one after another, until the last word found its place.’ She gives the stand a gentle tap for the bell. Mika listens with their head on one side. ‘I like the words coming home,’ they say, ‘even if the boat doesn't sail.’"
        "Ula told the bell ending."
        :after #("bell-vote")
        :pattern "hear the bell ending from ?thing")

      (Beat "bell-end" "finish-bell" ren.id
        "Ren lets the last tap fade. ‘Again?’ Ula asks, already wearing a smile. ‘In a minute,’ he says. He points to the pebble holding down the bell paper, and Mika draws a tiny line beneath the boat with a finger in the air. The play sheet rests on the stand. Ula begins to hum the sound of her bell instead of telling the story again."
        "The bell ending is complete."
        :after #("bell-told")
        :pattern "finish the bell play with ?thing")

      (Beat "boat-choice" "choose-boat" mika.id
        "You tell Mika you want the boat ending. They look surprised, then give Ula a quick smile. ‘I'll keep it short,’ they say. Ula folds her arms, waiting to hear it. Ren points to the pebble and then to the boat paper. Your spoken choice has not moved the pebble; Mika waits for you to place it."
        "The boat ending was chosen; the pebble has not been moved."
        :after #("plan")
        :group "ending-choice"
        :pattern "choose the boat with ?thing")

      (Beat "boat-vote" "place-boat-pebble" mika.id
        "You lift the pebble and set it on the boat drawing. The paper dips under its weight and stays flat. Mika crouches beside it. ‘A passenger,’ they say, and give the pebble a small nod. Ula moves her foot away from the papers so Mika has room to speak. The bell paper remains empty."
        "The pebble is on the boat paper."
        :after #("boat-choice")
        :reveal #(#(pebble boat-paper))
        :pattern "press the pebble onto the boat with ?thing")

      (Beat "boat-told" "tell-boat-ending" mika.id
        "Mika speaks quietly. ‘The boat carried the last word down the river. At the bend, the word jumped ashore and made a new friend. The boat went on, light enough to float.’ Ula waits a moment, then lets out a low laugh. ‘I thought you were going to sink it.’ Mika shakes their head. ‘Not with a word aboard.’"
        "Mika told the boat ending."
        :after #("boat-vote")
        :pattern "hear the boat ending from ?thing")

      (Beat "boat-end" "finish-boat" ren.id
        "Ren draws a little wave in the air beside the boat paper. Mika follows it with a finger, then stops at the pebble. ‘Our passenger can stay there,’ they say. Ula gives the stand a gentle tap, too late for her bell ending but just right for a sound at the river bend. The play sheet rests on the stand."
        "The boat ending is complete."
        :after #("boat-told")
        :pattern "finish the boat play with ?thing")

      (Beat "shelf-detail" "discuss-shelf" ren.id
        "Ren explains that he went to the Chalk Crate inside the shed for the tag. ‘The shelf is high, and the tag is small. I wanted a good look at it outside.’ He rubs his thumb and finger together to show its size. ‘It's for the crate, not part of the play. We can use the papers for that.’"
        "Ren explained where he found the tag."
        :after #("fetch")
        :pattern "ask ?thing about the shelf")

      (Beat "sheet-detail" "discuss-sheet" ula.id
        "Ula touches the edge of the stand. ‘I thought the sheet would stay flat if I folded it over that bit of wood. I didn't stop to think that I wouldn't see the wood afterward.’ She gives a short laugh. ‘Ren was quicker than me. Next time I'll ask what a thing is before I make it part of my plan.’"
        "Ula explained why she covered the tag."
        :after #("uncover")
        :pattern "ask ?thing about the folded sheet")

      (Beat "bell-detail" "discuss-bell" ula.id
        "‘A bell doesn't have to be loud,’ Ula says. She taps one finger against the other. ‘It only has to be heard by the person who's listening.’ She wanted the lost words in the play to find their way back. ‘Mika likes sending things off. I like knowing that something can come home when it chooses.’"
        "Ula described the bell she imagined."
        :after #("draw")
        :pattern "ask ?thing about the bell")

      (Beat "boat-detail" "discuss-boat" mika.id
        "Mika traces the shape of a boat in the air, careful not to touch either paper. ‘I wanted the last word to have somewhere new to go,’ they say. ‘A boat can pass a bend without us seeing what comes next.’ They look at Ula. ‘I don't mean the word has to stay away forever. I just like the thought of the trip.’"
        "Mika described the boat they imagined."
        :after #("draw")
        :pattern "ask ?thing about the boat")

      (Beat "tag-detail" "discuss-tag" ren.id
        "‘The tag belongs to the shed,’ Ren says. ‘I'm allowed to shift it, and I can lend it, but today I only wanted to check it.’ He describes its round edge and plain face. ‘A play sign can have a drawing. This is a stock tag; it has its own place at the Chalk Crate.’ He leaves the tag as it is."
        "Ren explained the purpose of the stock tag."
        :after #("uncover")
        :pattern "ask ?thing about the stock tag")

      (Beat "listen-detail" "listen-street" ren.id
        "Ren invites you to listen without speaking. A step sounds on the pavement, and the play sheet gives a faint rustle on the stand. Ula makes a bell sound under her breath; Mika answers with a soft splash. ‘Those are rather different,’ Ren says. ‘Whichever voice tells the ending, the other one can still listen.’ Ula laughs at his splash."
        "Ren made space to hear the two voices."
        :after #("plan")
        :pattern "listen to the street with ?thing")
    )
    :rooms [road.id shed.id crate.id]
    :closed [shed.id crate.id]
    :cast {ren.id road.id mika.id road.id ula.id road.id}
    :props {tag.id crate.id
            sheet road.id stand road.id tray road.id pebble road.id
            bell-paper None boat-paper None chalk None}
    :local {sheet (Entity "feature" "the play sheet" #("sheet")
                    "A sheet of paper with the play written on it.")
            stand (Entity "feature" "the wooden stand" #("stand")
                    "A low wooden stand brought out for the play.")
            tray (Entity "feature" "the small tray" #("tray")
                   "A small tray beside the stand.")
            pebble (Entity "feature" "the smooth pebble" #("pebble")
                     "A smooth pebble, small enough to rest on a paper.")
            bell-paper (Entity "feature" "the bell paper" #("bell paper")
                         "A small paper with a bell drawn on it.")
            boat-paper (Entity "feature" "the boat paper" #("boat paper")
                         "A small paper with a boat drawn on it.")
            chalk (Entity "feature" "the piece of chalk" #("chalk")
                    "A short piece of chalk.")}
    :details {tag.id "A small cream wooden tag with a plain face and a round edge."
              road.id "The paved way passes the play shed. A small stand and tray are set beside the pavement."}
    :aliases {ren.id #("ren") mika.id #("mika") ula.id #("ula")
              tag.id #("stock tag" "tag")}
    :fixtures [tag.id sheet stand tray pebble bell-paper boat-paper chalk]
    :open-holders {stand "on" tray "on" bell-paper "on" boat-paper "on"}
    :holder-covers {tray sheet}
    :answers {"where is the stock tag" tag-place
              "where is the pebble" pebble-place
              "who tells the ending" ending-voice
              "what happened to the sheet" sheet-state
              "what did ren correct" correction
              "what are the choices" choices}
    :village v))

(setv common
  #("catch the sheet with ren"
    "where is the stock tag"
    "ask ren to fetch the tag"
    "where is the stock tag"
    "ask ren to set the tag"
    "where is the stock tag"
    "cover the tag with ula"
    "where is the stock tag"
    "ask ren what is wrong"
    "where is the stock tag"
    "lay out the endings with mika"
    "settle the choice with ren"
    "where is the pebble"))

(setv walkthroughs
  {"bell-end"
   (+ common #("choose the bell with ula"
               "where is the pebble"
               "press the pebble onto the bell with ula"
               "where is the pebble"
               "hear the bell ending from ula"
               "finish the bell play with ren"))
   "boat-end"
   (+ common #("choose the boat with mika"
               "where is the pebble"
               "press the pebble onto the boat with mika"
               "where is the pebble"
               "hear the boat ending from mika"
               "finish the boat play with ren"))})

(setv optional-walkthroughs
  {"boat-end"
   (+ common #("ask ren about the shelf"
               "ask ula about the folded sheet"
               "ask ula about the bell"
               "ask mika about the boat"
               "ask ren about the stock tag"
               "listen to the street with ren"
               "choose the boat with mika"
               "where is the pebble"
               "press the pebble onto the boat with mika"
               "where is the pebble"
               "hear the boat ending from mika"
               "finish the boat play with ren"))})
