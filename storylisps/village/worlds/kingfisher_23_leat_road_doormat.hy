"Mo and the sound at the door."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "kingfisher-23-leat-road-doormat")
      home (v.fact "kingfisher-23-leat-road")
      road (v.fact "leat-road")
      liv (v.fact "liv-aster")
      mo (v.fact "mo-aster")
      beni (v.fact "beni-saab")
      box "aster-sound-box"
      tin "aster-sound-tin"
      page "aster-sound-page"
      board "aster-sound-board")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "owner") home.id)))
(assert (not (mat.allowed? "shift" mo.id)))
(assert (and (= (home.one "street") road.id)
             (= (get home.fields "access") "family")
             (= (road.attribute "access") "open")))
(assert (and (= (get liv.fields "pronouns") "she")
             (= (get mo.fields "pronouns") "they")
             (= (get beni.fields "pronouns") "he")))
(assert (and (in mo.id (liv.targets "child"))
             (in beni.id (liv.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("kingfisher-23-leat-road-doormat"
                     "kingfisher-23-leat-road"
                     "leat-road"
                     "liv-aster"
                     "mo-aster"
                     "beni-saab"))

(defn tin-place [w]
  (at-item w tin))

(defn page-place [w]
  (at-item w page))

(defn mat-place [w]
  (+ (at-item w mat.id)
     " The blue oval mat is coir, with a gray trim. It belongs to the house."))

(defn sound-state [w]
  (cond
    (in "compare-sounds" w.story)
      "Mo first thought the sound came from the mat. After hearing the tin and Liv's boots, they changed their mind."
    (in "wipe-boots" w.story)
      "Liv has wiped her boots on the mat, and you have heard the tin. Mo has not yet compared the two sounds aloud."
    (in "tap-tin" w.story)
      "You have heard the tin ring. Mo has not yet heard Liv wipe her boots for comparison."
    (in "spill-tin" w.story)
      "The tin fell from the box. Mo still wonders whether the first sound came from the mat."
    (in "hear-mo" w.story)
      "Mo thinks the first sound may have come from the mat, but has not tested that idea."
    True
      "A sound stopped Mo in the middle of a line. Its source has not been tested."))

(defn choice-state [w]
  (cond
    (in "cue-end" w.story)
      "Mo used the tin as a cue, and Beni listened for the words after it."
    (in "quiet-end" w.story)
      "Mo used a breath as a cue, and Beni listened for that small beginning."
    (in "choose-cue" w.story)
      "Mo chose a tin cue. Choosing it did not by itself move the tin."
    (in "choose-quiet" w.story)
      "Mo chose a quiet beginning. Choosing it did not by itself move the tin."
    (in "offer-ways" w.story)
      "Mo can use the tin as a cue or try a quiet beginning."
    True
      "Mo has not yet chosen a way to begin again."))

(defn listening-state [w]
  (cond
    (in "cue-end" w.story)
      "Beni heard the tin first, then listened for Mo's words."
    (in "quiet-end" w.story)
      "Beni listened for Mo's breath and then their words."
    (in "practice-cue" w.story)
      "Mo has tried a line after the tin cue; Beni has not yet given his listening turn."
    (in "practice-breath" w.story)
      "Mo has tried a line after a breath; Beni has not yet given his listening turn."
    True
      "Beni is ready to listen, but has not yet heard the new beginning."))

(setv story-type
  (connected-story
    "Mo and the Tin Before the Words"
    road.id
    "‘And then the—’ A sharp clatter cuts Mo off. They stand on Leat Road with a page in one hand and stare toward the door of 23 Leat Road. A small tin wobbles on a box beside them. Liv is near the door; Beni has stopped to listen. Mo wants to try the line again, but first they want to know what made that sound."
    "Help Mo find the sound, then make a beginning for Beni to listen to."
    {"cue-end" #("tin-cue" "The tin stays on the box after Mo's new beginning.")
     "quiet-end" #("breath-cue" "Mo holds the tin, and the page rests on the board after the quiet beginning.")}
    #(
      (Beat "hear-mo" "hear-mo" mo.id
        "Mo starts again: ‘And then the boat—’ Their voice stops at a little rattle from the box. ‘Was that the mat?’ they ask. They point toward the door, where Liv was standing. Liv looks at Mo, then at the box. Beni cups a hand behind one ear. ‘I heard a clatter,’ he says, ‘but I couldn't see what made it.’"
        "Mo guessed that the sound came from the mat."
        :pattern "listen to ?thing rehearse")

      (Beat "spill-tin" "spill-tin" mo.id
        "You reach to steady the box while Mo makes room for the page. Their elbow catches the little tin, and it rolls onto the paving with a bright clatter. Mo jumps, then they stare at it. ‘That was like it!’ they say. Liv bends to see where it stopped. The box stays where it was; the tin is now on the road beside it."
        "Mo knocked the tin from the box onto the paving."
        :after #("hear-mo")
        :reveal #(#(tin road.id))
        :pattern "steady the box with ?thing")

      (Beat "tap-tin" "tap-tin" tin
        "You tap the tin softly with one finger. Its lid gives a thin, bright rattle, and Beni lifts his head. ‘There's the sharp part,’ he says. Mo crouches beside you, careful not to roll it again. ‘It sounds like the bit that stopped me.’ Liv asks whether that means the mat made no sound at all. Mo isn't quite sure yet."
        "The tin made a bright rattle when tapped."
        :after #("spill-tin")
        :pattern "tap ?thing softly")

      (Beat "wipe-boots" "wipe-boots" liv.id
        "Liv goes to the doorway and wipes her boots on the blue mat inside. From the street you hear a soft brush, quite different from the rattle of the tin. She comes back outside. ‘The mat stays in its place,’ she says. Mo tries the two sounds with their mouth: ‘Hush. Clack.’ Beni laughs at the very large clack."
        "Liv wiped her boots; the sound was a soft brush."
        :after #("tap-tin")
        :pattern "ask ?thing to wipe her boots")

      (Beat "compare-sounds" "compare-sounds" mo.id
        "‘I said mat too soon,’ Mo admits. ‘The tin sounds like the clatter. The boots go hush.’ They make the sounds again, this time keeping the clack small. Liv nods. ‘You stopped to find out. Now what would you like to do with it?’ Mo looks at the tin, then at Beni, who is waiting with his hands in his pockets."
        "Mo changed their mind after comparing the two sounds."
        :after #("wipe-boots")
        :pattern "compare the sounds with ?thing")

      (Beat "lay-page" "lay-page" mo.id
        "Mo passes you the page for a moment and points to the top of the box. Together you lay it flat there. The paper curls at one corner, but stays where you can both see it. ‘That's my boat line,’ Mo says, pointing without covering the words. Liv stands to one side so that Beni can see Mo as well as hear them."
        "Mo and the visitor placed the page on the box."
        :after #("compare-sounds")
        :reveal #(#(page box))
        :pattern "lay the page flat with ?thing")

      (Beat "offer-ways" "offer-ways" beni.id
        "Beni looks from the page to Mo. ‘I can listen for a tin sound first,’ he says, ‘or I can listen very closely for you to begin without it.’ Mo likes both ideas. They could set the tin back on the box and use a tap as a cue, or hold it and begin with a breath. Liv lets Mo make the choice."
        "Beni offered to listen for either kind of beginning."
        :after #("lay-page")
        :pattern "hear the choices from ?thing")

      (Beat "choose-cue" "choose-cue" mo.id
        "‘The clack can be the boat arriving,’ Mo says. ‘Then I can tell you what it brought.’ Beni grins and makes room to watch their hand as well as their face. Liv asks Mo to show the visitor when to tap. Mo points toward the tin, still on the paving; no one has lifted it back to the box yet."
        "Mo chose to use the tin as a cue."
        :after #("offer-ways")
        :group "beginning-choice"
        :pattern "choose the tin cue with ?thing")

      (Beat "lift-tin" "lift-tin" mo.id
        "Mo holds the page steady while you lift the tin from the paving and set it on the box beside the paper. Its lid gives one small rattle as it settles. ‘That wasn't the boat yet,’ Mo says, with a quick smile. They move their finger to the start of the line. The tin and page are both visible on the box."
        "The visitor moved the tin from the paving to the box."
        :after #("choose-cue")
        :reveal #(#(tin box))
        :pattern "lift the tin with ?thing")

      (Beat "find-tap" "find-tap" tin
        "You try a light tap on the tin. Mo shakes their head. ‘Too little. I nearly missed the boat.’ Your next tap makes a clear clack without moving the tin. ‘That one!’ Beni says he can hear it from his place. Mo raises a hand for the start, then lowers it again; they want to try the words before Beni's listening turn."
        "The visitor found a tin tap that Mo could hear."
        :after #("lift-tin")
        :pattern "find a clear tap on ?thing")

      (Beat "practice-cue" "practice-cue" mo.id
        "Mo raises their hand. You tap the tin, and they say, ‘And then the boat brought a loaf.’ The words come out in a rush. Mo takes a breath and tries the last part more slowly. Liv's smile grows. ‘I could almost smell it,’ she says. Mo keeps their place beside the box and asks Beni to listen to the whole beginning."
        "Mo practiced the line after the tin cue."
        :after #("find-tap")
        :pattern "rehearse the tin beginning with ?thing")

      (Beat "cue-end" "cue-end" beni.id
        "Beni turns toward Mo and waits. At their raised hand you tap the tin. He hears the clack, then Mo's line, and pretends to catch the loaf with both hands. Mo laughs before they can say the next word. ‘I was ready for the boat that time,’ Beni says. The tin and page remain on the box as Mo begins the next line."
        "Beni heard Mo begin after the tin cue."
        :after #("practice-cue")
        :pattern "give the tin beginning to ?thing")

      (Beat "choose-quiet" "choose-quiet" mo.id
        "‘I want to begin so quietly you have to come close,’ Mo says. Beni takes a small step nearer and bends his head, without standing in front of the page. Liv suggests that Mo hold the tin while they try. Mo agrees, but hasn't picked it up yet. The tin is still on the paving beside the box."
        "Mo chose a quiet beginning."
        :after #("offer-ways")
        :group "beginning-choice"
        :pattern "choose the quiet start with ?thing")

      (Beat "tuck-tin" "tuck-tin" mo.id
        "You lift the tin from the paving and pass it to Mo. They hold its lid against their coat, and the rattle stops. ‘Now my hands can be quiet too,’ they say. Liv watches the hand holding the tin, then turns toward Beni. Mo keeps the tin; it is no longer lying on the road or visible on the box."
        "Mo took and holds the tin."
        :after #("choose-quiet")
        :reveal #(#(tin mo.id))
        :pattern "tuck the tin with ?thing")

      (Beat "shift-page" "shift-page" mo.id
        "Mo points to the low board beside the box. With their free hand they lift the page and lay it on the board, where they can see the line without leaning over the box. The corner curls again. You smooth it once, and Mo tests the first word under their breath. Beni turns his ear toward them but doesn't interrupt."
        "Mo moved the page from the box to the board."
        :after #("tuck-tin")
        :reveal #(#(page board))
        :pattern "shift the page with ?thing")

      (Beat "practice-breath" "practice-breath" mo.id
        "Mo takes a breath and says the line so softly that Liv catches only ‘boat’ and ‘loaf.’ Mo tries once more, still quiet but with each word clear. Liv repeats the whole line back to them. ‘Yes, that one,’ Mo says. The tin stays against their coat. They look at Beni and give him time to get ready for his turn."
        "Mo practiced a quiet line after a breath."
        :after #("shift-page")
        :pattern "rehearse the breath beginning with ?thing")

      (Beat "quiet-end" "quiet-end" beni.id
        "Beni leans a little closer. Mo takes a breath, and he waits through it rather than asking them to hurry. ‘And then the boat brought a loaf,’ they say. Beni opens his hands as if the loaf is warm. ‘I heard every word,’ he says in his low voice. Mo smiles and keeps the tin tucked against their coat."
        "Beni heard Mo begin after a breath."
        :after #("practice-breath")
        :pattern "give the quiet beginning to ?thing")

      (Beat "ask-words" "ask-words" mo.id
        "‘Why a loaf?’ you ask. Mo's smile comes quickly. ‘Because a boat can bring something small as well as something big.’ They make a space between their hands for the loaf, then a much bigger space for the boat. ‘And because Beni looks funny when he catches it.’ Beni lifts both hands at once, ready for an imaginary loaf."
        "Mo explained why the line has a loaf."
        :after #("hear-mo")
        :pattern "ask ?thing about the loaf")

      (Beat "ask-mat" "ask-mat" liv.id
        "Liv points toward the doorway. ‘The blue one with the gray edge is our mat. It's coir, and we wipe our boots on it.’ She rubs one boot against the other to show the movement without going inside again. ‘Mo saw me near it when the sound came. I can see why they wanted to find out if it was the mat.’"
        "Liv described the house mat and its use."
        :after #("wipe-boots")
        :pattern "ask ?thing about the blue mat")

      (Beat "ask-audience" "ask-audience" beni.id
        "‘I make boats,’ Beni says, holding his hands apart as if measuring a small one. ‘Today I get to hear about one instead.’ He likes a clear beginning because it tells him when to pay attention, but he doesn't need it to be loud. ‘If Mo wants a whisper, I'll listen for a whisper. I can keep my hands still.’"
        "Beni explained what he wants as a listener."
        :after #("hear-mo")
        :pattern "ask ?thing about listening")

      (Beat "ask-mistake" "ask-mistake" beni.id
        "Beni remembers Mo pointing toward the door after the first clatter. ‘I was looking at Mo, not the tin,’ he says. ‘I heard the sound, but I didn't see its start.’ He smiles at Mo. ‘You had a guess. I had no guess at all.’ Liv says that hearing the two sounds gave them something better than a guess."
        "Beni distinguished what he heard from what he saw."
        :after #("compare-sounds")
        :pattern "ask ?thing what he noticed")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {liv.id road.id mo.id road.id beni.id road.id}
    :props {mat.id home.id
            box road.id
            tin box
            page mo.id
            board road.id}
    :local {box (Entity "feature" "the low box" #("box")
                  "A low box with a flat top beside the pavement.")
            tin (Entity "feature" "the small tin" #("tin")
                  "A small tin with a lid that can rattle.")
            page (Entity "feature" "the rehearsal page" #("page")
                   "A page with Mo's boat line on it.")
            board (Entity "feature" "the low board" #("board")
                    "A low board with room for a page.")}
    :fixtures [mat.id box tin page board]
    :open-holders {box "on" board "on"}
    :aliases {liv.id #("liv")
              mo.id #("mo")
              beni.id #("beni")
              mat.id #("doormat" "mat")}
    :answers {"where is the tin" tin-place
              "where is the page" page-place
              "where is the mat" mat-place
              "what made the sound" sound-state
              "what did mo choose" choice-state
              "what is beni listening for" listening-state}
    :village v))

(setv common
  #("listen to mo rehearse"
    "where is the tin"
    "steady the box with mo"
    "where is the tin"
    "tap tin softly"
    "ask liv to wipe her boots"
    "compare the sounds with mo"
    "where is the page"
    "lay the page flat with mo"
    "where is the page"
    "hear the choices from beni"))

(setv walkthroughs
  {"cue-end"
   (+ common
      #("choose the tin cue with mo"
        "where is the tin"
        "lift the tin with mo"
        "where is the tin"
        "find a clear tap on tin"
        "rehearse the tin beginning with mo"
        "give the tin beginning to beni"))
   "quiet-end"
   (+ common
      #("choose the quiet start with mo"
        "where is the tin"
        "tuck the tin with mo"
        "where is the tin"
        "where is the page"
        "shift the page with mo"
        "where is the page"
        "rehearse the breath beginning with mo"
        "give the quiet beginning to beni"))})

(setv optional-walkthroughs
  {"cue-end"
   (+ common
      #("ask mo about the loaf"
        "ask liv about the blue mat"
        "ask beni about listening"
        "ask beni what he noticed"
        "what made the sound"
        "choose the tin cue with mo"
        "lift the tin with mo"
        "find a clear tap on tin"
        "rehearse the tin beginning with mo"
        "give the tin beginning to beni"))
   "quiet-end"
   (+ common
      #("choose the quiet start with mo"
        "tuck the tin with mo"
        "shift the page with mo"
        "rehearse the breath beginning with mo"
        "ask mo about the loaf"
        "ask liv about the blue mat"
        "ask beni about listening"
        "ask beni what he noticed"
        "what is beni listening for"
        "give the quiet beginning to beni"))})
