(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "fernwick-school-annex-paper-table-place-marker")
      annex (v.fact "fernwick-school-annex")
      table (v.fact "fernwick-school-annex-paper-table")
      road (v.fact "fern-road")
      hill (v.fact "bracken-hill")
      hal (v.fact "hal-amin")
      mara (v.fact "mara-gill")
      joan (v.fact "joan-fox"))

(assert (and (= (marker.one "owner") annex.id)
             (= (marker.one "kept-at") table.id)))
(assert (and (= (marker.attribute "base") "clay")
             (= (marker.attribute "mark") "none")
             (marker.allowed? "shift" hal.id)))
(assert (and (= (get table.fields "access") "staff")
             (= (get table.fields "setting") "inside")
             (= (get annex.fields "access") "staff")))
(assert (and (= (road.attribute "access") "open")
             (in hill.id (road.targets "joins"))))
(assert (and (= (get hal.fields "pronouns") "he")
             (= (get mara.fields "pronouns") "she")
             (= (get joan.fields "pronouns") "she")))

(setv entry-room road.id
      anchor-facts #("fernwick-school-annex-paper-table-place-marker"
                     "fernwick-school-annex"
                     "fernwick-school-annex-paper-table"
                     "fern-road"
                     "bracken-hill"
                     "hal-amin"
                     "mara-gill"
                     "joan-fox")
      stool "early-place-stool"
      board "early-place-board"
      tray "early-place-tray"
      invitation "early-place-invitation"
      paper "early-place-paper")

(defn marker-place [w]
  (at-item w marker.id))

(defn invitation-place [w]
  (at-item w invitation))

(defn paper-place [w]
  (at-item w paper))

(defn invitation-meaning [w]
  (cond
    (in "explain-invitation" w.story)
    "Mara meant Joan to help begin. Joan had understood the invitation as a request to save a place for people arriving later."
    (in "hear-joan" w.story)
    "Joan understood the invitation as a request to save a place. Mara has not yet explained what she meant."
    True
    "The invitation says to come early and hold a place. Joan is trying to do just that."))

(defn joan-plan [w]
  (cond
    (in "shared-end" w.story)
    "Joan has started a paper shape with the visitor at the tray."
    (in "welcome-end" w.story)
    "Joan has made a welcome with the visitor for the people still to come."
    (in "choose-shared" w.story)
    "Joan has chosen to start a paper shape with the visitor."
    (in "choose-welcome" w.story)
    "Joan has chosen to make a welcome for the people still to come."
    (in "hear-joan" w.story)
    "Joan wants to take part, not only keep a place for someone else."
    True
    "Joan is trying to hold a place, as she understood the invitation."))

(defn paper-state [w]
  (cond
    (in "fold-together" w.story)
    "The work sheet has a fold made by Joan and the visitor."
    (in "stand-welcome" w.story)
    "The work sheet has a welcome on it and stands on the stool."
    (in "write-welcome" w.story)
    "The visitor has written a welcome on the work sheet, but it has not been stood up yet."
    True
    "The work sheet is plain and ready to use."))

(defn marker-plan [w]
  (cond
    (in "return-marker" w.story)
    "Hal has returned the marker to the Paper Table."
    (in "move-marker" w.story)
    "Hal has moved the marker to the tray for the shared paper work."
    (in "fetch-marker" w.story)
    "Hal brought the marker outside and set it on the board."
    (in "ask-marker" w.story)
    "Hal has agreed to bring the marker out; it is still inside."
    True
    "The marker is kept at the Paper Table inside the annex."))

