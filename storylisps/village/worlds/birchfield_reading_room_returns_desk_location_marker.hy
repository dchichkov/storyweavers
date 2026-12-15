"A clock, a tin, and a place to find."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "birchfield-reading-room-returns-desk-location-marker")
      reading-room (v.fact "birchfield-reading-room")
      desk (v.fact "birchfield-reading-room-returns-desk")
      street (v.fact "birch-walk")
      iona (v.fact "iona-bell")
      lee (v.fact "lee-bell")
      shelf "clock-cue-keeper-shelf"
      crate "clock-cue-crate"
      board "clock-cue-board"
      stand "clock-cue-stand"
      tin "clock-cue-tin"
      book "clock-cue-book")

(assert (= (marker.one "owner") reading-room.id))
(assert (= (marker.one "kept-at") desk.id))
(assert (marker.allowed? "shift" iona.id))
(assert (= (street.attribute "access") "open"))
(assert (= (get lee.fields "pronouns") "they"))

(setv entry-room street.id
      anchor-facts #("birchfield-reading-room-returns-desk-location-marker"
                     "birchfield-reading-room"
                     "birchfield-reading-room-returns-desk"
                     "birch-walk"
                     "iona-bell"
                     "lee-bell"))

(defn places [w]
  (+ (at-item w marker.id) " "
     (at-item w tin) " "
     (at-item w book) " "
     (at-item w board)))

(defn plan [w]
  (cond
    (in "sight-end" w.story)
      "Lee has a sight cue at the entrance: the marker is on the raised board."
    (in "raise-board" w.story)
      "The marker is on the raised board, ready for Lee to try as a sight cue."
    (in "set-marker" w.story)
      "The marker is on the board, but the board has not been raised."
    (in "choose-sight" w.story)
      "Lee chose the sight cue. Iona has not moved the marker to the board yet."
    (in "sound-end" w.story)
      "The tin is available as a sound cue when someone taps it; the marker is back on its shelf."
    (in "shelve-marker" w.story)
      "The marker is back on its shelf. The tin is on the board for a tap."
    (in "catch-book" w.story)
      "The tin is on the board and Lee has their book again. Iona has not returned the marker yet."
    (in "sound-trial" w.story)
      "The tin is on the board. Lee's book fell when the loud tap made them jump."
    (in "choose-sound" w.story)
      "Lee chose a sound cue. The tin has not been moved to the board yet."
    (in "compare" w.story)
      "Lee can choose a raised sight cue or a tap on the tin."
    True
      "Lee has not chosen a new cue."))

(defn clock-answer [w]
  (cond
    (in "fetch-marker" w.story)
      "Iona heard the clock inside when she went for the marker. From the street, Lee had missed its sound."
    (in "hear" w.story)
      "Lee did not hear the familiar clock from the street. Nobody has checked it inside yet."
    True
      "Lee is listening for the familiar clock, but has not said what they hear yet."))

(defn tin-answer [w]
  (+ (at-item w tin) " "
     (cond
       (in "sound-trial" w.story)
         "The tap on the board was louder than Lee expected."
       (in "mistake" w.story)
         "The first tap was mistaken for the clock for a moment."
       True
         "The tin has not been tapped in this visit.")))

(defn book-answer [w]
  (+ (at-item w book) " "
     (cond
       (in "catch-book" w.story)
         "The visitor picked it up and gave it back to Lee."
       (in "sound-trial" w.story)
         "Lee dropped it when the tap made them jump."
       True
         "Lee brought it to return.")))

