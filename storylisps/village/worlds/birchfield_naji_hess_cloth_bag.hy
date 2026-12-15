"Mae's loose sign and Naji's bag."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "naji-hess-cloth-bag")
      naji (v.fact "naji-hess")
      mae (v.fact "mae-cole")
      home (v.fact "birchfield-25-lime-fold")
      street (v.fact "lime-fold")
      patch "cloth-sign-patch"
      tray "cloth-sign-tray"
      sign "cloth-sign-loose"
      stack "cloth-sign-stack"
      cord "cloth-sign-cord")

(assert (= (bag.attribute "base") "cloth"))
(assert (= (bag.one "owner") naji.id))
(assert (and (bag.allowed? "lend" naji.id) (bag.allowed? "shift" naji.id)))
(assert (and (= (get naji.fields "pronouns") "he")
             (= (get mae.fields "pronouns") "she")))
(assert (and (= (street.attribute "access") "open")
             (= (get home.fields "access") "family")))

(setv entry-room street.id
      anchor-facts #("naji-hess-cloth-bag" "naji-hess" "mae-cole"
                     "birchfield-25-lime-fold" "lime-fold"))

(defn bag-place [w]
  (at-item w bag.id))

(defn sign-place [w]
  (cond
    (in "pack-sign" w.story)
      (if (in "set-bag" w.story)
        "The loose sign is inside the bag on the tray. Its edge is visible at the opening."
        "Mae has the bag. The loose sign is inside it, out of ordinary view.")
    (in "lift-sign" w.story)
      "The loose sign is on the tray, clear of the damp patch."
    True
      "The loose sign is on the patch beside the tray."))

(defn paper-place [w]
  (cond
    (in "empty-bag" w.story)
      "Mae's stack of signs is on the tray, outside the bag."
    (in "set-bag" w.story)
      "Mae's stack is inside the bag on the tray."
    True
      "Mae's stack is inside the bag she is holding."))

(defn promise-state [w]
  (cond
    (in "choose-extension" w.story)
      "Naji has agreed that Mae may keep the bag until she has carried the signs. He has not given it away."
    (in "choose-return" w.story)
      "Naji wants the bag back now. Mae may take her signs out before she returns it."
    (in "remember-promise" w.story)
      "Mae promised to return the bag when Naji needed it. She has not asked to keep it longer."
    True
      "Mae borrowed the bag from Naji. They have not yet spoken about when he needs it."))

(defn cord-state [w]
  (if (in "tie-stack" w.story)
    "The cord is around the stack on the tray."
    "The cord is beside the tray, not around the signs."))

(defn need-state [w]
  (cond
    (in "choose-return" w.story)
      "Naji wants to use his bag for a shop trip now."
    (in "choose-extension" w.story)
      "Naji has agreed to wait for his shop trip while Mae carries the signs."
    (in "remember-promise" w.story)
      "Naji needs his bag for a shop trip, but has not yet decided whether he can wait."
    True
      "Naji has come along the street; he has not yet explained what he needs."))

