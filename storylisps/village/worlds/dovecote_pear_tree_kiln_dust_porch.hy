"Jo and Tari find a new cue on the Dust Porch."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      porch (v.fact "pear-tree-kiln-dust-porch")
      street (v.fact "church-spinney")
      kiln (v.fact "pear-tree-kiln")
      jo (v.fact "jo-reed")
      tari (v.fact "tari-okoro")
      bell "porch-cue-bell"
      cloth "porch-cue-cloth"
      card "porch-cue-card"
      counter "porch-cue-counter"
      peg "porch-cue-peg"
      ledge "porch-cue-ledge")

(assert (and (= (get porch.fields "access") "public")
             (= (get porch.fields "setting") "outside")))
(assert (and (= (porch.attribute "ground") "stone")
             (= (porch.attribute "sound") "low")))
(assert (and (= (porch.one "street") street.id)
             (= (porch.one "building") kiln.id)))
(assert (and (= (get kiln.fields "access") "staff")
             (in tari.id (kiln.targets "workers"))))
(assert (and (= (get jo.fields "pronouns") "they")
             (= (get tari.fields "pronouns") "she")))

(setv entry-room street.id
      anchor-facts #("pear-tree-kiln-dust-porch" "church-spinney"
                     "pear-tree-kiln" "jo-reed" "tari-okoro"))

(defn bell-place [w] (at-item w bell))
(defn card-place [w] (at-item w card))
(defn cloth-place [w] (at-item w cloth))

(defn cue-choice [w]
  (cond
    (in "choose-sight" w.story)
      "Jo chose a card to see. The choice alone did not move it."
    (in "choose-sound" w.story)
      "Jo chose the bell to hear. The choice alone did not move it."
    (in "discuss" w.story)
      "Jo is deciding between a card to see and a bell to hear."
    True "Jo has not yet made a choice about a new cue."))

(defn bell-history [w]
  (cond
    (in "try-sound" w.story)
      "Tari heard Jo ring the bell on the peg. Earlier, the cloth made Tari's tap hard to hear."
    (in "muffle" w.story)
      "Tari tapped the wrapped bell, but the cloth made it hard to hear. That was an earlier test."
    True "Tari has not yet tried the bell on the porch."))

(defn promise-state [w]
  (if (in "promise" w.story)
    "Tari remembers promising Jo that she would ask before ringing Jo's bell. Jo asked her to try it today."
    "Tari has not yet told you about her promise to Jo."))

(defn sight-history [w]
  (cond
    (in "try-sight" w.story)
      "Tari saw the raised blue card from the porch path."
    (in "test-flat" w.story)
      "Tari could not see the blue face of the card while it lay flat on the counter."
    True "Tari has not yet tried to see the card from the porch path."))

