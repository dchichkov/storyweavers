"An unexpected welcome on Bell Green."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "lew-cope-rain-hat")
      lew (v.fact "lew-cope")
      june (v.fact "june-cope")
      selma (v.fact "selma-kaur")
      home (v.fact "coppermead-23-bell-green")
      street (v.fact "bell-green")
      banner "welcome-banner"
      crate "welcome-crate"
      board "welcome-board"
      patch "welcome-patch")

(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.one "owner") lew.id)
             (hat.allowed? "shift" lew.id)))
(assert (and (= (get lew.fields "pronouns") "he")
             (= (get june.fields "pronouns") "she")
             (= (get selma.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (street.attribute "access") "open")
             (= (home.one "street") street.id)))
(assert (in selma.id (june.targets "neighbor")))

(setv entry-room street.id
      anchor-facts #("lew-cope-rain-hat" "lew-cope" "june-cope"
                     "selma-kaur" "coppermead-23-bell-green" "bell-green"))

(defn banner-place [w]
  (at-item w banner))

(defn hat-place [w]
  (at-item w hat.id))

(defn lew-place [w]
  (if (in "arrival" w.story)
    "Lew is on Bell Green with June and Selma."
    "Lew hasn't come out of 23 Bell Green yet."))

(defn path-state [w]
  (cond
    (in "clear-path" w.story)
      "The banner is off the paving. The way along Bell Green is clear."
    (in "spread" w.story)
      "The banner lies across part of the paving. There is less room to pass."
    True
      "The paving is clear. June is holding the folded banner."))

(defn welcome-plan [w]
  (cond
    (in "board-choice" w.story)
      "The plan is to show the banner on the board at the gravel edge."
    (in "hand-choice" w.story)
      "The plan is to pass the folded banner to Lew before laying it on the crate."
    (in "compare" w.story)
      "Lew has heard both ideas. No one has chosen one yet."
    True
      "The welcome is still a surprise for Lew."))

(defn lettering-state [w]
  (cond
    (in "patch-tear" w.story)
      "The tear is mended with a patch, but the patch covers part of a letter."
    (in "raise-banner" w.story)
      "A corner has torn; the lettering can still be read."
    True
      "The broad letters on the banner have not torn."))

(defn surprise-state [w]
  (cond
    (in "compare" w.story)
      "Lew knows about the welcome. He hasn't seen the open banner yet."
    (in "arrival" w.story)
      "Lew has arrived, but the folded banner hasn't been shown to him."
    True
      "June and Selma are waiting for Lew to come outside."))

