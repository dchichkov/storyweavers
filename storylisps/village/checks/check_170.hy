"The Mark for the Next Walk. Dian and Ella compare what they can see on the way home."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      pet (village.fact "primrose-thimble")
      bowl (village.fact "primrose-thimble-hay-bowl")
      mat (village.fact "primrose-25-violet-row-doormat")
      pad (village.fact "dian-webb-route-pad")
      dian-hat (village.fact "dian-webb-rain-hat")
      pencil (village.fact "dian-webb-pencil")
      book (village.fact "dian-webb-notebook")
      case (village.fact "ella-webb-needle-case")
      ella-hat (village.fact "ella-webb-rain-hat")
      gloves (village.fact "ella-webb-gloves")
      dian (village.one pad.id "owner")
      ella (village.one case.id "owner")
      home (village.one dian.id "home")
      violet (village.one home.id "street")
      rose (village.fact "rose-bend")
      period "autumn-dusk"
      hook "webbs-walk-hook"
      shelf "ellas-needle-shelf"
      desk "webbs-walk-desk"
      hutch "thimbles-hutch"
      feeding "thimbles-level-feeding-mat"
      wall "webb-home-wall"
      road-side "violet-road-side-view"
      path-side "rose-bend-walking-view"
      square "ellas-cloth-square"
      tie "ellas-gate-tie"
      two-views "the-two-view-check"
      place-note "the-gate-note"
      word-note "ellas-two-fixed-details")

