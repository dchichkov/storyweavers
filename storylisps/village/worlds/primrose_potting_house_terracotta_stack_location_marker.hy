"An edge crosses Abel's tag."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "primrose-potting-house-terracotta-stack-location-marker")
      house (v.fact "primrose-potting-house")
      stack (v.fact "primrose-potting-house-terracotta-stack")
      road (v.fact "low-meadow")
      abel (v.fact "abel-nunn")
      blythe (v.fact "blythe-pope")
      abel-pronouns (get abel.fields "pronouns")
      blythe-pronouns (get blythe.fields "pronouns")
      near "primrose-edge-near-stand"
      side "primrose-edge-side-stand"
      rest "primrose-edge-rest-stand"
      front "primrose-edge-front-ledge"
      end "primrose-edge-end-ledge"
      screen "primrose-edge-screen")

(assert (and (= (marker.one "owner") house.id)
             (= (marker.one "kept-at") stack.id)))
(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "face") "plain")
             (= (marker.attribute "back") "plain")))
(assert (marker.allowed? "shift" abel.id))
(assert (and (= (get house.fields "access") "staff")
             (= (get stack.fields "access") "staff")
             (= (road.attribute "access") "open")))
(assert (and (= abel-pronouns "he") (= blythe-pronouns "she")
             (in abel.id (blythe.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("primrose-potting-house-terracotta-stack-location-marker"
                     "primrose-potting-house"
                     "primrose-potting-house-terracotta-stack"
                     "low-meadow"
                     "abel-nunn"
                     "blythe-pope"))

(defn marker-place [w] (at-item w marker.id))
(defn screen-place [w] (at-item w screen))

(defn low-view [w]
  (if (and (= (.get w.positions screen) near)
           (= (.get w.positions marker.id) front))
    "From Blythe's low place, the narrow edge of the screen appears to cross the tag. From Abel's higher place, he can see the plain face above the edge."
    "From Blythe's low place, the edge of the screen no longer crosses the tag. Its plain face can be seen from both places."))

(defn abel-thought [w]
  (cond
    (in "clear-compare" w.story)
      "Abel changed his mind after the screen moved: he now thinks the line was its edge, not a mark on the tag."
    (in "slide-aside" w.story)
      "Abel has seen the screen move, but has not yet compared the two views with you."
    (in "abel-guess" w.story)
      "Abel thinks the line may be on the tag. He has not checked that guess yet."
    True "Abel has not yet offered a guess about the line."))

(defn plan-state [w]
  (cond
    (in "end-tag" w.story)
      "Abel's tag is on the end ledge, and the screen is on the near stand."
    (in "move-tag" w.story)
      "Abel has moved the tag to the end ledge; the screen is back on the near stand."
    (in "reset-screen" w.story)
      "The screen is back on the near stand. Abel has not moved the tag yet."
    (in "choose-tag" w.story)
      "Abel has agreed to move the tag, but it is still on the front ledge."
    (in "end-screen" w.story)
      "The screen is on the rest stand, and Abel's tag is on the front ledge."
    (in "park-screen" w.story)
      "The screen is on the rest stand; the tag remains on the front ledge."
    (in "choose-screen" w.story)
      "Blythe chose a place for the screen, but it has not been moved there yet."
    (in "slide-aside" w.story)
      "The screen is on the side stand after the test; the tag is on the front ledge."
    True "The screen is on the near stand and the tag is on the front ledge."))

(defn first-view [w]
  (if (in "compare-first" w.story)
    "Blythe said she first saw a narrow dark line across the tag. Abel said he saw no line from where he stood."
    "Blythe is pointing at what looks like a narrow dark line across the tag."))

(setv story-type
  (connected-story
    "Blythe and the Borrowed Line"
    road.id
    "A dark line seems to have come into view across Abel's plain wooden tag. Blythe points at it from the pavement; Abel, standing taller, says he can't see it at all. He has brought the Terracotta Stack location marker outside for a short look, and set it on a ledge. A small screen stands between Blythe and the tag. The air smells of dry wood."
    "Find out why the line looks different, then leave the tag and screen where both people can see the tag."
    {"end-screen" #("screen-at-rest" "The tag stays on the front ledge for a little while, with the screen set aside.")
     "end-tag" #("tag-at-end" "The tag stays on the end ledge for a little while, with the screen back at the near stand.")}
    #(
      (Beat "compare-first" "compare-first" blythe.id
        "Blythe bends her knees and points. ‘There. A dark line, right across it.’ Abel peers over her shoulder. ‘I can see the wood, but no line.’ She straightens and it seems to go away for her too. When she bends again, there it is. ‘I don't want to guess which of us is right,’ she says. ‘Can we find out?’"
        "Blythe and Abel compared what they saw from different heights."
        :pattern "compare the line with ?thing")
      (Beat "abel-guess" "abel-guess" abel.id
        "Abel leans toward the ledge, his boots quiet on the pavement. ‘Perhaps there's a thin mark on the face, and the light catches it only from there.’ He reaches toward the tag, then stops. Blythe asks him not to wipe it yet. ‘If something is in front of it,’ she says, ‘wiping the wood won't tell us much.’"
        "Abel guessed that the line might be on the tag."
        :after #("compare-first") :pattern "ask ?thing for his guess")
      (Beat "agree-test" "agree-test" abel.id
        "You point to the narrow screen between Blythe and the tag. Abel follows your hand. ‘Move that aside, if you like,’ he says. ‘I'll leave the tag where it is, so we change just one thing.’ Blythe stays at her low place and holds one finger up beside her eye. She wants to see whether the line moves with the screen."
        "Abel agreed to a test with the screen while the tag stays still."
        :after #("compare-first" "abel-guess") :pattern "suggest a screen test to ?thing")
      (Beat "slide-aside" "slide-aside" screen
        "You lift the little screen from the near stand and set it on the side stand. Its narrow edge moves out of Blythe's view of the tag. ‘Oh!’ she says. ‘The line went with it.’ The tan face behind it looks plain from her low place now. Abel hasn't moved the tag; he comes down beside Blythe to see for himself."
        "The visitor moved the screen aside; the tag stayed on the front ledge."
        :after #("agree-test") :reveal #(#(screen side))
        :pattern "slide ?thing aside")
      (Beat "clear-compare" "clear-compare" abel.id
        "Abel crouches beside Blythe, then stands and looks again. ‘You're right. I thought the line was on the wood, but it was the edge in front of it.’ He smiles at his own mistake. ‘No wiping, then.’ Blythe looks up at him. ‘And I wasn't seeing a mark either. I was seeing both things at once.’ The tag stays on its ledge."
        "Abel changed his mind after comparing the clear views."
        :after #("slide-aside") :pattern "compare the clear view with ?thing")
      (Beat "blythe-first" "blythe-first" blythe.id
        "‘At first I saw a narrow dark line,’ Blythe says. ‘I didn't see the whole screen as part of it. My eye went straight to the bit across the tan wood.’ She holds her hands apart to show you the two things she means. ‘Abel could see over that edge from his place. That doesn't mean either of us made the view up.’"
        "Blythe described the line she first saw."
        :after #("compare-first") :pattern "ask ?thing about her first view")
      (Beat "tag-detail" "tag-detail" abel.id
        "Abel says the small oval piece is the location marker for the Terracotta Stack. Its wood is tan, with gray trim, and both its face and back are plain. ‘It's a tag, not a note,’ he says. ‘There's no writing to read on it.’ He brought it out for this short look and intends to return it to its place afterward."
        "Abel described the plain wooden marker and his plan to return it."
        :after #("compare-first") :pattern "ask ?thing about the plain tag")
      (Beat "stand-detail" "stand-detail" blythe.id
        "Blythe points to the little stands and ledges Abel set out on the pavement. The screen can rest on a stand; the tag has room on either ledge. ‘They're only here for our look,’ she says. ‘The stands aren't the shelf for the tag.’ She likes the end ledge because she can see it without having to bend as far toward the screen."
        "Blythe explained the temporary stands and ledges."
        :after #("compare-first") :pattern "ask ?thing about the stands")
      (Beat "edge-detail" "edge-detail" blythe.id
        "Blythe holds a finger beside the narrow edge of the screen, without touching the tag. ‘When you moved this, the line went with it,’ she says. ‘That was the useful bit. We didn't have to rub anything to find out.’ She lowers her hand and laughs. ‘I nearly asked Abel to fetch a cloth. I would have been waiting a long time.’"
        "Blythe described what the screen test showed."
        :after #("slide-aside") :pattern "ask ?thing about the moving edge")
      (Beat "trace-view" "trace-view" blythe.id
        "You hold out a finger and trace the earlier view from Blythe's eye toward the front ledge. She follows the line in the air. ‘The edge of the screen was between me and the wood,’ she says. Abel tries the same gesture from his higher place and sees how his view passed above it. Nothing needs to be moved for this part of the test."
        "The visitor followed the earlier sightline with Blythe."
        :after #("clear-compare") :pattern "trace the earlier view with ?thing")
      (Beat "shelf-detail" "shelf-detail" abel.id
        "‘The usual shelf for the tag is high in the Terracotta Stack,’ Abel says. ‘I'll take it back there after our look outside.’ He points toward the potting house, then lets his hand fall. ‘For now I'd like to leave it where we can both see the face. It can have a short rest on a ledge before I return it.’"
        "Abel described the high shelf and his plan to return the tag."
        :after #("compare-first") :pattern "ask ?thing about the shelf")
      (Beat "discuss-plans" "discuss-plans" blythe.id
        "Blythe studies the two ledges. ‘We could leave the tag there and park the screen farther aside,’ she says. ‘Or Abel could move the tag to the end ledge and bring the screen back.’ Abel likes a clear view, but also wants the tag close enough to collect afterward. He says either plan will do for this short pause outside."
        "Blythe offered two ways to leave a clear view."
        :after #("clear-compare") :pattern "weigh the two plans with ?thing")
      (Beat "choose-screen" "choose-screen" blythe.id
        "‘Let's leave the tag alone and give the screen its own place,’ Blythe says. She points beyond the side stand to the rest stand. Abel nods; he can still reach the tag when it is time to return it. Nothing has moved yet. Blythe asks you to set the screen on the rest stand, where its edge won't cross her view."
        "Blythe chose to park the screen; it has not moved yet."
        :after #("discuss-plans") :group "edge-plan"
        :pattern "choose the screen plan with ?thing")
      (Beat "park-screen" "park-screen" screen
        "You lift the screen from the side stand and set it on the rest stand. The wood gives a small tap as it settles. From Blythe's low place there is open air between her and the front ledge. Abel's tag is still where he first set it. Blythe crouches, then stands, keeping her eyes on the plain face."
        "The visitor parked the screen on the rest stand."
        :after #("choose-screen") :reveal #(#(screen rest))
        :pattern "park ?thing on the rest stand")
      (Beat "check-screen" "check-screen" blythe.id
        "Blythe looks from her low place and then from beside Abel. ‘Plain from both,’ she says. She moves her head a little, watching the space where the screen had been. Abel checks that he can reach the front ledge without moving the screen again. ‘I can collect it from there,’ he says. Blythe gives the rest stand a tap of approval."
        "Blythe checked the view with the screen at rest."
        :after #("park-screen") :pattern "check the open view with ?thing")
      (Beat "end-screen" "end-screen" abel.id
        "Abel leaves the tag on the front ledge for the rest of their pause. The screen stays on the rest stand. ‘I was ready to wipe a line that wasn't there,’ he says quietly. Blythe grins. ‘And I was ready to hand you the cloth.’ They look once more from their different heights, and the same plain face looks back."
        "The screen rests aside while the tag remains on the front ledge."
        :after #("check-screen") :pattern "finish the screen plan with ?thing")
      (Beat "choose-tag" "choose-tag" abel.id
        "Abel looks at the end ledge. ‘I'll shift the tag there,’ he says. ‘Then we can put the screen back and see whether the new place clears the view.’ Blythe likes that she won't have to bend toward the near stand. The tag and screen have not moved yet. Abel asks you to return the screen first, so he can judge the space."
        "Abel chose to shift the tag; neither object has moved yet."
        :after #("discuss-plans") :group "edge-plan"
        :pattern "choose the tag plan with ?thing")
      (Beat "reset-screen" "reset-screen" screen
        "You lift the screen from the side stand and set it back on the near stand. Blythe bends to her first place. ‘There's that line again,’ she says, and points without touching the tag. Abel sees the edge from beside her and nods. The tag remains on the front ledge. Now he can try the other ledge with the screen in place."
        "The visitor returned the screen to the near stand."
        :after #("choose-tag") :reveal #(#(screen near))
        :pattern "return ?thing to the near stand")
      (Beat "move-tag" "move-tag" abel.id
        "Abel picks up the actual wooden tag from the front ledge and sets it on the end ledge. Its rounded edge makes a soft sound against the wood. Blythe watches from her low place. This time the edge of the screen falls beside the tag, not across it. Abel takes his hand away, leaving the tan face open to view from both places."
        "Abel moved the marker from the front ledge to the end ledge."
        :after #("reset-screen") :reveal #(#(marker.id end))
        :pattern "ask ?thing to shift the tag")
      (Beat "check-tag" "check-tag" blythe.id
        "Blythe bends and looks, then takes her careful step back. ‘The edge is beside it now. I can see the whole face.’ Abel looks from his taller place and agrees. She points to the clear bit of ledge between the screen and the tag. ‘That little space makes the difference,’ she says. Abel leaves the tag where he set it."
        "Blythe checked the view with the tag on the end ledge."
        :after #("move-tag") :pattern "check the end view with ?thing")
      (Beat "end-tag" "end-tag" abel.id
        "Abel leaves the tag on the end ledge for the rest of their pause, with the screen back at the near stand. Blythe can see the plain face without looking past the edge of the screen. ‘I'll know where to collect it,’ Abel says. She smiles. ‘And next time I see a line, I might take a step before I ask for a cloth.’"
        "The tag remains on the end ledge while the screen is on the near stand."
        :after #("check-tag") :pattern "finish the tag plan with ?thing")
    )
    :rooms [road.id house.id stack.id]
    :closed [house.id stack.id]
    :cast {abel.id road.id blythe.id road.id}
    :props {marker.id front
            near road.id side road.id rest road.id
            front road.id end road.id screen near}
    :local {
      near (Entity "feature" "near stand" #("near stand")
             "A small stand for the screen, between Blythe's low place and the front ledge.")
      side (Entity "feature" "side stand" #("side stand")
             "A small stand beside the near stand, where the screen can rest during the test.")
      rest (Entity "feature" "rest stand" #("rest stand")
             "A small stand farther aside, with a place for the screen.")
      front (Entity "feature" "front ledge" #("front ledge")
              "A low wooden ledge with room for the tag.")
      end (Entity "feature" "end ledge" #("end ledge")
            "A low wooden ledge beyond the near place of the screen.")
      screen (Entity "feature" "small screen" #("screen")
               "A small screen with a narrow gray edge. It can rest on any of the three stands.")}
    :fixtures [marker.id near side rest front end screen]
    :open-holders {near "on" side "on" rest "on" front "on" end "on"}
    :aliases {abel.id #("abel") blythe.id #("blythe")
              marker.id #("tag" "marker")}
    :answers {"where is the tag" marker-place
              "where is the screen" screen-place
              "what does blythe see" low-view
              "what does abel think" abel-thought
              "what is the plan" plan-state
              "what did blythe see first" first-view}
    :village v))

(setv common #("compare the line with blythe"
               "ask abel for his guess"
               "suggest a screen test to abel"
               "what does blythe see"
               "slide screen aside"
               "what does blythe see"
               "compare the clear view with abel"
               "weigh the two plans with blythe"))

(setv walkthroughs
  {"end-screen"
   (+ common #("choose the screen plan with blythe"
               "what is the plan"
               "park screen on the rest stand"
               "what does blythe see"
               "check the open view with blythe"
               "finish the screen plan with abel"))
   "end-tag"
   (+ common #("choose the tag plan with abel"
               "what is the plan"
               "return screen to the near stand"
               "what does blythe see"
               "ask abel to shift the tag"
               "what does blythe see"
               "check the end view with blythe"
               "finish the tag plan with abel"))})

(setv optional-common
  #("compare the line with blythe"
    "ask blythe about her first view"
    "ask abel about the plain tag"
    "ask blythe about the stands"
    "ask abel about the shelf"
    "ask abel for his guess"
    "suggest a screen test to abel"
    "slide screen aside"
    "ask blythe about the moving edge"
    "compare the clear view with abel"
    "trace the earlier view with blythe"
    "weigh the two plans with blythe"))

(setv optional-walkthroughs
  {"end-screen"
   (+ optional-common #("choose the screen plan with blythe"
                        "park screen on the rest stand"
                        "where is the screen"
                        "check the open view with blythe"
                        "finish the screen plan with abel"))
   "end-tag"
   (+ optional-common #("choose the tag plan with abel"
                        "return screen to the near stand"
                        "ask abel to shift the tag"
                        "where is the tag"
                        "check the end view with blythe"
                        "finish the tag plan with abel"))})
