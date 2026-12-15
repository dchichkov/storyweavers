"A key, a tin and a line almost lost on Pond Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      key (v.fact "copper-key-box-kit-bench-key")
      box (v.fact "copper-key-box")
      road (v.fact "pond-walk")
      zaki (v.fact "zaki-ames")
      safa (v.fact "safa-ames")
      june (v.fact "june-cope")
      tray "key-rehearsal-tray"
      tin "key-rehearsal-tin"
      cloth "key-rehearsal-cloth"
      page "key-rehearsal-page"
      patch "key-rehearsal-patch")

(assert (= (key.attribute "base") "steel"))
(assert (and (= (key.one "owner") box.id)
             (key.allowed? "take" zaki.id)
             (key.allowed? "shift" zaki.id)))
(assert (= (get box.fields "access") "staff"))
(assert (and (= (road.attribute "access") "open")
             (= (box.one "street") road.id)))
(assert (and (= (get zaki.fields "pronouns") "he")
             (= (get safa.fields "pronouns") "she")
             (= (get june.fields "pronouns") "she")
             (in zaki.id (safa.targets "parent"))))

(setv entry-room road.id
      anchor-facts #("copper-key-box-kit-bench-key"
                     "copper-key-box"
                     "pond-walk"
                     "zaki-ames"
                     "safa-ames"
                     "june-cope"))

(defn key-place [w]
  (at-item w key.id))

(defn page-place [w]
  (at-item w page))

(defn cloth-place [w]
  (at-item w cloth))

(defn sound-plan [w]
  (cond
    (in "bright-end" w.story)
      "Safa finished with the bright knock. Zaki left the key on the tray."
    (in "soft-end" w.story)
      "Safa finished with the soft knock. The cloth is on the tin, and Zaki has the key."
    (in "bright-choice" w.story)
      (if (in "bright-place" w.story)
        "Safa chose the bright knock. Zaki has placed the key on the tray."
        "Safa chose the bright knock. Zaki still has the key; he has not placed it on the tray.")
    (in "soft-choice" w.story)
      (if (in "soft-cover" w.story)
        "Safa chose the soft knock. The cloth is on the tin, and Zaki has the key."
        "Safa chose the soft knock. The cloth is not on the tin yet, and Zaki has the key.")
    (in "compare" w.story)
      "Safa has heard two ideas: let the key give a bright knock, or cover the tin for a softer one. She has not chosen."
    True
      "Safa has not yet chosen what to do with the knock."))

(defn first-sound [w]
  (cond
    (in "trace" w.story)
      "At first Safa thought the knock was a bell. Zaki then showed that his key had struck the tin."
    (in "false-bell" w.story)
      "Safa thought it was a bell, but listening toward the corner did not find one."
    True
      "Safa thought she heard a bell. She has not yet checked her guess."))

(defn june-hearing [w]
  (cond
    (in "soft-listen" w.story)
      "June heard Safa's low line after the covered tin. The softer knock left the words clear to her."
    (in "bright-listen" w.story)
      "June heard Safa's low line after the bright knock and a pause. The pause helped her listen for the words."
    (in "first-listen" w.story)
      "June heard the first part of Safa's line, but the last words were too quiet for her."
    True
      "June was listening when the knock interrupted Safa. She has not yet heard the line again."))