(setv story-type
  (connected-story
    "The Sign Beside Naji's Bag"
    street.id
    "A paper sign slides from Mae's arm and lands on a damp patch of Lime Fold. She reaches for it, then stops: Naji is calling her name. She has borrowed his cream cloth bag for a stack of signs, and he has come for it before her work is done. A low tray stands beside the patch; a short cord lies near its edge."
    "Help Naji and Mae deal with the loose sign and decide what happens to the borrowed bag."
    {"return-end" #("bag-returned" "Naji has his bag. Mae's signs are tied together on the tray.")
     "extend-end" #("loan-extended" "The bag is on the tray with Mae's signs inside, ready for her to carry.")}
    #(
      (Beat "hear-mae" "hear-mae" mae.id
        "Mae catches the rest of the papers against her coat. ‘Oh, that one got away.’ Her voice is warm, but her fingers stay tight around the bag handles. She had meant to carry the signs along the street together. Now one has landed apart from the others, and Naji is close enough to hear her call it a bad start."
        "Mae noticed the loose sign."
        :pattern "hear the surprise from ?thing")

      (Beat "remember-promise" "remember-promise" naji.id
        "Naji stops beside Mae. ‘I said you could borrow my bag,’ he says in a low voice. ‘You said you'd bring it back when I needed it.’ He wants it for a shop trip. Mae nods, looking at the bag rather than at him. ‘I remember. I didn't think my signs would take this long.’"
        "Naji recalled the return promise."
        :after #("hear-mae")
        :pattern "remember the promise with ?thing")

      (Beat "spot-mistake" "spot-mistake" mae.id
        "Mae points to the sign. ‘I put the loose one against my arm instead of inside the bag. I thought I could hold it there.’ A dark edge is spreading across the paper where it met the damp patch. She can still read the large letters. ‘That's my mistake. I don't want the others to get wet as well.’"
        "Mae saw the damp edge left by her mistake."
        :after #("remember-promise")
        :pattern "trace the wet edge with ?thing")

      (Beat "lift-sign" "lift-sign" mae.id
        "At Mae's nod, you lift the loose sign by its dry corner and lay it flat on the tray. The paper gives a soft crackle. Its dark edge stays visible against the pale surface, and the patch beneath it is empty. Mae bends to read the letters without touching the wet part. ‘Good. We can still use that side.’"
        "The visitor moved the loose sign onto the tray."
        :after #("spot-mistake")
        :reveal #(#(sign tray))
        :pattern "lift the loose sign for ?thing")

      (Beat "read-sign" "read-sign" mae.id
        "Mae reads the large words aloud: ‘Meet here at noon.’ She runs a finger above the dry letters, not across them. ‘These are for people waiting to meet one another. I still have to carry them to the right places.’ Naji looks at the dark edge. ‘The words are clear,’ he says. ‘The corner isn't the whole sign.’"
        "Mae checked that the words can still be read."
        :after #("lift-sign")
        :pattern "read the sign with ?thing")

      (Beat "weigh-options" "weigh-options" naji.id
        "Naji looks from Mae to the tray. ‘I could have the bag now and you could use the tray and cord for the papers. Or, if I can wait, I could lend it for longer.’ Mae smiles quickly. ‘I'd like to keep the signs together. But it is your bag, and I did promise to bring it back.’"
        "Naji considered return or a longer loan."
        :after #("read-sign")
        :pattern "weigh the choices with ?thing")

      (Beat "choose-return" "choose-return" naji.id
        "‘I need to go to the shop now,’ Naji says. ‘Please give it back.’ Mae nods at once. He tells her she may first take her own papers out of the bag. The bag stays in her hands while she gets ready; the choice alone has not moved it. The tray and the short cord are still beside them."
        "Naji chose to have the bag returned now."
        :after #("weigh-options")
        :group "bag-choice"
        :pattern "settle on return with ?thing")

      (Beat "empty-bag" "empty-bag" mae.id
        "Mae opens the bag and lifts out her stack of signs. She lays it on the tray beside the loose one, keeping the damp corner apart from the dry pages. ‘There. Nothing else of mine is in it.’ Naji waits with his hand open. The bag remains with Mae for the moment, its sides soft now that the papers are out."
        "Mae moved her stack from the bag to the tray."
        :after #("choose-return")
        :reveal #(#(stack tray))
        :pattern "unload the signs with ?thing")

      (Beat "return-bag" "return-bag" naji.id
        "At Naji's request, Mae passes the empty bag back to him. He takes the firm handles and lets the cream cloth hang at his side. ‘Thanks,’ he says, and gives her a quick smile. The bag is no longer with Mae. Her signs remain on the tray, with the loose sign's dark corner turned away from the stack."
        "Mae returned the actual bag to Naji."
        :after #("empty-bag")
        :reveal #(#(bag.id naji.id))
        :pattern "receive the bag with ?thing")

      (Beat "tie-stack" "tie-stack" mae.id
        "You bring the short cord around the stack while Mae holds the papers steady. She slips the dry part of the loose sign under the top loop, leaving its damp corner free. A gentle pull holds the pages together on the tray. ‘That's better than trying to hold one under my arm,’ she says. The cord stays around the stack."
        "The visitor tied Mae's signs together on the tray."
        :after #("return-bag")
        :reveal #(#(cord tray))
        :pattern "tie the papers for ?thing")

      (Beat "return-end" "return-end" naji.id
        "Naji tests the empty bag handles with his left hand. ‘I'll go to the shop, then,’ he says. Mae slides her fingers under the tied stack to see where she can grip it, but leaves it on the tray for the moment. ‘And I'll carry these together.’ The loose sign's dark edge is still visible beside the cord."
        "Naji has the bag; Mae's tied signs remain on the tray."
        :after #("tie-stack")
        :pattern "part after the return with ?thing")

      (Beat "choose-extension" "choose-extension" naji.id
        "Naji rubs a thumb over his sleeve. ‘The shop can wait a little. Mae, you can keep my bag until you've carried the signs.’ Mae lets out a breath. ‘Thank you. I'll bring it back after that.’ The bag is still in her hands. Naji has changed the time for this loan, not given the bag away."
        "Naji agreed to a longer loan."
        :after #("weigh-options")
        :group "bag-choice"
        :pattern "offer more time with ?thing")

      (Beat "pack-sign" "pack-sign" mae.id
        "Mae opens the bag wide. You slide the loose sign inside beside the stack, keeping its damp corner away from the other sheets. The sign disappears into the bag she is holding. ‘I should have done that in the first place,’ she says. Naji watches the opening, then asks her not to press the wet edge against the cloth."
        "The visitor placed the loose sign in the borrowed bag."
        :after #("choose-extension")
        :reveal #(#(sign bag.id))
        :pattern "slide the sign inside for ?thing")

      (Beat "set-bag" "set-bag" naji.id
        "Naji takes the handles just long enough to set his bag on the tray. Its soft sides settle around the signs, and the edge of the loose one shows at the opening. Mae keeps a hand near the tray without covering it. ‘Now I can see the corner,’ Naji says. The bag is no longer hidden in Mae's hands."
        "Naji moved his bag onto the tray."
        :after #("pack-sign")
        :reveal #(#(bag.id tray))
        :pattern "set the bag on the tray with ?thing")

      (Beat "fold-opening" "fold-opening" mae.id
        "Mae eases the top of the bag back so the damp corner has some air. She leaves the papers inside and the handles clear. ‘I can carry it like this without crushing that edge,’ she says. Naji looks at the opening and agrees. Neither moves the tray; the cream bag and the paper edge remain visible there."
        "Mae arranged the bag opening around the signs."
        :after #("set-bag")
        :pattern "ease the opening with ?thing")

      (Beat "extend-end" "extend-end" naji.id
        "Naji points along Lime Fold. ‘I'll wait for you here before I go to the shop.’ Mae touches the bag handle, then leaves it on the tray while she looks at the first sign. ‘I'll bring it straight back after I carry these.’ The papers are together inside the bag, and the damp edge can still be seen."
        "The longer loan is ready; the filled bag remains on the tray."
        :after #("fold-opening")
        :pattern "part after the new promise with ?thing")

      (Beat "ask-paper" "ask-paper" mae.id
        "‘I made the letters big so people could read them without coming right up to the paper,’ Mae says. She gives a little laugh. ‘I spent so long getting them straight that I forgot to put the last sign away.’ She remembers the loose sheet falling; she does not claim that it is still on the ground."
        "Mae explained the large letters."
        :after #("spot-mistake")
        :pattern "ask ?thing about the letters")

      (Beat "ask-bag" "ask-bag" naji.id
        "Naji describes his bag with a small, quick smile. ‘It's cream cloth with gray trim. I use it for the shop, and the handles fit my hand.’ He says he lent it to Mae because she asked him. ‘I didn't mean she could never borrow it again. I just wanted her to ask when the time changed.’"
        "Naji described his bag and the loan."
        :after #("remember-promise")
        :pattern "ask ?thing about the cloth")

      (Beat "ask-time" "ask-time" naji.id
        "‘I wanted to go to the shop before too much of the day went by,’ Naji says. ‘That doesn't tell Mae how long her signs will take, though.’ He looks down the street, then back at her. ‘If I wait for someone, I'd rather know what I'm waiting for than keep guessing every minute.’"
        "Naji explained why the time matters to him."
        :after #("remember-promise")
        :pattern "ask ?thing about his time")

      (Beat "ask-fall" "ask-fall" mae.id
        "Mae holds up her arm to show how she had pressed the sheet against her coat. ‘I thought that would leave both hands free. Then I turned to call Naji, and it slid.’ She heard the paper touch the ground before she saw the dark edge. She shakes her head at her own idea, not at Naji."
        "Mae described how the sign fell."
        :after #("spot-mistake")
        :pattern "ask ?thing how it fell")

      (Beat "ask-tray" "ask-tray" mae.id
        "Mae taps the edge of the low tray. ‘It gives us a flat place to work. The cord could keep a stack together if the bag has to go.’ She smiles at Naji. ‘Or the bag could stand here while we arrange the papers. Either way, the tray doesn't decide who gets to use your bag.’"
        "Mae described two uses for the tray."
        :after #("lift-sign")
        :pattern "ask ?thing about the tray")
     )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {naji.id street.id mae.id street.id}
    :props {bag.id mae.id
            patch street.id
            tray street.id
            sign patch
            stack bag.id
            cord street.id}
    :local {patch (Entity "feature" "the damp patch" #("patch")
                    "A small damp patch beside the public path.")
            tray (Entity "feature" "the low tray" #("tray")
                   "A low tray with a flat surface.")
            sign (Entity "feature" "the loose sign" #("sign")
                   "A paper sign with large letters and one dark, damp edge.")
            stack (Entity "feature" "the stack of signs" #("stack" "signs")
                    "Mae's stack of paper signs.")
            cord (Entity "feature" "the short cord" #("cord")
                   "A short length of cord, enough to go around a stack of paper.")}
    :fixtures [bag.id patch tray sign stack cord]
    :open-holders {patch "on" tray "on" bag.id "in"}
    :aliases {naji.id #("naji") mae.id #("mae") bag.id #("bag")}
    :answers {"where is najis bag" bag-place
              "where is the loose sign" sign-place
              "where are the other signs" paper-place
              "what was the promise" promise-state
              "where is the cord" cord-state
              "what does naji need" need-state}
    :village v))

(setv common
  #("hear the surprise from mae"
    "remember the promise with naji"
    "trace the wet edge with mae"
    "lift the loose sign for mae"
    "read the sign with mae"
    "weigh the choices with naji"))

(setv return-route
  #("settle on return with naji"
    "unload the signs with mae"
    "receive the bag with naji"
    "tie the papers for mae"
    "part after the return with naji"))

(setv extend-route
  #("offer more time with naji"
    "slide the sign inside for mae"
    "set the bag on the tray with naji"
    "ease the opening with mae"
    "part after the new promise with naji"))

(setv walkthroughs
  {"return-end" (+ common return-route)
   "extend-end" (+ common extend-route)})

(setv optional-walkthroughs
  {"return-end"
    (+ common
       #("ask mae about the letters"
         "ask naji about the cloth"
         "ask naji about his time"
         "ask mae how it fell"
         "ask mae about the tray")
       return-route)
   "extend-end"
    (+ common
       #("ask mae about the letters"
         "ask naji about the cloth"
         "ask naji about his time"
         "ask mae how it fell"
         "ask mae about the tray")
       extend-route)})
