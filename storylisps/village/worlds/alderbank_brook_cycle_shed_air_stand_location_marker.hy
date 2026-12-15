"Rafi's Pale Corner"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "brook-cycle-shed-air-stand-location-marker")
      shed (v.fact "brook-cycle-shed")
      air (v.fact "brook-cycle-shed-air-stand")
      street (v.fact "brook-turn")
      jules (v.fact "jules-penn")
      rafi (v.fact "rafi-penn")
      ada (v.fact "ada-firth")
      shelf "brook-rumor-high-shelf"
      window-patch "brook-rumor-window-patch"
      side-patch "brook-rumor-side-patch"
      crate "brook-rumor-crate"
      paper "brook-rumor-paper"
      tray "brook-rumor-tray"
      display "brook-rumor-display")

(assert (= (marker.attribute "base") "wood"))
(assert (and (= (marker.one "owner") shed.id)
             (= (marker.one "kept-at") air.id)))
(assert (marker.allowed? "shift" jules.id))
(assert (and (= (get shed.fields "access") "staff")
             (= (get air.fields "access") "staff")
             (= (street.attribute "access") "open")))
(assert (and (= (get jules.fields "pronouns") "he")
             (= (get rafi.fields "pronouns") "he")
             (= (get ada.fields "pronouns") "she")))

(setv entry-room street.id
      anchor-facts #("brook-cycle-shed-air-stand-location-marker"
                     "brook-cycle-shed"
                     "brook-cycle-shed-air-stand"
                     "brook-turn"
                     "jules-penn"
                     "rafi-penn"
                     "ada-firth"))

(defn marker-place [w]
  (cond
    (not (in "check-inside" w.story))
      "The marker is kept at the Air Stand, but Jules has not checked it for you today."
    (in "return-marker" w.story)
      "Jules carried the marker back inside. It is on the high shelf at the Air Stand."
    (in "display-marker" w.story)
      "The marker is outside on the display board, where Jules can watch it."
    True
      "Jules brought the marker outside. It is on the tray."))

(defn crate-place [w]
  (if (in "slide-crate" w.story)
      "The crate is on the side patch, clear of the window."
      "The crate is on the window patch, blocking the low part of the view."))

(defn paper-place [w]
  (if (in "slide-crate" w.story)
      "A folded paper is on the window patch where the crate had been."
      "You cannot see what is behind the crate yet."))

(defn rumor-state [w]
  (cond
    (in "match-corner" w.story)
      "Rafi recognizes the paper's corner. He no longer says he saw the Air Stand go."
    (in "hear-rafi" w.story)
      "Rafi heard a clank and saw a pale corner go out of sight. He thought the Air Stand had gone."
    True
      "Rafi has just said that the Air Stand is gone. You have not heard how he came to think so."))

(defn ada-view [w]
  (if (in "hear-ada" w.story)
      "Ada heard Rafi from near the bend. The crate blocked her view of the low window; she did not see the pale corner."
      "Ada has not yet told you what she could see from the bend."))

(defn plan-state [w]
  (cond
    (in "return-marker" w.story)
      "Jules has returned the marker to its shelf inside."
    (in "display-marker" w.story)
      "Jules has set the marker on the outside display board for a short time."
    (in "choose-shelf" w.story)
      "Jules and Rafi chose the shelf. The marker is still on the tray."
    (in "choose-display" w.story)
      "Jules and Rafi chose a short display. The marker is still on the tray."
    (in "check-inside" w.story)
      "The marker is on the tray. No one has chosen where it will go next."
    True
      "No plan has been chosen for the marker."))

(defn stand-state [w]
  (if (in "check-inside" w.story)
      "Jules went inside and saw the Air Stand there today. He brought its marker outside."
      "The Air Stand is inside the shed. Jules has not yet checked it for you today."))