(setv story-type
  (connected-story
    "Safa and the Knock on the Tin"
    road.id
    "Clink! Safa stops in the middle of a line, and June turns toward the corner of Pond Walk. A little tin is rocking on a tray. Zaki has the Copper Key Box bench key in his hand; he brought it out to wipe before returning it to the workshop. Safa was practicing a story for June, and now she thinks a bell has answered her. The last words of her line have gone with the sound."
    "Help Safa find the sound and decide how it belongs in her rehearsal."
    {"bright-end" #("bright-knock" "The key rests in sight on the tray, ready for another bright knock.")
     "soft-end" #("soft-knock" "The cloth rests on the tin, and Zaki keeps the key in his hand.")}
    #(
      (Beat "begin" "invite-begin" safa.id
        "‘It was nearly the best bit,’ Safa says. She has a page on the tray, but she knows the line without reading it. June was her audience, standing close enough to see Safa's face. Safa opens her mouth to begin again, then stops. ‘Was that a bell? I want to know who rang it before I make the sound myself.’"
        "Safa wants to find the sound before she continues."
        :pattern "invite ?thing to begin again")

      (Beat "false-bell" "follow-bell" safa.id
        "Safa points toward the corner. You listen with her for the bell she is sure she heard. A boot taps the paving, and then there is only the soft sound of steps. No bell answers. ‘Oh,’ she says. ‘I was listening over there when I should have been saying my line.’ June admits that she turned her head too."
        "Safa's attempt to find the bell did not find its source."
        :after #("begin")
        :pattern "follow the bell with ?thing")

      (Beat "trace" "trace-knock" zaki.id
        "Zaki lifts his hand. ‘I think that was me. The key touched the tin when I reached across the tray.’ The bench key is steel, with a plain face and a round edge. He took it from the workshop to wipe it and means to return it. ‘It is for adjusting, not for the front door,’ he adds. He keeps it in his hand."
        "Zaki identified the key striking the tin as the knock."
        :after #("false-bell")
        :pattern "trace the knock with ?thing")

      (Beat "slide-page" "slide-page" page
        "The page is close to the tin. You slide it off the tray and onto a clear patch of paving before anyone tries another sound. Its corner curls up in the air, but the page stays where you can see it. ‘Good,’ says Safa. ‘Now the tin can make a noise without my story getting in its way.’ She keeps her eyes on the page."
        "The page is on the clear patch."
        :after #("trace")
        :reveal #(#(page patch))
        :pattern "slide ?thing clear of the tin")

      (Beat "first-listen" "hear-first-line" june.id
        "June faces Safa instead of the corner. Safa says, ‘The little boat came home at dusk,’ very softly. June catches ‘little boat’ and ‘home’ but misses the last two words. ‘I heard some of it,’ she says, ‘and I wanted the rest.’ Safa tries to make the last words louder, then shakes her head. ‘I like them quiet,’ she says."
        "June heard part of the quiet line."
        :after #("slide-page")
        :pattern "hear the first line with ?thing")

      (Beat "cue" "give-cue" safa.id
        "You give Safa a small nod, and she takes a breath. ‘The little boat came home at dusk.’ This time she leaves a space before ‘at dusk.’ June hears the whole line and smiles, though there has been no knock. Zaki grins. ‘That space is big enough for me to get a word in,’ he says. Safa gives him a stern look."
        "Safa tried a pause within her quiet line."
        :after #("first-listen")
        :pattern "give a quiet cue to ?thing")

      (Beat "compare" "compare-knocks" june.id
        "June taps the edge of the empty tray with one finger. ‘The knock made me turn away,’ she says. ‘But if I know it is coming, it might make me listen.’ Zaki offers two ideas: he could set the key by the tin for a bright sound, or Safa could cover the tin with the cloth for a soft one. Safa considers both without moving either thing."
        "June and Zaki offered two ways to use the sound."
        :after #("cue")
        :pattern "compare the knocks with ?thing")

      (Beat "bright-choice" "choose-bright" safa.id
        "‘The bright one,’ Safa says. ‘It can be the boat coming in.’ She wants the sound before her quiet line, not in the middle of it. June asks for a little space after the knock so she can turn back to Safa. Zaki agrees to set the key by the tin. He still holds it while Safa decides where she will stand."
        "Safa chose a bright knock and a pause."
        :after #("compare")
        :group "knock-choice"
        :pattern "choose the bright knock with ?thing")

      (Beat "bright-place" "place-bright-key" zaki.id
        "Zaki lowers the bench key onto the tray, with its round edge just touching the tin. He lets go and moves his hand away. The key lies in sight beside the tin; the page remains on the paving. ‘You can tap the tin for Safa,’ he says. ‘I will take the key back when we are done.’ Safa waits with her mouth closed."
        "Zaki placed the actual key on the tray."
        :after #("bright-choice")
        :reveal #(#(key.id tray))
        :pattern "place the key for the knock with ?thing")

      (Beat "bright-tap" "tap-bright-tin" tin
        "You tap the tin with a fingertip. It knocks against the key: clink! June's eyes go to the tray at once. Safa holds up a hand and waits until June looks back. The sound is sharper than a bell heard from far away, but it does not last long. ‘Again, but let me have that little bit of quiet after it,’ June says."
        "The key and tin made a bright knock."
        :after #("bright-place")
        :pattern "tap ?thing for the bright knock")

      (Beat "bright-listen" "listen-bright" june.id
        "You tap once more. June looks at the tray, then at Safa. Safa waits for her and says, ‘The little boat came home at dusk.’ June hears every word. ‘I thought the loud sound would spoil it,’ she says. ‘Instead, the quiet after it made me ready.’ Safa smiles at the tray but does not touch the key."
        "June heard the quiet line after the bright knock and a pause."
        :after #("bright-tap")
        :pattern "listen after the bright knock with ?thing")

      (Beat "bright-end" "finish-bright" safa.id
        "Safa gives the boat a little bow, as if it can see her. ‘It can come in with a clink,’ she says, ‘and then everybody has to wait for dusk.’ June laughs quietly. Zaki leaves the key on the tray for this moment, beside the tin. The page is still on the paving, with its corner turned up."
        "Safa finished the bright version with the key on the tray."
        :after #("bright-listen")
        :pattern "finish the bright rehearsal with ?thing")

      (Beat "soft-choice" "choose-soft" safa.id
        "Safa shakes her head at the bright idea. ‘The boat is tired. I want a small sound.’ June thinks a softer knock may let her stay facing Safa. Zaki offers the cloth from the tray and keeps the key in his hand. Safa points to the tin, but the cloth has not been moved yet. She asks you to cover it."
        "Safa chose a soft knock; the cloth is still on the tray."
        :after #("compare")
        :group "knock-choice"
        :pattern "choose the soft knock with ?thing")

      (Beat "soft-cover" "cover-soft-tin" cloth
        "You lift the cloth from the tray and fold it over the tin. Its ends hang down on either side, leaving the tray and the page clear. Zaki keeps the key in his hand. Safa presses one finger against the cloth and then takes it away. ‘Now try,’ she says. June leans forward, watching Safa rather than the corner."
        "The cloth is on the tin."
        :after #("soft-choice")
        :reveal #(#(cloth tin))
        :pattern "fold ?thing over the tin")

      (Beat "soft-tap" "tap-soft-tin" zaki.id
        "You tap the covered tin. The knock is a dull little thump; there is no clink from the key in Zaki's hand. He looks surprised. ‘I thought covering it would leave us with no sound at all.’ Safa taps it once herself and hears the same small thump. June has not had to turn away to find where it came from."
        "The covered tin made a soft knock."
        :after #("soft-cover")
        :pattern "try the covered tin with ?thing")

      (Beat "soft-listen" "listen-soft" june.id
        "Safa gives the covered tin a small tap and says, ‘The little boat came home at dusk.’ June hears the whole line. ‘I could stay with your face that time,’ she says. Safa tries the last two words even more quietly, and June asks her to say them once again. Safa does, a little less softly, and June nods."
        "June heard the line after the soft knock."
        :after #("soft-tap")
        :pattern "listen after the soft knock with ?thing")

      (Beat "soft-end" "finish-soft" safa.id
        "Safa gives the covered tin a final gentle tap. ‘The boat is home,’ she says. June keeps looking at her until the last word is finished. Zaki holds the key, ready to return it to the workshop, while the cloth stays over the tin. The page remains on the paving. Safa reaches for it only with her eyes."
        "Safa finished the soft version with the cloth on the tin."
        :after #("soft-listen")
        :pattern "finish the soft rehearsal with ?thing")

      (Beat "key-purpose" "ask-key-purpose" zaki.id
        "‘It is the bench key, not a key to carry home,’ Zaki says. ‘The workshop uses it to adjust things. I took it out to wipe it and will bring it back.’ He rubs a thumb against his other hand. ‘It has a firm grip, but that does not stop me knocking it against a tin when I am not watching.’"
        "Zaki explained the key's use and his errand."
        :after #("trace")
        :pattern "ask ?thing why the key came out")

      (Beat "first-guess" "ask-first-guess" safa.id
        "‘I heard a clink and thought of a bell,’ Safa says. ‘Then I looked for a bell instead of finishing.’ She puts her hands on the sides of her face to show you how quickly her head turned. ‘June turned too. We both missed my last words.’ She grins at June. ‘Next time I want you looking at me when the boat comes home.’"
        "Safa described her first guess and its effect."
        :after #("false-bell")
        :pattern "ask ?thing about the first guess")

      (Beat "audience-place" "ask-audience-place" june.id
        "June shows you where she has been standing, with a clear view of Safa on the public path. ‘I do not need a big voice,’ she says. ‘I do need to know when to listen for the little one.’ She glances toward Safa and smiles. ‘A sound can catch my attention. I would like a moment to give it back.’"
        "June explained what helps her listen."
        :after #("first-listen")
        :pattern "ask ?thing about listening from here")

      (Beat "hook" "ask-hook" zaki.id
        "Zaki points toward the workshop. ‘The key belongs at the Copper Key Box. There is a hook for it there.’ He says he can take it back himself when Safa is finished. ‘I came out for a wipe, not a long trip. Then I heard we had an audience and stayed.’ Safa tells him one person is an excellent audience."
        "Zaki described where the workshop keeps its key."
        :after #("trace")
        :pattern "ask ?thing about the key hook")
    )
    :rooms [road.id box.id]
    :closed [box.id]
    :cast {zaki.id road.id
           safa.id road.id
           june.id road.id}
    :props {key.id zaki.id
            tray road.id
            tin tray
            cloth tray
            page tray
            patch road.id}
    :local {tray (Entity "feature" "the rehearsal tray" #("tray")
                   "A small tray with room for a tin and a key.")
            tin (Entity "feature" "the little tin" #("tin")
                  "A little tin with a hard rim.")
            cloth (Entity "feature" "the wiping cloth" #("cloth")
                    "A soft cloth, large enough to fold over the tin.")
            page (Entity "feature" "Safa's page" #("page")
                   "A page with Safa's story on it.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the tray.")}
    :fixtures [key.id tray tin cloth page patch]
    :open-holders {tray "on" tin "on" patch "on"}
    :aliases {zaki.id #("zaki")
              safa.id #("safa")
              june.id #("june")
              key.id #("bench key" "key")}
    :details {road.id "Pond Walk is a paved public street. The workshop stands beside it, and there is room by the path for a small rehearsal."
              box.id "The Copper Key Box is a workshop at 44 Pond Walk. Its staff space is closed to visitors."}
    :answers {"where is the bench key" key-place
              "where is the page" page-place
              "where is the cloth" cloth-place
              "what is safas plan" sound-plan
              "what was the first sound" first-sound
              "what did june hear" june-hearing}
    :village v))

(setv common
  #("invite safa to begin again"
    "follow the bell with safa"
    "what was the first sound"
    "trace the knock with zaki"
    "what was the first sound"
    "where is the page"
    "slide page clear of the tin"
    "where is the page"
    "hear the first line with june"
    "give a quiet cue to safa"
    "compare the knocks with june"
    "what is safas plan"))

(setv bright-route
  #("where is the bench key"
    "choose the bright knock with safa"
    "what is safas plan"
    "where is the bench key"
    "place the key for the knock with zaki"
    "where is the bench key"
    "what is safas plan"
    "tap tin for the bright knock"
    "listen after the bright knock with june"
    "what did june hear"
    "finish the bright rehearsal with safa"
    "where is the bench key"))

(setv soft-route
  #("where is the bench key"
    "choose the soft knock with safa"
    "what is safas plan"
    "where is the cloth"
    "fold cloth over the tin"
    "where is the cloth"
    "where is the bench key"
    "what is safas plan"
    "try the covered tin with zaki"
    "listen after the soft knock with june"
    "what did june hear"
    "finish the soft rehearsal with safa"
    "where is the bench key"))

(setv extra
  #("ask zaki why the key came out"
    "ask safa about the first guess"
    "ask june about listening from here"
    "ask zaki about the key hook"))

(setv walkthroughs
  {"bright-end" (+ common bright-route)
   "soft-end" (+ common soft-route)})

(setv optional-walkthroughs
  {"bright-end" (+ common extra bright-route)
   "soft-end" (+ common extra soft-route)})
