"Tofu gives Pio a different idea for the next try."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "paddock-lodge-water-trough-location-marker")
      lodge (v.fact "paddock-lodge")
      trough (v.fact "paddock-lodge-water-trough")
      road (v.fact "long-paddock")
      pio (v.fact "pio-kish")
      aki (v.fact "aki-kish")
      pet "tofu-tag-pet"
      paper "tofu-tag-paper"
      patch "tofu-tag-patch"
      tray "tofu-tag-tray"
      board "tofu-tag-board"
      tray-side "tofu-tag-tray-side"
      board-side "tofu-tag-board-side")

(assert (and (= (marker.one "owner") lodge.id)
             (= (marker.one "kept-at") trough.id)))
(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "face") "plain")
             (marker.allowed? "shift" pio.id)))
(assert (and (= (get pio.fields "pronouns") "he")
             (= (get aki.fields "pronouns") "they")))
(assert (and (= (get trough.fields "setting") "inside")
             (= (get lodge.fields "access") "public")
             (= (road.attribute "access") "open")
             (= (get road.fields "surface") "paved")))
(assert (in "hazelcross-tofu" (pio.targets "pets")))

(setv entry-room road.id
      anchor-facts #("paddock-lodge-water-trough-location-marker"
                     "paddock-lodge"
                     "paddock-lodge-water-trough"
                     "long-paddock"
                     "pio-kish"
                     "aki-kish"))

(defn marker-place [w] (at-item w marker.id))
(defn paper-place [w] (at-item w paper))
(defn pet-place [w] (at-item w pet))

(defn pet-choice [w]
  (+ (if (in "watch-choice" w.story)
       "Earlier, Tofu went to Aki's paper tent while Pio held the green tag."
       "Tofu has not yet been watched choosing between the paper tent and Pio's tag.")
     " " (pet-place w)))

(defn pio-expectation [w]
  (cond
    (in "notice-mistake" w.story)
    "Pio thought the green tag would draw Tofu's attention. He saw Tofu go to the paper instead and has changed his mind about what he can predict."
    (in "watch-choice" w.story)
    "Pio expected Tofu to notice the green tag first. Instead, Tofu went to the paper."
    (in "expectation" w.story)
    "Pio expects Tofu to notice the green tag first. He has not yet seen the choice."
    True
    "Pio has not yet said what he expects Tofu to notice."))

(defn next-try [w]
  (+ (cond
       (in "far-observe" w.story)
       "For the next try, the paper was moved apart from the tag. Tofu went toward the paper."
       (in "hold-tag" w.story)
       "Pio is holding the tag for the next try, with the paper apart from it."
       (in "move-paper" w.story)
       "The paper is apart from the tag; Pio has not yet made the next invitation."
       (in "choose-far" w.story)
       "Aki chose to move the paper apart from the tag, but it has not been moved yet."
       (in "near-observe" w.story)
       "For the next try, the tag and paper were left near each other. Tofu moved beside the tray."
       (in "set-tag" w.story)
       "Pio set the tag on the tray near the paper. The next invitation has not happened yet."
       (in "choose-near" w.story)
       "Aki chose to keep the paper near the tag, but Pio has not set the tag out yet."
       (in "compare" w.story)
       "Aki has described two ways to prepare the next try; neither has been chosen."
       True
       "The next try has not been arranged.")
     " " (marker-place w) " " (paper-place w)))