(setv story-type
  (connected-story
    "Rafi's Pale Corner"
    street.id
    "‘The Air Stand is gone!’ Rafi calls across Brook Turn. A crate stands against the cycle shed window, and Ada has stopped near the bend. Jules comes to the door, looking from Rafi to the crate. Rafi is certain he heard something, but he is already less certain about what he saw. The public street is dry underfoot; the shed and its Air Stand are staff spaces."
    "Find out what each witness actually saw, then help Jules decide what to do with the Air Stand marker."
    {"shelf-end" #("marker-on-shelf" "The marker is back inside; the paper stays outside where its corner can be seen.")
     "display-end" #("marker-on-display" "The marker is on the outside display board for a short time, with Jules beside it.")}
    #((Beat "hear-rafi" "hear-rafi" rafi.id
       "Rafi points at the low window, then at the crate. ‘There was a clank, and the pale bit went away. I thought they took the whole Air Stand.’ He presses his lips together. ‘I told Ada it was gone.’ He was standing on this side of the crate, looking through a narrow gap; he did not see into the room beyond."
       "Rafi described the sound, the pale corner, and his guess."
       :pattern "hear the news from ?thing")

      (Beat "hear-ada" "hear-ada" ada.id
       "Ada comes a little closer, her boots making a soft sound on the paving. ‘Rafi called to me from here. I was near the bend, and I couldn't see past that crate.’ She repeats what he said, then stops. ‘I made it sound as if I'd seen it too. I hadn't. I only heard him.’ She wants to put that right."
       "Ada separated Rafi's words from her own view."
       :after #("hear-rafi")
       :pattern "ask ?thing what she saw")

      (Beat "compare-views" "compare-views" jules.id
       "Jules stands beside Rafi and looks along the edge of the crate. ‘I was inside earlier,’ he says softly. ‘The Air Stand was there then. I didn't hear the clank.’ He will not say what is there now without checking. Rafi crouches to show you the gap he used. From the bend, even that little gap would have been out of sight."
       "Jules distinguished his earlier view from the two accounts outside."
       :after #("hear-rafi" "hear-ada")
       :pattern "compare the views with ?thing")

      (Beat "trace-gap" "trace-gap" crate
       "You follow the narrow line between the crate and the wall. A pale edge lies low in the gap, but the crate hides most of it. Rafi leans down beside you. ‘That's where it was!’ he says. Jules looks at the crate's clear side and says there is room to slide it away from the window without carrying it across the street."
       "The gap gives a possible place to look, not a clear view of the object."
       :after #("compare-views")
       :pattern "trace the gap at ?thing")

      (Beat "slide-crate" "slide-crate" crate
       "You brace your boots and slide the crate onto the clear side patch. Its bottom scrapes the paving. Behind it lies a folded paper, with one pale corner turned up. Rafi reaches toward that corner and stops. ‘It looks like mine did,’ he says, meaning the bit he saw. The window is clear of the crate now; the paper has not moved."
       "The crate moved aside, exposing the folded paper."
       :after #("trace-gap")
       :reveal #(#(crate side-patch) #(paper window-patch))
       :pattern "slide ?thing aside")

      (Beat "read-paper" "read-paper" paper
       "You unfold just enough of the paper to see a large oval drawn on it. One corner is torn and folded back. There is no message about the Air Stand being taken away. A breath of air lifts the loose corner, then lets it fall. Rafi watches it go pale against the wall, and Ada bends to see the same small movement."
       "The paper has a drawn oval and a loose, pale corner."
       :after #("slide-crate")
       :pattern "read ?thing")

      (Beat "match-corner" "match-corner" rafi.id
       "Rafi points to the torn fold. ‘That corner! I saw it go down, and then I heard the clank. I thought the clank meant someone took the stand.’ He looks at Ada. ‘I didn't see that happen. Sorry.’ Ada nods. ‘I'll say I heard a guess, not that I saw a stand go.’ Rafi smiles, though his ears are pink."
       "Rafi recognized the corner and corrected his guess."
       :after #("read-paper")
       :pattern "match the corner with ?thing")

      (Beat "check-inside" "check-inside" jules.id
       "‘I'll have a look now,’ Jules says. He goes into the shed, then comes back with a small tan wooden marker. He sets it on the tray outside. ‘The Air Stand is there. This was on its high shelf.’ Its gray trim catches the soft light; both faces are plain. Rafi peers at it without lifting it. It is much smaller than the stand."
       "Jules saw the Air Stand and brought its marker to the outside tray."
       :after #("match-corner")
       :reveal #(#(marker.id tray))
       :pattern "ask ?thing to check inside")

      (Beat "compare-marker" "compare-marker" jules.id
       "You hold the paper's drawn oval beside the tray without touching the marker. The two shapes are alike, but the paper bends in the breeze and the wooden marker stays still. ‘I thought the pale bit was much bigger,’ Rafi says. Jules smiles. ‘A little bit through a gap can be hard to judge.’ Ada looks from the paper to the clear window."
       "The paper and marker have similar shapes but different movement."
       :after #("check-inside")
       :pattern "compare the marker with ?thing")

      (Beat "weigh-options" "weigh-options" jules.id
       "Jules rests a hand beside the tray. ‘I can take the marker back to its shelf. Or I can set it on this outside board for a short time while I'm here, so Rafi and Ada can see it.’ Rafi wants another look; Ada likes the idea of the shelf. Jules asks you to help them choose. The marker stays on the tray."
       "Jules offered the shelf or a short display without moving the marker."
       :after #("compare-marker")
       :pattern "weigh the options with ?thing")

      (Beat "choose-shelf" "choose-shelf" jules.id
       "You suggest the shelf. Rafi gives the marker one long look, then nods. ‘I can remember the gray edge,’ he says. Ada is pleased that it will be back where Jules found it. Jules agrees to carry it inside himself. He has not picked it up yet: the little wooden oval is still on the tray in front of everyone."
       "The group chose the shelf; the marker remains on the tray."
       :after #("weigh-options")
       :group "marker-plan"
       :pattern "choose the shelf with ?thing")

      (Beat "return-marker" "return-marker" jules.id
       "Jules lifts the marker from the tray and carries it inside. The tray is empty when he comes back. ‘It's on the high shelf at the Air Stand again,’ he tells Rafi. Rafi looks through the cleared window, but the shelf is not in his view from the street. He takes Jules's report for what it is, rather than saying he saw it himself."
       "Jules returned the actual marker to the high shelf."
       :after #("choose-shelf")
       :reveal #(#(marker.id shelf))
       :pattern "return the marker with ?thing")

      (Beat "shelf-witness" "shelf-witness" rafi.id
       "Rafi points at the empty tray. ‘I saw him take it in. I didn't see the shelf.’ He tries the words again, more slowly, and Ada gives him a quick smile. The folded paper is still by the window, and its corner lifts once in the air. ‘That bit I can see,’ Rafi says. He does not need to reach through the glass."
       "Rafi distinguished seeing Jules carry the marker from seeing the shelf."
       :after #("return-marker")
       :pattern "ask ?thing about the shelf")

      (Beat "shelf-end" "shelf-end" jules.id
       "Jules stands with the others beside the clear window. Rafi asks whether he can draw the gray edge later, and Jules says he can describe it to him. Ada has to go, but first she points out the paper's torn corner from the side patch. ‘I can see it from here now.’ Rafi waves as she starts toward the bend."
       "The marker remains on its shelf while the paper stays visible outside."
       :after #("shelf-witness")
       :pattern "settle the shelf plan with ?thing")

      (Beat "choose-display" "choose-display" jules.id
       "You suggest the short display. Rafi grins and holds his hands behind his back so he can get close without touching. Ada agrees, provided Jules stays with the marker. ‘Just while we look,’ Jules says. He points to the little board beside the window. The marker is still on the tray; choosing the board has not moved it there."
       "The group chose a short display; the marker remains on the tray."
       :after #("weigh-options")
       :group "marker-plan"
       :pattern "choose the display with ?thing")

      (Beat "display-marker" "display-marker" jules.id
       "Jules lifts the wooden marker and sets it flat on the outside display board. The tray is empty. Rafi steps back until he can see the marker and the paper at the same time. ‘One is wood and one can flap,’ he says. Jules stays beside the board; he plans to take the marker back inside after this short look."
       "Jules moved the marker from the tray to the outside display board."
       :after #("choose-display")
       :reveal #(#(marker.id display))
       :pattern "set the marker on display with ?thing")

      (Beat "display-view" "display-view" ada.id
       "Ada walks a few paces toward the bend and looks back. From there she can see the board, though the small marker is only a tan shape at that distance. She comes close again to see the gray edge. ‘I can tell you where it is now,’ she says, ‘but I couldn't have named that edge from over there.’ Rafi tries her place too."
       "Ada tested what the marker looks like from farther away."
       :after #("display-marker")
       :pattern "ask ?thing about the display")

      (Beat "display-end" "display-end" jules.id
       "Rafi makes an oval in the air with his finger, then adds a little edge around it. Jules laughs quietly. ‘That's a good start.’ Ada waves from the bend, where the marker is still only a small shape to her. Jules remains by the board for the short display, with the empty tray at his side and the paper by the window."
       "The marker stays on the display board with Jules beside it."
       :after #("display-view")
       :pattern "settle the display plan with ?thing")

      (Beat "ada-bend" "ada-bend" ada.id
       "Ada points back toward the bend. ‘When Rafi called, I was over there. The crate was between me and that low part of the window.’ She has a quick way of speaking, but she slows down for this. ‘I heard his words. I didn't see the pale corner, and I didn't hear the clank he told us about.’"
       "Ada described the limits of her earlier view and hearing."
       :after #("hear-ada")
       :pattern "ask ?thing about the bend")

      (Beat "rafi-sound" "rafi-sound" rafi.id
       "Rafi makes a small clank with his tongue. ‘It was like that, only louder.’ He heard it when he was near the crate, but he did not see what made it. ‘I thought it was the stand,’ he says. He can still tell you about the sound without pretending he knows its cause. The two of you try the sound once more, softly."
       "Rafi recalled the sound without claiming to know its source."
       :after #("hear-rafi")
       :pattern "ask ?thing about the sound")

      (Beat "jules-marker" "jules-marker" jules.id
       "Jules describes the marker in his soft voice: ‘Wood, with gray trim. It's a location marker for the Air Stand, not the stand itself.’ He holds up his fingers to show its small size. Rafi makes a much larger oval with both arms, then laughs and brings his hands closer. Jules says the marker belongs to the shed."
       "Jules described the marker and its connection to the Air Stand."
       :after #("check-inside")
       :pattern "ask ?thing about the marker"))
    :rooms [street.id shed.id air.id]
    :closed [shed.id air.id]
    :cast {jules.id street.id rafi.id street.id ada.id street.id}
    :props {marker.id shelf
            shelf air.id
            window-patch street.id
            side-patch street.id
            crate window-patch
            paper None
            tray street.id
            display street.id}
    :local {shelf (Entity "feature" "the high shelf" #("shelf")
                         "A high shelf inside the Air Stand.")
            window-patch (Entity "feature" "the window patch" #("window patch")
                                "A patch of paving beside the low window.")
            side-patch (Entity "feature" "the side patch" #("side patch")
                              "A clear patch of paving beside the window.")
            crate (Entity "feature" "the crate" #("crate")
                          "A wooden crate with a broad, plain side.")
            paper (Entity "feature" "the folded paper" #("paper")
                          "A folded paper with a drawn oval and a torn corner.")
            tray (Entity "feature" "the tray" #("tray")
                         "A shallow tray outside the shed.")
            display (Entity "feature" "the display board" #("board" "display board")
                            "A small flat board beside the window.")}
    :fixtures [marker.id shelf window-patch side-patch crate paper tray display]
    :open-holders {shelf "on" window-patch "on" side-patch "on"
                   tray "on" display "on"}
    :aliases {jules.id #("jules")
              rafi.id #("rafi")
              ada.id #("ada")
              marker.id #("marker")}
    :answers {"where is the marker" marker-place
              "where is the crate" crate-place
              "what is behind the crate" paper-place
              "what did rafi say" rumor-state
              "what did ada see" ada-view
              "what is the plan" plan-state
              "what about the air stand" stand-state}
    :village v))

