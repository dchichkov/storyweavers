"A damp arrow changes Mara and Tom's map."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
  pencil (v.fact "mara-gill-pencil")
  mara (v.fact "mara-gill")
  tom (v.fact "tom-gill")
  home (v.fact "fernwick-25-school-brae")
  street (v.fact "school-brae")
  hill (v.fact "bracken-hill")
  bothy (v.fact "bracken-bothy")
  sheet "pencil-map-sheet"
  stone "pencil-map-stone"
  board "pencil-map-board"
  stand "pencil-map-stand"
  strip "pencil-map-strip")

(assert (= (pencil.one "owner") mara.id))
(assert (and (= (pencil.attribute "base") "wood")
             (pencil.allowed? "lend" mara.id)
             (pencil.allowed? "shift" mara.id)))
(assert (and (= (get mara.fields "pronouns") "she")
             (= (get tom.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (pencil.one "kept-at") home.id)))
(assert (and (in hill.id (street.targets "joins"))
             (= (bothy.one "street") street.id)))

(setv entry-room street.id
  anchor-facts #("mara-gill-pencil" "mara-gill" "tom-gill"
                 "fernwick-25-school-brae" "school-brae"
                 "bracken-hill" "bracken-bothy"))

(defn map-place [w]
  (+ (at-item w sheet) " "
    (cond
      (in "turn-sheet" w.story)
        "The first side is underneath; the other side is up."
      (in "cut-edge" w.story)
        "The first side is up, and the narrow edge has been separated."
      True "The first side is up, with the narrow edge still attached.")))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn strip-place [w]
  (if (in "cut-edge" w.story)
    (at-item w strip)
    "The narrow edge is still part of the sheet."))

(defn arrow-state [w]
  (cond
    (in "write-short" w.story)
      "There is a new arrow on the shortened first side. The old arrow is smudged."
    (in "write-reverse" w.story)
      "There is a new arrow on the other side. The old arrow on the first side is smudged."
    True
      "The old arrow is smudged. No new arrow has been drawn."))

(defn sun-state [w]
  (cond
    (in "blow-strip" w.story)
      "The sun is divided between the sheet and the strip. The part on the strip has smudged on the damp stone."
    (in "cut-edge" w.story)
      "The sun is divided between the sheet and the dry strip."
    (in "draw-sun" w.story)
      "Tom's first sun is underneath the sheet. There is another sun on the side now facing up."
    (in "turn-sheet" w.story)
      "Tom's sun is on the first side, underneath the sheet."
    True
      "Tom's sun is on the first side, across the narrow edge."))

(defn choice-state [w]
  (cond
    (in "choose-turn" w.story)
      "Tom chose to turn the sheet and use its other side."
    (in "choose-cut" w.story)
      "Tom chose to separate the narrow edge and keep the first side up."
    True
      "Tom has not chosen which side to use."))