(setv story-type
  (connected-story
    "Inspector Tofu and the Green Tag"
    road.id
    "Aki has slipped a little paper tent against Pio's boot. As he steps on the paving outside Paddock Lodge, it falls open: INSPECTOR TOFU, it says. 'You've been replaced,' Aki tells him. Pio laughs, but Tofu is already looking at the paper. Pio has brought the plain green Water Trough marker from Paddock Lodge out from its high shelf, hoping to see what catches the attention of his pet."
    "Watch Tofu's choice and help Aki and Pio prepare a different next try."
    {"near-end" #("tag-near-paper"
                  "The tag remains on the tray near the paper tent. Pio can see both from where he stands.")
     "far-end" #("paper-apart"
                 "The paper tent remains on the board, apart from the tag in Pio's hand.")}
    #((Beat "joke" "hear-joke" aki.id
       "Aki points at the paper tent and tries to look stern. 'Inspector Tofu is here to check your boots.' Pio lifts one boot for the new inspector, then nearly loses his balance. Aki catches his arm with a laugh. The tent stays on the dry patch where it fell. Tofu looks between the paper and Pio's hand; Aki wonders which will be noticed first."
       "Aki explained the paper joke."
       :pattern "ask ?thing about the joke")
      (Beat "expectation" "hear-expectation" pio.id
       "Pio opens his hand just enough to show you the small green tag. Its wood is smooth, its edge round, and both sides are plain. 'I think Tofu will come to this,' he says. 'It's the new thing in my hand.' Aki gives the paper tent a questioning look but says nothing. Pio closes his fingers around the tag again."
       "Pio expected Tofu to notice the tag first."
       :after #("joke") :pattern "ask ?thing what he expects")
      (Beat "watch-choice" "watch-choice" aki.id
       "You and Aki stand still. Tofu passes Pio's hand and goes onto the dry patch beside the paper tent. The tent gives a faint rustle as Tofu noses its edge. Pio looks down at the tag still in his hand, then at Aki. 'My inspector has other work,' he says. Aki's smile is wide, but they leave the paper where it is."
       "Tofu went to the paper rather than Pio's tag."
       :after #("expectation") :reveal #(#(pet patch))
       :pattern "watch tofu with ?thing")
      (Beat "notice-mistake" "notice-mistake" pio.id
       "Pio crouches and looks from the paper to his closed hand. 'I thought new meant interesting,' he says. 'I was wrong about this time.' He had meant to set out the tag and see whether Tofu went to it. Now he wants to know what the paper is doing in the choice. Aki suggests changing the way the two things are set out."
       "Pio noticed that what he expected did not match Tofu's choice."
       :after #("watch-choice") :pattern "ask ?thing what went wrong")
      (Beat "compare" "compare-tries" aki.id
       "Aki points first to a shallow tray near the patch, then to a board farther along the paving. 'We could leave my paper here and have Pio set the tag on the tray near it. Or I could move the paper to the board while he keeps the tag.' They pause. 'Those won't tell us quite the same thing. Which would you like to try?'"
       "Aki offered a near arrangement and an apart arrangement."
       :after #("notice-mistake") :pattern "compare the next try with ?thing")
      (Beat "choose-near" "choose-near" aki.id
       "'Near, then,' Aki says. 'The paper stays where Tofu found it, and Pio can set the tag on the tray beside it.' Pio nods but keeps the tag in his hand. Aki does not touch the tent. You can still see it on the patch, with Tofu beside it; the tray is empty. The choice has not moved either thing."
       "Aki chose the near arrangement without moving the paper or tag."
       :after #("compare") :group "arrangement"
       :pattern "choose the near arrangement with ?thing")
      (Beat "set-tag" "set-tag" pio.id
       "At your request, Pio opens his hand and sets the actual Water Trough marker on the shallow tray. Its green face does not shine in the soft light. The paper tent stays on the patch nearby. 'There,' he says. 'I can see both without holding either one.' Tofu remains by the paper while Pio takes his hand away from the tray."
       "Pio moved the marker from his hand to the tray."
       :after #("choose-near") :reveal #(#(marker.id tray))
       :pattern "set the marker out with ?thing")
      (Beat "near-observe" "near-observe" aki.id
       "Aki gives Tofu room and taps the paving beside the tray. Tofu leaves the patch and comes to the spot beside the tray, then turns toward the paper again. 'I can't tell which bit was interesting,' Aki says. The green tag is on the tray and the tent is still close by. Pio agrees that this arrangement shows a movement, not a reason for it."
       "Tofu moved beside the tray while the paper and tag were near each other."
       :after #("set-tag") :reveal #(#(pet tray-side))
       :pattern "invite tofu near the tray with ?thing")
      (Beat "near-end" "near-finish" pio.id
       "Pio watches Tofu turn back toward the paper. He leaves the tag on the tray for the moment and does not call the movement a test the tag has won. 'Next time I might want those farther apart,' he says. Aki taps the paper tent straight without lifting it from its patch. 'Inspector Tofu can stay on the job a little longer.'"
       "The tag remains on the tray near the paper tent."
       :after #("near-observe") :pattern "finish the near try with ?thing")
      (Beat "choose-far" "choose-far" aki.id
       "'Apart, then,' Aki says. They point to the board farther along the paving. 'I can move my tent there. Pio can keep the tag in his hand, and we can see where Tofu goes when the two aren't beside each other.' Pio agrees. The tent is still on the patch and the tag is still in his hand; nobody has moved them yet."
       "Aki chose the apart arrangement without moving the paper or tag."
       :after #("compare") :group "arrangement"
       :pattern "choose the apart arrangement with ?thing")
      (Beat "move-paper" "move-paper" aki.id
       "You lift Aki's paper tent by its folded top and carry it to the board. Aki steadies the board while you set the tent down, with its words still showing. The patch where it stood is clear of paper. Tofu stays there for a moment, looking after your hands. Pio keeps the green tag in his own hand, away from the board."
       "The visitor moved the paper tent from the patch to the board."
       :after #("choose-far") :reveal #(#(paper board))
       :pattern "carry the paper to the board with ?thing")
      (Beat "hold-tag" "hold-tag" pio.id
       "Pio opens his fingers to show Tofu the green tag, then holds his hand still. 'I won't put it by the paper this time,' he says. Aki stands beside the board and leaves its paper tent alone. Pio glances at the empty patch where the tent had been. 'We moved that. Tofu gets to decide what to do next.'"
       "Pio kept the tag in his hand apart from the paper."
       :after #("move-paper") :pattern "hold the tag apart with ?thing")
      (Beat "far-observe" "far-observe" aki.id
       "Aki steps away from the board and softly calls Tofu. Tofu leaves the dry patch, crosses the paving and stops beside the board, with the paper tent above. Pio's hand stays where it was. 'Paper again,' Aki says, pleased. Pio smiles too. He noticed the first choice, but this time he can see that the paper and tag were apart."
       "Tofu moved beside the board after the paper was placed there."
       :after #("hold-tag") :reveal #(#(pet board-side))
       :pattern "invite tofu toward the board with ?thing")
      (Beat "far-end" "far-finish" pio.id
       "Pio looks at the tag in his hand and then at Tofu beside the board. 'I'm glad we moved the paper before asking again,' he says. Aki gives the paper tent a bow, and it remains on the board above Tofu. Pio closes his hand around the tag; he has not put it on the tray. The dry patch is clear of the tent."
       "The paper remains on the board and Pio retains the marker."
       :after #("far-observe") :pattern "finish the apart try with ?thing")
      (Beat "joke-detail" "hear-joke-detail" aki.id
       "Aki says they folded the tent while Pio was looking the other way. 'He was being so careful with his important little tag that I thought he needed a new inspector.' Pio says his boots have never had such a careful check. Aki considers the lettering. 'I nearly wrote his name instead, but then he might have noticed it before he stepped.'"
       "Aki described making the paper joke."
       :after #("joke") :pattern "ask ?thing how the joke began")
      (Beat "tag-detail" "hear-tag-detail" pio.id
       "Pio describes the marker from Paddock Lodge: a small oval of wood, green with gray trim, its two faces plain. 'It marks a place, although there isn't a word or picture on it,' he says. The Water Trough is inside the Lodge, and the marker is usually kept at its high shelf. Pio brought it outside himself for this short try."
       "Pio described the marker and where it is usually kept."
       :after #("expectation") :pattern "ask ?thing about the green tag")
      (Beat "witness" "hear-witness" aki.id
       "Aki remembers standing beside you for the first choice. 'Tofu went past Pio's hand to my paper. I heard it rustle.' They stop and think. 'I saw where Tofu went, but I don't know whether it was the fold, the sound, or something else.' Aki will not say the paper caused every movement Tofu makes after that first one."
       "Aki distinguished the first movement from its unknown cause."
       :after #("watch-choice") :pattern "ask ?thing what they saw first")
      (Beat "shelf-detail" "hear-shelf" pio.id
       "Pio says the marker belongs to Paddock Lodge, not to him. He looks after the Lodge and can shift the tag; he brought it from the keeper shelf for the Water Trough before you arrived. 'I'm the one who will deal with it when we're finished,' he says. Aki says the paper tent, on the other hand, is theirs to move."
       "Pio explained his responsibility for shifting the Lodge marker."
       :after #("expectation") :pattern "ask ?thing about the shelf")
      (Beat "paving-detail" "hear-paving" aki.id
       "Aki runs a boot along a line in the paving. The dry patch, the tray and the board are all outside on Long Paddock; there is room to see between them. 'The tent was on this patch when Pio found my joke,' they say, pointing down. Then they point along the paving to the board. A breeze lifts one edge of their sleeve."
       "Aki described the outdoor places available for the try."
       :after #("joke") :pattern "ask ?thing about the paving")
      (Beat "read-paper" "read-paper" aki.id
       "You read the large letters on Aki's folded paper: INSPECTOR TOFU. The paper has no picture of the pet, only the name and the title. 'I wanted Pio to see it at once,' Aki says. 'Tofu doesn't have to read it for the joke to work.' Pio laughs at that and gives the paper a small, polite bow."
       "The visitor read the words on Aki's paper tent."
       :after #("joke") :pattern "read the paper with ?thing")
      (Beat "difference" "hear-difference" pio.id
       "Pio holds up two fingers. 'Near tells us what happens when both are close. Apart lets us see which way Tofu goes when they're not together.' He lowers his hand. 'Either way, one try is only one try.' Aki says they like the apart idea because they can move their own paper. Pio says he also wants to see the near arrangement someday."
       "Pio explained what differs between the two arrangements."
       :after #("compare") :pattern "ask ?thing about the difference"))
    :rooms [road.id]
    :cast {pio.id road.id aki.id road.id}
    :props {marker.id pio.id
            pet road.id
            paper patch
            patch road.id
            tray road.id
            board road.id
            tray-side road.id
            board-side road.id}
    :local {pet (Entity "feature" "Tofu" #("tofu")
                        "Pio's pet, here with Pio and Aki.")
            paper (Entity "feature" "the paper tent" #("paper" "tent")
                          "A small folded paper tent with the words INSPECTOR TOFU.")
            patch (Entity "feature" "the dry patch" #("patch")
                          "A dry patch on the paving outside the Lodge.")
            tray (Entity "feature" "the shallow tray" #("tray")
                         "A shallow tray beside the patch, with room for the small tag.")
            board (Entity "feature" "the board" #("board")
                          "A low board farther along the paving, with room for the paper tent.")
            tray-side (Entity "feature" "the tray side" #("tray side")
                              "A clear spot on the paving beside the tray.")
            board-side (Entity "feature" "the board side" #("board side")
                               "A clear spot on the paving beside the board.")}
    :fixtures [marker.id pet paper patch tray board tray-side board-side]
    :open-holders {patch "on" tray "on" board "on"
                   tray-side "on" board-side "on"}
    :aliases {pio.id #("pio") aki.id #("aki") marker.id #("marker" "tag")}
    :answers {"where is the marker" marker-place
              "where is the paper" paper-place
              "where is tofu" pet-place
              "what did tofu choose" pet-choice
              "what did pio expect" pio-expectation
              "what is the next try" next-try}
    :village v))

(setv common
  #("ask aki about the joke"
    "where is the marker"
    "ask pio what he expects"
    "what did pio expect"
    "where is tofu"
    "watch tofu with aki"
    "where is tofu"
    "what did tofu choose"
    "what did pio expect"
    "ask pio what went wrong"
    "compare the next try with aki"
    "what is the next try"))

(setv near-route
  #("choose the near arrangement with aki"
    "what is the next try"
    "where is the marker"
    "set the marker out with pio"
    "where is the marker"
    "where is tofu"
    "invite tofu near the tray with aki"
    "where is tofu"
    "what is the next try"
    "finish the near try with pio"))

(setv far-route
  #("choose the apart arrangement with aki"
    "what is the next try"
    "where is the paper"
    "carry the paper to the board with aki"
    "where is the paper"
    "hold the tag apart with pio"
    "where is tofu"
    "invite tofu toward the board with aki"
    "where is tofu"
    "what is the next try"
    "finish the apart try with pio"))

(setv walkthroughs
  {"near-end" (+ common near-route)
   "far-end" (+ common far-route)})

(setv optional-commands
  #("ask aki how the joke began"
    "ask pio about the green tag"
    "ask aki what they saw first"
    "ask pio about the shelf"
    "ask aki about the paving"
    "read the paper with aki"
    "ask pio about the difference"))

(setv optional-walkthroughs
  {"near-end" (+ common optional-commands near-route)
   "far-end" (+ common optional-commands far-route)})
