"A changing sight line at Kingfisher Bird Hide."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) hide (v.fact "kingfisher-bird-hide") road (v.one hide.id "street")
 salma (v.one hide.id "stewards") fia (v.fact "fia-saab")
 rail (v.fact "kingfisher-bird-hide-reed-rail") clip (v.fact "kingfisher-bird-hide-reed-rail-spring-clip")
 window (v.fact "kingfisher-bird-hide-low-window") bell (v.fact "kingfisher-bird-hide-low-window-desk-bell")
 stool (v.fact "kingfisher-bird-hide-spare-stool") stool-marker (v.fact "kingfisher-bird-hide-spare-stool-location-marker")
 desk (v.fact "kingfisher-bird-hide-sighting-desk") desk-marker (v.fact "kingfisher-bird-hide-sighting-desk-location-marker")
 route (v.fact "kingfisher-bird-hide-kit-route-card")
 strip "hide-view-strip" note "hide-view-note" frame "hide-view-frame" clock "hide-view-clock" board "hide-view-board")
(assert (= (get hide.fields "access") "public"))
(assert (hide.allowed? "manage" salma.id))
(for [room [rail window stool desk]] (assert (= (room.one "building") hide.id)))
(for [item [clip bell stool-marker desk-marker route]]
 (assert (= (item.one "owner") hide.id))
 (assert (item.allowed? "shift" salma.id))
 (assert (not (item.allowed? "take" fia.id))))