(setv story-type
  (connected-story
    "Lee and the Missing Tick"
    street.id
    "Lee stops on Birch Walk with a book against their coat. ‘Where's the tick?’ they ask. A cart clatters past the Reading Room, and the familiar sound they expected from inside is lost. Beside Iona, a small tin rocks on a crate. Lee wants a way to know where to turn in; Iona wants a cue that won't send them to the wrong place."
    "Help Lee and Iona try a cue for the Reading Room entrance."
    {"sight-end" #("raised-marker" "The wooden marker stays on the raised board outside the entrance.")
     "sound-end" #("tapped-tin" "The tin stays on the board, ready for someone to tap when Lee asks.")}

    #((Beat "hear" "hear-clock" lee.id
       "Lee holds still, head tipped toward the Reading Room. The cart has passed, but they still can't pick out the clock from here. ‘I used to hear it when I came along this way,’ they say. ‘Then I knew where to turn.’ Iona looks at the entrance. ‘It may be ticking inside. Let's find out what you can use out here.’"
       "Lee missed the familiar clock from the street."
       :pattern "listen for the clock with ?thing")

      (Beat "mistake" "tap-first" tin
       "You tap the little tin on the crate. It gives a sharp tick, and Lee turns at once toward the sound. ‘There it is!’ they say, taking a quick step toward the crate. The tin rocks over the edge and lands on the paving with a clack. Iona catches her breath; Lee stops, surprised to find the sound at their feet."
       "A tap was mistaken for the clock, and the tin fell."
       :after #("hear")
       :reveal #(#(tin street.id))
       :pattern "tap the first note on ?thing")

      (Beat "notice" "trace-first" lee.id
       "Lee looks from the tin to the entrance, then gives a short laugh. ‘I heard a tick, but it wasn't the one I wanted.’ They had turned toward the crate, not toward the door. Iona says the clock and the tin need not sound alike to someone closer to them. Lee wants to try another cue rather than guess at a sound."
       "Lee found that the first tick pointed to the crate."
       :after #("mistake")
       :pattern "trace the first sound with ?thing")

      (Beat "lift-tin" "lift-tin" tin
       "You lift the tin from the paving and set it back on the crate. Its bottom rocks once before settling. Lee keeps hold of their book and watches your hand. ‘It made a good noise,’ they say, ‘just not a good answer.’ Iona turns the crate so its broad side faces the entrance, leaving the tin where you set it."
       "The visitor returned the tin to the crate."
       :after #("notice")
       :reveal #(#(tin crate))
       :pattern "lift the fallen ?thing")

      (Beat "fetch-marker" "fetch-marker" iona.id
       "Iona goes inside to the Returns Desk and comes back with its small wooden location marker. She sets it on the crate beside the tin. ‘The clock is ticking in there,’ she says. ‘I could hear it once I was inside.’ The oval tag is tan and gray, with a plain face. Lee peers at it without lifting it."
       "Iona brought the Returns Desk marker outside."
       :after #("lift-tin")
       :reveal #(#(marker.id crate))
       :pattern "invite ?thing to bring the marker")

      (Beat "compare" "compare-cues" lee.id
       "Lee stands back near the edge of the walk. From there the plain tag is hard to pick out against the crate, but it shows clearly when Iona holds her hand behind it. The tin gives a sound only when someone taps it. ‘A high place for the tag, or a tap I can ask for,’ Lee says. ‘Those would be different.’"
       "Lee compared a raised marker with a requested tap."
       :after #("fetch-marker")
       :pattern "compare the cues with ?thing")

      (Beat "choose-sight" "choose-sight" lee.id
       "Lee points to the board and its low wooden stand. ‘I'd like to see something before I have to ask,’ they say. Iona offers to place the marker on the board, then let you raise the board onto the stand. Lee agrees to try that first. The marker remains beside the tin on the crate while they talk."
       "Lee chose a sight cue; the marker has not moved."
       :after #("compare")
       :group "cue-choice"
       :pattern "choose sight with ?thing")

      (Beat "set-marker" "set-marker" iona.id
       "Iona lifts the marker from the crate and sets it on the display board. The pale oval shows against the dark wood, though the board is still low beside the walk. She leaves the face plain. ‘This is the Returns Desk marker,’ she tells Lee. ‘Out here it can show you where to enter, not where the desk is inside.’"
       "Iona placed the actual marker on the board."
       :after #("choose-sight")
       :reveal #(#(marker.id board))
       :pattern "set the marker with ?thing")

      (Beat "raise-board" "raise-board" board
       "You lift the board by its edges and set it on the stand. The marker travels with it, still resting on the dark surface. Lee walks a few paces back along Birch Walk and turns. ‘Oh! I can see the oval now.’ Iona stays close enough to steady the board while you let go; it remains on the stand."
       "The visitor raised the board with the marker on it."
       :after #("set-marker")
       :reveal #(#(board stand))
       :pattern "raise the display ?thing")

      (Beat "sight-trial" "try-sight" lee.id
       "Lee comes toward the entrance again, looking for the pale oval rather than listening. They stop beside the stand and point through the Reading Room door. ‘In there, then the Returns Desk,’ they say. Iona nods. The marker does not name the desk from this distance, so she tells Lee what it means before they try the walk."
       "Lee used the raised oval to find the entrance."
       :after #("raise-board")
       :pattern "try the raised cue with ?thing")

      (Beat "sight-end" "finish-sight" iona.id
       "Iona checks that the board rests on the stand without her hand. Lee looks back from the walk and finds the oval once more. ‘I like having something to find before I ask,’ they say. Iona smiles. The tin stays on the crate; the marker stays on the board for this visit, where its quiet face can be seen."
       "The marker remains on the raised board."
       :after #("sight-trial")
       :pattern "leave the sight cue with ?thing")

      (Beat "choose-sound" "choose-sound" lee.id
       "Lee looks at the tin rather than the board. ‘Could I ask for a tap when I get close?’ they say. ‘Then I don't have to keep looking for a little shape.’ Iona agrees to try it, but asks Lee to stand back while you put the tin on the board. For now, both marker and tin remain on the crate."
       "Lee chose a requested sound; nothing has moved yet."
       :after #("compare")
       :group "cue-choice"
       :pattern "choose sound with ?thing")

      (Beat "sound-trial" "sound-trial" tin
       "You set the tin on the display board and tap its side. The board makes the note much louder than the first tick. Lee jumps; their book slips from their arm and lands open on the paving. ‘That was more than a tick!’ they say. Iona bends toward the book, then waits to give you room to pick it up."
       "The loud tap made Lee jump, and Lee dropped the book."
       :after #("choose-sound")
       :reveal #(#(tin board) #(book street.id))
       :pattern "try the board note on ?thing")

      (Beat "catch-book" "recover-book" book
       "You pick up the open book and bring its covers together, then give it back to Lee. They hold it with both hands this time. A page has a bent corner, but it is still in the book. ‘I wanted a sound I could find,’ Lee says, ‘not a sound that makes me jump.’ Iona looks at the tin, thinking."
       "The visitor returned Lee's fallen book."
       :after #("sound-trial")
       :reveal #(#(book lee.id))
       :pattern "recover the fallen ?thing")

      (Beat "shelve-marker" "shelve-marker" iona.id
       "Iona takes the wooden marker from the crate back inside and returns it to its high shelf at the Returns Desk. She comes out again with empty hands. ‘We'll use the tin for this try,’ she says. ‘A small tap with a finger, not the hard one.’ Lee asks her to wait until they are ready before making any more sound."
       "Iona returned the marker to the keeper shelf."
       :after #("catch-book")
       :reveal #(#(marker.id shelf))
       :pattern "return the marker with ?thing")

      (Beat "sound-end" "finish-sound" lee.id
       "Lee steps back and asks for the tap. You touch the tin lightly; this time the note is small, but Lee hears it and turns toward the board beside the entrance. They keep both hands on the book. ‘That one,’ they say. The tin stays on the board for a person to tap, not as a sound that will play by itself."
       "The tin remains on the board for a requested tap."
       :after #("shelve-marker")
       :pattern "finish the sound trial with ?thing")

      (Beat "remember-clock" "remember-clock" lee.id
       "‘It was a small sound,’ Lee says. ‘I didn't count the ticks. I just knew I was near the door when I heard them.’ They rub the edge of their sleeve with a thumb. ‘I don't need a new sound to be just the same. I need to know what I'm listening for, and where it comes from.’"
       "Lee described the sound they remembered."
       :after #("hear")
       :pattern "ask ?thing about the old tick")

      (Beat "book-story" "book-story" lee.id
       "Lee tells you the book is due back at the Returns Desk. ‘I wanted to bring it myself,’ they say. ‘I know where the desk is once I'm inside. It's the turn from the walk that I want to find.’ They point toward the entrance. Their bright voice drops as they add, ‘Please don't choose for me without asking.’"
       "Lee explained why the entrance matters."
       :after #("hear")
       :pattern "ask ?thing about the return")

      (Beat "marker-story" "marker-story" iona.id
       "Iona describes the marker she brought out: light wood, an oval edge, and a plain face with no letters or picture. The Reading Room keeps it at the Returns Desk. She can shift it, and she wants to keep track of it while they try the cue. ‘A plain shape can still mean something,’ she says, ‘if Lee knows what it means.’"
       "Iona explained the marker and her part in moving it."
       :after #("fetch-marker")
       :pattern "ask ?thing about the oval")

      (Beat "clock-inside" "clock-inside" iona.id
       "‘When I went in for the marker, I heard the clock,’ Iona says. ‘I didn't hear it from where Lee was standing outside.’ She does not know whether Lee would hear it at another time. Lee nods toward the road. ‘The cart was loud, too. I don't want to wait for a quiet street every time I bring a book.’"
       "Iona recalled hearing the clock inside."
       :after #("fetch-marker")
       :pattern "ask ?thing what she heard inside")

      (Beat "shade-trial" "shade-trial" board
       "You stand by the board and hold your hand above its dark surface. In the soft light, the edge of your hand is easy to see against it. Lee tries from farther back, then from near the entrance. ‘I can tell light from dark here,’ they say. Iona suggests remembering that the view may be different on another day."
       "The visitor and Lee tried comparing them in this light."
       :after #("compare")
       :pattern "test the shade at ?thing"))

    :rooms [street.id reading-room.id desk.id]
    :cast {iona.id street.id lee.id street.id}
    :props {marker.id shelf
            shelf desk.id
            crate street.id
            board street.id
            stand street.id
            tin crate
            book lee.id}
    :local {shelf (Entity "feature" "keeper shelf" #("shelf")
                    "A high shelf at the Returns Desk.")
            crate (Entity "feature" "wooden crate" #("crate")
                    "A broad wooden crate brought outside for the visit.")
            board (Entity "feature" "display board" #("board")
                    "A dark wooden board with a broad flat face.")
            stand (Entity "feature" "wooden stand" #("stand")
                    "A low stand wide enough for the display board.")
            tin (Entity "feature" "small tin" #("tin")
                    "A small metal tin with a rounded side.")
            book (Entity "feature" "return book" #("book")
                    "Lee's book for the Returns Desk.")}
    :fixtures [marker.id shelf crate board stand tin book]
    :open-holders {shelf "on" crate "on" board "on" stand "on"}
    :aliases {iona.id #("iona")
              lee.id #("lee")
              marker.id #("marker" "location marker")}
    :answers {"where are the things" places
              "what is the plan" plan
              "what happened to the clock" clock-answer
              "what happened to the tin" tin-answer
              "what happened to the book" book-answer
              "where is the marker" (fn [w] (at-item w marker.id))}
    :village v))