(setv story-type
  (connected-story
    "Joan's Place Before the Others"
    road.id
    "Joan is trying to hold an invitation against a low stool when a puff of air lifts one corner. ‘Wait, wait,’ she says, reaching after it. Mara stands by a board and a tray outside the school annex; Hal is beside her. A second sheet of paper lies on the board. Joan arrived early, but she has been standing apart, saving a place for people who have not come yet."
    "Help Joan find a way to take part before the others arrive."
    {"shared-end" #("a-shared-start" "Joan and the visitor have begun a paper shape together outside.")
     "welcome-end" #("a-visible-welcome" "Joan's welcome stands outside, and Hal has returned the marker inside.")}
    #(
      (Beat "catch-invitation" "catch-invitation" joan.id
        "You catch the lifting corner before the invitation can reach the road. Joan lets go, and you lay the sheet flat on the board beside the clean paper. ‘Thank you,’ she says, still holding one hand out as if the sheet might fly again. The stool is clear. Mara comes nearer, her glasses bright in the soft light."
        "The visitor caught the invitation and placed it on the board."
        :reveal #(#(invitation board))
        :pattern "catch the invitation with ?thing")

      (Beat "hear-joan" "hear-joan" joan.id
        "Joan points to the words on the invitation: ‘Come early and hold a place.’ ‘I thought that meant I should keep everyone back until the others came,’ she says. One person had already turned away when she said the place was being held. Joan's voice drops. ‘I wanted to join in too. I didn't know whether I could.’"
        "Joan explained how she understood the invitation."
        :after #("catch-invitation")
        :pattern "hear what happened from ?thing")

      (Beat "explain-invitation" "explain-invitation" mara.id
        "Mara reads the invitation and presses her lips together. ‘Oh, Joan. I meant come and help me begin, and leave room for the others. I didn't mean stand here by yourself.’ Joan looks from Mara to the empty space beside the board. ‘That isn't what I heard,’ she says. ‘No,’ Mara answers. ‘I can see that now.’"
        "Mara explained what she intended."
        :after #("hear-joan")
        :pattern "show the wording to ?thing")

      (Beat "ask-marker" "ask-marker" hal.id
        "Hal looks toward the annex. ‘There's a place marker at the Paper Table,’ he says softly. ‘I can bring it out. It might help us show where the work is, though it won't tell anyone who may join.’ He is willing to shift it himself. Joan smiles at the thought of a place that is for her as well."
        "Hal offered to bring the marker outside."
        :after #("explain-invitation")
        :pattern "ask ?thing for the place marker")

      (Beat "fetch-marker" "fetch-marker" hal.id
        "Hal goes inside and returns with the marker from its high shelf. He sets it on the board beside the papers. The clay oval is gray and plain on both sides; its round edge feels smooth when you touch it. ‘No name,’ Joan says. Hal nods. ‘It marks a place. It doesn't reserve the place for anyone.’"
        "Hal brought the marker from the Paper Table to the board."
        :after #("ask-marker")
        :reveal #(#(marker.id board))
        :pattern "invite ?thing to bring the marker")

      (Beat "test-marker" "test-marker" marker.id
        "You turn the oval over where it lies. Both faces are plain. The light clay piece makes a small sound against the board, and Joan leans close to see. ‘I was looking for a word,’ she says. ‘There isn't one.’ Mara taps the invitation instead. ‘Then the words we use will have to do the talking.’"
        "The visitor found both faces of the marker plain."
        :after #("fetch-marker")
        :pattern "turn over ?thing")

      (Beat "offer-ways" "offer-ways" joan.id
        "You ask Joan what she would like to do now. She studies the clean paper, then the empty stool. ‘We could start folding together,’ she says. ‘Or make something that says the others can come straight in when they arrive.’ Hal can use the tray for the marker if you fold, or return it inside if you make the welcome."
        "Joan considered a shared start and a welcome."
        :after #("test-marker")
        :pattern "find a way forward with ?thing")

      (Beat "choose-shared" "choose-shared" joan.id
        "‘Let's start together,’ Joan says. She puts her hands beside yours, leaving the paper where it is. ‘I don't mind if the others see that we've begun. They can add something when they come.’ Mara draws up beside the board, interested in the first fold. Hal waits for a clear space on the tray before moving anything."
        "Joan chose to begin a shared paper shape."
        :after #("offer-ways")
        :group "early-place-choice"
        :pattern "choose a shared start with ?thing")

      (Beat "move-marker" "move-marker" hal.id
        "At your suggestion, Hal lifts the marker from the board and sets it at one end of the tray. Its gray edge leaves plenty of space for the paper. ‘There,’ he says. ‘A place for the work, not a place held against anyone.’ Joan gives the tray a little tap. The marker stays where Hal placed it."
        "Hal moved the marker from the board to the tray."
        :after #("choose-shared")
        :reveal #(#(marker.id tray))
        :pattern "ask ?thing to set the marker on the tray")

      (Beat "arrange-paper" "arrange-paper" joan.id
        "You lift the clean sheet from the board and lay it on the tray beside the marker. Joan holds one edge while you line up the other. The paper is bigger than she expected; a corner hangs over until you turn it. ‘I nearly folded the tray into it,’ she says, and Mara laughs. The sheet is still flat."
        "The visitor moved the work sheet to the tray."
        :after #("move-marker")
        :reveal #(#(paper tray))
        :pattern "arrange the paper beside ?thing")

      (Beat "fold-together" "fold-together" joan.id
        "You bring two corners together, and Joan runs a finger along the fold. The first try leaves the edges uneven. ‘That's mine,’ she says, then opens it and tries again with you holding the corners. This time the crease runs straight. The folded sheet rests beside the marker, with room for another pair of hands at the tray."
        "Joan and the visitor folded the work sheet together."
        :after #("arrange-paper")
        :pattern "fold the first shape with ?thing")

      (Beat "shared-end" "shared-end" mara.id
        "Mara looks at the fold. ‘I'll leave the next bit to the people who come,’ she says. Joan keeps her hand near the paper without covering it. ‘And I'll ask them to join us, not tell them to wait.’ Hal points out the open end of the tray. The gray marker and the folded sheet remain side by side."
        "Joan and the visitor began a shared shape."
        :after #("fold-together")
        :pattern "show the shared start to ?thing")

      (Beat "choose-welcome" "choose-welcome" joan.id
        "‘A welcome first,’ Joan says. ‘Then nobody has to guess what holding a place means.’ She points at the clean paper but doesn't pick it up. Mara offers a pencil for the words, and Hal says he can put the marker back at its shelf. Joan wants the message where someone coming along the road can see it."
        "Joan chose to make a welcome."
        :after #("offer-ways")
        :group "early-place-choice"
        :pattern "choose a written welcome with ?thing")

      (Beat "return-marker" "return-marker" hal.id
        "Hal picks up the marker from the board. ‘I'll take this back before we start with the pencil,’ he says. He carries it inside to its shelf at the Paper Table, then comes out again with empty hands. The board has more room now. Joan sets her finger beside the clean sheet, thinking about what it should say."
        "Hal returned the marker to the Paper Table."
        :after #("choose-welcome")
        :reveal #(#(marker.id table.id))
        :pattern "ask ?thing to return the marker")

      (Beat "write-welcome" "write-welcome" mara.id
        "Mara lends you her pencil. With Joan beside you, you write ‘Come and join us’ on the clean sheet. Joan reads it aloud, then asks for a little space beneath the words. ‘Someone might want to add their name,’ she says. You leave the space clear and give Mara back her pencil. The sheet remains on the board."
        "The visitor wrote a welcome on the work sheet."
        :after #("return-marker")
        :pattern "write the welcome with ?thing")

      (Beat "stand-welcome" "stand-welcome" joan.id
        "You fold the bottom of the welcome so that it can stand, and Joan carries it from the board to the stool. She sets it facing along the road. The first fold slips flat; together you press it again until it holds. Now the words can be read from the path, and there is still space beneath them."
        "Joan placed the standing welcome on the stool."
        :after #("write-welcome")
        :reveal #(#(paper stool))
        :pattern "stand the welcome with ?thing")

      (Beat "welcome-end" "welcome-end" hal.id
        "Hal comes around to read the welcome from the road. ‘I know what to do when I get here,’ he says, and steps toward Joan. She laughs and makes room beside the stool. Mara keeps the pencil ready for anyone who wants to add a name. The welcome stands outside; the gray marker is back inside."
        "Joan's welcome stands where people can read it."
        :after #("stand-welcome")
        :pattern "read the welcome with ?thing")

      (Beat "phrase-detail" "phrase-detail" mara.id
        "Mara points at her words on the invitation. ‘Hold a place sounded friendly when I wrote it. I was thinking of leaving room at the board.’ She shakes her head. ‘Joan heard that the place was for someone else. I should have said she was invited to start with me.’ She leaves the sheet for Joan to read again."
        "Mara considered the words she wrote."
        :after #("explain-invitation")
        :pattern "talk about the wording with ?thing")

      (Beat "arrival-detail" "arrival-detail" joan.id
        "‘I came early because I like a little time before a crowd,’ Joan says. ‘I don't need everyone to wait for me. I just like knowing where I can stand and what I can do.’ She smiles at Mara. ‘You can ask me to begin next time. I might even have an idea before you do.’"
        "Joan explained why she came early."
        :after #("hear-joan")
        :pattern "ask ?thing about arriving early")

      (Beat "marker-detail" "marker-detail" hal.id
        "Hal describes the marker he brought out: a light gray clay oval with a plain face and back. ‘It was made to mark a place, not to say whose place it is,’ he says. ‘I can shift it, but I wouldn't want anyone to have to guess at the invitation from a piece of clay.’"
        "Hal explained what the marker can show."
        :after #("fetch-marker")
        :pattern "ask ?thing what the marker shows")

      (Beat "space-detail" "space-detail" mara.id
        "Mara looks at the board and the stool. ‘There's room for more than one sort of start,’ she says. ‘A fold can wait for another pair of hands, and a written welcome can leave room for another name.’ Joan likes the sound of both. ‘As long as I get to do something,’ she says."
        "Mara described two ways to leave room for others."
        :after #("offer-ways")
        :pattern "ask ?thing about leaving room")
      )
    :rooms [road.id hill.id annex.id table.id]
    :closed [annex.id table.id]
    :cast {hal.id road.id mara.id road.id joan.id road.id}
    :props {marker.id table.id
            stool road.id
            board road.id
            tray road.id
            invitation stool
            paper board}
    :local {stool (Entity "feature" "the low stool" #("stool")
                    "A low stool beside the board.")
            board (Entity "feature" "the wide board" #("board")
                    "A wide board with space for paper.")
            tray (Entity "feature" "the paper tray" #("tray")
                   "A shallow tray with room for paper and the small marker.")
            invitation (Entity "item" "Joan's invitation" #("invitation")
                         "The invitation says, ‘Come early and hold a place.’")
            paper (Entity "item" "the work sheet" #("work sheet" "paper")
                    "A sheet of paper for the work outside.")}
    :fixtures [marker.id stool board tray invitation paper]
    :open-holders {stool "on" board "on" tray "on"}
    :aliases {hal.id #("hal")
              mara.id #("mara")
              joan.id #("joan")
              marker.id #("marker" "place marker")}
    :answers {"where is the marker" marker-place
              "where is the invitation" invitation-place
              "where is the work sheet" paper-place
              "what did the invitation mean" invitation-meaning
              "what does joan want to do" joan-plan
              "what is on the work sheet" paper-state
              "what has hal done with the marker" marker-plan}
    :village v))

(setv common
  #("catch the invitation with joan"
    "hear what happened from joan"
    "show the wording to mara"
    "ask hal for the place marker"
    "invite hal to bring the marker"
    "turn over marker"
    "find a way forward with joan"))

(setv shared-route
  #("choose a shared start with joan"
    "ask hal to set the marker on the tray"
    "arrange the paper beside joan"
    "fold the first shape with joan"
    "show the shared start to mara"))

(setv welcome-route
  #("choose a written welcome with joan"
    "ask hal to return the marker"
    "write the welcome with mara"
    "stand the welcome with joan"
    "read the welcome with hal"))

(setv walkthroughs
  {"shared-end" (+ common shared-route)
   "welcome-end" (+ common welcome-route)})

(setv optional-walkthroughs
  {"shared-end"
   (+ common
      #("talk about the wording with mara"
        "ask joan about arriving early"
        "ask hal what the marker shows"
        "ask mara about leaving room")
      shared-route)
   "welcome-end"
   (+ common
      #("talk about the wording with mara"
        "ask joan about arriving early"
        "ask hal what the marker shows"
        "ask mara about leaving room")
      welcome-route)})