(setv story-type
  (connected-story
    "Lew's Welcome at the Gravel Edge"
    street.id
    "A paper corner snaps up in the breeze. Selma catches it against June's arm just before the folded banner can fly into the street. Across the paving, 23 Bell Green is quiet. Lew was due to come out a little while ago, and June wants to surprise him with a welcome after his first day back at school. Selma has brought a small board and a crate to the gravel edge. The public path must stay open."
    "Help June and Selma welcome Lew without leaving their banner across the path."
    {"board-end" #("welcome-on-board" "The banner with a patch stays on the board at the gravel edge.")
     "hand-end" #("welcome-on-crate" "Lew leaves the folded banner on the crate at the gravel edge.")}
    #(
      (Beat "catch" "catch-corner" selma.id
        "You hold the paper corner while Selma presses its fold against June's arm. The breeze rattles the sheet once more, then lets it settle. ‘I thought my letters were going to visit the whole street,’ Selma says, with a soft laugh. June keeps the banner in her hands. The board and crate stand on the gravel verge, away from the paving."
        "Selma and the visitor caught the corner."
        :pattern "catch the corner with ?thing")

      (Beat "spread" "spread-banner" june.id
        "June wants to see whether Selma's lettering can be read from the door. She lowers the folded banner onto the paving and opens it partway. ‘There, that's wide enough,’ she says. The paper makes a dry sound against the stones. From where she stands, she can see the letters, but the sheet now reaches into the space people use to walk along Bell Green."
        "June spread the banner partly across the path."
        :after #("catch") :reveal #(#(banner street.id))
        :pattern "spread the banner with ?thing")

      (Beat "notice-gap" "test-gap" june.id
        "You walk along the paving toward the open sheet. June follows your line with her eyes and steps aside to let you pass. Even with her out of the way, you have to turn sideways around the paper. ‘Oh,’ she says. ‘I was looking at the letters, not the path.’ Selma points to the crate on the gravel. ‘We can fold it there.’"
        "June noticed that the banner narrows the path."
        :after #("spread") :pattern "test the gap with ?thing")

      (Beat "clear-path" "clear-banner" june.id
        "You take one end and June takes the other. Together you fold the paper along its old crease and lift it onto the crate at the gravel edge. The paving is open again. June smooths a corner with her palm. ‘I wanted Lew to see it at once,’ she says, ‘but I didn't mean to make everyone else walk around it.’"
        "The folded banner is on the crate, clear of the path."
        :after #("notice-gap") :reveal #(#(banner crate))
        :pattern "clear the paving with ?thing")

      (Beat "wait" "listen-for-lew" selma.id
        "Selma listens toward the house. A clock sounds softly through a window, but there are no steps at the door. ‘He said he'd come out after finding his hat,’ she says. ‘Perhaps the hat has found a better place to hide.’ June smiles, though she keeps looking toward the house. The folded paper stays on the crate while they wait."
        "Lew is later than June and Selma expected."
        :after #("clear-path") :pattern "listen for lew with ?thing")

      (Beat "arrival" "greet-arrival" june.id
        "At last the door opens and Lew comes down the front path, without his hat. He stops when he sees all three of you. ‘Why are you standing there so quietly?’ he asks. June nearly laughs. ‘We thought you were bringing your hat.’ Lew pats his head as if to check. The banner is still folded, with its lettering hidden."
        "Lew came outside without his hat."
        :after #("wait") :reveal #(#(lew.id street.id))
        :pattern "greet the arrival with ?thing")

      (Beat "hat-fetch" "ask-hat" lew.id
        "‘I went in for it and then heard you talking,’ Lew says. He goes back inside, finds his small tan nylon cap on its hook, and returns with it in his hand. He gives the round edge a quick rub. ‘It was exactly where I left it. I was the one in the wrong place.’ He keeps his own hat."
        "Lew fetched and holds his rain hat."
        :after #("arrival") :reveal #(#(hat.id lew.id))
        :pattern "ask ?thing to fetch his hat")

      (Beat "compare" "compare-welcome" lew.id
        "June tells Lew that the folded paper is a welcome for his return to school. ‘You came out later than we thought, so our big surprise has had time to go wrong once,’ she says. Lew grins. Selma offers to open it on the board or pass it to him folded. He wants to see her letters, and leaves the choice to you."
        "Lew learned about the welcome and heard two ways to show it."
        :after #("hat-fetch") :pattern "compare the welcome with ?thing")

      (Beat "board-choice" "choose-board" selma.id
        "You choose the board. Selma looks pleased. ‘I made the letters big enough to see from here,’ she says. Lew steps onto the gravel beside her, with his hat still in his hand. The folded banner remains on the crate for now. June holds the board steady and leaves the paving clear for anyone who wants to pass."
        "The board was chosen; the banner remains on the crate."
        :after #("compare") :group "welcome-choice"
        :pattern "choose the board with ?thing")

      (Beat "raise-banner" "raise-banner" selma.id
        "You and Selma lift the banner from the crate and open it against the board. A breeze catches one corner. Before you can bring it back, the paper catches on the board's rough edge and tears beside a letter. ‘Oh, my nice straight line,’ Selma says. The banner is on the board, and the welcome is readable, but the tear is real."
        "The banner is on the board with a torn corner."
        :after #("board-choice") :reveal #(#(banner board))
        :pattern "raise the banner with ?thing")

      (Beat "patch-tear" "patch-banner" selma.id
        "Selma takes a small paper patch from her pocket. You hold the torn edges together while she presses the patch over them. It keeps the corner from opening farther, but it also covers part of one letter. Lew leans close. ‘I can still read it,’ he says. Selma tilts her head at the covered stroke, then gives him a quick smile."
        "The patch covers the tear and part of a letter."
        :after #("raise-banner") :reveal #(#(patch banner))
        :pattern "patch the corner with ?thing")

      (Beat "board-reading" "read-board" lew.id
        "Lew reads the welcome aloud, stopping at the covered letter. ‘That might say welcome, or it might say something very odd about a comb.’ Selma laughs. June reads the word with him, and he gives the paper a careful look without pulling at the patch. The board holds the banner at the gravel edge; the paving beside it is open."
        "Lew read the welcome with a patch on the board."
        :after #("patch-tear") :pattern "read the board with ?thing")

      (Beat "board-end" "finish-board" june.id
        "June stands with Lew and Selma beside the board. Lew lifts his hat in a small bow to the paper, then puts it back in his hand. ‘I like that you made it for me,’ he says. Selma touches the board below the banner, not the torn corner. The welcome with a patch stays there, with part of its lettering covered."
        "The welcome with a patch remains on the board."
        :after #("board-reading") :pattern "finish by the board with ?thing")

      (Beat "hand-choice" "choose-folded" selma.id
        "You choose to pass the banner to Lew folded. ‘A private view first,’ Selma says, and gives him a warm look. Lew holds his hat against his side to leave a hand free. The banner is still on the crate; nobody has passed it yet. June moves beside the gravel edge so there is room for Selma to reach it."
        "The folded handoff was chosen; the banner remains on the crate."
        :after #("compare") :group "welcome-choice"
        :pattern "choose the folded welcome with ?thing")

      (Beat "folded-lift" "lift-folded" selma.id
        "You lift the folded banner from the crate and give it to Selma. She holds it against her coat, with the painted side tucked inside. ‘The letters took me all afternoon,’ she tells Lew. ‘I kept making the last one too large.’ He holds out his free hand, but waits for her to offer the paper. The crate is empty."
        "Selma holds the folded banner."
        :after #("hand-choice") :reveal #(#(banner selma.id))
        :pattern "lift the folded banner with ?thing")

      (Beat "pass-banner" "pass-banner" selma.id
        "Selma passes the folded banner into Lew's free hand. He sets his hat against his side and opens just enough paper to see the first word. ‘You made this for me?’ he asks. June nods, and Selma tells him to look at the last letter before he decides whether she can spell. He keeps hold of the banner."
        "Lew holds the folded banner."
        :after #("folded-lift") :reveal #(#(banner lew.id))
        :pattern "pass the welcome with ?thing")

      (Beat "rest-banner" "rest-banner" lew.id
        "Lew reads the letters, then folds the paper along its crease again. ‘I want to keep this flat,’ he says. With your help he lays it on the crate at the gravel edge. His hat stays in his other hand. Selma shows him where her last letter began too large, and he says it looks just the right size to him."
        "Lew laid the folded banner on the crate."
        :after #("pass-banner") :reveal #(#(banner crate))
        :pattern "rest the welcome with ?thing")

      (Beat "hand-end" "finish-folded" lew.id
        "Lew puts his arms around June for a moment, then thanks Selma for the welcome. ‘I thought everyone would be busy,’ he says. ‘We were,’ June replies, looking at the folded paper, ‘but not too busy for this.’ The banner stays on the crate for Lew to take later. Its letters are inside the fold, and the path beside the gravel is clear."
        "The folded welcome remains on the crate."
        :after #("rest-banner") :pattern "finish beside the crate with ?thing")

      (Beat "june-wish" "ask-june-wish" june.id
        "June says Lew's first day back at school mattered to him, though he didn't want a lot of attention at the door. ‘I thought a welcome he could read might be easier than a crowd,’ she says quietly. She glances at Selma. ‘Of course, I hadn't counted on Selma making the letters quite so big.’ Selma answers, ‘That was the best part.’"
        "June explained why she wanted a welcome."
        :after #("catch") :pattern "ask ?thing why the welcome matters")

      (Beat "selma-letters" "ask-selma-letters" selma.id
        "Selma describes making the banner at home. She drew each letter in pencil first, then painted over the lines. ‘The last one was too big, so I made the others bigger as well,’ she says. ‘That is one way to make a mistake match.’ She holds her hands apart to show you the width, and June laughs at the size."
        "Selma described making the letters."
        :after #("catch") :pattern "ask ?thing about making the letters")

      (Beat "june-path" "ask-june-path" june.id
        "‘I could see the welcome clearly from the door,’ June says. ‘That was all I was looking for when I opened it on the paving.’ She remembers you turning sideways to get past. ‘You showed me something I hadn't seen from where I stood.’ She points toward the gravel edge. ‘There is room there for us and our things.’"
        "June described what she missed when she spread the banner."
        :after #("notice-gap") :pattern "ask ?thing what she missed")

      (Beat "lew-late" "ask-lew-late" lew.id
        "Lew explains that he had gone indoors for his rain hat, then heard voices outside and came straight out to see who was there. ‘I knew I was meant to meet June, but I didn't know about Selma or the banner,’ he says. ‘I must have made you wait.’ Selma tells him the paper gave them plenty to do."
        "Lew explained why he came out late and without his hat."
        :after #("arrival") :pattern "ask ?thing why he was late")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {june.id street.id selma.id street.id lew.id home.id}
    :props {hat.id home.id banner june.id crate street.id board street.id patch None}
    :local {banner (Entity "feature" "the welcome banner" #("banner")
                      "A paper banner with broad painted letters.")
            crate (Entity "feature" "the small crate" #("crate")
                     "A small crate at the gravel edge of Bell Green.")
            board (Entity "feature" "the welcome board" #("board")
                     "A board standing at the gravel edge of Bell Green.")
            patch (Entity "feature" "the paper patch" #("patch")
                     "A small paper patch.")}
    :fixtures [hat.id banner crate board patch]
    :open-holders {crate "on" board "on" banner "on"}
    :aliases {june.id #("june") selma.id #("selma") lew.id #("lew")
              hat.id #("hat" "rain hat")}
    :answers {"where is the banner" banner-place
              "where is lews hat" hat-place
              "where is lew" lew-place
              "is the path clear" path-state
              "what is the welcome plan" welcome-plan
              "what happened to the lettering" lettering-state
              "does lew know about the welcome" surprise-state}
    :village v))

(setv common
  #("catch the corner with selma"
    "where is the banner"
    "is the path clear"
    "spread the banner with june"
    "where is the banner"
    "is the path clear"
    "test the gap with june"
    "clear the paving with june"
    "where is the banner"
    "is the path clear"
    "listen for lew with selma"
    "where is lew"
    "greet the arrival with june"
    "where is lew"
    "where is lews hat"
    "ask lew to fetch his hat"
    "where is lews hat"
    "does lew know about the welcome"
    "compare the welcome with lew"
    "does lew know about the welcome"))

(setv board-route
  #("what is the welcome plan"
    "where is the banner"
    "choose the board with selma"
    "what is the welcome plan"
    "where is the banner"
    "what happened to the lettering"
    "raise the banner with selma"
    "where is the banner"
    "what happened to the lettering"
    "patch the corner with selma"
    "what happened to the lettering"
    "read the board with lew"
    "finish by the board with june"))

(setv hand-route
  #("what is the welcome plan"
    "where is the banner"
    "choose the folded welcome with selma"
    "what is the welcome plan"
    "where is the banner"
    "lift the folded banner with selma"
    "where is the banner"
    "pass the welcome with selma"
    "where is the banner"
    "rest the welcome with lew"
    "where is the banner"
    "finish beside the crate with lew"))

(setv walkthroughs
  {"board-end" (+ common board-route)
   "hand-end" (+ common hand-route)})

(setv optional-common
  #("catch the corner with selma"
    "ask june why the welcome matters"
    "ask selma about making the letters"
    "where is the banner"
    "is the path clear"
    "spread the banner with june"
    "where is the banner"
    "test the gap with june"
    "ask june what she missed"
    "clear the paving with june"
    "where is the banner"
    "is the path clear"
    "listen for lew with selma"
    "where is lew"
    "greet the arrival with june"
    "where is lew"
    "ask lew why he was late"
    "where is lews hat"
    "ask lew to fetch his hat"
    "where is lews hat"
    "compare the welcome with lew"))

(setv optional-walkthroughs
  {"board-end" (+ optional-common board-route)
   "hand-end" (+ optional-common hand-route)})
