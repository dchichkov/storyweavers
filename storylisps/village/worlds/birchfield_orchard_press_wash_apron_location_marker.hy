"Two Endings on Lime Fold."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "orchard-press-wash-apron-location-marker")
      press (v.fact "orchard-press")
      apron (v.fact "orchard-press-wash-apron")
      street (v.fact "lime-fold")
      kite (v.fact "kite-rise")
      mae (v.fact "mae-cole")
      erin (v.fact "erin-cole"))

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.one "owner") press.id)
             (= (marker.one "kept-at") apron.id)))
(assert (and (marker.allowed? "shift" mae.id)
             (marker.allowed? "lend" mae.id)))
(assert (and (= (get press.fields "access") "staff")
             (= (get apron.fields "access") "staff")
             (= (apron.one "building") press.id)))
(assert (and (= (street.attribute "access") "open")
             (in kite.id (street.targets "joins"))))
(assert (and (= (get mae.fields "pronouns") "she")
             (= (get erin.fields "pronouns") "she")))

(setv entry-room street.id
      anchor-facts #("orchard-press-wash-apron-location-marker"
                     "orchard-press" "orchard-press-wash-apron"
                     "lime-fold" "kite-rise" "mae-cole" "erin-cole")
      page "apron-tale-page"
      tray "apron-tale-tray"
      paving "apron-tale-paving"
      rolling "apron-tale-rolling-board"
      resting "apron-tale-resting-board")

(defn page-place [w]
  (at-item w page))

(defn marker-place [w]
  (at-item w marker.id))

(defn fold-result [w]
  (cond
    (in "recover-page" w.story)
      "The folded page slipped onto the paving. You lifted it back onto the tray, and a gray smudge is left on one edge."
    (in "try-fold" w.story)
      "The folded page slipped onto the paving, leaving a gray smudge on one edge."
    (in "suggest-fold" w.story)
      "You suggested a fold. Mae is unsure whether it will let anyone see both endings, and you have not tried it yet."
    True
      "The page is flat. Nobody has tried a fold."))

(defn choice-state [w]
  (cond
    (in "place-rolling" w.story)
      "The marker is beside the rolling ending. The audience chose Erin's ending."
    (in "place-resting" w.story)
      "The marker is beside the resting ending. The audience chose Mae's ending."
    (in "choose-rolling" w.story)
      "You chose Erin's rolling ending, but the marker has not been placed beside it yet."
    (in "choose-resting" w.story)
      "You chose Mae's resting ending, but the marker has not been placed beside it yet."
    True
      "Neither ending has been chosen."))

(defn telling-state [w]
  (cond
    (in "rolling-end" w.story)
      "Erin gave the last words of her rolling ending."
    (in "resting-end" w.story)
      "Mae gave the last words of her resting ending."
    (in "rolling-voice" w.story)
      "Erin has begun telling the chosen rolling ending; she has not given its last words yet."
    (in "resting-voice" w.story)
      "Mae has begun telling the chosen resting ending; she has not given its last words yet."
    (and (in "hear-erin" w.story) (in "hear-mae" w.story))
      "Erin and Mae have each offered an ending. Neither has given the last words of a chosen ending."
    (in "hear-erin" w.story)
      "Erin has offered her ending. Mae has not yet offered hers."
    (in "hear-mae" w.story)
      "Mae has offered her ending. Erin has not yet offered hers."
    True
      "Neither ending has been offered yet."))

(defn marker-agreement [w]
  (cond
    (in "lend-marker" w.story)
      "Mae lent the press marker for this one choice. It is to stay plain and go back to the Wash Apron afterward."
    (in "fetch-marker" w.story)
      "Mae brought the marker outside. She has not yet lent it for the choice."
    True
      "The marker belongs to the press. Mae can shift and lend it; it has not yet been brought out."))

(defn page-reading [w]
  (cond
    (in "recover-page" w.story)
      "Both endings can be read on the page. A gray smudge remains at the edge where it touched the paving."
    (in "try-fold" w.story)
      "The page fell onto the paving during the failed fold. A gray smudge is on its edge."
    True
      "The page carries two endings for one apple story."))