(setv story-type
  (connected-story
    "Jo's Quiet Bell"
    street.id
    "Jo lifts a hand on Church Spinney and waits. Nothing rings. Tari looks up from the kiln door. ‘I thought I heard your bell,’ she says. ‘Only my boot,’ says Jo. Their little bell is in their hand, and Tari has a folded cloth. The air is still; even their steps sound clear on the paving."
    "Help Jo and Tari find a cue that works on the Dust Porch."
    {"sight-end" #("blue-card" "The blue card stays raised on the porch peg.")
     "sound-end" #("clear-bell" "Jo's bell stays hanging from the porch peg.")}
    #(
      (Beat "listen" "listen-together" jo.id
        "Jo gives the bell a little shake, but keeps a finger inside it. There is only a faint click. ‘That's what I missed,’ they say, letting go. ‘The clear sound means I'm here.’ Tari smiles. ‘I heard your boot and thought it was the bell.’ Jo lends her the bell and asks her to try it on the porch."
        "Jo lent Tari the bell and asked her to try it."
        :reveal #(#(bell tari.id))
        :pattern "listen with ?thing")

      (Beat "invite" "invite-porch" tari.id
        "Tari holds the bell up to the soft light. ‘Let's try it where I can see the path,’ she says. Jo points to the Dust Porch beside the kiln. Tari and Jo walk over to the porch, with the bell still in Tari's hand. Jo calls back, ‘Come along. I want you to hear it too.’"
        "Jo and Tari went to the Dust Porch."
        :after #("listen")
        :reveal #(#(jo.id porch.id) #(tari.id porch.id))
        :pattern "invite ?thing to the porch")

      (Beat "muffle" "wrap-and-tap" tari.id
        "Tari sets the bell on the public counter and folds her cloth over it. ‘This will stop it rolling,’ she says. She taps through the cloth. The sound is a dull little knock, not the clear ring Jo wanted. Tari looks surprised. ‘Oh. I covered the very thing I came to hear.’ Jo laughs, then listens again."
        "Tari's cloth muffled the bell."
        :after #("invite")
        :reveal #(#(bell counter) #(cloth counter))
        :pattern "ask ?thing to try the bell")

      (Beat "uncover" "uncover-bell" tari.id
        "You lift the cloth from the bell and fold it onto a low ledge. The bell is visible on the counter again, its small metal edge bright in the soft light. Tari taps the bare side with a finger. A clear note sounds and grows faint. ‘There it is,’ Jo says, though Tari is already looking toward the path."
        "The cloth is on the ledge and the bell is uncovered."
        :after #("muffle")
        :reveal #(#(cloth ledge))
        :pattern "uncover the bell with ?thing")

      (Beat "promise" "remember-promise" jo.id
        "Jo rests a hand beside the bell. ‘Tari promised she would ask me before ringing it,’ they say. ‘I used to jump when somebody else rang it close by.’ Tari nods. ‘You asked me to try it today. That doesn't mean I can ring it whenever I like.’ Jo says they can ring it themselves for a test."
        "Tari promised to ask Jo before ringing Jo's bell."
        :after #("uncover")
        :pattern "remember the promise with ?thing")

      (Beat "show-card" "show-blue-card" jo.id
        "Jo takes a small blue card from their bag and lays it on the counter beside the bell. One face is bright blue; the other is plain. ‘I brought this in case the bell wasn't enough,’ they say. Tari leans over it. ‘I could look for blue instead of listening. But can I see it from the path?’"
        "Jo placed the blue card on the counter."
        :after #("promise")
        :reveal #(#(card counter))
        :pattern "ask ?thing to show the card")

      (Beat "test-flat" "test-flat-card" tari.id
        "Tari steps back along the porch path and looks toward the counter. Jo leaves the card flat. ‘I can see the edge, but not the blue,’ Tari calls. She comes back and bends over the counter. ‘I thought a bright card would be easy. The angle matters too.’ Jo turns the card a little, still flat, and its blue face disappears again from Tari's low view."
        "Tari found that the flat card was hard to see from the path."
        :after #("show-card")
        :pattern "test the flat card with ?thing")

      (Beat "discuss" "weigh-two-cues" jo.id
        "Jo points to a peg beside the counter. ‘The card could stand there with its blue face toward the path. Or the bell could hang there, clear of the cloth.’ Tari likes the sound, but admits she sometimes looks up before she hears a small ring. ‘It's your bell and your call,’ she says. Jo asks you to help choose one cue to try."
        "Jo considered a raised card or a hanging bell."
        :after #("test-flat")
        :pattern "weigh the cues with ?thing")

      (Beat "choose-sight" "choose-blue-cue" jo.id
        "‘Let's try the blue card,’ Jo says after you point to it. ‘I can show it without making a sound, and Tari can look for it from the path.’ Tari turns toward the peg and holds her hand beside it to show the angle she has in mind. The card is still lying on the counter; nobody has raised it yet."
        "Jo chose the sight cue; the card is still on the counter."
        :after #("discuss") :group "cue-choice"
        :pattern "choose the blue cue with ?thing")

      (Beat "raise-card" "raise-blue-card" jo.id
        "You and Jo lift the card from the counter and set it upright on the peg, blue face toward the path. Jo lets go slowly. The card stays in place, with its bottom edge against the wood. The bell remains on the counter. Tari steps away without turning around yet. ‘Tell me when you're ready,’ she says."
        "The blue card is raised on the peg."
        :after #("choose-sight")
        :reveal #(#(card peg))
        :pattern "raise the card with ?thing")

      (Beat "try-sight" "try-raised-card" tari.id
        "Tari turns from the path. ‘Blue!’ she calls at once. Jo grins and asks her to take another step to the side. Tari does, and the card is still visible above the counter. ‘Much better than the flat edge,’ she says. Jo watches the card stay upright. The bell has not moved from its place on the counter."
        "Tari saw the raised card from the path."
        :after #("raise-card")
        :pattern "try the raised card with ?thing")

      (Beat "sight-end" "leave-blue-cue" jo.id
        "Jo leaves the card raised and stands beside Tari to see the blue face from the path. ‘I like that I can show you without calling,’ they say. Tari lifts a hand in answer. The bell is uncovered on the counter, ready for Jo to collect. A few soft steps pass on Church Spinney, but the card needs no sound."
        "The card remains raised and the bell remains on the counter."
        :after #("try-sight")
        :pattern "leave the blue cue with ?thing")

      (Beat "choose-sound" "choose-bell-cue" jo.id
        "‘Let's try the bell,’ Jo says after you point to it. ‘I want that clear note back.’ Tari looks toward the peg. ‘If it hangs free, the cloth won't stop it,’ she says. Jo agrees to ring it for the test. The bell is still on the counter, and the blue card is still lying flat beside it."
        "Jo chose the sound cue; the bell is still on the counter."
        :after #("discuss") :group "cue-choice"
        :pattern "choose the bell cue with ?thing")

      (Beat "hang-bell" "hang-clear-bell" jo.id
        "You lift the bell while Jo steadies the peg, then hang it from the wood. It has room to move without touching the counter or the folded cloth on the ledge. Jo puts a hand under it, ready to stop a swing. ‘That looks free,’ Tari says. The blue card remains flat on the counter, with its bright face up."
        "The bell hangs free on the peg."
        :after #("choose-sound")
        :reveal #(#(bell peg))
        :pattern "hang the bell with ?thing")

      (Beat "try-sound" "try-hanging-bell" jo.id
        "Tari turns her back and walks a few steps down the porch path. Jo gives the hanging bell one light ring. Its clear note reaches Tari, who lifts a hand without looking around. ‘That one I heard,’ she says. Jo catches the bell before it swings again. Tari comes back with a smile; the blue card is still flat on the counter."
        "Tari heard Jo ring the hanging bell."
        :after #("hang-bell")
        :pattern "ring the hanging bell with ?thing")

      (Beat "sound-end" "leave-bell-cue" tari.id
        "Tari stands by the path as Jo lets the bell come to rest on its peg. ‘One note is enough for me today,’ she says. Jo touches the blue card on the counter but leaves it flat. When Jo is ready to go, the bell is easy to reach; for now its metal edge catches a little soft light."
        "The bell remains on the peg and the card remains on the counter."
        :after #("try-sound")
        :pattern "leave the bell cue with ?thing")

      (Beat "boot-detail" "ask-about-boot" jo.id
        "Jo looks down at their boots. ‘I was trying to stop quietly, but the heel made that click on the paving.’ They try the same step again, away from the bell. It makes a short, hard sound. ‘Not much like a ring once you know,’ they say. Tari smiles. ‘I was expecting you. My ears did the rest.’"
        "Jo showed how the boot made the earlier click."
        :after #("listen")
        :pattern "ask ?thing about the boot")

      (Beat "cloth-detail" "ask-about-cloth" tari.id
        "‘I meant to keep the bell from rolling,’ Tari says. She rubs her fingers together as if feeling the fold of cloth again. ‘I didn't think about what the cloth would do to the sound.’ Jo says the dull knock was rather funny. Tari laughs. ‘Funny once I knew I hadn't broken your bell.’"
        "Tari explained why she wrapped the bell."
        :after #("muffle")
        :pattern "ask ?thing about the cloth")

      (Beat "promise-detail" "ask-about-promise" tari.id
        "Tari speaks softly. ‘Jo's bell is small, but a sudden ring close to an ear can still make somebody jump. I said I'd ask first.’ She glances at Jo. ‘Today Jo asked me for a test. If I want to ring it another time, I can ask again.’ Jo nods and curls a finger around the strap of their bag."
        "Tari explained why she asks before ringing Jo's bell."
        :after #("promise")
        :pattern "ask ?thing about the promise")

      (Beat "path-detail" "ask-about-path" tari.id
        "Tari points along the firm path by the porch. ‘From there I can look toward the counter without standing right beside it.’ She takes a step to show you, then comes back. ‘If I turn toward the street, though, I may be looking the other way. That's why I want Jo to decide which cue to try today.’"
        "Tari described her view from the porch path."
        :after #("discuss")
        :pattern "ask ?thing about the path")

      (Beat "jo-detail" "ask-about-waiting" jo.id
        "Jo runs a hand along the edge of their bag. ‘I don't mind waiting a little,’ they say. ‘I mind not knowing whether Tari has noticed me.’ They look toward the kiln door, then back at you. ‘A cue should let us find each other without either of us having to guess from a boot on the paving.’"
        "Jo explained what they want from a cue."
        :after #("invite")
        :pattern "ask ?thing about waiting")
    )
    :rooms [street.id porch.id kiln.id]
    :closed [kiln.id]
    :cast {jo.id street.id tari.id street.id}
    :props {bell jo.id cloth tari.id card jo.id
            counter porch.id peg porch.id ledge porch.id}
    :local {
      bell (Entity "feature" "Jo's bell" #("bell")
        "A small metal bell belonging to Jo.")
      cloth (Entity "feature" "the folded cloth" #("cloth")
        "Tari's soft folded cloth.")
      card (Entity "feature" "the blue card" #("card")
        "Jo's small card has one blue face and one plain face.")
      counter (Entity "feature" "the public counter" #("counter")
        "A counter on the Dust Porch, open to the public.")
      peg (Entity "feature" "the porch peg" #("peg")
        "A wooden peg beside the counter, visible from the path.")
      ledge (Entity "feature" "the low ledge" #("ledge")
        "A low ledge beside the porch counter.")}
    :fixtures [bell cloth card counter peg ledge]
    :open-holders {counter "on" peg "on" ledge "on"}
    :holder-covers {counter cloth}
    :aliases {jo.id #("jo") tari.id #("tari")}
    :answers {
      "where is jos bell" bell-place
      "where is the blue card" card-place
      "where is the cloth" cloth-place
      "which cue did jo choose" cue-choice
      "what happened to the bell" bell-history
      "what did tari promise" promise-state
      "what did tari see" sight-history}
    :village v))

(setv common
  #("listen with jo"
    "invite tari to the porch"
    "go to dust porch"
    "ask tari to try the bell"
    "uncover the bell with tari"
    "remember the promise with jo"
    "ask jo to show the card"
    "test the flat card with tari"
    "weigh the cues with jo"))

(setv sight-route
  #("choose the blue cue with jo"
    "raise the card with jo"
    "try the raised card with tari"
    "leave the blue cue with jo"))

(setv sound-route
  #("choose the bell cue with jo"
    "hang the bell with jo"
    "ring the hanging bell with jo"
    "leave the bell cue with tari"))

(setv walkthroughs
  {"sight-end" (+ common sight-route)
   "sound-end" (+ common sound-route)})

(setv optional-common
  #("listen with jo"
    "ask jo about the boot"
    "invite tari to the porch"
    "go to dust porch"
    "ask jo about waiting"
    "ask tari to try the bell"
    "ask tari about the cloth"
    "uncover the bell with tari"
    "remember the promise with jo"
    "ask tari about the promise"
    "ask jo to show the card"
    "test the flat card with tari"
    "weigh the cues with jo"
    "ask tari about the path"))

(setv optional-walkthroughs
  {"sight-end" (+ optional-common sight-route)
   "sound-end" (+ optional-common sound-route)})