(setv common
  #("hear the news from rafi"
    "what did rafi say"
    "ask ada what she saw"
    "compare the views with jules"
    "trace the gap at the crate"
    "where is the crate"
    "what is behind the crate"
    "slide the crate aside"
    "where is the crate"
    "what is behind the crate"
    "read the paper"
    "match the corner with rafi"
    "what did rafi say"
    "where is the marker"
    "ask jules to check inside"
    "where is the marker"
    "compare the marker with jules"
    "weigh the options with jules"))

(setv walkthroughs
  {"shelf-end"
    (+ common
       #("choose the shelf with jules"
         "what is the plan"
         "return the marker with jules"
         "where is the marker"
         "ask rafi about the shelf"
         "settle the shelf plan with jules"))
   "display-end"
    (+ common
       #("choose the display with jules"
         "what is the plan"
         "set the marker on display with jules"
         "where is the marker"
         "ask ada about the display"
         "settle the display plan with jules"))})

(setv optional-walkthroughs
  {"display-end"
    (+ common
       #("ask ada about the bend"
         "ask rafi about the sound"
         "ask jules about the marker"
         "choose the display with jules"
         "what is the plan"
         "set the marker on display with jules"
         "where is the marker"
         "ask ada about the display"
         "settle the display plan with jules"))})
