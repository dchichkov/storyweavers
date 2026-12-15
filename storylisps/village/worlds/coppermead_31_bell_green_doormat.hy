"A paper bird and two porch areas on Bell Green."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "coppermead-31-bell-green-doormat")
      home (v.fact "coppermead-31-bell-green")
      street (v.fact "bell-green")
      ula (v.fact "ula-dunn")
      ren (v.fact "ren-tan")
      hut (v.fact "pond-watch-hut"))

(assert (and (= (mat.one "owner") home.id)
             (= (mat.attribute "base") "coir")
             (not (mat.allowed? "shift" ula.id))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (= (hut.one "street") street.id)))
(assert (and (= (get hut.fields "access") "public")
             (= (hut.attribute "porch") "deep")))
(assert (and (= (get ula.fields "pronouns") "she")
             (= (get ren.fields "pronouns") "he")
             (in ren.id (ula.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("coppermead-31-bell-green-doormat"
                     "coppermead-31-bell-green"
                     "bell-green"
                     "ula-dunn"
                     "ren-tan"
                     "pond-watch-hut")
      house-porch "bell-rain-house-porch"
      house-ledge "bell-rain-house-ledge"
      hut-porch "bell-rain-hut-porch"
      hut-ledge "bell-rain-hut-ledge"
      crossing "bell-rain-crossing"
      verge "bell-rain-verge"
      basket "bell-rain-basket"
      tray "bell-rain-tray"
      bird "bell-rain-bird"
      folder "bell-rain-folder")

(defn bird-place [w]
  (if (is (.get w.positions bird) None)
    "The paper bird is not visible."
    (at-item w bird)))

(defn tray-place [w] (at-item w tray))
(defn basket-place [w] (at-item w basket))
(defn mat-place [w] (at-item w mat.id))

(defn folder-place [w]
  (if (is (.get w.positions folder) None)
    "Ren has not brought the folder out."
    (at-item w folder)))

(defn shelter-choice [w]
  (cond
    (in "choose-house" w.story)
      "Ula's porch is the choice. Choosing it did not move the tray."
    (in "choose-hut" w.story)
      "The hut porch is the choice. Choosing it did not move the bird."
    True "Neither porch has been chosen yet."))

(defn people-place [w]
  (cond
    (in "hut-people" w.story) "Ula and Ren are on the hut porch."
    (in "house-people" w.story) "Ula and Ren are on Ula's porch."
    True "Ula and Ren are on Bell Green, outside the porch areas."))

(defn crossing-state [w]
  (cond
    (in "clear-crossing" w.story)
      "The basket is on the verge; the hut approach is clear."
    (in "basket-mistake" w.story)
      "Ren pushed the basket into the hut approach."
    True "The basket is beside the approach, not across it."))

(setv story-type
  (connected-story
    "Ula's Bird in the Rain"
    street.id
    "A paper bird gives a sharp little flap and nearly flies off a tray on Bell Green. Rain has begun to spot the paving. Ula reaches for one wing, but a gust lifts the other. Ren is already looking toward the Pond Watch Hut, where a basket stands beside the porch approach. Ula's home porch is closer. Both of them need cover, and the bird's thin paper will not like the rain."
    "Keep the paper bird dry and make room for Ula and Ren under a porch."
    {"house-end" #("bird-on-house-porch"
                   "Rain taps the paving beyond Ula's porch. The bird stays on its tray by her door.")
     "hut-end" #("bird-on-hut-porch"
                 "Rain drums on the hut roof. The bird stays in the folder on the hut porch.")}
    #(
      (Beat "steady-bird" "steady-bird" ula.id
        "You catch the rising wing with two fingers before the bird can leave the tray. Ula puts her palm beside yours, not on the thin fold. ‘That was close,’ she says in her low voice. ‘I made it this morning, and I'd like the wings to stay as they are.’ Ren turns his coat toward the wind while you both let the paper settle."
        "You stopped the gust lifting the bird."
        :pattern "steady the bird with ?thing")

      (Beat "try-mat" "try-mat" ula.id
        "You reach toward the blue mat, thinking it might cover the bird. Ula stops you before it moves. ‘Please leave that at my door. It is for boots, and the rough side would catch the wings.’ You try the edge with a finger; the firm coir stays on the porch floor. The bird still needs cover, and the mat remains where it was."
        "The attempt to use the mat failed; it stayed at the door."
        :after #("steady-bird")
        :pattern "try lifting the mat with ?thing")

      (Beat "basket-mistake" "basket-mistake" ren.id
        "Ren points across the green. ‘The hut porch is deep. I'll get this basket out of the way.’ He pushes from the wrong side. Its round bottom rolls a little and comes to rest across the approach instead. He looks at the space left beside it, then at Ula. ‘Oh. I've made the way narrower.’ Rain ticks against the basket."
        "Ren accidentally pushed the basket across the hut approach."
        :after #("try-mat")
        :reveal #(#(basket crossing))
        :pattern "follow ?thing around the basket")

      (Beat "clear-crossing" "clear-crossing" ula.id
        "You take the other side of the basket and roll it off the approach onto the gravel verge. A few drops strike its rim. Ula holds back a loose handle until your fingers are clear, then lets it rest. There is room to reach the hut porch again. Ren gives the basket a look of disappointment. ‘I should have looked before I pushed.’"
        "You moved the basket from the approach to the verge."
        :after #("basket-mistake")
        :reveal #(#(basket verge))
        :pattern "clear the approach with ?thing")

      (Beat "compare-porches" "compare-porches" ren.id
        "Ren studies the rain between the two porch areas. ‘The hut has a dry ledge, but it's farther. I have a folded folder in my coat; the bird could go inside for the trip.’ Ula points to her own porch. ‘Mine is nearer, and the tray will fit on the ledge. You're welcome outside with me.’ Neither of them moves the bird while you consider."
        "Ula and Ren offered two different ways to shelter the bird."
        :after #("clear-crossing")
        :pattern "compare the porches with ?thing")

      (Beat "choose-house" "choose-house" ula.id
        "You choose Ula's porch. She smiles and points out the clear end of the ledge beside her door. ‘The tray can stay flat there. We can stand back from it, and nobody needs to go inside.’ Ren folds his coat over his arm, ready to walk beside you. The bird and tray are still out on the paving."
        "You chose Ula's porch without moving the tray."
        :after #("compare-porches")
        :group "porch-choice"
        :pattern "choose the home porch with ?thing")

      (Beat "shelter-tray" "shelter-tray" ula.id
        "You lift the tray by its edges and walk the short distance to Ula's porch. Ren holds his coat above the paper without letting it touch either wing. You set the tray flat on the house ledge. The bird stays on it, clear of the rough mat below. Ula watches the wings settle. ‘There. Now I can breathe again.’"
        "You moved the tray and bird to the house ledge."
        :after #("choose-house")
        :reveal #(#(tray house-ledge))
        :pattern "shelter the tray with ?thing")

      (Beat "house-people" "house-people" ren.id
        "Ren steps onto the porch with Ula, leaving the mat at her door clear. You help by holding his coat away from the bird as he turns. There is room for both of them beside the ledge, with the rain falling beyond their boots. Ren looks at the nearby roof edge. ‘I thought the farther porch was the only one big enough.’"
        "Ula and Ren stepped onto the house porch."
        :after #("shelter-tray")
        :reveal #(#(ula.id house-porch) #(ren.id house-porch))
        :pattern "make room at the house with ?thing")

      (Beat "house-wing" "house-wing" ula.id
        "Ula leans close to the tray without picking up the bird. A tiny drop has landed on the tray's rim, not on the paper. You turn the tray a little on the ledge, keeping it flat, while she watches the wing. ‘Still sharp,’ she says, and gives a quick smile. Ren keeps his coat clear of the ledge."
        "Ula saw that the bird's wing stayed dry."
        :after #("house-people")
        :pattern "check the wing with ?thing")

      (Beat "house-end" "house-end" ren.id
        "The shower grows louder, then settles into an even patter. Ren stands beside Ula and watches the paper bird from the dry side of the porch. ‘I was ready to take it all the way across,’ he says. Ula answers, ‘You can still tell me where you were taking it.’ He begins, and she turns to listen."
        "Ula and Ren shelter beside the bird on Ula's porch."
        :after #("house-wing")
        :pattern "wait out the rain with ?thing")

      (Beat "choose-hut" "choose-hut" ren.id
        "You choose the hut porch. Ren pats his coat pocket. ‘I'll get the folder out. It is wide enough if the bird goes in flat.’ Ula looks along the now clear approach and agrees to walk beside you. The bird is still on its tray; Ren has not yet unfolded the folder or moved the paper."
        "You chose the hut porch without moving the bird."
        :after #("compare-porches")
        :group "porch-choice"
        :pattern "choose the hut porch with ?thing")

      (Beat "open-folder" "open-folder" ren.id
        "Ren brings a folded folder from his coat and opens it beside the bird on the tray. Its broad sides make a shallow pocket. He holds one edge down while the breeze lifts the other. ‘There is room for both wings,’ he says. Ula watches the folds of the bird rather than reaching for it. The paper is still on the tray."
        "Ren opened his folder on the tray."
        :after #("choose-hut")
        :reveal #(#(folder tray))
        :pattern "open the folder with ?thing")

      (Beat "fold-bird" "fold-bird" ula.id
        "You slide the bird into the open folder, holding it under the body so the wings do not catch. Ula guides one tip past the edge with a fingertip. Ren brings the folder sides together loosely, leaving room around the paper. The bird is now in the folder, not on the tray. You can still see a little of its tail."
        "You placed the bird inside the folder."
        :after #("open-folder")
        :reveal #(#(bird folder))
        :pattern "slide the bird inside with ?thing")

      (Beat "carry-folder" "carry-folder" ren.id
        "You lift the folder from the tray and carry it across to the hut porch. Ren walks beside you, holding his coat over the open edge. At the porch you lay the folder on the dry ledge, with the bird still inside. The empty tray remains on the paving. From here the cleared approach is wide enough for Ula and Ren."
        "You moved the folder and bird to the hut ledge."
        :after #("fold-bird")
        :reveal #(#(folder hut-ledge))
        :pattern "carry the folder across with ?thing")

      (Beat "hut-people" "hut-people" ula.id
        "Ula and Ren follow you onto the hut porch. Ula pauses to shake a drop from her sleeve before coming near the ledge. Ren stands to one side, where he can see the folder without leaning over it. ‘That was farther than I thought,’ he says. Ula answers, ‘But your folder kept the wind off the wings.’"
        "Ula and Ren stepped onto the hut porch."
        :after #("carry-folder")
        :reveal #(#(ula.id hut-porch) #(ren.id hut-porch))
        :pattern "make room at the hut with ?thing")

      (Beat "hut-end" "hut-end" ren.id
        "The roof gives a bright rattle as the shower grows heavier. Ren eases the folder open enough for Ula to see the bird, leaving it on the ledge. She looks at the pointed tail and laughs softly. ‘It has traveled without flying.’ Ren looks back toward the empty tray. ‘I'll fetch that when the rain lets me.’"
        "Ula and Ren shelter beside the folder on the hut porch."
        :after #("hut-people")
        :pattern "listen to the rain with ?thing")

      (Beat "mat-detail" "mat-detail" ula.id
        "Ula points to the oval mat at her door. Its blue face is plain, with a gray edge, and the coir has a faint smell of wood. ‘It does a good job of getting grit off my boots,’ she says. ‘It isn't a cover for paper.’ She brushes a tiny bit from her sleeve instead of touching the mat."
        "Ula described the mat at her door."
        :after #("try-mat")
        :pattern "ask ?thing about the blue mat")

      (Beat "bird-detail" "bird-detail" ula.id
        "‘I folded the bird from one thin sheet,’ Ula says. ‘I wanted the wings wide, so the tips are easy to bend.’ She holds her hands apart to show you the shape rather than taking the bird up. ‘Ren offered to bring it along for me. I hadn't thought about a shower when I made it.’"
        "Ula explained why the paper wings need care."
        :after #("steady-bird")
        :pattern "ask ?thing about the paper bird")

      (Beat "ren-detail" "ren-detail" ren.id
        "Ren pats his coat and gives a small smile. ‘I carry a folder when I have paper to keep flat. It doesn't make paper strong, but it gives a wing somewhere to go without catching on my sleeve.’ He shows the width with his hands. ‘I should have remembered it before I started pushing that basket.’"
        "Ren described the use of his folder."
        :after #("basket-mistake")
        :pattern "ask ?thing about keeping paper flat")

      (Beat "basket-detail" "basket-detail" ren.id
        "Ren crouches beside the verge and points to the basket's rounded bottom. ‘I pushed the rim, and it rolled the way I wasn't expecting. From the other side I could have seen the approach.’ He stands again and rubs his wet fingers on his coat. ‘Next time I'll look at where it can roll before I give it a push.’"
        "Ren explained how the basket rolled across the approach."
        :after #("clear-crossing")
        :pattern "ask ?thing about the rolling basket")

      (Beat "rain-detail" "rain-detail" ula.id
        "Ula holds out a hand beyond the cover of her sleeve. A drop lands on her palm. ‘It's a proper shower now,’ she says. ‘I don't mind waiting, but I don't want to stand with my back to someone and miss what they're saying.’ She looks from you to Ren. ‘A little room for people matters too.’"
        "Ula explained why she wants room to wait with Ren."
        :after #("compare-porches")
        :pattern "ask ?thing about waiting in the rain")
    )
    :rooms [street.id home.id hut.id]
    :closed [home.id]
    :cast {ula.id street.id ren.id street.id}
    :props {mat.id house-porch
            house-porch street.id
            house-ledge house-porch
            hut-porch street.id
            hut-ledge hut-porch
            crossing street.id
            verge street.id
            basket street.id
            tray street.id
            bird tray
            folder None}
    :local {house-porch (Entity "feature" "Ula's porch" #("home porch" "house porch")
                         "The deep front porch outside 31 Bell Green.")
            house-ledge (Entity "feature" "house ledge" #("home ledge")
                         "A flat ledge on Ula's porch.")
            hut-porch (Entity "feature" "hut porch" #("shelter porch")
                       "The deep porch outside the Pond Watch Hut.")
            hut-ledge (Entity "feature" "hut ledge" #("shelter ledge")
                       "A flat ledge on the hut porch.")
            crossing (Entity "feature" "hut approach" #("approach")
                      "The approach to the hut porch.")
            verge (Entity "feature" "gravel verge" #("verge")
                   "A gravel edge beside the paving.")
            basket (Entity "feature" "round basket" #("basket")
                    "A basket with a round bottom and a loose handle.")
            tray (Entity "feature" "flat tray" #("tray")
                  "A flat tray with a narrow rim.")
            bird (Entity "feature" "paper bird" #("bird")
                  "A bird folded from thin paper, with wide pointed wings.")
            folder (Entity "feature" "folded folder" #("folder")
                    "A broad folder with room for a paper bird.")}
    :details {mat.id "An oval blue coir mat with gray trim. It is for wiping boots."}
    :aliases {ula.id #("ula")
              ren.id #("ren")
              mat.id #("blue mat" "doormat" "mat")}
    :fixtures [mat.id house-porch house-ledge hut-porch hut-ledge
               crossing verge basket tray bird folder]
    :open-holders {house-porch "on"
                   house-ledge "on"
                   hut-porch "on"
                   hut-ledge "on"
                   crossing "on"
                   verge "on"
                   tray "on"
                   folder "in"}
    :answers {"where is the bird" bird-place
              "where is the tray" tray-place
              "where is the basket" basket-place
              "where is the mat" mat-place
              "where is the folder" folder-place
              "where are ula and ren" people-place
              "which shelter is chosen" shelter-choice
              "is the hut approach clear" crossing-state}
    :village v))

(setv report #("where is the bird"
               "where is the tray"
               "where is the basket"
               "where is the mat"
               "where is the folder"
               "where are ula and ren"
               "which shelter is chosen"
               "is the hut approach clear"))

