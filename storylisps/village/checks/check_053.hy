"The Minutes at the Door, a Dovecote visit between two errands."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      jo-gloves (village.fact "jo-reed-gloves")
      pencil (village.fact "jo-reed-pencil")
      hat (village.fact "jo-reed-rain-hat")
      rook (village.fact "dovecote-rook")
      lead (village.fact "dovecote-rook-lead")
      midge (village.fact "dovecote-midge")
      bowl (village.fact "dovecote-midge-hay-bowl")
      mat (village.fact "dovecote-23-church-spinney-doormat")
      watch (village.fact "em-daw-watch")
      em-gloves (village.fact "em-daw-gloves")
      jo (village.one pencil.id "owner")
      em (village.one watch.id "owner")
      ivo (village.fact "ivo-daw")
      jo-home (village.one jo.id "home")
      em-home (village.one mat.id "kept-at")
      dove (village.one jo-home.id "street")
      spinney (village.one em-home.id "street")
      jo-hook "reed-hall-hook" jo-desk "reed-desk"
      em-hook "daw-hall-hook" feeding "midge-feeding-mat"
      step "daw-front-step" card "meeting-card")

(assert (in ivo.id (em.targets "child")))
(assert (= (get rook.fields "species") "dog"))
(assert (= (get midge.fields "species") "guinea"))
(for [[pet equipment] [[rook lead] [midge bowl]]]
  (assert (= em.id (pet.one "owner")))
  (assert (= em-home.id (pet.one "home")))
  (assert (= equipment.id (pet.one "equipment")))
  (assert (= pet.id (equipment.one "used-with"))))
