"An early invitation and a sheet on Kite Rise."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ruler (v.fact "mae-cole-pocket-ruler")
      mae (v.fact "mae-cole")
      erin (v.fact "erin-cole")
      lee (v.fact "lee-bell")
      home (v.fact "birchfield-23-kite-rise")
      street (v.fact "kite-rise")
      road (v.fact "birch-walk")
      tray "early-sheet-tray"
      patch "early-sheet-patch"
      mat "early-sheet-mat"
      sheet "early-sheet-paper"
      arrow "early-sheet-arrow")

(assert (= (ruler.one "owner") mae.id))
(assert (and (= (ruler.attribute "base") "wood")
             (ruler.allowed? "shift" mae.id)
             (ruler.allowed? "lend" mae.id)))
(assert (= (get lee.fields "pronouns") "they"))
(assert (and (= (get mae.fields "pronouns") "she")
             (= (get erin.fields "pronouns") "she")
             (= (get home.fields "access") "family")
             (in mae.id (erin.targets "parent"))))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("mae-cole-pocket-ruler" "mae-cole" "erin-cole" "lee-bell"
                     "birchfield-23-kite-rise" "kite-rise" "birch-walk"))

(defn ruler-place [w]
  (at-item w ruler.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn arrow-place [w]
  (at-item w arrow))

(defn invitation-state [w]
  (cond
    (in "explain-invite" w.story)
      "Erin says she invited Lee to come early and help make the sign, not to wait for it."
    (in "welcome-lee" w.story)
      "Lee came early because Erin invited them. Erin has not yet explained what she meant by the invitation."
    True "Lee has arrived early with an invitation from Erin. You have not asked about it yet."))

(defn sheet-state [w]
  (cond
    (in "dusty-corner" w.story)
      "Lee saw dust on one corner after Mae moved the sheet to the patch. The corner is still dusty."
    (in "make-space" w.story)
      "Mae moved the sheet to the patch and set her ruler across it. Nobody has checked the corner yet."
    True "The sheet is on the tray. Mae has not moved it to the patch."))

(defn choice-state [w]
  (cond
    (in "choose-tray" w.story)
      "Lee chose to work at the tray."
    (in "choose-mat" w.story)
      "Lee chose to work on the clean mat."
    (in "offer-places" w.story)
      "Lee has heard both offers but has not chosen a place."
    True "Lee has not yet been offered the two places."))

(setv story-type
  (connected-story
    "Lee and the Dusty Corner"
    street.id
    "A sheet of paper jumps on a tray on Kite Rise. Lee Bell catches one corner just before it blows away. ‘Erin said to come early,’ they say. Erin Cole is beside the tray, and Mae Cole has her hand in her pocket. There is a clean mat nearby and a dusty patch beside the path. The three want to make a sign together, though they do not yet agree about when Lee's part begins."
    "Find out what Erin's invitation meant, then make room for Lee to help with the sign."
    {"tray-end" #("sign-on-tray" "The sign stays on the tray, with Lee's arrow on the paper.")
     "mat-end" #("sign-on-mat" "The sign stays on the clean mat, with Lee's arrow on the paper.")}
    #(
      (Beat "welcome-lee" "welcome-lee" lee.id
        "Lee keeps one finger on the paper and gives you a quick smile. ‘I was early on purpose. Erin said I could help.’ The sheet lifts again, and they catch it with the side of their hand. Erin has brought a tray for the sign; Mae is looking for a way to make room for Lee beside it."
        "Lee said they came early to help."
        :pattern "welcome ?thing to the sign")

      (Beat "make-space" "make-space" mae.id
        "Mae hears ‘come early’ and thinks Lee has come to wait until the sign is ready. ‘Here, you can have the tray while we start,’ she says. She moves the sheet onto the patch and lays her pocket ruler across it. The pale wood holds the paper down, but a little dust rises around the corner. Lee opens their mouth, then shuts it."
        "Mae got the wrong idea and moved the sheet and ruler."
        :after #("welcome-lee")
        :reveal #(#(sheet patch) #(ruler.id sheet))
        :pattern "ask ?thing to make space")

      (Beat "dusty-corner" "dusty-corner" lee.id
        "You crouch beside Lee. A gray line is now on the paper where the corner touched the patch. Lee points without lifting the ruler. ‘I thought I was going to help make it, not sit and watch it.’ The tray is empty now. Mae looks from the dust to Lee and waits for them to finish."
        "Lee noticed the dusty corner and spoke up."
        :after #("make-space")
        :pattern "notice the corner with ?thing")

      (Beat "explain-invite" "explain-invite" erin.id
        "Erin presses her lips together, then says, ‘I said come early so we could make it together. I didn't mean wait early.’ Mae gives a small laugh and then sees that Lee does not laugh. ‘Oh. I made you a place to wait,’ she says. ‘I'm sorry, Lee. What would you like to do?’"
        "Erin explained her invitation and Mae recognized her mistake."
        :after #("dusty-corner")
        :pattern "ask ?thing what early meant")

      (Beat "free-ruler" "free-ruler" mae.id
        "Mae lifts her ruler from the paper and keeps it in her hand. Its cream wood has a gray edge and a plain face. ‘I can use its length to compare things,’ she says. ‘There aren't any marks to read.’ The dusty corner is free, and Lee can see the whole sheet. Mae waits rather than moving it again."
        "Mae lifted her ruler and holds it."
        :after #("explain-invite")
        :reveal #(#(ruler.id mae.id))
        :pattern "ask ?thing to lift her ruler")

      (Beat "offer-places" "offer-places" lee.id
        "You point out two places for the sheet: the empty tray, or the clean mat on the paving. Lee tests the mat with a fingertip, then looks at the tray. ‘On the tray I can stand. On the mat I can get close to the whole page,’ they say. Erin offers to work either way. The sheet stays on the patch while Lee thinks."
        "Lee considered the tray and the mat."
        :after #("free-ruler")
        :pattern "offer the places to ?thing")

      (Beat "choose-tray" "choose-tray" lee.id
        "‘The tray, please,’ Lee says. ‘I'd like to stand, and Erin can stand across from me.’ Erin holds her hands on opposite sides of the tray to show Lee the space. Mae agrees to compare the arrow with her ruler once the paper is there. No one has lifted the sheet yet; the dusty corner is still on the patch."
        "Lee chose the tray without moving the sheet."
        :after #("offer-places") :group "sign-place"
        :pattern "choose the tray with ?thing")

      (Beat "move-to-tray" "move-to-tray" sheet
        "You lift the sheet by its clean edges and lay it on the tray. Lee steadies the other side while Erin keeps the tray from sliding. The dusty corner is still easy to see, but no more of the sheet rests on the patch. ‘I can reach from here,’ Lee says, standing opposite Erin. Mae holds her ruler ready."
        "The visitor moved the sheet onto the tray."
        :after #("choose-tray")
        :reveal #(#(sheet tray))
        :pattern "lift ?thing onto the tray")

      (Beat "measure-tray" "measure-tray" mae.id
        "Lee shows Mae a small paper arrow from their bag. Mae holds her ruler beside it, keeping the ruler in her own hand. The arrow is about as long as the ruler; its point will fit on the sheet without covering the words Erin wants to write. ‘That is enough measuring for me,’ Mae says. Lee grins at Erin."
        "Mae compared the arrow with her ruler at the tray."
        :after #("move-to-tray")
        :pattern "compare the arrow at the tray with ?thing")

      (Beat "arrow-tray" "arrow-tray" lee.id
        "Lee lays the paper arrow on the sheet, pointing across the tray. Erin puts a fingertip beside its tail and asks if the point should face the other way. Lee turns it toward the open path. ‘That way people can see where to come,’ they say. The arrow and the sheet remain on the tray; Mae keeps her ruler."
        "Lee placed the arrow on the sheet on the tray."
        :after #("measure-tray")
        :reveal #(#(arrow sheet))
        :pattern "set the tray arrow with ?thing")

      (Beat "tray-end" "tray-end" erin.id
        "Erin leans across the tray and traces the space for her words in the air, leaving the paper where Lee can reach it. ‘You do the arrow and I'll do the letters,’ she says. Lee nods. Mae looks at the dusty corner and says quietly, ‘The sign came with its own gray line, anyway.’"
        "Erin and Lee began their sign at the tray."
        :after #("arrow-tray")
        :pattern "finish the tray sign with ?thing")

      (Beat "choose-mat" "choose-mat" lee.id
        "‘The mat,’ Lee says. ‘I can sit and reach both ends, and Erin can sit beside me.’ Erin folds her legs for a moment to try the space and says it will do. Mae offers to compare the arrow with her ruler once the sheet is on the mat. The paper remains on the dusty patch while they talk."
        "Lee chose the mat without moving the sheet."
        :after #("offer-places") :group "sign-place"
        :pattern "choose the mat with ?thing")

      (Beat "move-to-mat" "move-to-mat" sheet
        "You lift the sheet by its clean edges and carry it the short way onto the mat. Lee holds one corner while Erin smooths the other. The gray line stays on the paper, but the clean mat leaves the rest of it clear. Lee sits beside Erin and stretches a hand across the sheet. Mae holds her ruler ready."
        "The visitor moved the sheet onto the clean mat."
        :after #("choose-mat")
        :reveal #(#(sheet mat))
        :pattern "lift ?thing onto the mat")

      (Beat "measure-mat" "measure-mat" mae.id
        "Lee brings a small paper arrow from their bag. Mae kneels beside the mat and holds her ruler next to the arrow, still keeping the ruler in her own hand. The two are about the same length. ‘It'll fit beside Erin's words,’ Lee says. Erin makes room with her hands, and Mae sits back on her heels."
        "Mae compared the arrow with her ruler at the mat."
        :after #("move-to-mat")
        :pattern "compare the arrow at the mat with ?thing")

      (Beat "arrow-mat" "arrow-mat" lee.id
        "Lee lays the paper arrow on the sheet and turns its point toward the open path. Erin sits close enough to see from the same side. ‘There,’ Lee says. ‘Now the people coming along can see it the way we do.’ The arrow and sheet stay on the mat. Mae rests her hand, still holding her ruler, on her knee."
        "Lee placed the arrow on the sheet on the mat."
        :after #("measure-mat")
        :reveal #(#(arrow sheet))
        :pattern "set the mat arrow with ?thing")

      (Beat "mat-end" "mat-end" erin.id
        "Erin settles beside Lee on the mat and points to the clear space next to the arrow. ‘You do the arrow and I'll do the letters,’ she says. Lee nods and holds the sheet flat. Mae looks down at the dusty corner and says quietly, ‘The sign came with its own gray line, anyway.’"
        "Erin and Lee began their sign on the mat."
        :after #("arrow-mat")
        :pattern "finish the mat sign with ?thing")

      (Beat "lee-early" "lee-early" lee.id
        "Lee remembers leaving plenty of time to get here. ‘I thought we might need to try the arrow more than once,’ they say. ‘I didn't want Erin to do it all before I arrived.’ They give Erin a sideways look. Erin says she might have started the letters, but she would have left the arrow for Lee."
        "Lee explained why they came early."
        :after #("offer-places")
        :pattern "ask ?thing why they came early")

      (Beat "erin-words" "erin-words" erin.id
        "Erin says she wants the sign to say ‘come in’ in letters big enough to see from the path. ‘I can make the round bits,’ she says, making a circle in the air. ‘Lee is good at arrows.’ She looks pleased at the thought of the two parts together and asks Lee not to make the point too small."
        "Erin described the words she wants on the sign."
        :after #("offer-places")
        :pattern "ask ?thing about the words")

      (Beat "mae-ruler" "mae-ruler" mae.id
        "Mae turns her ruler over in her hand. Both sides are plain, and the wood is light. ‘I brought it from home in my pocket,’ she says. ‘I can compare one length with another, even without numbers.’ She smiles at Lee. ‘I was rather too quick to use it as a weight instead of listening to you.’"
        "Mae described her ruler and its use."
        :after #("offer-places")
        :pattern "ask ?thing about her ruler")

      (Beat "lee-dust" "lee-dust" lee.id
        "Lee remembers the small cloud that rose when the paper touched the patch. ‘I saw the gray line before I saw Mae's ruler across it,’ they say. ‘I didn't want to pull the paper while it was under the ruler.’ Mae nods. ‘You were right to tell me. I could lift my own ruler for you.’"
        "Lee described what they saw on the patch."
        :after #("offer-places")
        :pattern "ask ?thing about the dust")

      (Beat "mae-listen" "mae-listen" mae.id
        "‘I heard the word early and made up the rest,’ Mae says. ‘I thought Lee needed somewhere to wait. I could have asked first.’ Erin says she could have said what the early visit was for. Lee makes a little arrow in the air with one finger. ‘I can say it too,’ they say. ‘I came to help.’"
        "Mae recalled how she got the invitation wrong."
        :after #("offer-places")
        :pattern "ask ?thing about listening")
    )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {mae.id street.id erin.id street.id lee.id street.id}
    :props {ruler.id mae.id tray street.id patch street.id mat street.id
            sheet tray arrow None}
    :local {
      tray (Entity "feature" "the tray" #("tray")
             "A small tray brought out for the sign, with room for a sheet of paper.")
      patch (Entity "feature" "the dusty patch" #("patch")
              "A dusty patch beside the paved path.")
      mat (Entity "feature" "the clean mat" #("mat")
            "A clean mat spread on the paving, with room beside it to sit.")
      sheet (Entity "feature" "the sheet" #("sheet" "paper")
              "A sheet of paper for Erin and Lee's sign.")
      arrow (Entity "feature" "the paper arrow" #("arrow")
              "A small paper arrow that Lee brought for the sign.")}
    :fixtures [ruler.id tray patch mat sheet arrow]
    :open-holders {tray "on" patch "on" mat "on" sheet "on"}
    :aliases {mae.id #("mae") erin.id #("erin") lee.id #("lee")
              ruler.id #("ruler")}
    :answers {"where is maes ruler" ruler-place
              "where is the sheet" sheet-place
              "where is the arrow" arrow-place
              "what did erin mean" invitation-state
              "what happened to the sheet" sheet-state
              "what did lee choose" choice-state}
    :village v))

(setv common #("welcome lee to the sign"
               "ask mae to make space"
               "notice the corner with lee"
               "ask erin what early meant"
               "ask mae to lift her ruler"
               "offer the places to lee")
      tray-route #("choose the tray with lee"
                   "lift sheet onto the tray"
                   "compare the arrow at the tray with mae"
                   "set the tray arrow with lee"
                   "finish the tray sign with erin")
      mat-route #("choose the mat with lee"
                  "lift sheet onto the mat"
                  "compare the arrow at the mat with mae"
                  "set the mat arrow with lee"
                  "finish the mat sign with erin")
      walkthroughs {"tray-end" (+ common tray-route)
                    "mat-end" (+ common mat-route)}
      optional-walkthroughs
        {"tray-end" (+ common
                       #("ask lee why they came early"
                         "ask erin about the words"
                         "ask mae about her ruler"
                         "ask lee about the dust"
                         "ask mae about listening"
                         "where is the sheet"
                         "go to birch walk"
                         "go to kite rise")
                       tray-route)
         "mat-end" (+ common
                      #("ask lee why they came early"
                        "ask erin about the words"
                        "ask mae about her ruler"
                        "ask lee about the dust"
                        "ask mae about listening"
                        "where is the sheet")
                      mat-route)})
