"A satchel changes the place for a pet's next try."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "rami-saab-satchel")
      rami (v.fact "rami-saab")
      beni (v.fact "beni-saab")
      nettle (v.fact "kingfisher-nettle")
      home (v.fact "kingfisher-21-kingfisher-way")
      street (v.fact "kingfisher-way")
      road (v.fact "leat-road")
      patch "satchel-try-dry-patch"
      mat "satchel-try-cloth-mat")

(assert (and (= (satchel.one "owner") rami.id)
             (satchel.allowed? "shift" rami.id)))
(assert (= (get rami.fields "pronouns") "he"))
(assert (in nettle.id (beni.targets "pets")))
(assert (= (get home.fields "access") "family"))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("rami-saab-satchel" "rami-saab" "beni-saab"
                     "kingfisher-nettle" "kingfisher-21-kingfisher-way"
                     "kingfisher-way" "leat-road"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn nettle-place [w]
  (at-item w nettle.id))

(defn nettle-choice [w]
  (if (in "first-try" w.story)
    "On the first try, Nettle chose to sit beside the satchel rather than go to the mat. That was the choice you saw then."
    "Nettle hasn't made the first choice yet."))

(defn next-try [w]
  (cond
    (in "mat-try" w.story)
      "Beni called Nettle toward the open street. Nettle went there; the satchel remains on the mat."
    (in "hand-try" w.story)
      "Beni invited Nettle to the mat while Rami held the satchel. Nettle went to the mat."
    (in "mat-invite" w.story)
      "Beni is ready to call Nettle toward the open street, with the satchel on the mat."
    (in "hand-invite" w.story)
      "Beni is ready to invite Nettle to the mat, with the satchel in Rami's hand."
    (in "choose-mat" w.story)
      "They chose to move the satchel onto the mat before the next call."
    (in "choose-hand" w.story)
      "They chose to have Rami hold the satchel before the next call."
    (in "compare" w.story)
      "Rami and Beni are thinking about the mat and Rami's hand; they haven't chosen."
    True
      "They haven't prepared the next try yet."))

(defn satchel-owner [w]
  "The satchel belongs to Rami. He can shift it himself; he hasn't lent it to the visitor.")

