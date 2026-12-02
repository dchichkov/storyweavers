"The Color Under the Coat. Deniz and Femi make a costume cue that survives a change of light."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      scoop (village.fact "cross-piece-cafe-tea-tray-sorting-scoop")
      chair (village.fact "cross-piece-cafe-window-chair")
      bell (village.fact "cross-piece-cafe-window-chair-desk-bell")
      tin (village.fact "cross-piece-cafe-biscuit-tin")
      marker (village.fact "cross-piece-cafe-biscuit-tin-location-marker")
      tray (village.fact "cross-piece-cafe-kit-tray")
      store (village.fact "hazel-stage-store")
      rail (village.fact "hazel-stage-store-costume-rail")
      clip (village.fact "hazel-stage-store-costume-rail-spring-clip")
      shelf (village.fact "hazel-stage-store-paint-shelf")
      cafe (village.one chair.id "building")
      tea (village.one scoop.id "kept-at")
      deniz (village.one cafe.id "stewards")
      femi (village.one store.id "stewards")
      oded (village.fact "oded-lowe")
      cross (village.one cafe.id "street")
      crescent (village.one store.id "street")
      period "spring-afternoon"
      sleeve "dry-cloth-swatch-sleeve"
      swatch "folded-blue-swatch"
      coat "scene-two-coat"
      ridge "loop-inside-the-coat"
      moon "paper-moon-on-black"
      hanger "second-scene-hanger"
      touch-note "dresser-change-instruction"
      shape-note "performer-change-instruction")

(assert (= (oded.one "parent") deniz.id))
(assert (= (deniz.one "works-at") store.id))
(assert (cafe.allowed? "manage" deniz.id))
(assert (store.allowed? "manage" femi.id))
(assert (in crescent.id (cross.targets "joins")))
(for [[room building access] [[tea cafe "public"] [chair cafe "public"] [tin cafe "public"]
                             [rail store "staff"] [shelf store "staff"]]]
  (assert (= (room.one "building") building.id))
  (assert (= (get room.fields "access") access)))
(for [[item keeper place slot] [[scoop deniz tea "shelf"] [bell deniz chair "shelf"]
                                [marker deniz tin "shelf"] [tray deniz cafe "hook"]
                                [clip femi rail "shelf"]]]
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (item.allowed? "shift" keeper.id)))
(assert (not (clip.allowed? "take" deniz.id)))

(defn cue-answer [world]
  (cond
    (and (= (.get world.positions ridge) coat) (= (.get world.positions touch-note) rail.id))
      "The dresser can feel one ridge in the inside seam of the second-scene coat."
    (and (= (.get world.positions moon) hanger) (= (.get world.positions shape-note) rail.id))
      "The performer can look for a pale moon against a dark card on the hanger."
    True "The two shades alone don't tell you which coat to choose."))

(defn light-answer [world]
  (if (in "check-warm-light" world.story)
    "Oded called it green in the café window. By the warm stage lamp the two patches looked alike."
    "You haven't checked the other light yet."))