(setv common
  #("listen for the clock with lee"
    "where are the things"
    "tap the first note on tin"
    "where are the things"
    "trace the first sound with lee"
    "where are the things"
    "lift the fallen tin"
    "where are the things"
    "invite iona to bring the marker"
    "where are the things"
    "compare the cues with lee"))

(setv walkthroughs
  {"sight-end"
     (+ common
        #("what is the plan"
          "choose sight with lee"
          "what is the plan"
          "where are the things"
          "set the marker with iona"
          "where are the things"
          "raise the display board"
          "where are the things"
          "try the raised cue with lee"
          "leave the sight cue with iona"))
   "sound-end"
     (+ common
        #("what is the plan"
          "choose sound with lee"
          "what is the plan"
          "where are the things"
          "try the board note on tin"
          "where are the things"
          "recover the fallen book"
          "where are the things"
          "return the marker with iona"
          "where are the things"
          "finish the sound trial with lee"))})

(setv optional-walkthroughs
  {"sight-end"
     (+ common
        #("ask lee bell about the old tick"
          "ask lee about the return"
          "ask iona bell about the oval"
          "ask iona what she heard inside"
          "test the shade at board"
          "choose sight with lee"
          "where are the things"
          "set the marker with iona bell"
          "where are the things"
          "raise the display board"
          "where are the things"
          "try the raised cue with lee bell"
          "leave the sight cue with iona"))
   "sound-end"
     (+ common
        #("ask lee bell about the old tick"
          "ask iona bell about the oval"
          "test the shade at board"
          "choose sound with lee"
          "where are the things"
          "try the board note on tin"
          "where are the things"
          "ask lee about the return"
          "what happened to the book"
          "recover the fallen book"
          "where are the things"
          "return the marker with iona bell"
          "where are the things"
          "ask iona what she heard inside"
          "finish the sound trial with lee bell"))})
