"Zaki and Safa give a paper crown two possible homes."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "coppermead-25-pond-walk-doormat")
      home (v.fact "coppermead-25-pond-walk")
      road (v.fact "pond-walk")
      zaki (v.fact "zaki-ames")
      safa (v.fact "safa-ames")
      tray "crown-tale-tray"
      patch "crown-tale-patch"
      crown "crown-tale-crown"
      boot "crown-tale-boot"
      fish "crown-tale-fish"
      paper-mat "crown-tale-paper-mat")

(assert (and (= (mat.one "owner") home.id)
             (= (mat.attribute "base") "coir")))
(assert (not (mat.allowed? "shift" zaki.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in "bell-green" (road.targets "joins"))))
(assert (and (= (get zaki.fields "pronouns") "he")
             (= (get safa.fields "pronouns") "she")
             (in zaki.id (safa.targets "parent"))))

(setv entry-room road.id
      anchor-facts #("coppermead-25-pond-walk-doormat"
                     "coppermead-25-pond-walk"
                     "pond-walk"
                     "zaki-ames"
                     "safa-ames"))

(defn crown-place [w] (at-item w crown))
(defn boot-place [w] (at-item w boot))
(defn fish-place [w] (at-item w fish))
(defn real-mat-place [w] (at-item w mat.id))

(defn crown-trouble [w]
  (cond
    (in "rescue-crown" w.story)
      "Zaki tipped the tray and the crown fell. You lifted it back; its place may have changed since then."
    (in "slip" w.story)
      "Zaki tipped the tray. The crown fell onto the patch; nobody has lifted it back yet."
    True
      "Zaki is trying to set the crown on the fish. He has not tipped the tray yet."))

(defn story-beginning [w]
  (cond
    (in "trouble" w.story)
      "The fish and the boot both want the crown. The blue mat in the story wants a clean floor."
    (in "beginning" w.story)
      "Zaki has told how a boot came to the blue mat and asked to be king."
    True
      "Zaki and Safa have not told you the beginning yet."))

(defn ending-state [w]
  (cond
    (in "march-end" w.story)
      "The boot is king for a march with hops, with the crown on its head."
    (in "splash-end" w.story)
      "The fish is queen of a paper pond, with the crown on her head."
    (in "march-tale" w.story)
      "The boot has been given the crown for the march; the story is still going."
    (in "splash-tale" w.story)
      "The fish has been given the crown for the pond; the story is still going."
    (in "crown-boot" w.story)
      "The crown is on the boot, ready for the march in the story."
    (in "crown-fish" w.story)
      "The crown is on the fish, ready for the pond in the story."
    (in "choose-march" w.story)
      "You chose the march for the boot. The choice did not move the crown."
    (in "choose-splash" w.story)
      "You chose the fish's pond. The choice did not move the crown."
    True
      "No ending has been chosen."))

