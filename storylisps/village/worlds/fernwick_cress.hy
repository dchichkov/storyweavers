"Lake makes room for Cress."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      cress (v.fact "fernwick-cress")
      sam (v.fact "sam-flint")
      lake (v.fact "lake-flint")
      lena (v.fact "lena-amin")
      home (v.fact "fernwick-23-cress-lane")
      lane (v.fact "cress-lane")
      library (v.fact "cress-steps-library")
      paving "cress-picture-paving"
      board "cress-picture-board"
      tray "cress-picture-tray"
      mat "cress-picture-mat"
      picture "cress-picture-sheet"
      long-line "cress-picture-long-line"
      short-line "cress-picture-short-line"
      arrow "cress-picture-arrow"
      dots "cress-picture-dots")

(assert (and (= (cress.one "owner") sam.id)
             (= (cress.attribute "species") "cat")
             (= (cress.attribute "coat") "short")))
(assert (and (= (get sam.fields "pronouns") "they")
             (= (get lake.fields "pronouns") "they")
             (= (get lena.fields "pronouns") "she")
             (= (lena.attribute "voice") "low")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") lane.id)))
(assert (and (= (library.one "street") lane.id)
             (in sam.id (library.targets "stewards"))))
(assert (= (lane.attribute "access") "open"))

(setv entry-room lane.id
      anchor-facts #("fernwick-cress" "sam-flint" "lake-flint" "lena-amin"
                     "fernwick-23-cress-lane" "cress-lane" "cress-steps-library"))

(defn picture-place [w]
  (at-item w picture))

(defn first-try [w]
  (cond
    (in "long-trial" w.story)
      "Lake tried a long line. It crossed the feet, but showed how much space the tail needed."
    (in "short-trial" w.story)
      "Lake tried a short line. It left room for the feet, but didn't show the whole tail."
    (in "choose-long" w.story)
      "Lake chose to try a long line; the line hasn't been drawn yet."
    (in "choose-short" w.story)
      "Lake chose to try a short line; the line hasn't been drawn yet."
    True "Lake hasn't chosen a line to try."))

(defn teaching [w]
  (cond
    (in "long-adapt" w.story)
      "Lena used the long line to show Lake how turning the sheet makes room for the tail."
    (in "short-adapt" w.story)
      "Lena used the short line to show Lake how to leave space for the feet."
    (in "invite-lena" w.story)
      "Lena is teaching Lake to make room for Cress on the sheet."
    True "Lena hasn't begun the lesson yet."))

(defn marks [w]
  (cond
    (in "long-adapt" w.story)
      "The picture has a long line and an arrow on it."
    (in "short-adapt" w.story)
      "The picture has a short line and dots on it."
    (in "long-trial" w.story)
      "The picture has a long line on it."
    (in "short-trial" w.story)
      "The picture has a short line on it."
    True "There is no new line on the picture yet."))

(defn cress-place [w]
  (at-item w cress.id))

(defn sam-wish [w]
  (if (in "notice" w.story)
    "Sam wants Lake's picture to look like Cress, but wants Lake to make it their own."
    "Sam is waiting beside Lake and Lena."))

(setv story-type
 (connected-story
  "The Tail That Needed More Room"
  lane.id
  "A sheet of paper slides across Cress Lane and stops beside Lake's boot. On it is a black and white cat with a tail that runs right up to the edge. ‘That's Cress!’ Lake says. Sam reaches out, then stops. Lena watches the sheet, her pencil ready. A breeze lifts one corner."
  "Save the picture and give Lena a turn teaching Lake how to make room on it."
  {"long-end" #("long-tail" "The picture rests on the board, with the long line and arrow still visible.")
   "short-end" #("short-tail" "The picture rests on the tray, with the short line and dots still visible.")}
  #(
   (Beat "notice" "notice-picture" lake.id
    "Lake bends toward the paper, but the corner lifts again. ‘I wanted Cress to be ready to pounce,’ they say. ‘Now the tail is going off the page.’ Sam laughs softly. ‘That does look like our Cress. I was going to show you what to do, but Lena has been looking at it for a while.’ Lena holds her pencil still."
    "Lake wants a picture of Cress ready to pounce."
    :pattern "notice the picture with ?thing")

   (Beat "rescue" "rescue-picture" lake.id
    "You catch the sheet before the breeze can take it farther and lay it flat on the board beside Lake. The paper makes a dry little sound against the wood. Lake holds one corner while you let go. ‘Good catch,’ they say. Sam moves the tray closer, and Lena looks at the long tail without touching the drawing."
    "The visitor moved the picture from the paving to the board."
    :after #("notice") :reveal #(#(picture board))
    :pattern "catch the sheet with ?thing")

   (Beat "invite-lena" "invite-teacher" lena.id
    "You ask Lena what she noticed. She speaks so quietly that Lake leans closer. ‘The tail and the feet both need space. I could show you how I find it.’ Lake hands her the pencil, then changes their mind and keeps hold of it. Lena smiles. ‘You draw. I'll point.’ Sam steps back to give them room."
    "Lena offered to teach while Lake draws."
    :after #("rescue") :pattern "invite ?thing to teach")

   (Beat "find-space" "find-picture-space" lena.id
    "Lena points above the cat's back, then to the small space below its feet. ‘Don't rub anything out yet. First, see where a new line goes.’ Lake follows her finger with the pencil held above the paper. Sam starts to point too, then folds their hands. ‘I'll watch,’ they say, with a quick smile."
    "Lena asked Lake to notice the space before drawing."
    :after #("invite-lena") :pattern "find the space with ?thing")

   (Beat "offer-tries" "offer-line-tries" lake.id
    "Lake holds the pencil over the tail. ‘A long line would show all of it. A short one would leave more room,’ they say. Lena nods. ‘Try either. We'll use what it shows us.’ Sam looks from the pencil to the cat's feet. The sheet stays on the board while Lake waits for your suggestion."
    "Lake is ready to choose a long or short first line."
    :after #("find-space") :pattern "weigh the lines with ?thing")

   (Beat "choose-long" "choose-long-line" lake.id
    "You suggest starting with a long line. Lake grins. ‘Then Cress can have a fine tail.’ Lena doesn't reach for the pencil. ‘All right. See where the end lands, and look at the feet too.’ Lake sets a hand beside the picture, ready to move it to the tray. They haven't drawn the line yet."
    "Lake chose a long first line."
    :after #("offer-tries") :group "first-line"
    :pattern "suggest a long line to ?thing")

   (Beat "long-trial" "draw-long-line" lake.id
    "You help Lake move the picture onto the tray, and Lake draws a long line for the tail. The pencil runs right across the cat's feet. ‘Oh,’ Lake says. ‘That's worse.’ Lena studies it. ‘The feet are hidden, yes. But now we can see just how much room that tail takes.’ Sam leans in, then waits for Lena to continue."
    "The long line crossed the feet and showed the space the tail needs."
    :after #("choose-long")
    :reveal #(#(picture tray) #(long-line picture))
    :pattern "draw the long line with ?thing")

   (Beat "long-adapt" "turn-long-picture" lena.id
    "Lena points from the line to the corner of the sheet. ‘What if the tail goes this way?’ You turn the picture and move it back onto the board. Lake draws an arrow beside the line, toward the wide corner. The feet are still crossed, but Lake can see a route for the tail on the next drawing."
    "Lena used the long line to teach a turn toward the wide corner."
    :after #("long-trial")
    :reveal #(#(picture board) #(arrow picture))
    :pattern "turn the picture with ?thing")

   (Beat "long-read" "read-long-picture" lake.id
    "Lake follows the arrow with a finger. ‘The long line was in the way, but it told us where the way was too.’ Lena nods. Sam looks at the crossed feet. ‘I would have rubbed it out at once,’ they admit. Lake taps the arrow. ‘Then we wouldn't have had this to point at.’ The paper stays on the board."
    "Lake and Sam saw a use for the awkward long line."
    :after #("long-adapt") :pattern "trace the arrow with ?thing")

   (Beat "long-end" "finish-long-picture" sam.id
    "Sam holds the board steady while Lake looks once more at the arrow. ‘I'll draw Cress again later,’ Lake says, ‘with the tail going toward the corner.’ Lena gives the pencil a small tap. ‘And you'll know why.’ Sam smiles at her. The crossed feet and the long line remain visible on the first picture."
    "The long-line picture remains on the board."
    :after #("long-read") :pattern "finish the long tail with ?thing")

   (Beat "choose-short" "choose-short-line" lake.id
    "You suggest starting with a short line. Lake looks at the feet. ‘Then I won't draw over them.’ Lena points to the mat beside the board. ‘Let's try there, where you can reach the bottom of the page.’ Lake lifts the pencil but leaves the picture where it is for the moment. Sam waits without offering a different plan."
    "Lake chose a short first line."
    :after #("offer-tries") :group "first-line"
    :pattern "suggest a short line to ?thing")

   (Beat "short-trial" "draw-short-line" lake.id
    "You help Lake move the picture onto the mat. Lake draws a short line for the tail; the feet stay clear. ‘It fits!’ they say. Then they look again. ‘But Cress has a longer tail than that.’ Lena nods. ‘You found a place to keep the feet. Now we can see what the tail still needs.’"
    "The short line left the feet clear but did not show the whole tail."
    :after #("choose-short")
    :reveal #(#(picture mat) #(short-line picture))
    :pattern "draw the short line with ?thing")

   (Beat "short-adapt" "space-short-feet" lena.id
    "Lena asks you to move the picture onto the tray so Lake can reach both sides. She points below the short line. ‘Mark where the feet need to stay. Then you can plan the rest of the tail around them.’ Lake makes small dots there. The short line is still short, but the space for the feet is easy to see."
    "Lena used the short line to teach Lake to keep space for the feet."
    :after #("short-trial")
    :reveal #(#(picture tray) #(dots picture))
    :pattern "space the feet with ?thing")

   (Beat "short-read" "read-short-picture" lake.id
    "Lake points from one dot to the next. ‘The tail can be longer, but not here.’ Sam starts to suggest a line, then stops. ‘You show me,’ they say. Lake moves a finger around the dots without adding another mark. Lena watches, her pencil hand resting on her knee. The picture stays on the tray."
    "Lake showed Sam the space kept for the feet."
    :after #("short-adapt") :pattern "trace the dots with ?thing")

   (Beat "short-end" "finish-short-picture" sam.id
    "Sam steadies the tray while Lake looks at the dots. ‘I'll draw Cress again later, and keep that space for the feet,’ Lake says. Lena smiles. ‘Then you can work out where the longer tail goes.’ Sam asks Lake to show them the next picture too. The short line and the dots remain visible on this one."
    "The short-line picture remains on the tray."
    :after #("short-read") :pattern "finish the short tail with ?thing")

   (Beat "about-cress" "ask-cress-colors" sam.id
    "Sam smiles at the black and white picture. ‘Cress has a white front and a black back, and a very long tail. The feet are tan. Lake knows those feet well.’ They hold a hand near the paper without touching it. ‘Cress is inside at home now. This is a picture lesson, not a call for the cat.’"
    "Sam described Cress without bringing the cat outside."
    :after #("notice") :pattern "ask ?thing about cress colors")

   (Beat "about-pounce" "ask-pounce-picture" lake.id
    "Lake crouches for a moment, then gives a tiny pounce toward their own boot. ‘Like that! I wanted the picture to look as if Cress might move next.’ Sam laughs. Lena studies Lake's bent knees. ‘The space around the feet can help show that,’ she says. Lake stands up and looks at the paper again."
    "Lake showed the movement they wanted in the picture."
    :after #("invite-lena") :pattern "ask ?thing about the pounce")

   (Beat "about-teaching" "ask-lena-teaching" lena.id
    "Lena rolls the pencil between her fingers and gives it back to Lake. ‘I like to point first,’ she says. ‘Then the person drawing can see the space and decide what to do.’ Lake holds the pencil above the board, not quite touching it. Sam says, ‘I talk too fast sometimes.’ Lena gives them a quick smile."
    "Lena explained why she points before she suggests a line."
    :after #("invite-lena") :pattern "ask ?thing about pointing")

   (Beat "about-page" "ask-page-corner" lake.id
    "Lake points to a corner of the sheet. ‘I didn't notice how close the tail was to that edge until it began to lift.’ They make a small square in the air with both hands. ‘A page has ends, even when a cat seems to go on and on.’ Lena laughs quietly. Sam keeps their hands to themselves."
    "Lake noticed that the sheet has edges."
    :after #("rescue") :pattern "ask ?thing about the edge")

   (Beat "about-watching" "ask-sam-watching" sam.id
    "Sam watches Lena and Lake for a moment. ‘At the bike shed I often want to turn something as soon as I see it,’ they say. ‘Here, Lake has the pencil. I can wait and see what they find.’ Lake makes a turning motion in the air. ‘No spanner for this cat,’ they say, and Sam laughs."
    "Sam chose to watch Lake rather than direct the drawing."
    :after #("invite-lena") :pattern "ask ?thing about watching")

   (Beat "about-lesson" "ask-lena-looking" lena.id
    "Lena puts one finger on the empty wood beside the picture, not on the paper. ‘A line can tell you something even when it isn't where you wanted it,’ she says. ‘Look at what it leaves as well as what it covers.’ Lake studies the finger, then looks back at the sheet. Sam doesn't answer for them."
    "Lena described how she looks at space around a line."
    :after #("find-space") :pattern "ask ?thing about looking")
   )
  :rooms [lane.id home.id]
  :closed [home.id]
  :cast {sam.id lane.id lake.id lane.id lena.id lane.id cress.id home.id}
  :props {paving lane.id board lane.id tray lane.id mat lane.id picture paving
          long-line None short-line None arrow None dots None}
  :local {
    paving (Entity "feature" "the paving" #("paving") "The paved edge of Cress Lane.")
    board (Entity "feature" "the board" #("board") "A flat wooden board beside the path.")
    tray (Entity "feature" "the tray" #("tray") "A shallow tray with a flat base.")
    mat (Entity "feature" "the mat" #("mat") "A small mat beside the board.")
    picture (Entity "feature" "the picture" #("picture" "sheet" "paper")
      "Lake's sheet shows a black and white cat with a long tail and small feet.")
    long-line (Entity "feature" "the long line" #("long line")
      "A long pencil line crosses the drawn feet.")
    short-line (Entity "feature" "the short line" #("short line")
      "A short pencil line leaves the drawn feet clear.")
    arrow (Entity "feature" "the arrow" #("arrow")
      "A pencil arrow points toward a wide corner of the sheet.")
    dots (Entity "feature" "the dots" #("dots")
      "Small pencil dots mark space for the feet.")}
  :fixtures [paving board tray mat picture long-line short-line arrow dots]
  :open-holders {paving "on" board "on" tray "on" mat "on" picture "on"}
  :aliases {sam.id #("sam") lake.id #("lake") lena.id #("lena") cress.id #("cress")}
  :answers {"where is the picture" picture-place
            "what did lake try" first-try
            "what did lena teach" teaching
            "what marks are on the picture" marks
            "where is cress" cress-place
            "what does sam want" sam-wish}
  :village v))

(setv common
  #("notice the picture with lake"
    "where is the picture"
    "catch the sheet with lake"
    "where is the picture"
    "invite lena to teach"
    "find the space with lena"
    "weigh the lines with lake"))

(setv long-route
  #("suggest a long line to lake"
    "where is the picture"
    "draw the long line with lake"
    "where is the picture"
    "what did lake try"
    "where is the picture"
    "turn the picture with lena"
    "where is the picture"
    "trace the arrow with lake"
    "finish the long tail with sam"))

(setv short-route
  #("suggest a short line to lake"
    "where is the picture"
    "draw the short line with lake"
    "where is the picture"
    "what did lake try"
    "where is the picture"
    "space the feet with lena"
    "where is the picture"
    "trace the dots with lake"
    "finish the short tail with sam"))

(setv walkthroughs
  {"long-end" (+ common long-route)
   "short-end" (+ common short-route)})

(setv optional-walkthroughs
  {"long-end"
   (+ common
      #("ask sam about cress colors"
        "ask lake about the pounce"
        "ask lena about pointing"
        "ask lake about the edge"
        "ask sam about watching"
        "ask lena about looking"
        "what did lena teach"
        "what marks are on the picture")
      long-route)
   "short-end"
   (+ common
      #("ask sam about cress colors"
        "ask lake about the pounce"
        "ask lena about pointing"
        "ask lake about the edge"
        "ask sam about watching"
        "ask lena about looking"
        "where is cress"
        "what does sam want")
      short-route)})