(assert (= (village.initial-placement mat.id) #(em-home.id "floor")))
(assert (not (get mat.fields "portable")))
(for [[item owner house slot use]
      [[jo-gloves jo jo-home "hook" "warm"] [pencil jo jo-home "desk" "write"] [hat jo jo-home "hook" "wear"]
       [lead em em-home "hook" "walk"] [bowl em em-home "feeding-mat" "feed"]
       [watch em em-home "hook" "time"] [em-gloves em em-home "hook" "warm"]]]
  (assert (= owner.id (item.one "owner")))
  (assert (= (village.initial-placement item.id) #(house.id slot)))
  (assert (= use (get item.fields "use")))
  (assert (item.allowed? "shift" owner.id)))

(defn meeting-answer [world]
  (cond
    (= (.get world.positions card) mat.id) "Jo will wait on the front step. Em will show Jo where the path starts once Midge is eating."
    (= (.get world.positions card) ivo.id) "Jo and Em will make a short circuit with Rook. Ivo agreed to stay with Midge and knock on the window if he needs Em."
    True "Jo and Em haven't agreed where to meet yet."))

(setv MinutesAtTheDoor
  (connected-story "The Minutes at the Door" jo-home.id
    "You have one box left to fill on the school map of the village. Em said they'd show you where a narrow path leaves Church Spinney. The rain has nearly stopped. If you go straight over, you can still catch them before they start supper."
    "As Jo, meet Em Daw and agree how to use the few minutes before supper."
    {"wait-by-step" #("wait-for-the-chewing" "Past the letter slot you hear the steady scratch of teeth in hay. Em lifts the latch a thumb's width. “I can show you from here.”")
     "short-circuit" #("walk-until-the-second-bend" "At the bend Em points with their free hand. You would have missed the entrance between the shrubs. A little further on, Ivo's window is still in sight.")}
    #((Beat "ready-visit" "get-ready" jo-hook
        "You pull your rain hat down and work your gloves on one finger at a time. The pencil is still on the desk beside a spare card. You put them in your pocket. A map doesn't make much sense if you can't tell where to stand to begin."
        "Jo dressed for the damp and carried a pencil and blank meeting card."
        :pattern "get ready by ?thing"
        :reveal #(#(hat.id "pack") #(jo-gloves.id "pack") #(pencil.id "pack") #(card "pack")))
      (Beat "heard-problem" "ask-visit" em.id
        "At 23, Rook's tail thumps the inside of the door. Em wedges a shoe against it before saying hello. “Midge won't come up to the bowl as long as Rook keeps doing that.” The guinea pig has gone very still. Em levels fresh hay in its bowl and puts the bowl back on the feeding mat. They fasten their watch and read its face. “Five minutes till I need to start supper. We can make those work.”"
        "Em set fresh hay out for Midge and checked how much time the visit had."
        :after #("ready-visit") :pattern "ask ?thing about the map"
        :reveal #(#(watch.id em.id) #(bowl.id feeding)))
      (Beat "wait-by-step" "wait-step" mat.id
        "“Show me from the step once Midge starts eating,” you say. You lay the card on its dry corner and write WAITING ON THE STEP. You tuck the card under the edge of the mat where Em will see it and slip the pencil back into your pocket. Em leaves the lead on the hook while Rook circles twice and lies down. “I'll listen for chewing,” they tell you. “You'll have first go at pointing to where the path starts.”"
        "Jo told Em the map could wait outside until Midge began to eat."
        :after #("heard-problem") :group "visit-plan" :pattern "wait beside ?thing"
        :reveal #(#(card mat.id) #(rook.id step) #(pencil.id "pack")))
      (Beat "plan-short-circuit" "propose-circuit" ivo.id
        "“If Rook needs a walk, could we do the short bit of the map now?” you ask. Ivo kneels by the bowl. “I want to see if Midge comes out when the dog goes,” he says. Em puts on their gloves and takes the lead down. “Two bends. If you need me, knock on the window.” You draw two corners on the card and write BACK BY SUPPER. Ivo takes the card and reads it out to check."
        "Ivo agreed to watch Midge while Jo and Em walked Rook, with a signal if he needed help."
        :after #("heard-problem") :group "visit-plan" :pattern "offer the short circuit to ?thing"
        :reveal #(#(card ivo.id) #(em-gloves.id em.id) #(lead.id em.id) #(bowl.id feeding)))
      (Beat "short-circuit" "mark-circuit" spinney.id
        "Rook dances sideways in the wash of street light. Em shortens the lead and gives the dog a minute to get its feet under it. You agree to come back at the second bend even if the map needs another visit. As you set off, Ivo taps the window once to try it. Both of you turn round."
        "Em left with Rook on the lead while Ivo stayed home where he could signal."
        :after #("plan-short-circuit") :pattern "start the short circuit on ?thing"
        :reveal #(#(em.id spinney.id) #(rook.id spinney.id))))
    :rooms [jo-home.id dove.id spinney.id em-home.id]
    :cast {em.id em-home.id ivo.id em-home.id rook.id em-home.id midge.id em-home.id}
    :props {jo-gloves.id jo-hook pencil.id jo-desk hat.id jo-hook lead.id em-hook bowl.id feeding
            mat.id None watch.id em-hook em-gloves.id em-hook jo-hook jo-home.id jo-desk jo-home.id
            em-hook em-home.id feeding em-home.id step em-home.id card None}
    :local {jo-hook (Entity "feature" "the Reed hall hook" #("hook") "Jo's rain hat and gloves are in reach.")
            jo-desk (Entity "feature" "Jo's desk" #("desk") "A spare card lies beside the pencil.")
            em-hook (Entity "feature" "the Daw hall hook" #() "Em's gloves and watch hang within reach of Rook's lead.")
            feeding (Entity "feature" "the feeding mat" #() "A low spot for Midge's hay bowl.")
            step (Entity "feature" "the inside step" #() "Through the partly open door you can see where Rook likes to lie.")
            card (Entity "item" "the meeting card" #("card") "A spare card that Jo can write a message on.")}
    :fixtures [mat.id hat.id jo-gloves.id pencil.id watch.id em-gloves.id lead.id bowl.id card]
    :open-holders {jo-hook "on" jo-desk "on" em-hook "on" feeding "on" step "on"}
    :aliases {em.id #("Em") ivo.id #("Ivo")}
    :details {em-home.id "At the Daws' door the rain has reached one edge of the mat. A square at the other end is still dry."
              spinney.id "Down Church Spinney, the pavement bends twice before the grafted pear tree."}
    :answers {"what did we agree" meeting-answer
              "where is the card" (fn [world]
                                    (if (= (.get world.positions card) mat.id)
                                      "The meeting card is under the dry edge of the doormat."
                                      (at-item world card)))
              "where is rook" (fn [world] (at-item world rook.id))
              "who has the lead" (fn [world] (at-item world lead.id))
              "who has the watch" (fn [world] (at-item world watch.id))
              "where is the hay bowl" (fn [world] (at-item world bowl.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check MinutesAtTheDoor
    {"wait-by-step" [["What did we agree?" "Jo will wait on the front step"]
                     ["Where is the card?" "doormat"]
                     ["Where is Rook?" "on the inside step"]
                     ["Who has the lead?" "on the Daw hall hook"]
                     ["Who has the watch?" "Em Daw has"]
                     ["Where is the hay bowl?" "on the feeding mat"]]
     "short-circuit" [["What did we agree?" "Ivo agreed to stay with Midge"]
                      ["Where is the card?" "Ivo Daw has"]
                      ["Where is Rook?" "at Church Spinney"]
                      ["Who has the lead?" "Em Daw has"]
                      ["Who has the watch?" "Em Daw has"]
                      ["Where is the hay bowl?" "on the feeding mat"]]}))
