"An oval king meets a paper wall on East Avenue."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "eastgate-needle-room-pressing-table-place-marker")
      needle (v.fact "eastgate-needle-room")
      pressing (v.fact "eastgate-needle-room-pressing-table")
      meg (v.fact "meg-gray")
      nia (v.fact "nia-gray")
      street (v.fact "east-avenue")
      road (v.fact "gravel-cross")
      board "oval-king-board"
      king "oval-king-paper-king"
      screen "oval-king-screen"
      bridge "oval-king-bridge"
      hat "oval-king-hat-rest")

(assert (= (marker.attribute "base") "clay"))
(assert (and (= (marker.one "owner") needle.id)
             (= (marker.one "kept-at") pressing.id)))
(assert (and (marker.allowed? "lend" meg.id)
             (marker.allowed? "shift" meg.id)))
(assert (and (= (get meg.fields "pronouns") "she")
             (= (get nia.fields "pronouns") "she")))
(assert (and (= (get needle.fields "access") "staff")
             (= (get pressing.fields "access") "staff")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("eastgate-needle-room-pressing-table-place-marker"
                     "eastgate-needle-room"
                     "eastgate-needle-room-pressing-table"
                     "meg-gray" "nia-gray" "east-avenue" "gravel-cross"))

(defn marker-place [w]
  (at-item w marker.id))

(defn king-place [w]
  (at-item w king))

(defn screen-place [w]
  (at-item w screen))

(defn choice-state [w]
  (cond
    (in "bridge-choice" w.story)
      "Nia has chosen the bridge ending. The tile will not move until you place it."
    (in "hat-choice" w.story)
      "Nia has chosen the hat ending. The tile will not move until you place it."
    True
      "Nia has not chosen an ending. She wants you to help her choose."))

(defn mistake-state [w]
  (cond
    (in "uncover" w.story)
      "Nia found that the screen hid the tile; you moved the screen aside."
    (in "discover" w.story)
      "Nia knows the screen hides the tile. It is still in the way."
    (in "lend" w.story)
      "Nia thought she could see the tile from her place, but she has not tested that yet."
    (in "raise-screen" w.story)
      "Nia has set up her screen. She thinks she can see past it."
    True
      "Nia has not yet set up the screen."))

(defn loan-state [w]
  (cond
    (in "lend" w.story)
      "Meg has lent the marker for this story. She wants it back afterward."
    (in "fetch" w.story)
      "Meg brought the marker out and has it in her hand. She has not lent it yet."
    True
      "The marker is kept at the Pressing Table. Meg has not brought it out."))

(setv story-type
  (connected-story
    "Nia's King and the Paper Wall"
    street.id
    "A paper king flies out of Nia's hand and lands face down on East Avenue. ‘He can't start there,’ she says. ‘He hasn't even lost his hat yet!’ Meg catches the board before it follows him. Nia wants a listener to choose the end of her story; Meg has an idea for a rather unusual prop."
    "Help Nia tell her story and give its king an ending."
    {"bridge-end" #("king-crosses" "The paper king has a bridge, and the clay marker remains on it.")
     "hat-end" #("king-has-a-hat" "The paper king has a big hat, and the clay marker remains on its stand.")}

    #((Beat "hear-fall" "hear-fall" nia.id
       "Nia points at the paper king on the pavement. ‘He was going to make a speech, but the wind got there first.’ Meg holds a small board level with both hands; two little paper stands are fixed to it. ‘The king may need somewhere to land,’ she says softly. Nia looks at you. ‘Will you help him up before I tell you what happened?’"
       "Nia invited you to rescue her paper king."
       :pattern "hear the fall from ?thing")

      (Beat "rescue" "rescue-king" king
       "You lift the paper king by his broad folded feet and set him on the board. His face is a pair of dots above a very long nose. Nia gives him a small bow. ‘Much better. He likes to be above the pavement, although he says he doesn't mind the view.’ Meg lets go of the board once it is steady."
       "The paper king is on the story board."
       :after #("hear-fall") :reveal #(#(king board))
       :pattern "rescue ?thing from the pavement")

      (Beat "story" "hear-story" nia.id
       "‘Once there was a king who was very good at sitting down,’ Nia begins. ‘He sat at breakfast, he sat at lunch, and when he went for a walk he took a chair.’ Meg makes a soft sound like a chair scraping over stone. ‘One day,’ Nia says, ‘the king found a gap in the road. His chair said it would rather stay behind.’"
       "Nia began the story of a king and a gap."
       :after #("rescue") :pattern "hear the king story from ?thing")

      (Beat "fetch" "fetch-marker" meg.id
       "Meg's eyes shine behind her glasses. ‘There's a plain clay marker at the Pressing Table. It might be just the shape for Nia's story.’ She goes inside the Needle Room and returns with the gray oval in her hand. ‘The room keeps it for marking a place. I can lend it for a little while, but I want it back afterward.’"
       "Meg brought the marker out from the Pressing Table."
       :after #("story") :reveal #(#(marker.id meg.id))
       :pattern "ask ?thing to bring the marker")

      (Beat "raise-screen" "raise-screen" nia.id
       "Nia folds a sheet of paper and stands it across the board. ‘This is the hill before the gap,’ she says. ‘The king can't see the other side, but I can see everything from here.’ Meg looks from Nia to the tall paper wall and lifts an eyebrow. The king and the two stands are behind the screen now."
       "Nia put a paper screen across the story board."
       :after #("fetch") :reveal #(#(screen board))
       :pattern "ask ?thing to raise the hill")

      (Beat "lend" "lend-marker" meg.id
       "Meg slips the clay oval onto the board behind Nia's paper hill. ‘You may use it for the story,’ she tells you. ‘Please leave it with me when we're done.’ Her fingers come away from the tile. It makes a little dry tap on the board, but the paper stands between you and the place where it landed."
       "Meg lent the marker and placed it behind the screen."
       :after #("raise-screen") :reveal #(#(marker.id board))
       :pattern "ask ?thing to lend the marker")

      (Beat "discover" "test-view" nia.id
       "‘There's the king, and there's the tile,’ Nia says, pointing at the blank paper. Then she leans left, leans right, and gives a surprised laugh. ‘Oh. I can hear the tile, but I can't see it at all!’ Meg taps the near side of the screen. ‘Your hill is rather good at being a hill.’ Nia asks you to move it."
       "Nia discovered that the paper screen blocks her view."
       :after #("lend") :pattern "test the view with ?thing")

      (Beat "uncover" "uncover-board" screen
       "You lift the folded screen off the board and set it on the pavement beside you. The paper king appears first, then the gray oval and the two little stands. ‘There he is!’ Nia says. ‘I thought he'd gone for a walk without his chair.’ Meg points out the marker, now within reach, and leaves the choice to you and Nia."
       "The screen is aside and the marker is visible."
       :after #("discover") :reveal #(#(screen street.id))
       :pattern "move ?thing aside")

      (Beat "bridge-choice" "choose-bridge" nia.id
       "You suggest that the oval could be a bridge over the gap. Nia squints at the little bridge stand. ‘Then the chair can come too, if it stops making that noise.’ Meg scrapes an imaginary chair foot once more, very quietly. Nia laughs and agrees to try the bridge ending. The marker stays where it is until you move it."
       "Nia chose the bridge ending."
       :after #("uncover") :group "king-ending"
       :pattern "give ?thing the bridge ending")

      (Beat "bridge-place" "bridge-place" marker.id
       "You set the clay oval on the little bridge stand. Its rounded edge reaches across the paper gap. Nia bends to look along it. ‘A road just wide enough for a king and half a chair,’ she says. Meg offers to make the chair narrower with a sound, and gives a very small scrape. Nia claps a hand over her mouth."
       "The marker is on the little bridge."
       :after #("bridge-choice") :carry #(marker.id)
       :reveal #(#(marker.id bridge))
       :pattern "lay ?thing across the bridge")

      (Beat "bridge-tale" "bridge-tale" nia.id
       "Nia moves one finger along the edge of the board beside the paper king. ‘The king crossed first. The chair crossed next. Halfway over, the chair said, “I thought you said we were going for a sit.”’ Meg makes a long, tired scraping sound. ‘When they reached the other side,’ Nia says, ‘the king sat down to rest from watching it walk.’"
       "Nia told the bridge part of the story."
       :after #("bridge-place") :pattern "hear the crossing from ?thing")

      (Beat "bridge-end" "bridge-end" meg.id
       "Meg gives the bridge a careful look. ‘That was a very useful piece of road,’ she says. Nia gives a bow to the paper king, who remains on the board beside his new bridge. ‘Tomorrow he can take the chair to the other side again,’ she says. Meg smiles. ‘For now, I'll have my marker back after we've finished looking.’"
       "The king's bridge ending is complete."
       :after #("bridge-tale") :pattern "finish the bridge story with ?thing")

      (Beat "hat-choice" "choose-hat" nia.id
       "You suggest that the oval could be a big hat instead. Nia looks at the little hat stand beside the king. ‘He'll need a big hat if he's going to make a big speech,’ she says. Meg tilts her head as if measuring one. Nia agrees to try the hat ending. The marker stays where it is until you move it."
       "Nia chose the hat ending."
       :after #("uncover") :group "king-ending"
       :pattern "give ?thing the hat ending")

      (Beat "hat-place" "hat-place" marker.id
       "You set the clay oval on the little hat stand beside the paper king. From Nia's side of the board it rises just above his head. ‘A hat with room for a whole speech inside,’ she says. Meg peers over the top. ‘And perhaps a chair.’ Nia tries to answer in an important voice, but starts to laugh instead."
       "The marker is on the hat stand."
       :after #("hat-choice") :carry #(marker.id)
       :reveal #(#(marker.id hat))
       :pattern "set ?thing on the hat stand")

      (Beat "hat-tale" "hat-tale" nia.id
       "Nia gives the paper king a deep voice. ‘I am going to cross this gap,’ he says, ‘as soon as I can see it.’ His enormous hat has come down over his eyes. The chair offers directions: ‘Left a bit. No, your other left.’ Meg makes a tiny scraping sound, and Nia adds, ‘The chair was pointing with its foot.’"
       "Nia told the hat part of the story."
       :after #("hat-place") :pattern "hear the hat speech from ?thing")

      (Beat "hat-end" "hat-end" meg.id
       "Meg takes an imaginary bow to the king and his big hat. ‘I hope the chair gets a hat too,’ she says. Nia considers the little paper figure. ‘Only if it promises not to sit on it.’ The clay oval remains on its stand beside the king. Meg will take the marker back when everyone has finished looking."
       "The king's hat ending is complete."
       :after #("hat-tale") :pattern "finish the hat story with ?thing")

      (Beat "chair-voice" "chair-voice" meg.id
       "Meg demonstrates the chair's voice again: a slow scrape, a pause, and a short squeak as if the chair objects. Nia says the chair ought to sound older than that. Meg tries a much longer scrape, and a passerby glances down at the pavement. ‘Perhaps not quite so loud,’ Meg says with a smile. Nia gives the chair permission to whisper from now on."
       "Meg tried a voice for the king's chair."
       :after #("story") :pattern "hear the chair voice from ?thing")

      (Beat "king-name" "king-name" nia.id
       "Nia says the king has had several names, but forgets them whenever he sits down. ‘He was King Six at breakfast and King Five at lunch. By tea he just said, “Pass the bread.”’ She points at the two dots on his paper face. ‘Those are his eyes, not buttons. I made that mistake myself the first time.’"
       "Nia explained the king's changing name."
       :after #("story") :pattern "ask ?thing about the king name")

      (Beat "marker-work" "marker-work" meg.id
       "Meg tells you that the oval is a place marker from the Pressing Table, not a hat or a bridge in its ordinary work. ‘It has a plain face and a plain back,’ she says. ‘That makes it easy to turn either way for a story.’ Nia says the king would like a plain face too, if it meant he didn't have to make a speech so often."
       "Meg described the ordinary use of the marker."
       :after #("fetch") :pattern "ask ?thing about the marker work")

      (Beat "screen-idea" "screen-idea" nia.id
       "Nia says she made the paper hill tall because a small one didn't seem much of a problem for a king. ‘I forgot that it could be a problem for me too.’ Meg suggests a hill with a little window. Nia thinks about that, then shakes her head. ‘He'd make another speech through it. A hill needs some quiet.’"
       "Nia explained why she made the screen tall."
       :after #("discover") :pattern "ask ?thing about the paper hill")

      (Beat "gap-size" "gap-size" meg.id
       "Meg holds her finger and thumb apart to show the width of Nia's paper gap. ‘The little stands are only for the story,’ she says. Nia adds that the king once tried to jump the gap in an earlier telling, but took his chair with him. ‘The chair got across. The king had to be picked up from the floor.’"
       "Meg and Nia recalled an earlier telling."
       :after #("uncover") :pattern "ask ?thing about the paper gap"))

    :rooms [street.id road.id needle.id pressing.id]
    :closed [needle.id pressing.id]
    :cast {meg.id street.id nia.id street.id}
    :props {marker.id pressing.id
            board street.id king street.id screen None bridge board hat board}
    :local {board (Entity "feature" "the story board" #("story board" "board")
                    "A small board with room for Nia's paper story.")
            king (Entity "feature" "the paper king" #("paper king" "king")
                   "A folded paper king with two dot eyes and a long nose.")
            screen (Entity "feature" "the paper screen" #("paper screen" "screen" "hill")
                     "A folded sheet of paper, tall enough to hide the board behind it.")
            bridge (Entity "feature" "the little bridge" #("little bridge" "bridge")
                     "A paper stand beside a gap drawn on the board.")
            hat (Entity "feature" "the hat stand" #("hat stand")
                  "A little paper stand beside the king's place on the board.")}
    :fixtures [board king screen bridge hat]
    :open-holders {board "on" bridge "on" hat "on"}
    :holder-covers {board screen}
    :aliases {meg.id #("meg") nia.id #("nia")
              marker.id #("place marker" "marker" "tile")}
    :answers {"where is the marker" marker-place
              "where is the paper king" king-place
              "where is the screen" screen-place
              "what ending has nia chosen" choice-state
              "what did nia discover" mistake-state
              "what did meg lend" loan-state}
    :village v))

(setv common
  #("hear the fall from nia"
    "where is the paper king"
    "rescue paper king from the pavement"
    "where is the paper king"
    "hear the king story from nia"
    "where is the marker"
    "ask meg to bring the marker"
    "where is the marker"
    "where is the screen"
    "ask nia to raise the hill"
    "where is the screen"
    "where is the marker"
    "ask meg to lend the marker"
    "where is the marker"
    "test the view with nia"
    "where is the screen"
    "move screen aside"
    "where is the screen"
    "what ending has nia chosen"
    "where is the marker"
    "take place marker"
    "where is the marker"))

(setv bridge-route
  #("give nia the bridge ending"
    "what ending has nia chosen"
    "where is the marker"
    "lay place marker across the bridge"
    "where is the marker"
    "hear the crossing from nia"
    "finish the bridge story with meg"))

(setv hat-route
  #("give nia the hat ending"
    "what ending has nia chosen"
    "where is the marker"
    "set place marker on the hat stand"
    "where is the marker"
    "hear the hat speech from nia"
    "finish the hat story with meg"))

(setv walkthroughs
  {"bridge-end" (+ common bridge-route)
   "hat-end" (+ common hat-route)})

(setv optional-walkthroughs
  {"bridge-end"
    (+ common
       #("hear the chair voice from meg"
         "ask nia about the king name"
         "ask meg about the marker work"
         "ask nia about the paper hill"
         "ask meg about the paper gap")
       bridge-route)
   "hat-end"
    (+ common
       #("hear the chair voice from meg"
         "ask nia about the king name"
         "ask meg about the marker work"
         "ask nia about the paper hill"
         "ask meg about the paper gap")
       hat-route)})