(setv common
  (+ #("steady the bird with ula")
     report
     #("try lifting the mat with ula")
     report
     #("follow ren around the basket")
     report
     #("clear the approach with ula")
     report
     #("compare the porches with ren")
     report))

(setv house-route
  (+ #("choose the home porch with ula")
     report
     #("shelter the tray with ula")
     report
     #("make room at the house with ren")
     report
     #("check the wing with ula")
     report
     #("wait out the rain with ren")))

(setv hut-route
  (+ #("choose the hut porch with ren")
     report
     #("open the folder with ren")
     report
     #("slide the bird inside with ula")
     report
     #("carry the folder across with ren")
     report
     #("make room at the hut with ula")
     report
     #("listen to the rain with ren")))

(setv walkthroughs
  {"house-end" (+ common house-route)
   "hut-end" (+ common hut-route)})

(setv optional-walkthroughs
  {"house-end"
   (+ common
      #("ask ula about the blue mat"
        "ask ula about the paper bird"
        "ask ren about keeping paper flat"
        "ask ren about the rolling basket"
        "ask ula about waiting in the rain")
      house-route)
   "hut-end"
   (+ common
      #("ask ula about the blue mat"
        "ask ula about the paper bird"
        "ask ren about keeping paper flat"
        "ask ren about the rolling basket"
        "ask ula about waiting in the rain")
      hut-route)})