(setv story-type
  (connected-story
    "The Apple Gets Two Endings"
    street.id
    "A page hits the tray on Lime Fold. ‘That isn't the end!’ Erin says. Mae has just read an apple story aloud, and Erin has another ending ready. Two small boards stand beside the tray, but nothing is on either one. Mae wants the apple to rest under its tree. Erin wants it to roll all the way to the water. They look at you, their audience."
    "Hear both endings and give the audience a way to choose who tells the last words."
    {"rolling-end" #("rolling-apple" "The marker stays beside Erin's rolling ending for now.")
     "resting-end" #("resting-apple" "The marker stays beside Mae's resting ending for now.")}
    #(
      (Beat "suggest-fold" "suggest-fold" erin.id
        "You suggest folding the page so the chosen ending will stand up. Erin pinches one corner. ‘Like a little roof?’ she asks. Mae shakes her head. ‘Then one of us will be on the inside, where you can't read it.’ Erin wants to try anyway. The page is still flat on the tray, and Mae moves her hand away."
        "You proposed a fold; Mae did not agree before the test."
        :pattern "suggest a fold to ?thing")
      (Beat "try-fold" "try-fold" erin.id
        "You and Erin fold the page along the middle. It stands for a breath, hiding Mae's words from you. Then a corner catches the air, and the page slips off the tray onto the paving. Erin reaches too late. ‘Oh. It doesn't even stay up.’ A gray smudge has come away on the paper's edge; neither ending has been chosen."
        "The fold failed and the page fell onto the paving."
        :after #("suggest-fold")
        :reveal #(#(page paving))
        :pattern "try the folded page with ?thing")
      (Beat "recover-page" "recover-page" page
        "You lift the page by a clean corner and smooth it on the tray. The gray edge stays gray, but the words are still there. Erin follows the crease with a finger. ‘I thought the fold would hold it,’ she says. Mae gives her a quick smile. ‘I thought it would hide a side. We were both right about something.’"
        "You returned the smudged page to the tray."
        :after #("try-fold")
        :reveal #(#(page tray))
        :pattern "smooth ?thing on the tray")
      (Beat "hear-erin" "hear-erin" erin.id
        "Erin points to her ending. ‘The apple rolls past the grass and down to the water. A child sees it, reaches in, and lifts it out.’ She makes a small splash with her fingers. ‘Then the child gets to decide where it goes next.’ She likes the bit where the apple goes farther than anyone expected."
        "Erin offered an ending in which a child lifts the apple from the water."
        :after #("recover-page")
        :pattern "hear the rolling ending from ?thing")
      (Beat "hear-mae" "hear-mae" mae.id
        "Mae taps the other side of the page. ‘Mine stays under the tree. In the morning, a child finds it in the grass and sits down beside it.’ She lets the last word fall softly. ‘I like a little time before anyone picks it up.’ Erin draws out an ‘Oh,’ but keeps her finger by her own ending."
        "Mae offered an ending in which a child finds the apple under the tree."
        :after #("recover-page")
        :pattern "hear the resting ending from ?thing")
      (Beat "compare-endings" "compare-endings" erin.id
        "You ask Erin to show where the endings part. She traces the line about the apple leaving the branch, then points to the two boards. ‘Here it rolls. Here it stays.’ Mae nods. ‘Neither board has anything on it. We need a way for our audience to show a choice, not just hear us ask again.’ Erin looks toward the press."
        "Erin showed where the two endings part."
        :after #("hear-erin" "hear-mae")
        :pattern "find the parting with ?thing")
      (Beat "fetch-marker" "fetch-marker" mae.id
        "Mae has an idea. ‘There's a plain wooden marker on the Wash Apron shelf. The press owns it, and I can shift it.’ She goes inside and returns with the small oval tag, its gray trim catching the soft light. She lays it on the tray. ‘We could use it beside one board, without writing on it. Then it goes back.’"
        "Mae brought the press marker from the Wash Apron and set it on the tray."
        :after #("compare-endings")
        :reveal #(#(marker.id tray))
        :pattern "ask ?thing for a way to choose")
      (Beat "lend-marker" "lend-marker" mae.id
        "Mae picks up the marker and offers it to you. ‘I'll lend it to you for this choice. Set it beside the ending you want to hear, and leave both faces plain.’ Its rounded wooden edge is smooth in your hand. Erin holds her breath, then lets it out. Neither board has the marker yet."
        "Mae lent you the marker for the audience choice."
        :after #("fetch-marker")
        :reveal #(#(marker.id "pack"))
        :pattern "borrow the marker from ?thing")
      (Beat "choose-rolling" "choose-rolling" erin.id
        "You tell Erin you want the apple to roll. Her face lights up. ‘All the way to the water?’ Mae says, ‘Let's hear how it gets there, then.’ Erin points to the rolling board, but waits for you to show the choice. The marker is still in your hand; saying which ending you want has not moved it."
        "You chose Erin's ending without yet placing the marker."
        :after #("lend-marker")
        :group "ending-choice"
        :pattern "choose the rolling ending with ?thing")
      (Beat "place-rolling" "place-rolling" marker.id
        "You set the wooden marker on the rolling board. It lies flat beside the words, with its plain face up. Erin leans close enough to read them, then steps back so Mae can see the choice too. Mae looks at the resting board and gives a little nod. The marker has not been written on or changed."
        "You placed the marker beside the rolling ending."
        :after #("choose-rolling")
        :carry #(marker.id)
        :reveal #(#(marker.id rolling))
        :pattern "set ?thing beside the rolling ending")
      (Beat "rolling-voice" "rolling-voice" erin.id
        "Erin begins again at the fall of the apple. ‘It bumps over a root, rolls through the grass, and goes plip into the water.’ She makes the sound so suddenly that Mae laughs. ‘The child sees a little circle spread out and reaches in.’ Erin pauses with one hand held over the tray. She wants to give the last line room."
        "Erin began the chosen rolling ending."
        :after #("place-rolling")
        :pattern "invite the rolling story from ?thing")
      (Beat "rolling-end" "rolling-end" erin.id
        "Erin lifts her hand as if an apple rests in it. ‘The child holds it up, and the water runs down to their elbow. Now, where shall you go?’ She looks at you rather than answering for the child. Mae says, ‘I didn't see the water until you made that sound.’ Erin grins. The marker remains beside her ending."
        "Erin gave the last words of the rolling ending."
        :after #("rolling-voice")
        :pattern "hear the last rolling words from ?thing")
      (Beat "choose-resting" "choose-resting" mae.id
        "You tell Mae you want the apple to stay under the tree. She smiles, then looks at Erin. ‘I'll keep the child in the story,’ she says. Erin points at the resting board. ‘And there can still be grass.’ Mae agrees. The marker is still in your hand; the choice has not yet put it beside either board."
        "You chose Mae's ending without yet placing the marker."
        :after #("lend-marker")
        :group "ending-choice"
        :pattern "choose the resting ending with ?thing")
      (Beat "place-resting" "place-resting" marker.id
        "You set the wooden marker on the resting board. It lies flat beside the words, with its plain face up. Mae reads the board and waits while Erin comes around the tray to see it too. Erin touches the edge of her own empty board, then lets go. The marker has not been written on or changed."
        "You placed the marker beside the resting ending."
        :after #("choose-resting")
        :carry #(marker.id)
        :reveal #(#(marker.id resting))
        :pattern "set ?thing beside the resting ending")
      (Beat "resting-voice" "resting-voice" mae.id
        "Mae starts where the apple leaves the branch. ‘It lands in the grass and stays there through the dark. In the morning a child comes under the tree and sees a round red side among the grass.’ Erin bends to look at the place Mae points to. Mae takes a breath before the last line."
        "Mae began the chosen resting ending."
        :after #("place-resting")
        :pattern "invite the resting story from ?thing")
      (Beat "resting-end" "resting-end" mae.id
        "Mae lowers her voice. ‘The child sits beside the apple. For a little while, neither of them goes anywhere.’ Erin sits down too, right there beside the tray. She stays quiet for a breath, then says, ‘The grass would feel funny.’ Mae laughs. ‘I think it would.’ The marker remains beside Mae's ending."
        "Mae gave the last words of the resting ending."
        :after #("resting-voice")
        :pattern "hear the last resting words from ?thing")
      (Beat "erin-smudge" "erin-smudge" erin.id
        "Erin shows you the gray mark on her finger from the first attempt. ‘I was going to make the fold stand up like a roof. I didn't think about the air getting under it.’ She rubs her finger against her thumb. ‘The smudge looks a little like a cloud, but I didn't mean to put it there.’"
        "Erin described what she expected from the fold."
        :after #("try-fold")
        :pattern "ask ?thing about the smudge")
      (Beat "mae-fold" "mae-fold" mae.id
        "‘I could see one side would be hidden,’ Mae says, ‘but I didn't know the page would fall.’ She holds her hands like the two sides of a roof, then opens them. ‘I wanted you to be able to read both before choosing. Erin wanted something that would stand. Those aren't quite the same job.’"
        "Mae explained why she was unsure about the fold."
        :after #("try-fold")
        :pattern "ask ?thing why the fold worried her")
      (Beat "read-page" "read-page" page
        "You read across the crease. The first part ends with an apple leaving a branch. After that, the lines go two ways: water and a child reaching in, or grass and a child sitting down. The smudge touches the edge, not the words. Erin has drawn a small round apple at the top, with no arrow beside it."
        "You read the two endings on the recovered page."
        :after #("recover-page")
        :pattern "read both sides of ?thing")
      (Beat "erin-water" "erin-water" erin.id
        "‘I don't want the apple to be lost,’ Erin says. ‘I just want it to get somewhere different before somebody finds it.’ She makes the small plip sound again, much quieter this time. ‘The child can take it out. After that I don't know. Maybe the child has an even better place for it.’"
        "Erin explained what she likes about the water ending."
        :after #("hear-erin")
        :pattern "ask ?thing about the water")
      (Beat "mae-tree" "mae-tree" mae.id
        "Mae curls a finger as if it were a branch. ‘A child can notice a thing without carrying it away straight off,’ she says. ‘That's the part I wanted.’ Her voice warms. ‘I like Erin's child too. We both put one in, but mine sits down and hers reaches into the water.’"
        "Mae explained what she likes about the tree ending."
        :after #("hear-mae")
        :pattern "ask ?thing about the tree")
      (Beat "listen-pause" "listen-pause" erin.id
        "You ask for a pause between the two voices. Erin presses her lips together for a moment. Mae waits too, with a hand resting near the tray. A boot sounds on the paving farther along Lime Fold. ‘That makes a space for the next bit,’ Erin says at last. Mae agrees, and neither tries to fill it at once."
        "You made a quiet space between the offered endings."
        :after #("compare-endings")
        :pattern "make a listening pause with ?thing")
      )
    :rooms [street.id kite.id press.id apron.id]
    :closed [press.id apron.id]
    :cast {mae.id street.id erin.id street.id}
    :props {marker.id apron.id
            page tray
            tray street.id
            paving street.id
            rolling street.id
            resting street.id}
    :local {page (Entity "feature" "the story page" #("page" "story page")
                   "A page with two endings for an apple story.")
            tray (Entity "feature" "the story tray" #("tray" "story tray")
                   "A small tray beside the two ending boards.")
            paving (Entity "feature" "the paving patch" #("paving" "paving patch")
                     "A patch of paving beside the tray.")
            rolling (Entity "feature" "the rolling board" #("rolling board")
                      "A small board with the words rolling ending.")
            resting (Entity "feature" "the resting board" #("resting board")
                      "A small board with the words resting ending.")}
    :fixtures [marker.id page tray paving rolling resting]
    :open-holders {tray "on" paving "on" rolling "on" resting "on"}
    :aliases {mae.id #("mae")
              erin.id #("erin")
              marker.id #("marker" "wooden marker")}
    :answers {"where is the page" page-place
              "where is the marker" marker-place
              "what happened to the fold" fold-result
              "which ending is chosen" choice-state
              "who tells the ending" telling-state
              "what did mae agree about the marker" marker-agreement
              "what is on the page" page-reading}
    :village v))

(setv common
  #("suggest a fold to erin"
    "where is the page"
    "try the folded page with erin"
    "where is the page"
    "smooth page on the tray"
    "hear the rolling ending from erin"
    "hear the resting ending from mae"
    "find the parting with erin"
    "where is the marker"
    "ask mae for a way to choose"
    "borrow the marker from mae"))