(setv story-type
  (connected-story
    "Mara's Pencil and the Damp Arrow"
    street.id
    "Tom's paper lands with a soft clap on a flat stone. A blue arrow spreads into a blue thumb of ink. ‘I thought that was dry,’ he says. Mara has brought her cream pencil from the desk at home; she holds it while Tom looks at the map. A dry board and a low stand wait beside them on School Brae. The map is meant to help a visitor find Bracken Bothy."
    "Help Tom make the map readable without deciding for him what should happen to his drawing."
    {"turn-end" #("other-side-up"
                  "The other side faces up on the stand, with a new arrow and sun. Mara has her pencil.")
     "cut-end" #("short-map"
                 "The shortened first side remains on the board. The separated strip rests on the damp stone, and Mara has her pencil.")}
    #((Beat "slide-sheet" "slide-sheet" sheet
       "You lift the paper by its dry corners and slide it onto Tom's board. A dark print remains on the flat stone. The board makes a small wooden knock against the paving, and the sheet settles with its first side up. Tom crouches beside you. ‘I only put it there for a second,’ he says, looking at the wet mark."
       "The sheet moved from the damp stone to the dry board."
       :reveal #(#(sheet board))
       :pattern "slide ?thing onto the board")

      (Beat "see-arrow" "see-arrow" tom.id
       "Tom points without touching. The blue line reaches a fork, but the arrow at its end has spread across both roads. ‘I thought the point was still there,’ he says. He turns his head and sees the mark from the other side. ‘Oh. A person could go either way.’ His voice is quiet; his finger stops just short of the paper."
       "Tom saw that the smudged arrow could point along either road."
       :after #("slide-sheet")
       :pattern "ask ?thing about the blurred arrow")

      (Beat "find-street" "find-street" mara.id
       "Mara looks along the street, then at Tom's little drawing. ‘The bothy is on School Brae,’ she says. ‘Bracken Hill joins this road, but the bothy isn't up that turn.’ She traces the route in the air, not on the paper. Tom follows her finger with his eyes and gives a small nod. The smudged ink has not become any clearer."
       "Mara identified the bothy's street and the joining road."
       :after #("see-arrow")
       :pattern "ask ?thing about the street")

      (Beat "lend-pencil" "lend-pencil" mara.id
       "Mara holds out the small cream pencil. ‘Will you write the new arrow when Tom is ready? Ask him where he wants it first.’ You accept it. The wood is light, and its plain side feels smooth under your thumb. Tom makes a space beside the board for you to kneel; he is still looking at the two sides of the paper."
       "Mara lent her pencil to the visitor."
       :after #("find-street")
       :reveal #(#(pencil.id "pack"))
       :pattern "ask ?thing to lend the pencil")

      (Beat "compare-sides" "compare-sides" tom.id
       "Tom points to the sun he drew across the narrow edge. ‘We could turn the whole sheet over and start on the other side. My sun would be underneath.’ He pauses. ‘Or we could separate this edge and write on the part left here. The sun would be in two pieces.’ Mara lets him think. The paper stays where it is."
       "Tom compared turning the sheet with separating its edge."
       :after #("lend-pencil")
       :pattern "compare the two sides with ?thing")

      (Beat "choose-turn" "choose-turn" tom.id
       "Tom presses his lips together, then smiles. ‘Turn it over. I don't want to cut my first sun.’ He would like a sun on the new side too, if there is room after the arrow. Mara says there should be room for both. Tom points to the low stand as a place for the turned sheet; nobody has moved it yet."
       "Tom chose the other side without moving the sheet."
       :after #("compare-sides")
       :group "map-choice"
       :pattern "choose the other side with ?thing")

      (Beat "turn-sheet" "turn-sheet" sheet
       "You lift the sheet and turn it onto the low stand. Tom's first sun goes underneath, where it cannot be seen from above. The other side is pale and clear, apart from a faint blue shadow at one edge. Mara holds the stand steady while you settle the corners. Tom watches the hidden side disappear and does not ask you to turn it back."
       "The whole sheet moved to the stand with its other side up."
       :after #("choose-turn")
       :reveal #(#(sheet stand))
       :pattern "turn ?thing onto the stand")

      (Beat "write-reverse" "write-reverse" sheet
       "You ask Tom to point out School Brae on the clear side. He shows you where he wants the roads to meet. With Mara's pencil you draw two lines and an arrow toward the bothy, leaving the joining road without an arrow. Mara leans close. ‘That point is clear,’ she says. Tom adds, ‘And there's still room above it.’"
       "The visitor drew a new arrow on the other side."
       :after #("turn-sheet")
       :carry #(pencil.id)
       :pattern "draw the new arrow on ?thing")

      (Beat "draw-sun" "draw-sun" sheet
       "Tom points to the open space above the roads. You draw a small round sun there, then let him tell you where to add each short line. ‘One more on that side,’ he says. Mara laughs when the last line comes out longer than the rest. The first sun remains on the underside; this one is a new drawing, not a copy moved from it."
       "The visitor drew another sun on the other side."
       :after #("write-reverse")
       :carry #(pencil.id)
       :pattern "add a sun to ?thing")

      (Beat "turn-end" "finish-turned" mara.id
       "You hand the pencil back to Mara. She rolls it once between her fingers and slips it into her hand. Tom stands beside the low stand, looking at the new arrow and the sun with the long line. ‘I can show this side,’ he says. ‘And my first sun is still under there.’ A breeze lifts one corner and lets it fall."
       "Mara has her pencil; the whole sheet remains other side up."
       :after #("draw-sun")
       :carry #(pencil.id)
       :reveal #(#(pencil.id mara.id))
       :pattern "return the pencil to ?thing after turning")

      (Beat "choose-cut" "choose-cut" tom.id
       "Tom studies his sun for a long moment. ‘Keep this side up,’ he says. ‘I'd rather have the roads I drew than draw them all again.’ He points to the narrow edge. The line he chooses runs through the sun, and he knows it will be in two pieces. The sheet is still whole on the board while he makes up his mind."
       "Tom chose to separate the edge without moving the sheet."
       :after #("compare-sides")
       :group "map-choice"
       :pattern "choose the narrow edge with ?thing")

      (Beat "cut-edge" "cut-edge" sheet
       "You hold the sheet against the board and tear carefully along the line Tom showed you. The paper makes a soft, uneven sound. A narrow strip comes away in your hand, with half the sun on it. You lay the strip on the dry board beside the shortened sheet. Tom touches the edge of the board, not the torn paper."
       "The visitor separated the strip and laid it on the board."
       :after #("choose-cut")
       :reveal #(#(strip board))
       :pattern "separate the edge of ?thing")

      (Beat "blow-strip" "blow-strip" tom.id
       "Before Tom can hold it, a breeze lifts the light strip. It skips off the board and lands on the damp stone. Tom picks at its corner, then stops and looks: the blue half of his sun has left a faint mark on the stone. ‘I didn't think of that,’ he says. The strip remains there, its little drawing smudged."
       "The breeze moved the strip onto the damp stone and smudged its sun."
       :after #("cut-edge")
       :reveal #(#(strip stone))
       :pattern "watch the loose strip with ?thing")

      (Beat "write-short" "write-short" sheet
       "Tom points to the fork on the shortened sheet. You draw a fresh arrow with Mara's pencil, following his finger along School Brae toward the bothy. The old blue blur is still nearby, so Mara suggests making the new point a little longer. You do, and Tom can tell which line it follows. The half sun on this piece remains clear."
       "The visitor drew a new arrow on the shortened sheet."
       :after #("blow-strip")
       :carry #(pencil.id)
       :pattern "mark the short route on ?thing")

      (Beat "cut-end" "finish-short" mara.id
       "You return the pencil to Mara. Tom looks from the clear half sun on his map to its smudged other half on the stone. ‘I wanted to keep the roads,’ he says. ‘I did. I didn't mean to wet the sun as well.’ Mara gives him a moment. The shortened map stays on the board, with its new arrow visible."
       "Mara has her pencil; the shortened map and damp strip remain apart."
       :after #("write-short")
       :carry #(pencil.id)
       :reveal #(#(pencil.id mara.id))
       :pattern "return the pencil to ?thing after tearing")

      (Beat "pencil-story" "recall-pencil" mara.id
       "Mara smiles at the question. ‘I keep that pencil on my desk at home. I brought it out because Tom wanted to make a map, and I thought we might need to write a name beside the roads.’ She describes its cream wood and plain sides. ‘It's a good size for my hand. I like knowing where it is.’"
       "Mara described her pencil and why she brought it."
       :pattern "ask ?thing about her pencil")

      (Beat "map-purpose" "recall-purpose" tom.id
       "‘Someone asked me where the bothy was,’ Tom says. ‘I knew the way, but when I tried to say it, I kept pointing in the air.’ He wanted a map a visitor could hold and turn to match the road. ‘Mara said a clear arrow would help. The sun was my idea. Maps don't have to be dull.’"
       "Tom explained why he made the map."
       :pattern "ask ?thing why he drew the map")

      (Beat "feel-stone" "feel-stone" stone
       "You press a fingertip to the flat stone. It comes away cool and damp. From above, the surface looks much like the paving beside it, but a little water gathers in a shallow patch. Tom bends to see your finger. ‘That's what I missed,’ he says. The stone is where his paper first rested; the dry board is beside it."
       "The visitor felt the damp patch on the stone."
       :pattern "test ?thing with a fingertip")

      (Beat "sun-story" "recall-sun" tom.id
       "Tom says he drew the sun because the day had started gray and then turned bright. ‘I made the lines different lengths on purpose,’ he says, then gives you a quick smile. ‘Most of them, anyway.’ He remembers putting the sun near the edge because he wanted the middle of the sheet clear for the streets and the arrow."
       "Tom explained the sun he drew at the edge."
       :pattern "ask ?thing what the sun means")

      (Beat "turning-story" "recall-turning" mara.id
       "Mara points along School Brae and then toward the road that joins it. ‘That's Bracken Hill. The name sounds as if it ought to lead straight to Bracken Bothy, doesn't it?’ She shakes her head. ‘The bothy is on this street.’ Tom laughs at the names. Mara says the map needs to show the turn without sending anyone up it."
       "Mara distinguished Bracken Hill from the bothy's street."
       :pattern "ask ?thing about the turning")

      (Beat "clear-writing" "discuss-writing" mara.id
       "‘An arrow needs a point you can see,’ Mara says. She holds a finger above the board and makes a little angle in the air. ‘And leave a space around it, so it doesn't look like part of another line.’ Tom tries the same shape with his finger. His first angle is very wide; his second makes Mara smile."
       "Mara described how she makes a clear arrow."
       :pattern "ask ?thing about clear writing"))
    :rooms [street.id hill.id home.id]
    :closed [home.id]
    :cast {mara.id street.id tom.id street.id}
    :props {pencil.id mara.id
            sheet stone
            stone street.id
            board street.id
            stand street.id
            strip None}
    :local {sheet (Entity "feature" "the route sheet" #("map" "sheet")
                    "A small sheet of paper for Tom's street map.")
            stone (Entity "feature" "the flat stone" #("stone")
                    "A flat stone beside the paving.")
            board (Entity "feature" "the dry board" #("board")
                    "Tom's small wooden board lies beside the stone.")
            stand (Entity "feature" "the low stand" #("stand")
                    "A low stand has a flat top for a sheet of paper.")
            strip (Entity "feature" "the narrow strip" #("strip")
                    "A narrow strip of Tom's paper.")}
    :fixtures [sheet stone board stand strip]
    :open-holders {stone "on" board "on" stand "on"}
    :aliases {mara.id #("mara") tom.id #("tom") pencil.id #("pencil")}
    :answers {"where is the map" map-place
              "where is the pencil" pencil-place
              "where is the strip" strip-place
              "what happened to the arrow" arrow-state
              "what happened to the sun" sun-state
              "what did tom choose" choice-state}
    :village v))