(assert (= (v.initial-placement route.id) #(hide.id "hook")))
(assert (= (v.initial-placement clip.id) #(rail.id "shelf")))

(defn view-answer [w]
 (cond (in "wait-window" w.story) "Fia waits at the low window for the gap to open, and records only what she can see there."
       (in "share-rail" w.story) "Salma and Fia take turns at the rail: one watches the gap while one notes when it closes."
       (in "watch-later" w.story) "Fia leaves a marked waiting card at the sighting desk and returns for the quieter interval."
       True "Salma and Fia are still working out when and where to watch."))
(defn gap-answer [w]
 (if (in "compare-times" w.story) "The gap opened between the reeds while the near boat passed, then closed as the reeds moved back. It was not open for the whole watch." "The changing gap has not yet been compared at two moments."))
(defn note-answer [w]
 (cond (in "wait-window" w.story) "The note says the bird crossed the gap; the hidden part of its path remains unknown."
       (in "share-rail" w.story) "The note separates what Fia could see from Salma's record of the gap closing."
       (in "watch-later" w.story) "The note reserves a later watch and does not claim a bird was seen."
       True "No final sighting note has been made."))
(setv story-type
 (connected-story "When the Reeds Part" road.id
  (+ "At " (get hide.fields "address") ", Fia is watching for a bird that crossed the water a few minutes ago. She saw a flash through the reeds and drew a line all the way across her scrap of paper. Salma looks at the line. ‘Did you see it the whole way?’ Fia shakes her head. ‘Only through the gap. I thought the gap stayed there.’ As they look again, a boat passes and the reeds move. The gap is gone.")
  "Help Fia compare the view at different moments, then choose a watch that records only what people actually see."
  {"wait-window" #("one-window-one-sighting" "A dark shape crosses the opening. Fia says ‘now’ and stops drawing as soon as the reeds overlap again. The line on her note is short, but it is hers and she can say exactly where it came from.")
   "share-rail" #("two-jobs-one-watch" "Salma calls ‘closed’ while Fia keeps her pencil still. When the gap opens again, Fia makes a new mark on a new line. They compare the two lines and leave the space between them blank.")
   "watch-later" #("a-return-with-no-claim" "The morning group leaves the hide. Fia comes back to the desk and finds her waiting card where Salma promised. She has not filled in a sighting that never happened; there is room for a fresh look.")}
  #((Beat "ask-fia" "ask-about-line" fia.id
     "‘I saw a flash here,’ Fia says, pointing to the middle of her line. ‘The rest is where I think it went.’ Salma asks whether Fia wants to rub it out. ‘Not yet. I want to remember my guess too.’ You suggest using a solid mark for the part she saw and leaving the guess on a separate scrap. Fia folds the end of the paper back. ‘Then nobody will mistake the long line for the view.’"
     "Fia separates a brief sighting from her guess about the rest of the path." :pattern "ask ?thing about the line")
    (Beat "read-route" "read-hide-route" route.id
     (+ "The " (route.attribute "hue" "spring-morning") " route card shows the low window, reed rail, spare stool, and sighting desk. Salma asks you to leave the card on its hook so a visitor can find those places. Fia traces the path from the window to the rail. ‘We can compare them without both standing at the window,’ she says. Salma offers to stay at the window while you try the rail.")
     "The route card names four public places and stays available on its hook." :after #("ask-fia") :pattern "read ?thing")
    (Beat "mark-gap" "mark-rail-view" clip.id
     (+ "At the reed rail a " (clip.attribute "base" "spring-morning") " spring clip rests on its shelf. Salma can shift it, but asks that it stay for the hide's visitors. You hold a separate paper frame up to the view instead. Through it you see water between two tall stems. Fia makes two small marks on a strip, one for each edge. ‘This is the gap now,’ she says, ‘not a picture of everything beyond it.’")
     "A separate paper frame marks the current gap without moving the hide's clip." :after #("read-route") :reveal #(#(frame rail.id) #(strip rail.id)) :pattern "mark the view beside ?thing")
    (Beat "window-view" "compare-window" bell.id
     "At the low window, the same two reeds overlap from your lower position. You can see a little water on either side, but not the middle of Fia's frame. The desk bell is on its shelf and you leave it there. Salma asks Fia to describe the gap before looking through the window herself. ‘It isn't where I expected,’ Fia says. Salma answers, ‘A different place to look is a different piece of information.’"
     "The lower window gives a different sight line; the middle of the rail gap is hidden from it." :after #("mark-gap") :pattern "compare the view by ?thing")
    (Beat "first-time" "watch-first-moment" strip
     "Back at the rail you hold the strip beside the frame. A small boat passes beyond the reeds. The stems lean apart and the strip's two marks no longer match their edges. Fia sees a patch of open water grow wider, then points to a dark shape beyond it. ‘I saw something move, but I can't tell what it was,’ she says. You write OPEN beside a short line on the scrap and leave the shape unnamed."
     "At the first moment the reeds parted; the moving shape could not be identified." :after #("window-view") :pattern "watch the first moment with ?thing")
    (Beat "compare-times" "watch-second-moment" salma.id
     "Salma counts slowly to ten with you. The boat has gone by and the reeds come back across the frame. Fia watches the open patch shrink until its edges meet. ‘I can't see the place where the shape went now,’ she says. Salma draws a gap in the line on the scrap. ‘That's a useful thing to record too. We know when our view ended, even if we don't know where the bird went.’"
     "The gap closed after the boat passed; a hidden path cannot be inferred from the brief view." :after #("first-time") :reveal #(#(note desk.id)) :pattern "watch the second moment with ?thing")
    (Beat "stool-check" "check-waiting-seat" stool-marker.id
     "At the spare stool, a visitor can wait without filling the narrow space by the window. The marker is on its shelf. Fia sits down and finds she can see Salma's hand at the rail but not the gap itself. ‘I could wait here and come when it's my turn,’ she says. Salma agrees to call her before a turn, not while someone else is still looking. They leave the stool available to anyone who needs it."
     "The spare stool offers a waiting place; it does not itself give a view of the gap." :after #("compare-times") :pattern "check the seat by ?thing")
    (Beat "desk-check" "check-sighting-desk" desk-marker.id
     "At the sighting desk, Salma shows you how she leaves room for a place and a time beside each account. The location marker remains on its shelf. Fia compares her long guessed line with the two short observations. ‘If I leave a note for later, I'll leave the sighting blank,’ she says. Salma gives her a separate card and says a waiting card is useful even before anyone has seen a bird."
     "A waiting card can reserve a later look without pretending a sighting was made." :after #("compare-times") :pattern "check the notes by ?thing")
    (Beat "crowd" "observe-visitors" salma.id
     "Three visitors arrive together. One goes to the window; two pause at the entrance until Salma shows them the spare stool and the rail. Fia watches the window fill and then clear as each person has a look. ‘The gap changes while we wait for each other,’ she says. Salma nods. ‘We can take short turns now, share two jobs at the rail, or wait for the group to leave. None of those lets us claim what happened while nobody was looking.’"
     "The visitors take short turns; the changing view continues while a watcher waits." :after #("compare-times") :pattern "observe the visitors with ?thing")
    (Beat "choose-watch" "discuss-watch" fia.id
     "Fia holds up her short observation and the folded guess. ‘I want someone else to be able to tell these apart,’ she says. You ask whether she would rather have a window turn, work with Salma at the rail, or return when the group has gone. ‘Any of them, if we say which part we watched,’ she answers. Salma suggests testing the waiting place or the desk first if you want to use either one."
     "Fia offers a window turn, a shared rail watch, or a later look; each keeps observation separate from guess." :after #("crowd") :pattern "discuss the watch with ?thing")
    (Beat "wait-window" "take-window-turn" fia.id
     "You and Fia wait at the spare stool until the visitor leaves the low window. Fia takes a short turn while you keep the path clear. She sees a bird cross the visible patch, then loses it behind a reed. She marks a short line on the note and leaves both ends open. Salma reads it back: ‘Seen crossing this gap, from the low window.’ Fia folds her long guess separately and keeps it rather than attaching it to the record."
     "Fia records only the bird's visible crossing from the low window." :after #("choose-watch" "stool-check") :group "watch" :reveal #(#(fia.id window.id) #(note window.id)) :pattern "join a window turn with ?thing")
    (Beat "share-rail" "share-rail-watch" salma.id
     "Salma stands at one end of the reed rail with the paper frame. Fia stands beside her with the strip and pencil. Salma calls ‘open’ when the two edges separate and ‘closed’ when they meet. Fia marks what she sees only during an open interval. Once, a flash appears just as Salma says ‘closed’; Fia leaves it unmarked because she cannot tell where it went. They swap jobs for a second interval and note who watched and who called."
     "Salma and Fia share the rail watch and record the opening separately from any sighting." :after #("choose-watch") :group "watch" :reveal #(#(fia.id rail.id) #(salma.id rail.id) #(note rail.id)) :pattern "share the rail watch with ?thing")
    (Beat "watch-later" "arrange-later-watch" fia.id
     "At the sighting desk, Fia writes her name and ‘after the group’ on the waiting card. She leaves the space for a sighting empty. Salma checks that the visitors have somewhere to leave their own notes and agrees to tell Fia when the window is free. Fia sits by the spare stool for a while, then returns to the desk when the group departs. There is no need to turn her earlier guess into a record while she waits."
     "Fia leaves a waiting card at the desk and returns after the group, without claiming a sighting." :after #("choose-watch" "desk-check" "stool-check") :group "watch" :reveal #(#(fia.id desk.id) #(note desk.id)) :pattern "arrange a later watch with ?thing"))
  :rooms [road.id hide.id rail.id window.id stool.id desk.id] :cast {salma.id window.id fia.id window.id}
  :props {clip.id None bell.id None stool-marker.id None desk-marker.id None route.id None strip None note None frame None clock None board None}
  :local {strip (Entity "item" "the gap strip" #("strip") "Two marks show the edges at one moment.") note (Entity "item" "the watch note" #("note") "A note separates what was seen from what was guessed.") frame (Entity "feature" "the paper frame" #("frame") "A small frame for comparing the view.") clock (Entity "feature" "the watch clock" #("clock") "A place to note the start and end of a watch.") board (Entity "feature" "the waiting board" #("board") "A place for a waiting card.")}
  :fixtures [clip.id bell.id stool-marker.id desk-marker.id route.id strip note]
  :aliases {salma.id #("salma") fia.id #("fia") clip.id #("rail clip") bell.id #("window bell") stool-marker.id #("stool marker") desk-marker.id #("desk marker") route.id #("route card")}
  :answers {"what is the watch plan" view-answer "what happened to the gap" gap-answer "what does the note say" note-answer "where is the route card" (fn [w] (at-item w route.id))}
  :village v))
(setv entry-room road.id anchor-facts #("kingfisher-bird-hide" "kingfisher-bird-hide-reed-rail-spring-clip" "kingfisher-bird-hide-low-window-desk-bell" "kingfisher-bird-hide-spare-stool-location-marker" "kingfisher-bird-hide-sighting-desk-location-marker" "kingfisher-bird-hide-kit-route-card" "salma-saab" "fia-saab"))
(setv walkthroughs {"wait-window" #("Go to Kingfisher Bird Hide." "Go to Low Window." "Ask Fia Saab about the line." "Go to Kingfisher Bird Hide." "Read Kingfisher Bird Hide route card." "Go to Reed Rail." "Mark the view beside Reed Rail spring clip." "Go to Kingfisher Bird Hide." "Go to Low Window." "Compare the view by Low Window desk bell." "Go to Kingfisher Bird Hide." "Go to Reed Rail." "Watch the first moment with the gap strip." "Go to Kingfisher Bird Hide." "Go to Low Window." "Watch the second moment with Salma Saab." "Observe the visitors with Salma Saab." "Discuss the watch with Fia Saab." "Go to Kingfisher Bird Hide." "Go to Spare Stool." "Check the seat by Spare Stool location marker." "Go to Kingfisher Bird Hide." "Go to Low Window." "Join a window turn with Fia Saab.")
 "share-rail" #("Go to Kingfisher Bird Hide." "Go to Low Window." "Ask Fia Saab about the line." "Go to Kingfisher Bird Hide." "Read Kingfisher Bird Hide route card." "Go to Reed Rail." "Mark the view beside Reed Rail spring clip." "Go to Kingfisher Bird Hide." "Go to Low Window." "Compare the view by Low Window desk bell." "Go to Kingfisher Bird Hide." "Go to Reed Rail." "Watch the first moment with the gap strip." "Go to Kingfisher Bird Hide." "Go to Low Window." "Watch the second moment with Salma Saab." "Observe the visitors with Salma Saab." "Discuss the watch with Fia Saab." "Share the rail watch with Salma Saab.")
 "watch-later" #("Go to Kingfisher Bird Hide." "Go to Low Window." "Ask Fia Saab about the line." "Go to Kingfisher Bird Hide." "Read Kingfisher Bird Hide route card." "Go to Reed Rail." "Mark the view beside Reed Rail spring clip." "Go to Kingfisher Bird Hide." "Go to Low Window." "Compare the view by Low Window desk bell." "Go to Kingfisher Bird Hide." "Go to Reed Rail." "Watch the first moment with the gap strip." "Go to Kingfisher Bird Hide." "Go to Low Window." "Watch the second moment with Salma Saab." "Observe the visitors with Salma Saab." "Discuss the watch with Fia Saab." "Go to Kingfisher Bird Hide." "Go to Sighting Desk." "Check the notes by Sighting Desk location marker." "Go to Kingfisher Bird Hide." "Go to Spare Stool." "Check the seat by Spare Stool location marker." "Go to Kingfisher Bird Hide." "Go to Low Window." "Arrange a later watch with Fia Saab.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