(setv story-type
  (connected-story
    "Safa and the Crown That Wouldn't Sit"
    road.id
    "On Pond Walk, Zaki is trying to set a tiny paper crown on a paper fish. Safa holds a tray steady with one finger and says, ‘That fish is not a king yet!’ The crown wobbles. Beside the fish stand a paper boot and a blue paper oval. Zaki says the oval is a mat in their story, not the real doormat at home."
    "Help Safa and Zaki tell their story, and decide who gets the crown."
    {"march-end" #("boot-march" "The paper boot wears the crown on the blue paper mat.")
     "splash-end" #("fish-pond" "The paper fish wears the crown; the boot waits on the patch.")}
    #(
      (Beat "slip" "watch-slip" zaki.id
        "Zaki reaches for the fish, but his sleeve tips the tray. The crown flutters onto a clear patch of pavement. ‘Look,’ he says, ‘the king of the air!’ Safa bends close and shakes her head. ‘It can't be king of the air. It's on the ground.’ Zaki looks at the empty place on the tray and laughs. His attempt has made the crown harder to use."
        "Zaki tipped the tray and the crown fell."
        :reveal #(#(crown patch))
        :pattern "watch the slip with ?thing")

      (Beat "rescue-crown" "lift-crown" crown
        "You lift the little crown from the patch and set it back on the tray. It is a ring of yellow paper with three uneven points. Safa peers at it. ‘That one is the tallest because I was in a hurry,’ she says. Zaki brings his sleeve away from the tray. The fish and the boot are still waiting beside the blue oval."
        "The visitor returned the crown to the tray."
        :after #("slip")
        :reveal #(#(crown tray))
        :pattern "lift ?thing to the tray")

      (Beat "beginning" "hear-beginning" zaki.id
        "Zaki lowers his voice. ‘Once there was a boot who wanted to be king. He came to a blue mat and said, “I have a very important foot in me.”’ Zaki gives the paper boot a deep bow without moving it. ‘The mat said, “Then the foot can wipe.”’ Safa makes a loud rubbing sound with her own boots and nearly laughs over the next line."
        "Zaki began the story of the boot and the mat."
        :after #("rescue-crown")
        :pattern "hear the beginning from ?thing")

      (Beat "trouble" "hear-trouble" safa.id
        "‘Then a fish came along,’ Safa says. ‘She wanted the crown too. She said she could be queen of a pond, but she hadn't got a pond.’ Zaki asks why a fish was walking on a path. ‘She wasn't,’ Safa says. ‘She was waiting for the story to make her a pond.’ She points at the paper fish and gives you a very stern look."
        "Safa gave the fish a wish and a problem."
        :after #("beginning")
        :pattern "hear the trouble from ?thing")

      (Beat "test" "test-crown" zaki.id
        "Zaki points to the wide ring of the crown and the narrow paper fish. ‘I thought it would sit by itself,’ he says. He presses the air above the tray with one finger, then stops short of touching the pieces. Safa shows him the folded edge on the fish and the flat top of the boot. ‘You have to choose a head first, Dad.’ Zaki admits that she is right."
        "Safa showed Zaki two places where the crown could rest."
        :after #("trouble")
        :pattern "test the crown idea with ?thing")

      (Beat "invite" "invite-choice" safa.id
        "Safa asks you to be the listener who decides the end. ‘The boot can have a march, or the fish can have a pond. They can't both wear my one crown.’ Zaki offers to tell either end in his best grand voice. Safa says his grand voice sounds like a hungry cupboard. He opens his mouth to disagree, then shuts it with a wooden clack."
        "Safa invited the listener to choose an ending."
        :after #("test")
        :pattern "invite an ending with ?thing")

      (Beat "choose-march" "choose-march" safa.id
        "You choose the march for the boot. Safa nods and makes a little sound of a march with her tongue. ‘He'll need somewhere to march,’ she says, looking at the blue paper oval. Zaki draws himself up as if a whole crowd were waiting to hear him. The choice is made, but the crown remains where it is; you have not put it on the boot."
        "The visitor chose the march for the boot."
        :after #("invite")
        :group "crown-ending"
        :pattern "choose the march with ?thing")

      (Beat "crown-boot" "crown-boot" boot
        "You lift the crown and settle it on the flat top of the paper boot. One tall point leans over its paper toe. Safa watches it hold and gives a short, pleased clap. ‘Now he's king of boots,’ she says. Zaki gives an important cough. The fish remains on the tray, looking toward the blue oval with its one drawn eye."
        "The visitor set the crown on the boot."
        :after #("choose-march")
        :reveal #(#(crown boot))
        :pattern "crown ?thing for the march")

      (Beat "march-tale" "tell-march" zaki.id
        "‘King Boot called for a march,’ Zaki says. ‘But the mat said, “First, wipe.” The king said, “Kings do not wipe.” The mat said, “Then kings do not come in.”’ Safa makes the little rubbing sound again. Zaki puts a hand over his heart. ‘The king had never met a mat with a voice so loud.’ Safa says the mat is not finished yet."
        "Zaki told how the mat stopped the king's march."
        :after #("crown-boot")
        :pattern "tell the march with ?thing")

      (Beat "march-step" "step-march" safa.id
        "‘The king said sorry,’ Safa tells you. ‘Then he wiped and began to hop so hard that his foot came out and marched on its own.’ She sets the paper boot with the crown on the blue paper mat. Zaki makes one step sound, then another much farther away. Safa points after the imaginary foot. ‘Come back! You haven't got a crown!’"
        "Safa moved the boot with the crown onto the paper mat."
        :after #("march-tale")
        :reveal #(#(boot paper-mat))
        :pattern "give the march a step with ?thing")

      (Beat "march-end" "finish-march" safa.id
        "Safa lets the foot that ran away return in three enormous imaginary hops. ‘The king put it back inside, and they marched together. The mat said, “Much better.”’ Zaki tries the wooden cupboard voice again and gets a laugh out of her. The little crown stays on the boot, and the boot stays on the blue paper mat while the two of them bow to their listener."
        "The march of the boot with the crown ended on the paper mat."
        :after #("march-step")
        :pattern "finish the march with ?thing")

      (Beat "choose-splash" "choose-splash" safa.id
        "You choose a pond for the fish. Safa puts both hands over her mouth and makes a soft plip plop sound. Zaki asks whether a king is allowed to swim in his boots. ‘He's not the king,’ Safa says. ‘You have to wait and hear.’ The choice is made, but the crown remains where it is; you have not put it on the fish."
        "The visitor chose the fish's pond."
        :after #("invite")
        :group "crown-ending"
        :pattern "choose the pond with ?thing")

      (Beat "crown-fish" "crown-fish" fish
        "You lift the crown and balance it on the folded edge of the paper fish. The tall point leans toward her drawn eye, but the ring stays in place. Safa gives a short, pleased clap. ‘Now she's queen of the pond,’ she says. Zaki bends close to the tray. ‘There's still the small matter of making the pond,’ he says."
        "The visitor set the crown on the fish."
        :after #("choose-splash")
        :reveal #(#(crown fish))
        :pattern "crown ?thing for the pond")

      (Beat "splash-tale" "tell-splash" safa.id
        "‘The fish asked the mat for a pond,’ Safa says. ‘The mat said, “I'm a mat, not a tap.” So the fish asked the boot. The boot said, “I can hold water, but I don't want it inside me.”’ Zaki makes a wet slosh sound. Safa gives him a stern look. ‘There isn't any water yet, Dad. You have to wait.’"
        "Safa told how the fish asked for a pond."
        :after #("crown-fish")
        :pattern "tell the pond tale with ?thing")

      (Beat "splash-step" "step-splash" zaki.id
        "‘The boot had an idea,’ Zaki says. ‘He stepped aside, and there was a big blue pond behind him!’ He moves the paper boot from the tray to the clear patch. The blue paper oval stays on the tray, beside the fish with the crown. Safa squints at it. ‘That's the mat,’ she says. Zaki whispers, ‘In our story it can be both.’"
        "Zaki moved the boot aside to show the paper pond."
        :after #("splash-tale")
        :reveal #(#(boot patch))
        :pattern "make room for the pond with ?thing")

      (Beat "splash-end" "finish-splash" safa.id
        "Safa considers the blue oval, then gives a small nod. ‘The queen said thank you. She swam all the way across and all the way back, and she didn't get the mat wet at all.’ Zaki makes his sloshing sound at last. Safa adds three little bubbles. The fish keeps her crown on the tray, and the boot waits on the pavement patch."
        "The story of the fish with the crown and the pond ended."
        :after #("splash-step")
        :pattern "finish the pond tale with ?thing")

      (Beat "mat-memory" "ask-mat" safa.id
        "Safa points toward home, not toward the tray. ‘Our real mat is blue too,’ she says. ‘It's oval, and it feels different from paper. I wipe my boots on it.’ Zaki says it is made of coir. The blue oval on the tray is only a piece for their story; nobody has brought the real mat out to the street."
        "Safa distinguished the real mat from the paper one."
        :after #("slip")
        :pattern "ask ?thing about the real mat")

      (Beat "tall-point" "ask-point" safa.id
        "Safa shows you the three points on the little crown. ‘I cut the tall one first. Then Dad said dinner was ready, so I made the others fast.’ Zaki says the tall point looks like a huge peak. Safa says it looks like a tooth that needs brushing. They both try to keep straight faces, and Zaki is the first to fail."
        "Safa explained the uneven points of the crown."
        :after #("rescue-crown")
        :pattern "ask ?thing about the tall point")

      (Beat "boot-voice" "ask-voice" zaki.id
        "Zaki tries out the voice of the boot, low and important. ‘I am much too important to wipe.’ Safa answers as the mat, in a voice so small that you have to lean close: ‘Then wait outside.’ Zaki puts a hand to his ear and asks her to say it again. She does, just as quietly. He looks more afraid the second time."
        "Zaki and Safa tried the boot and mat voices."
        :after #("beginning")
        :pattern "ask ?thing for the boot voice")

      (Beat "fish-name" "ask-name" safa.id
        "‘Does the fish have a name?’ you ask. Safa thinks for a moment. ‘Not yet. She might want to choose it herself.’ Zaki suggests Queen Splash. Safa's nose creases. ‘That's a sound, not a name.’ He suggests Queen Cupboard instead, and she laughs so hard that she has to stop him before he can suggest a third one."
        "Safa considered a name for the fish."
        :after #("trouble")
        :pattern "ask ?thing for the fish name")

      (Beat "crown-making" "ask-making" zaki.id
        "Zaki says Safa made the crown from a strip of yellow paper and folded the ends together. ‘I offered to make all the points the same height,’ he says. Safa gives him a look. ‘And I said no. A crown needs one point that can see over the others.’ Zaki admits he had not thought of that use for a tall point."
        "Zaki remembered how Safa made the crown."
        :after #("rescue-crown")
        :pattern "ask ?thing about making the crown")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {zaki.id road.id safa.id road.id}
    :props {mat.id home.id
            tray road.id
            patch road.id
            crown tray
            boot tray
            fish tray
            paper-mat tray}
    :local {
      tray (Entity "feature" "the story tray" #("tray")
        "A small tray holds the paper pieces for Safa and Zaki's story.")
      patch (Entity "feature" "the pavement patch" #("patch")
        "A clear patch of pavement beside the tray.")
      crown (Entity "feature" "the paper crown" #("crown")
        "A yellow paper ring has three points, one taller than the others.")
      boot (Entity "feature" "the paper boot" #("boot")
        "A paper boot has a flat top and a long toe.")
      fish (Entity "feature" "the paper fish" #("fish")
        "A paper fish has one drawn eye and a folded edge.")
      paper-mat (Entity "feature" "the blue paper mat" #("paper mat" "blue oval")
        "A blue paper oval stands for the mat in the story. It is not the real doormat.")
    }
    :details {mat.id "The oval blue doormat is made of coir. Its gray trim is around a plain face."}
    :aliases {zaki.id #("zaki")
              safa.id #("safa")
              mat.id #("doormat" "real mat")}
    :fixtures [mat.id tray patch crown boot fish paper-mat]
    :open-holders {tray "on" patch "on" boot "on" fish "on" paper-mat "on"}
    :answers {"where is the crown" crown-place
              "where is the paper boot" boot-place
              "where is the paper fish" fish-place
              "where is the real mat" real-mat-place
              "what happened to the crown" crown-trouble
              "how does the story begin" story-beginning
              "what ending are they telling" ending-state}
    :village v))

(setv common
  #("watch the slip with zaki"
    "lift crown to the tray"
    "hear the beginning from zaki"
    "hear the trouble from safa"
    "test the crown idea with zaki"
    "invite an ending with safa"))

(setv march-route
  #("choose the march with safa"
    "crown boot for the march"
    "tell the march with zaki"
    "give the march a step with safa"
    "finish the march with safa"))

(setv splash-route
  #("choose the pond with safa"
    "crown fish for the pond"
    "tell the pond tale with safa"
    "make room for the pond with zaki"
    "finish the pond tale with safa"))

(setv walkthroughs
  {"march-end" (+ common march-route)
   "splash-end" (+ common splash-route)})

(setv optional-walkthroughs
  {"march-end"
    (+ common
       #("ask safa about the real mat"
         "ask safa about the tall point"
         "ask zaki for the boot voice"
         "ask safa for the fish name"
         "ask zaki about making the crown")
       march-route)
   "splash-end"
    (+ common
       #("ask safa about the real mat"
         "ask safa about the tall point"
         "ask zaki for the boot voice"
         "ask safa for the fish name"
         "ask zaki about making the crown")
       splash-route)})