(setv ColorUnderTheCoat
  (connected-story
    "The Color Under the Coat" cafe.id
    "You're Deniz Lowe. Femi asked you to help mark the coat for the second scene. There's a blue piece of cloth from its lining on the café tray. Oded sits by the window, holds it up, and calls it green. He finds that so funny that you have to ask twice whether he really sees it that way. A performer won't get two chances to pick a coat when the light is down."
    "Check the swatch in two lights, and give the second-scene coat a cue somebody can actually use."
    {"try-the-quick-change" #("a-ridge-you-can-find-inside" "Femi asks for one more try at the coat with his hand and no help from you. He finds the ridge, and for the first time doesn't need to ask which color you meant.")
     "read-the-shape-in-the-warm-light" #("a-moon-at-the-right-height" "You stand where the performer would first see both hangers. The shape catches your eye before the sleeve does. Femi moves the other hanger clear of it and says he'll leave them that way.")}
    #((Beat "clear-the-cafe-tray" "clear-a-dry-corner" scoop.id
        (+ "You slide the loose paper labels out of the way with the " (scoop.attribute "base" period)
           " sorting scoop, and put it back. The serving tray has a dry corner that will take the swatch without touching a glass. "
           "You carry the tray as far as the window so Oded can show you what he saw.")
        "Deniz cleared the café fixtures and brought the dry swatch to the window."
        :reveal #(#(tray.id chair.id) #(swatch tray.id))
        :pattern "clear a dry corner with ?thing")
      (Beat "ask-about-the-color" "compare-the-window-and-shadow" bell.id
        "You tap the desk bell once to get Oded's eyes off the street. He calls the patch green in the window, then asks if you turned it over when you take it into the shadow. “Same side,” you tell him. He keeps one finger on it this time before he asks you to move it again."
        "Oded checked the same patch twice as the light changed."
        :after #("clear-the-cafe-tray") :pattern "try the swatch by ?thing")
      (Beat "pack-the-swatch" "take-the-same-piece-to-femi" marker.id
        (+ "You get the paper sleeve beside the " (marker.attribute "hue" period) " biscuit-tin marker, well away from the crumbs. "
           "Oded watches you put the same piece in. There'll be no point comparing it if you take a different bit by mistake. "
           "You put the tray back, hand the café over to the grownup covering for you, and leave Oded to finish his biscuit.")
        "Deniz kept the original swatch dry in one sleeve and returned the café tray."
        :after #("ask-about-the-color")
        :reveal #(#(tray.id cafe.id) #(sleeve "pack") #(swatch sleeve))
        :pattern "pack the swatch beside ?thing")
      (Beat "clip-the-real-coat" "check-the-coat-on-the-rail" clip.id
        "At the stage store Femi steadies the coat with the spring clip while you fit the blue patch right back against the lining. He shifts the other coat near it so you can see both from where someone changes. When he puts the clip away, the two shoulders hang just alike."
        "Femi held the costume with his spring clip and set up a two-coat comparison."
        :after #("pack-the-swatch") :carry #(sleeve) :reveal #(#(swatch coat)) :pattern "check the coat with ?thing")
      (Beat "check-warm-light" "test-the-stage-lamp" shelf.id
        "Femi brings the spare warm lamp down by the paint shelf. Under it the two patches look nearly the same. He closes one eye and tries again. “If I dress somebody else in a hurry, I'd want something my hand can find,” he says. “If they're picking it up themselves, I can make room for a mark they can see.”"
        "Deniz compared the patches under the stage lamp and discussed a touch cue and a shape cue."
        :after #("clip-the-real-coat") :pattern "try the stage lamp by ?thing")
      (Beat "make-the-ridge" "add-a-touch-cue" femi.id
        "You ask Femi to leave the colored lining as it was. He pins a small cloth ridge into the inside seam, where a dresser's thumb can find it. You fold the other coat the same way. The only difference your hand can find is now the one you meant to put there."
        "Femi fitted the second-scene coat with a single touchable ridge and left its lining intact."
        :after #("check-warm-light") :group "shape-or-touch"
        :reveal #(#(ridge coat)) :pattern "ask ?thing for a ridge in the lining")
      (Beat "try-the-quick-change" "choose-by-touch" rail.id
        "You put your back to the rail and reach for the two coats as Femi holds them out. When you feel the ridge you say second scene. He moves that coat to your other hand and you get it again. You write inside ridge on the dresser’s change card so they can find it from the other side of the rail."
        "Deniz and Femi verified the touch cue with the two coats in a different order."
        :after #("make-the-ridge") :reveal #(#(touch-note rail.id)) :pattern "try choosing by touch at ?thing")
      (Beat "paint-the-moon" "make-a-high-contrast-shape" femi.id
        "You use a piece of dark card and paint a pale moon in the middle, big enough to read without getting under the lamp. Femi holds it in front of both coats before you choose its place. You leave the lining as it was and make a loop for the moon on the second-scene hanger."
        "Deniz made a contrasting moon mark that attaches to the second-scene hanger."
        :after #("check-warm-light") :group "shape-or-touch"
        :reveal #(#(moon hanger)) :pattern "make a moon card with ?thing")
      (Beat "read-the-shape-in-the-warm-light" "test-the-visible-cue" rail.id
        "You take three steps back from the rail. Femi lifts both hangers to the height they'll be during the change. You point to the moon before the lamp picks out the lining. He takes the change card and writes moon beside the scene number, where the performer can read it."
        "The large shape stayed readable under the lamp. Femi recorded that cue for the performer."
        :after #("paint-the-moon") :reveal #(#(shape-note rail.id)) :pattern "test the moon card at ?thing"))
    :rooms [cafe.id tea.id chair.id tin.id cross.id crescent.id store.id rail.id shelf.id]
    :cast {oded.id chair.id femi.id store.id}
    :props {scoop.id None bell.id None marker.id None tray.id None clip.id None
            sleeve None swatch tea.id coat hanger ridge None moon None hanger rail.id touch-note None shape-note None}
    :local {sleeve (Entity "item" "the clean swatch sleeve" #("sleeve") "A small paper sleeve to keep one patch dry.")
            swatch (Entity "item" "the blue cloth patch" #("patch") "The patch can look different in two lights.")
            coat (Entity "feature" "the second-scene coat" #("coat") "The lining matches the swatch.")
            ridge (Entity "feature" "the little cloth ridge" #("ridge") "A raised seam a dresser can feel.")
            moon (Entity "item" "the moon card" #("moon") "A large pale moon against dark card.")
            hanger (Entity "feature" "the second-scene hanger" #("hanger") "The two coats hang at the same height.")
            touch-note (Entity "item" "the dresser’s change card" #() "Second scene. Find the inside ridge.")
            shape-note (Entity "item" "the performer’s change card" #() "Second scene. Take the coat on the hanger with the moon.")}
    :aliases {femi.id #("femi") bell.id #("desk bell") marker.id #("biscuit marker") clip.id #("spring clip")}
    :details {chair.id "Oded's window chair catches light from Cross Piece."
              store.id "At 48 Hazel Crescent, Deniz can go into the staff workroom with Femi."
              shelf.id "There's room beside the paint shelf to stand a lamp and compare two colors."}
    :fixtures [scoop.id bell.id marker.id tray.id clip.id sleeve swatch moon touch-note shape-note]
    :open-holders {tray.id "on" sleeve "in" coat "in" hanger "on"}
    :answers {"what is the costume cue" cue-answer
              "what did the different lights show" light-answer
              "where is the serving tray" (fn [world] (at-item world tray.id))
              "where is the spring clip" (fn [world] (at-item world clip.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check ColorUnderTheCoat
    {"try-the-quick-change" [["What is the costume cue?" "feel one ridge"]
                             ["What did the different lights show?" "the two patches looked alike"]
                             ["Where is the serving tray?" "at Cross Piece Cafe"]
                             ["Where is the spring clip?" "at Costume Rail"]]
     "read-the-shape-in-the-warm-light" [["What is the costume cue?" "a pale moon against a dark card"]
                                       ["What did the different lights show?" "Oded called it green"]
                                       ["Where is the serving tray?" "at Cross Piece Cafe"]
                                       ["Where is the spring clip?" "at Costume Rail"]]}))