(setv common
  #("slide map onto the board"
    "where is the map"
    "ask tom about the blurred arrow"
    "where is the map"
    "ask mara about the street"
    "where is the map"
    "ask mara to lend the pencil"
    "where is the map"
    "compare the two sides with tom"
    "where is the map"))

(setv walkthroughs
  {"turn-end"
   (+ common #("choose the other side with tom"
               "where is the map"
               "turn map onto the stand"
               "where is the map"
               "draw the new arrow on map"
               "where is the map"
               "add a sun to map"
               "where is the map"
               "return the pencil to mara after turning"))
   "cut-end"
   (+ common #("choose the narrow edge with tom"
               "where is the map"
               "separate the edge of map"
               "where is the map"
               "watch the loose strip with tom"
               "where is the map"
               "mark the short route on map"
               "where is the map"
               "return the pencil to mara after tearing"))})

(setv optional-walkthroughs
  {"cut-end"
   (+ common #("ask mara about her pencil"
               "ask tom why he drew the map"
               "test stone with a fingertip"
               "ask tom what the sun means"
               "ask mara about the turning"
               "ask mara about clear writing"
               "choose the narrow edge with tom"
               "what did tom choose"
               "separate the edge of map"
               "where is the strip"
               "watch the loose strip with tom"
               "what happened to the sun"
               "mark the short route on map"
               "what happened to the arrow"
               "return the pencil to mara after tearing"))})