(setv story-type
  (connected-story
    "The Satchel Gets a Seat"
    street.id
    "Nettle sits down beside Rami's brown satchel before anyone has put it down. Rami catches the swinging bag against his leg and laughs. Beni has brought a cloth mat outside for a little practice, but Nettle is watching the satchel instead. The three of you are on Kingfisher Way, with room to stop and think."
    "Help Rami and Beni change their preparation, then watch what Nettle chooses on the next try."
    {"mat-end" #("satchel-on-mat" "The satchel stays on the mat while Nettle rests on the street.")
     "hand-end" #("satchel-in-hand" "Rami holds his satchel while Nettle rests on the mat.")}
    #(
      (Beat "notice" "notice-satchel" rami.id
        "Rami holds the small brown satchel by its firm grip. Nettle is sitting close to his boots, looking up at it. ‘I only brought it out because I'm going on afterward,’ he says softly. ‘I didn't think it would be part of this.’ Beni looks from Nettle to the mat and gives a short laugh."
        "Rami brought his satchel outside and noticed Nettle watching it."
        :pattern "notice ?thing and the satchel")

      (Beat "hear-plan" "hear-plan" beni.id
        "Beni points to the cloth mat on the pavement. ‘I thought I'd invite Nettle over there, then wait and see,’ he says. He wants to make room for a quiet little practice before he goes on with his day. Rami wants his satchel ready to carry. Neither person has moved it yet."
        "Beni explained his first plan."
        :after #("notice")
        :pattern "hear the plan from ?thing")

      (Beat "set-satchel" "set-satchel" rami.id
        "At your suggestion, Rami sets his own satchel on a dry patch beside the mat. Its gray trim catches the soft light; the cloth has a faint smell of wood. ‘There,’ he says. ‘Now my hand is free.’ Beni smiles at the clear mat. Nettle watches Rami's hand come away from the bag."
        "Rami put his satchel on the dry patch."
        :after #("hear-plan")
        :reveal #(#(satchel.id patch))
        :pattern "suggest a resting place to ?thing")

      (Beat "first-try" "first-try" beni.id
        "Beni calls Nettle toward the mat. Instead, Nettle walks to the dry patch and sits beside the satchel, close enough to touch its round edge. Beni had expected the empty mat to be the interesting place. ‘Oh,’ he says. Rami covers his smile. The mat remains empty, and the satchel stays where he put it."
        "Nettle chose the patch beside the satchel on the first try."
        :after #("set-satchel")
        :reveal #(#(nettle.id patch))
        :pattern "watch the first invitation with ?thing")

      (Beat "compare" "compare-plans" rami.id
        "‘I thought putting it down would help,’ Rami says. ‘Perhaps I made a better seat for Nettle instead.’ He wants to try again without asking anyone else to take his bag. Beni points to the mat, then to Rami's free hand. You can help them choose where the satchel goes before the next invitation."
        "Rami and Beni considered two places for the next try."
        :after #("first-try")
        :pattern "compare the next places with ?thing")

      (Beat "choose-mat" "choose-mat" rami.id
        "You suggest the mat. Rami looks at its flat cloth surface and nods. ‘I can put my satchel there, and Beni can invite Nettle somewhere else.’ Beni likes having a different place to call toward. For now the satchel is still on the dry patch beside Nettle; Rami hasn't moved it yet."
        "They chose the mat for the satchel."
        :after #("compare") :group "satchel-place-choice"
        :pattern "choose the mat with ?thing")

      (Beat "move-to-mat" "move-to-mat" rami.id
        "Rami bends, takes his satchel by its grip and sets it on the cloth mat. He leaves the dry patch clear of the bag. Nettle stays on the patch, watching the movement. ‘That was my job,’ Rami says, straightening up. Beni waits to call until Rami has taken his hand away."
        "Rami moved his satchel from the patch to the mat."
        :after #("choose-mat")
        :reveal #(#(satchel.id mat))
        :pattern "ask ?thing to move the satchel to the mat")

      (Beat "mat-invite" "prepare-street" beni.id
        "You point out the open part of the pavement. Beni turns toward it and decides to call Nettle there rather than toward the mat. ‘A different place, and a different place for the bag,’ he says. Rami watches from beside him. The satchel remains on the mat; Nettle is still on the patch."
        "Beni prepared an invitation toward the open street."
        :after #("move-to-mat")
        :pattern "prepare the street invitation with ?thing")

      (Beat "mat-try" "call-to-street" beni.id
        "Beni calls gently toward the open street and waits. Nettle stands, leaves the patch and comes to sit on the pavement near him. Rami's satchel remains on the mat. ‘That time Nettle came over,’ Beni says in a pleased voice. Rami watches for a moment longer, then lets out the breath he was holding."
        "Nettle went to the street on the next invitation."
        :after #("mat-invite")
        :reveal #(#(nettle.id street.id))
        :pattern "invite nettle to the street with ?thing")

      (Beat "mat-end" "finish-mat" rami.id
        "Rami leaves the satchel on the mat for the moment. He can pick it up when he is ready to go; Nettle has room beside Beni on the pavement. Rami looks at the mat and then at his bag. ‘It gets the best seat,’ he says quietly. Beni grins and waits beside Nettle."
        "The satchel remains on the mat after the street invitation."
        :after #("mat-try")
        :pattern "finish the mat plan with ?thing")

      (Beat "choose-hand" "choose-hand" rami.id
        "You suggest that Rami hold the satchel instead. He nods. ‘Then the mat can stay empty, and I can keep my bag ready to go.’ Beni would like to see whether Nettle visits the mat when the satchel isn't on the ground. The bag is still on the patch; Rami hasn't picked it up yet."
        "They chose Rami's hand for the satchel."
        :after #("compare") :group "satchel-place-choice"
        :pattern "choose the hand with ?thing")

      (Beat "lift-satchel" "lift-satchel" rami.id
        "Rami reaches down to his own satchel and lifts it by the firm grip. He holds it at his side, clear of the patch. Nettle watches the bag rise but remains sitting. Rami gives Beni a quick smile. ‘I can keep hold of it while you ask,’ he says. The mat is still empty."
        "Rami picked up and holds his satchel."
        :after #("choose-hand")
        :reveal #(#(satchel.id rami.id))
        :pattern "ask ?thing to lift the satchel")

      (Beat "hand-invite" "prepare-mat" beni.id
        "You point to the empty mat. Beni moves his hand toward it, then lets his hand fall. ‘I'll ask once and wait,’ he says. Rami keeps the satchel by his side rather than placing it near the mat. Nettle remains on the patch, looking between the two of them."
        "Beni prepared another invitation to the empty mat."
        :after #("lift-satchel")
        :pattern "prepare the mat invitation with ?thing")

      (Beat "hand-try" "call-to-mat" beni.id
        "Beni calls gently toward the mat. Nettle gets up from the patch, walks across and sits on the cloth. Rami holds his satchel still and watches. ‘This time the mat was worth a visit,’ Beni says. Nettle looks up at him, then toward the bag. Nobody moves it to test another idea."
        "Nettle went to the mat on the next invitation."
        :after #("hand-invite")
        :reveal #(#(nettle.id mat))
        :pattern "invite nettle to the mat with ?thing")

      (Beat "hand-end" "finish-hand" rami.id
        "Rami keeps the satchel in his hand, ready for his walk. Nettle stays on the mat while Beni stands nearby. Rami looks down at the empty patch and then at the occupied mat. ‘I think my bag has a friend,’ he says quietly. Beni smiles, and the three of you give Nettle a little time."
        "Rami holds the satchel after the mat invitation."
        :after #("hand-try")
        :pattern "finish the hand plan with ?thing")

      (Beat "ask-witness" "ask-witness" beni.id
        "Beni remembers the first invitation clearly. ‘I pointed at the mat, but Nettle went to the satchel and sat beside it. I didn't ask Nettle to sit there.’ He rubs his chin. ‘I can tell you what I saw; I can't tell you what Nettle was thinking about the bag.’"
        "Beni described what he saw on the first try."
        :after #("compare")
        :pattern "ask ?thing about the first invitation")

      (Beat "ask-bag" "ask-bag" rami.id
        "‘It's mine,’ Rami says of the satchel. ‘I brought it from home because I want it with me afterward.’ He runs a finger along his sleeve. ‘The grip is easy for me to hold, and the bag is light. You can help me decide where to put it; I'll do the moving.’"
        "Rami explained why he brought his satchel."
        :after #("compare")
        :pattern "ask ?thing why he brought the satchel")

      (Beat "ask-surprise" "ask-surprise" beni.id
        "‘The empty mat looked like the obvious place to me,’ Beni says. ‘Nettle had another idea.’ He laughs under his breath. ‘I was so pleased with my plan that I nearly missed the answer.’ Rami says he saw Nettle watch the bag before the first call, but didn't know what that meant."
        "Beni admitted that what he first expected was wrong."
        :after #("compare")
        :pattern "ask ?thing what surprised him")
    )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {rami.id street.id beni.id street.id nettle.id street.id}
    :props {satchel.id rami.id patch street.id mat street.id}
    :local {patch (Entity "feature" "the dry patch" #("patch")
                         "A dry patch of pavement beside the cloth mat.")
            mat (Entity "feature" "the cloth mat" #("mat")
                       "A small cloth mat laid flat on the pavement.")}
    :details {satchel.id "Rami's small brown cloth satchel has gray trim and a firm grip."
              rami.id "Rami speaks softly and has a quick smile."
              beni.id "Beni speaks in a low voice and watches Nettle carefully."}
    :aliases {rami.id #("rami")
              beni.id #("beni")
              nettle.id #("nettle")
              satchel.id #("satchel" "bag")}
    :fixtures [satchel.id nettle.id patch mat]
    :open-holders {patch "on" mat "on"}
    :answers {"where is the satchel" satchel-place
              "where is nettle" nettle-place
              "what did nettle choose" nettle-choice
              "what is the next try" next-try
              "who may move the satchel" satchel-owner}
    :village v))

(setv common #("notice rami and the satchel"
               "hear the plan from beni"
               "suggest a resting place to rami"
               "watch the first invitation with beni"
               "compare the next places with rami"))

(setv mat-route #("choose the mat with rami"
                  "ask rami to move the satchel to the mat"
                  "prepare the street invitation with beni"
                  "invite nettle to the street with beni"
                  "finish the mat plan with rami")
      hand-route #("choose the hand with rami"
                   "ask rami to lift the satchel"
                   "prepare the mat invitation with beni"
                   "invite nettle to the mat with beni"
                   "finish the hand plan with rami"))

(setv walkthroughs
  {"mat-end" (+ common mat-route)
   "hand-end" (+ common hand-route)})

(setv optional-walkthroughs
  {"mat-end" (+ common
                #("ask beni about the first invitation"
                  "ask rami why he brought the satchel"
                  "ask beni what surprised him"
                  "go to leat road"
                  "go to kingfisher way")
                mat-route)
   "hand-end" (+ common
                 #("ask rami why he brought the satchel"
                   "ask beni about the first invitation"
                   "ask beni what surprised him")
                 hand-route)})
