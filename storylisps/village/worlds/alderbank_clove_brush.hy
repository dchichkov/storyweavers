"Clove's brush and the rocking slat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "alderbank-clove-brush")
      ada (v.fact "ada-firth")
      morgan (v.fact "morgan-dill")
      clove (v.fact "alderbank-clove")
      home (v.fact "alderbank-25-wren-lane")
      lane (v.fact "wren-lane")
      patch "clove-wipe-patch"
      mat "clove-wipe-mat"
      cloth "clove-wipe-cloth"
      slat "clove-wipe-slat"
      wedge "clove-wipe-wedge")

(assert (= (brush.one "owner") ada.id))
(assert (= (brush.one "used-with") clove.id))
(assert (and (= (brush.attribute "base") "wood")
             (brush.allowed? "shift" ada.id)
             (brush.allowed? "lend" ada.id)))
(assert (and (= (get ada.fields "pronouns") "she")
             (= (get morgan.fields "pronouns") "they")
             (in morgan.id (ada.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (lane.attribute "access") "open")
             (= (home.one "street") lane.id)))

(setv entry-room lane.id
      anchor-facts #("alderbank-clove-brush" "ada-firth" "morgan-dill"
                     "alderbank-clove" "alderbank-25-wren-lane" "wren-lane"))

(defn brush-place [w] (at-item w brush.id))
(defn cloth-place [w] (at-item w cloth))
(defn slat-place [w] (at-item w slat))
(defn wedge-place [w] (at-item w wedge))

(defn first-wipe [w]
  (cond
    (in "try-wipe" w.story)
      "Ada's first wipe pushed a line of dust across the brush. She saw it move and stopped."
    (in "notice-dust" w.story)
      "Ada has seen the dust, but she hasn't tried wiping the brush yet."
    (in "catch-cloth" w.story)
      "The brush has fallen. Ada hasn't tried wiping it yet."
    True
      "Ada hasn't tried wiping the brush here."))

(defn chosen-plan [w]
  (cond
    (in "choose-turns" w.story)
      "Ada chose to take turns holding and wiping the brush."
    (in "choose-support" w.story)
      "Ada chose to make a support for the brush."
    (in "hear-ideas" w.story)
      "Ada has heard both ideas and hasn't chosen one."
    True
      "Ada hasn't chosen a way to wipe the brush."))

(defn brush-work [w]
  (cond
    (in "turn-other-face" w.story)
      "Ada has wiped both faces while you held the brush steady."
    (in "wipe-on-slat" w.story)
      "Ada wiped the upper face on the support. The lower face still needs a wipe, and the seam is easy to see."
    (in "steady-brush" w.story)
      "Ada wiped one face while you held the brush steady. The other face still needs a wipe."
    (in "try-wipe" w.story)
      "The first wipe left a line of dust; Ada hasn't finished the brush."
    True
      "Ada hasn't wiped the brush here yet."))

(defn support-state [w]
  (cond
    (in "balance-slat" w.story)
      "Morgan moved the wedge under the slat. The slat is raised on it."
    (in "stack-wedge" w.story)
      "The wedge is on the slat. Morgan found that this arrangement rocks."
    (in "choose-support" w.story)
      "Ada chose a support, but the slat and wedge haven't been arranged yet."
    True
      "The slat and wedge haven't been made into a support."))