(setv walkthroughs
  {"rolling-end"
   (+ common #("choose the rolling ending with erin"
               "set marker beside the rolling ending"
               "where is the marker"
               "invite the rolling story from erin"
               "hear the last rolling words from erin"))
   "resting-end"
   (+ common #("choose the resting ending with mae"
               "set marker beside the resting ending"
               "where is the marker"
               "invite the resting story from mae"
               "hear the last resting words from mae"))})

(setv optional-walkthroughs
  {"rolling-end"
   (+ common #("ask erin about the smudge"
               "ask mae why the fold worried her"
               "read both sides of page"
               "ask erin about the water"
               "ask mae about the tree"
               "make a listening pause with erin"
               "choose the rolling ending with erin"
               "which ending is chosen"
               "set marker beside the rolling ending"
               "which ending is chosen"
               "invite the rolling story from erin"
               "hear the last rolling words from erin"))
   "resting-end"
   (+ common #("ask erin about the smudge"
               "ask mae why the fold worried her"
               "read both sides of page"
               "ask erin about the water"
               "ask mae about the tree"
               "make a listening pause with erin"
               "choose the resting ending with mae"
               "which ending is chosen"
               "set marker beside the resting ending"
               "which ending is chosen"
               "invite the resting story from mae"
               "hear the last resting words from mae"))})