(assert (= (dian.one "parent") ella.id))
(assert (= (get dian.fields "role") "driver"))
(assert (= (get ella.fields "group") "elder"))
(assert (= (pet.one "home") home.id))
(assert (= (pet.one "owner") dian.id))
(assert (= (bowl.one "used-with") pet.id))
(assert (= (get pet.fields "species") "guinea"))
(assert (in violet.id (rose.targets "joins")))
(for [[item owner slot] [[bowl dian "feeding-mat"] [mat home "floor"] [pad dian "desk"]
                         [dian-hat dian "hook"] [pencil dian "desk"] [book dian "desk"]
                         [case ella "shelf"] [ella-hat ella "hook"] [gloves ella "hook"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(home.id slot))))
(assert (not (case.allowed? "take" dian.id)))
(assert (not (mat.allowed? "shift" ella.id)))

(defn mark-answer [world]
  (cond
    (and (= (.get world.positions tie) wall)
         (= (.get world.positions square) tie)
         (= (.get world.positions place-note) pad.id))
      "Ella tied the cloth square to the facing rail. Both approaches can see it."
    (and (= (.get world.positions square) shelf)
         (= (.get world.positions word-note) book.id)
         (in "try-ellas-words-on-the-way-back" world.story))
      "Ella taught Dian to find the low brick and the number. The square came indoors."
    True "The square is still a trial mark."))

(defn views-answer [world]
  (if (= (.get world.positions two-views) book.id)
    "Dian saw the top from the road side. Ella saw the low brick as she approached on foot."
    "The two approaches haven't been compared yet."))

(setv MarkForTheNextWalk
  (connected-story
    "The Mark for the Next Walk" home.id
    "You're Dian Webb. You and Mum often meet at your gate after she walks round from Rose Bend. Yesterday you told her to look for a green mark. She saw three green things before she saw the gate. Today she's brought a square of cloth. She wants you to see what a mark looks like from where she walks."
    "Compare the two approaches and agree what will identify the gate on the next walk."
    {"check-the-tied-mark" #("a-mark-facing-both-ways" "Mum puts one thumb on the tie and steps back. The square stays flat. She looks straight at the part you can see from the road, too.")
     "try-ellas-words-on-the-way-back" #("low-brick-then-the-number" "You say the number without lifting your eyes to the top of the gate. Mum asks you to say it once more when you come back tomorrow. She'll be listening from the other side.")}
    #((Beat "give-thimble-the-quiet-side" "finish-the-hay-before-leaving" bowl.id
        (+ "You put fresh hay in Thimble's " (bowl.attribute "base" period) " bowl and set it back on the feeding mat. "
           "Mum wipes her shoes on the " (mat.attribute "base" period) " mat before coming through. "
           "You wait until Thimble comes out for the hay before you bring both hats by the door.")
        "Dian fed Thimble on its own mat before the walk."
        :reveal #(#(pet.id feeding) #(bowl.id feeding)) :pattern "settle the hay at ?thing")
      (Beat "pack-for-the-two-views" "bring-a-scrap-and-two-records" ella.id
        (+ "Mum takes down her " (ella-hat.attribute "hue" period) " hat and pulls on her "
           (gloves.attribute "base" period) " gloves. She checks a little folded tie beside her needle case and takes the cloth square instead of the case. "
           "You put on your " (dian-hat.attribute "hue" period) " cap and bring your route pad, notebook and pencil.")
        "Ella kept her needle case on its shelf and Dian brought her two records."
        :after #("give-thimble-the-quiet-side")
        :reveal #(#(ella-hat.id ella.id) #(gloves.id ella.id) #(case.id shelf)
                  #(dian-hat.id "pack") #(pad.id "pack") #(book.id "pack") #(pencil.id "pack") #(square "pack"))
        :pattern "pack for the walk with ?thing")
      (Beat "try-the-high-view" "place-the-first-mark" road-side
        "You put the cloth high on the rail, where you think you'd see it coming from the road. You stand at the side you usually come from on your round. The top shows up first. You mark that side of the gate in your route pad. On foot, Mum waits until you can see her before she points toward Rose Bend."
        "Dian logged the road-side view and set a provisional high mark."
        :after #("pack-for-the-two-views") :carry #(square pad.id)
        :reveal #(#(square wall) #(ella.id rose.id)) :pattern "try a road side view at ?thing")
      (Beat "try-ellas-approach" "check-the-low-point-first" path-side
        "You turn with Mum and come back along the pavement from Rose Bend. “Where did you put it?” she asks when you think it's in view. The top of the rail is edge-on from here. She points down at the low brick she looks for first, then at the number she can read once she gets level with it. You write both views in the notebook."
        "Ella demonstrated the foot approach, and Dian kept both viewpoints in her notebook."
        :after #("try-the-high-view") :carry #(book.id pencil.id)
        :reveal #(#(two-views book.id)) :pattern "check the walking view from ?thing")
      (Beat "fit-the-square-to-the-facing-rail" "agree-on-a-tied-mark" ella.id
        "Mum takes the tie from beside her case when you get back to the door. You hold the square below its old place as she slips the tie round the facing rail. She turns the cloth until it faces across the gate instead of toward the sky. You put the new position in your route pad."
        "Ella secured the cloth on a facing rail and Dian recorded the placement."
        :after #("try-ellas-approach") :group "kind-of-mark"
        :reveal #(#(tie wall) #(square tie) #(place-note pad.id) #(ella.id home.id))
        :pattern "choose a tied mark with ?thing")
      (Beat "check-the-tied-mark" "look-up-from-both-sides" road-side
        "You go back first to the road side, then wait while Mum takes her approach. She lifts a thumb once she sees the whole square. You both go to the gate and try it from one pace farther back. The cloth stays where she tied it."
        "Dian and Ella verified the new physical mark from both approach directions."
        :after #("fit-the-square-to-the-facing-rail") :pattern "check the tied mark from ?thing")
      (Beat "put-the-cloth-away" "choose-the-permanent-details" ella.id
        "Mum says she'd rather show you the low brick than remember to bring the cloth in every night. You take the square down and put it on the shelf. On the first page of the notebook you write low brick, then number. She takes you back far enough that you can't read the number yet."
        "Ella chose permanent details, and Dian removed the cloth and wrote down her sequence."
        :after #("try-ellas-approach") :group "kind-of-mark"
        :reveal #(#(square shelf) #(word-note book.id))
        :pattern "learn both fixed details with ?thing")
      (Beat "try-ellas-words-on-the-way-back" "follow-the-low-brick-test" path-side
        "You read the two words before you start, then close the notebook. From this side the brick appears first. Mum waits while you go far enough to read the number. When you point to the right gate she asks which cue told you to slow down. “The low one,” you say, and she asks if you can say its name."
        "Dian independently followed Ella's two-step instruction from the walking approach."
        :after #("put-the-cloth-away")
        :reveal #(#(ella.id home.id)) :pattern "test the two words from ?thing"))
    :rooms [home.id violet.id rose.id]
    :cast {ella.id home.id pet.id hutch}
    :props {bowl.id feeding mat.id None pad.id desk dian-hat.id hook pencil.id desk book.id desk
            case.id shelf ella-hat.id hook gloves.id hook hook home.id shelf home.id desk home.id
            hutch home.id feeding hutch wall home.id road-side violet.id path-side rose.id square None
            tie None two-views None place-note None word-note None}
    :local {hook (Entity "feature" "the Webb hall hook" #() "The two hats wait here.")
            shelf (Entity "feature" "Ella's needle shelf" #("shelf") "The sewing case sits beside a dry scrap.")
            desk (Entity "feature" "the walk desk" #("desk") "Dian keeps a route pad and notebook here.")
            hutch (Entity "feature" "Thimble's hutch" #("hutch") "Inside is a quiet feeding place.")
            feeding (Entity "feature" "Thimble's feeding mat" #("feeding mat") "The hay bowl sits level here.")
            wall (Entity "feature" "the Webb gate rail" #("rail") "The rail has a low brick below its front face.")
            road-side (Entity "feature" "the road side of the gate" #("road side") "From this approach the top of the rail shows first.")
            path-side (Entity "feature" "the walking approach from Rose Bend" #("walking approach") "The lower brick appears before the number.")
            square (Entity "item" "Ella's cloth square" #("cloth") "A small piece that can show against the gate.")
            tie (Entity "feature" "the tie on the facing rail" #() "The cloth cannot flip over when it's held here.")
            two-views (Entity "item" "the two views" #() "Top on the road side. Low brick first from the walking side.")
            place-note (Entity "item" "the tied-marker position" #() "Tie on the facing rail, below the top.")
            word-note (Entity "item" "Ella's walking instruction" #() "Low brick. Then read the house number.")}
    :aliases {ella.id #("ella" "mum")}
    :details {home.id "At 25 Violet Row, the gate and its low brick face the front path."}
    :fixtures [bowl.id mat.id pad.id dian-hat.id pencil.id book.id case.id ella-hat.id gloves.id
               square two-views place-note word-note]
    :open-holders {hook "on" shelf "on" desk "on" hutch "in" feeding "on" wall "on" tie "on" pad.id "in" book.id "in"}
    :answers {"what will we look for on the next walk" mark-answer
              "what did the two approaches show" views-answer
              "where is thimble's hay bowl" (fn [world] (at-item world bowl.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check MarkForTheNextWalk
    {"check-the-tied-mark" [["What will we look for on the next walk?" "Ella tied the cloth square"]
                             ["What did the two approaches show?" "Dian saw the top from the road side"]
                             ["Where is Thimble's hay bowl?" "on Thimble's feeding mat"]]
     "try-ellas-words-on-the-way-back" [["What will we look for on the next walk?" "Ella taught Dian to find the low brick"]
                                       ["What did the two approaches show?" "Ella saw the low brick"]
                                       ["Where is Thimble's hay bowl?" "on Thimble's feeding mat"]]}))