(setv story-type
  (connected-story
    "Clove's Brush and the Rocking Slat"
    lane.id
    "A gust lifts a cloth across Wren Lane. Ada reaches for it with Clove's brush in her other hand, and the brush tips against her fingers. Morgan is beside a small mat with a slat and a wedge on it. ‘The cloth!’ Ada says. The brush is about to fall."
    "Help Ada deal with the fallen brush, either by taking turns or by making a support."
    {"turns-end" #("brush-in-adas-hand"
                    "Ada holds Clove's wiped brush. The cloth lies on the mat.")
     "support-end" #("brush-on-support"
                      "Clove's brush rests on the raised slat, with its seam visible.")}
    #(
      (Beat "catch-cloth" "catch-cloth" ada.id
        "You catch the cloth before it reaches the curb and lay it on the mat. Ada makes a grab for it too and forgets the brush in her other hand. The cream brush slips from her fingers and lands on a dusty patch with a small wooden knock. ‘Oh, Clove,’ she says, looking down. Morgan kneels beside the mat, but doesn't touch the brush."
        "You caught the cloth; Ada dropped her brush on the dusty patch."
        :reveal #(#(cloth mat) #(brush.id patch))
        :pattern "catch the cloth with ?thing")

      (Beat "notice-dust" "notice-dust" ada.id
        "You point to a gray line along the brush. Ada crouches, her short hair falling forward. ‘That wasn't there when I brought it out,’ she says. She had meant to wipe the brush before taking it back to Clove. Morgan leans close enough to see the dust, then shifts a boot away from the patch so Ada has room."
        "Ada saw the dust on her brush."
        :after #("catch-cloth")
        :pattern "point out the dust to ?thing")

      (Beat "try-wipe" "try-wipe" ada.id
        "Ada takes the cloth and tries a quick wipe while the brush lies on the patch. The oval brush turns under the cloth, and a line of dust travels across its face instead of coming away. ‘I thought the ground would hold it,’ she says. She stops, leaving the cloth beside it. Morgan watches the brush settle back against the paving."
        "Ada's first wipe moved the dust instead of removing it."
        :after #("notice-dust")
        :reveal #(#(cloth patch))
        :pattern "try a wipe with ?thing")

      (Beat "hear-ideas" "hear-ideas" morgan.id
        "Morgan taps the slat with one finger. ‘We could raise it on the wedge. The brush could rest there while Ada wipes the top.’ They hold up their other hand. ‘Or you could hold the brush steady while she wipes, then turn it for her.’ Ada looks from the brush to you. ‘A clean brush first. But I'd like to see that join too.’"
        "Morgan offered a support or a second pair of hands."
        :after #("try-wipe")
        :pattern "hear the ideas from ?thing")

      (Beat "choose-turns" "choose-turns" ada.id
        "‘Let's take turns,’ Ada says when you offer your hand. ‘You can steady it here; I'll do the wiping. Then we can turn it without trying to hold the cloth and the brush at once.’ She points to a clean part of the cloth. The brush stays on the patch for now, and Morgan moves their hands away to give you space."
        "Ada chose to take turns; the brush is still on the patch."
        :after #("hear-ideas") :group "wipe-choice"
        :pattern "choose to take turns with ?thing")

      (Beat "fold-cloth" "fold-cloth" ada.id
        "You lift the cloth by a clean corner and fold the dusty line inside. Ada opens one edge again so a fresh part lies flat, then helps you set it on the mat. ‘There,’ she says. ‘I can reach that without putting the dirty side back on the brush.’ The brush remains on the patch until you are ready to steady it."
        "You and Ada folded the dirty part of the cloth inward."
        :after #("choose-turns")
        :reveal #(#(cloth mat))
        :pattern "fold the cloth with ?thing")

      (Beat "steady-brush" "steady-brush" ada.id
        "You set two fingers on the round edge of the brush. Ada draws the clean cloth across its upper face, slowly this time. The brush stays still under your hand, and the dust comes away on the cloth. She lifts the cloth so you can see the cream face. ‘Much better,’ she says. Together you move the brush onto the mat."
        "You steadied the brush while Ada wiped one face."
        :after #("fold-cloth")
        :reveal #(#(brush.id mat))
        :pattern "steady the brush for ?thing")

      (Beat "turn-other-face" "turn-other-face" ada.id
        "You turn the brush on the mat and hold its edge again. Ada finds another clean fold and wipes the other face and the rounded edge. A little dust stays on the cloth rather than following the brush around. Morgan watches the turn. ‘That took two of you,’ they say softly. Ada lifts her hand from the cloth and smiles at you."
        "Ada wiped the other face while you steadied the brush."
        :after #("steady-brush")
        :pattern "turn the brush for ?thing")

      (Beat "return-brush" "return-brush" ada.id
        "Ada picks up the brush from the mat. She holds it by its firm wooden grip and runs a finger along the edge, keeping the wiped faces away from her sleeve. ‘I'll take it in to Clove,’ she says. You leave the cloth open on the mat, with the dusty fold showing. Morgan reaches for neither the brush nor the cloth."
        "Ada picked up her wiped brush."
        :after #("turn-other-face")
        :reveal #(#(brush.id ada.id))
        :pattern "return the brush to ?thing")

      (Beat "turns-end" "turns-end" ada.id
        "Ada gives the brush a small turn in her hand. ‘Clove may be asleep in its box by now,’ she says. ‘If it is, the brush can wait.’ She thanks you for holding it steady, then looks at the dusty cloth on the mat. Morgan offers to help fold the cloth after Ada has gone. A breeze moves one clean corner."
        "Ada has the wiped brush and plans to take it home."
        :after #("return-brush")
        :pattern "finish the turns with ?thing")

      (Beat "choose-support" "choose-support" ada.id
        "Ada studies the slat and wedge. ‘Let's try the support,’ she says. ‘If the brush can stay still, I can leave my hand free to look at that join.’ Morgan nods, though they don't yet know which way the pieces will sit best. The brush remains on the dusty patch; choosing the support hasn't moved it."
        "Ada chose to try a support; the brush is still on the patch."
        :after #("hear-ideas") :group "wipe-choice"
        :pattern "choose the support with ?thing")

      (Beat "stack-wedge" "stack-wedge" morgan.id
        "You set the small wedge on the slat where Morgan points. They press it with one finger, expecting it to make a firm place for the brush. Instead, the slat rocks on the uneven mat, and the wedge slides toward its end. ‘That's no good,’ Morgan says. They catch the wedge before it falls, then leave it on the slat to show Ada."
        "The wedge on the slat made an unsteady support."
        :after #("choose-support")
        :reveal #(#(wedge slat))
        :pattern "stack the wedge with ?thing")

      (Beat "balance-slat" "balance-slat" morgan.id
        "Morgan takes the wedge off the slat. You set it flat on the mat, and together you place the slat across it. Morgan presses each end in turn. It tips a little, so you slide the slat until both ends settle. ‘The wedge belongs under it,’ they say. The raised slat leaves room to see its edges, though it isn't a wide table."
        "You and Morgan balanced the slat on the wedge."
        :after #("stack-wedge")
        :reveal #(#(wedge mat) #(slat wedge))
        :pattern "balance the slat with ?thing")

      (Beat "place-brush" "place-brush" ada.id
        "Ada lifts her brush by the grip and sets it across the raised slat. You keep a hand near the end of the slat while she lets go. The brush stays where she placed it. Light reaches the edge of the wooden base, and Ada bends to see the line of its join. ‘I couldn't see that against the ground,’ she says."
        "Ada placed the brush on the raised slat."
        :after #("balance-slat")
        :reveal #(#(brush.id slat))
        :pattern "settle the brush with ?thing")

      (Beat "wipe-on-slat" "wipe-on-slat" ada.id
        "Ada takes a clean fold of the cloth and wipes the upper face. The slat holds the brush high enough for her to look along its side as she works. She sets the cloth on the mat with a fresh gray streak on it. The lower face still rests against the slat and hasn't had its proper wipe. ‘Not as quick as turning it,’ she says."
        "Ada wiped the upper face; the lower face remains against the slat."
        :after #("place-brush")
        :reveal #(#(cloth mat))
        :pattern "wipe the raised brush with ?thing")

      (Beat "support-end" "support-end" ada.id
        "Ada leans close to the brush without lifting it. ‘There's the seam,’ she says. ‘I can see where the two parts meet.’ Morgan looks too, then steps back so the light falls on it again. Ada leaves the brush on the slat for the moment. She still wants to wipe underneath before taking it to Clove, but first she has time to look."
        "Ada left the brush on the slat to look at its seam."
        :after #("wipe-on-slat")
        :pattern "finish at the slat with ?thing")

      (Beat "ask-clove" "ask-clove" ada.id
        "‘Clove is my cat,’ Ada says. ‘It has a black back and a white front. I brought the brush out while it was resting at home; I thought I'd give the brush a wipe before I went back in.’ She smiles. ‘It knows the sound of the brush. Sometimes it comes over before I've even called.’"
        "Ada described Clove and why she brought the brush out."
        :after #("try-wipe")
        :pattern "ask ?thing about clove")

      (Beat "ask-brush" "ask-brush" ada.id
        "Ada describes the brush she brought from home. ‘The base is wood, and the edge is round. It fits my hand well.’ She opens her fingers as if holding its grip. ‘I keep it on a hook, not in a case. I wanted the dust off before I put it back or used it with Clove.’"
        "Ada described the brush and its usual hook."
        :after #("try-wipe")
        :pattern "ask ?thing about the brush")

      (Beat "ask-mistake" "ask-mistake" ada.id
        "‘I reached for the cloth as well as you did,’ Ada says. ‘I'd forgotten what was in my other hand.’ She gives a short laugh, then shakes her head. ‘I thought the paving would hold the brush still for that first wipe, too. It turned instead. I saw the dust move right across it.’"
        "Ada described the drop and the first wipe."
        :after #("try-wipe")
        :pattern "ask ?thing about the first try")

      (Beat "ask-slat" "ask-slat" morgan.id
        "Morgan touches the end of the mat. ‘I brought the slat and wedge out to look at how they fit,’ they say. ‘A wedge can raise one piece, but where you put it matters.’ Their voice is low; they wait for a cart to pass before adding, ‘I like being able to see an edge without having to hold the whole thing up.’"
        "Morgan explained why the slat and wedge interest them."
        :after #("hear-ideas")
        :pattern "ask ?thing about the slat")

      (Beat "ask-join" "ask-join" morgan.id
        "‘A join can be easier to see from the side,’ Morgan says. They hold two fingers together, then turn their hand so you can see the line between them. ‘That doesn't mean you have to raise the brush. Taking turns gives Ada a good chance to wipe both faces. Raising it gives her a little more time to look along the edge.’"
        "Morgan compared looking at the join with wiping both faces."
        :after #("hear-ideas")
        :pattern "ask ?thing about the join")
     )
    :rooms [lane.id home.id]
    :closed [home.id]
    :cast {ada.id lane.id morgan.id lane.id}
    :props {brush.id ada.id
            patch lane.id mat lane.id cloth lane.id slat mat wedge mat}
    :local {
      patch (Entity "feature" "the dusty patch" #("patch")
                    "A dusty patch on the paving beside the mat.")
      mat (Entity "feature" "the small mat" #("mat")
                  "A small mat with an uneven edge, spread beside the lane.")
      cloth (Entity "feature" "the wiping cloth" #("cloth")
                    "A soft cloth with room for several folds.")
      slat (Entity "feature" "the short slat" #("slat")
                   "A short wooden slat, broad enough to rest the brush across.")
      wedge (Entity "feature" "the small wedge" #("wedge")
                    "A small wooden wedge with a flat lower face.")}
    :fixtures [brush.id patch mat cloth slat wedge]
    :open-holders {patch "on" mat "on" slat "on" wedge "on"}
    :aliases {ada.id #("ada") morgan.id #("morgan") brush.id #("brush")}
    :answers {
      "where is cloves brush" brush-place
      "where is the cloth" cloth-place
      "where is the slat" slat-place
      "where is the wedge" wedge-place
      "what did the first wipe show" first-wipe
      "what did ada choose" chosen-plan
      "which faces have been wiped" brush-work
      "what happened to the support" support-state}
    :village v))

(setv common
  #("catch the cloth with ada"
    "point out the dust to ada"
    "try a wipe with ada"
    "hear the ideas from morgan"))

(setv walkthroughs
  {"turns-end"
    (+ common
       #("choose to take turns with ada"
         "fold the cloth with ada"
         "steady the brush for ada"
         "turn the brush for ada"
         "return the brush to ada"
         "finish the turns with ada"))
   "support-end"
    (+ common
       #("choose the support with ada"
         "stack the wedge with morgan"
         "balance the slat with morgan"
         "settle the brush with ada"
         "wipe the raised brush with ada"
         "finish at the slat with ada"))})

(setv optional-walkthroughs
  {"support-end"
    (+ common
       #("ask ada about clove"
         "ask ada about the brush"
         "ask ada about the first try"
         "ask morgan about the slat"
         "ask morgan about the join"
         "choose the support with ada"
         "stack the wedge with morgan"
         "balance the slat with morgan"
         "settle the brush with ada"
         "wipe the raised brush with ada"
         "finish at the slat with ada"))})
