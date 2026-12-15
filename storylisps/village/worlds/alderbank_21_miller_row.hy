"A tin on the curb gives two neighbors a reason to look twice."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "alderbank-21-miller-row")
      road (v.fact "miller-row")
      mara (v.fact "mara-venn")
      elin (v.fact "elin-venn")
      salim (v.fact "salim-dari")
      tin "venn-tin-lost-tin"
      curb "venn-tin-curb"
      tray "venn-tin-tray")

(assert (= (get home.fields "access") "family"))
(assert (and (= (get mara.fields "pronouns") "she")
             (= (get elin.fields "pronouns") "she")
             (= (get salim.fields "pronouns") "he")))
(assert (and (in mara.id (elin.targets "parent"))
             (in salim.id (mara.targets "neighbor"))))
(assert (and (in "mara-venn-pocket-tin" (mara.targets "owns"))
             (in "salim-dari-pocket-tin" (salim.targets "owns"))))
(assert (and (= (road.attribute "access") "open")
             (in "alder-close" (road.targets "joins"))
             (= (home.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("alderbank-21-miller-row" "miller-row"
                     "mara-venn" "elin-venn" "salim-dari"))

(defn tin-place [w]
  (at-item w tin))

(defn tin-view [w]
  (cond
    (= (.get w.positions tin) mara.id)
      "Mara has the tin in her hand. You can't inspect it from here."
    (= (.get w.positions tin) tray)
      "The tin is visible on the tray."
    (= (.get w.positions tin) curb)
      "The tin is visible on the curb."
    True "You can't see the tin here."))

(defn mark-state [w]
  (cond
    (in "turn-tin" w.story)
      "There is one scratch under the tin. Salim took a line of light for a second scratch."
    (in "guess-mara" w.story)
      "Mara guessed one scratch underneath. The underside hasn't been checked yet."
    (in "guess-salim" w.story)
      "Salim guessed two scratches underneath. The underside hasn't been checked yet."
    (in "set-test" w.story)
      "Elin wants each person to say what they expect underneath before the tin is turned."
    True "Nobody has checked the underside of the tin."))

(defn claim-state [w]
  (cond
    (in "turn-tin" w.story)
      "Mara's guess matched the scratch, but both have seen similar tins. The scratch doesn't settle whose tin this is."
    (and (in "hear-mara" w.story) (in "hear-salim" w.story))
      "Mara and Salim each have a pocket tin and each thinks the lost one could be theirs."
    (in "hear-mara" w.story)
      "Mara thinks the lost tin could be hers. Salim hasn't explained his claim yet."
    (in "hear-salim" w.story)
      "Salim thinks the lost tin could be his. Mara hasn't explained her claim yet."
    True "The owner of the tin isn't known."))

(defn plan-state [w]
  (cond
    (in "hand-end" w.story)
      "Mara is holding the tin while both neighbors look for another way to tell."
    (in "tray-end" w.story)
      "The tin is on the tray with Elin watching it while both neighbors look for another way to tell."
    (in "pass-tin" w.story)
      "Mara has the tin for now; the choice hasn't made her its owner."
    (in "slide-tin" w.story)
      "The tin is back on the tray, where Elin can watch it."
    (in "choose-hand" w.story)
      "Mara has agreed to hold the tin, but it hasn't been moved to her hand yet."
    (in "choose-tray" w.story)
      "Elin has agreed to watch the tin on the tray, but it hasn't been moved there yet."
    (in "weigh-claims" w.story)
      "The neighbors are ready to choose who or what will keep the tin for now."
    True "There is no plan for keeping the tin yet."))

(defn roll-state [w]
  (cond
    (in "catch-tin" w.story)
      "The visitor stopped the rocking tin on the tray."
    (in "hear-roll" w.story)
      "Elin saw the tin roll to the curb. It is still there."
    True "A tin is rocking at the curb."))

(setv story-type
  (connected-story
    "The Scratch Under the Tin"
    road.id
    "A small tin rocks at the curb on Miller Row. Elin has one boot beside it; Mara is reaching with a tray, and Salim has just said, ‘That might be mine.’ Mara looks up. ‘It might be mine, too.’ The tin gives a little metal click. There is room to stop it before it rolls again, but neither neighbour wants to lose a tin."
    "Stop the tin, test the claims of both neighbors and decide where it should wait."
    {"hand-end" #("tin-with-mara"
                   "Mara keeps the tin in her hand for now. Salim stays beside her; neither has claimed that the scratch proves ownership.")
     "tray-end" #("tin-on-tray"
                   "The tin stays visible on the tray with Elin watching. Mara and Salim can both look for a better way to tell whose it is.")}
    #(
      (Beat "hear-roll" "hear-roll" elin.id
        "‘It came down the path and made a turn,’ Elin says, holding her boot still. ‘I thought it would stop on the paving, but it didn't.’ The tin rocks against the low curb. Mara has a small tray in her hand, and Salim is close enough to see the lid. Elin asks you to help before another little turn sends the tin away."
        "Elin saw the tin reach the curb."
        :pattern "hear the roll with ?thing")

      (Beat "catch-tin" "catch-tin" mara.id
        "You take the tray from Mara for a moment and slide its edge under the rocking tin. It clicks onto the tray and stays there. Mara lets out a breath, then sets the tray flat beside the curb. ‘Thank you. I was trying not to send it farther,’ she says. Salim bends to look, keeping his hands away from the tin."
        "The visitor stopped the tin on the tray."
        :after #("hear-roll")
        :reveal #(#(tin tray))
        :pattern "steady the tin with ?thing")

      (Beat "trace-mark" "trace-mark" elin.id
        "Elin points to a faint line along the lid. ‘That looks like a mark, doesn't it?’ You shift your head, and the line moves with the light. It is only a reflection. Elin laughs once, then falls silent when both neighbors lean closer. ‘All right. We need something that stays where it is when we move.’"
        "Elin noticed that the line on the lid was light."
        :after #("catch-tin")
        :pattern "trace the light with ?thing")

      (Beat "hear-mara" "hear-mara" mara.id
        "Mara speaks softly. ‘I have a pocket tin. I remember taking it out before I came to the path, but I can't remember putting it back.’ She looks toward the gray trim of her front door, then at the little tin. ‘I want it back if it's mine. I don't want to carry Salim's off by mistake.’"
        "Mara explained why the tin could be hers."
        :after #("catch-tin")
        :pattern "hear the baker with ?thing")

      (Beat "hear-salim" "hear-salim" salim.id
        "Salim pats a pocket and finds it empty. ‘I have a pocket tin too. I had it with me earlier, or I thought I did.’ He gives Mara an awkward smile. ‘I was ready to say this one was mine when I saw it move. That's not much of a reason, is it?’ He wants to find his own tin, not simply have a tin."
        "Salim explained why the tin could be his."
        :after #("catch-tin")
        :pattern "hear the carpenter with ?thing")

      (Beat "set-test" "set-test" elin.id
        "Elin crouches without touching the tray. ‘Let's try the bottom. Don't turn it yet. Each of you tell me what you think is there, then we'll look.’ Mara folds her arms, and Salim takes a step back so that he can't see underneath. Elin asks you to listen to both answers before touching the tin."
        "Elin proposed a test of the underside."
        :after #("trace-mark" "hear-mara" "hear-salim")
        :pattern "set the test with ?thing")

      (Beat "guess-salim" "guess-salim" salim.id
        "‘Two scratches,’ Salim says. He holds up two fingers, close together. ‘I remember two lines on the bottom of a tin. One was lighter than the other.’ He doesn't reach for the tray. Elin repeats his answer aloud so that Mara and you can hear it clearly. Salim looks pleased to have remembered something more than the shape."
        "Salim guessed two scratches underneath."
        :after #("set-test")
        :pattern "collect the guess from ?thing")

      (Beat "guess-mara" "guess-mara" mara.id
        "‘One scratch, near the edge,’ Mara says. She draws a short line in the air with one finger. ‘I remember it catching the light when I held a tin up.’ Elin repeats that answer too. Mara gives Salim a quick smile. ‘If there's a whole drawing underneath, we'll both look a little funny.’ Salim says he can bear that."
        "Mara guessed one scratch near the edge."
        :after #("set-test")
        :pattern "record the guess from ?thing")

      (Beat "turn-tin" "turn-tin" elin.id
        "You lift the tin from the tray and turn it over on the curb. One scratch catches the light near its edge. Salim points to a second bright line, then moves his head. The line moves too. ‘Oh. That's light, not a scratch. I was sure there were two.’ Mara's guess fits, but she doesn't reach for the tin."
        "The underside has one scratch; Salim took light for another."
        :after #("guess-salim" "guess-mara")
        :reveal #(#(tin curb))
        :pattern "turn the tin with ?thing")

      (Beat "weigh-claims" "weigh-claims" elin.id
        "‘One is right,’ Elin says, ‘but does that tell us whose it is?’ Salim admits he has seen a scratch on a tin in Mara's hand before. Mara remembers seeing a similar tin with Salim. Neither can say whether this is the same one. Elin offers to watch it on the tray; Mara offers to hold it while they find another clue."
        "The matching guess does not settle ownership."
        :after #("turn-tin")
        :pattern "weigh the claims with ?thing")

      (Beat "choose-hand" "choose-hand" mara.id
        "You ask Mara to hold the tin for the moment. She opens her hand, but waits for you to bring it from the curb. ‘I'll keep it here with you,’ she says. Salim agrees, provided the two of them can still look for a better clue. The tin remains where it is; choosing Mara's hand has not moved it."
        "Mara agreed to hold the tin for now."
        :after #("weigh-claims")
        :group "tin-plan"
        :pattern "choose the hand with ?thing")

      (Beat "pass-tin" "pass-tin" mara.id
        "You lift the tin from the curb and place it in Mara's open hand. Her fingers close around the cool metal. ‘I'm holding it, not saying it's mine,’ she tells Salim. The scratch is no longer visible while she has it. Elin picks up the empty tray and sets it beside her boot, out of the way."
        "The visitor placed the tin in Mara's hand."
        :after #("choose-hand")
        :reveal #(#(tin mara.id))
        :pattern "settle the tin with ?thing")

      (Beat "hand-clue" "hand-clue" salim.id
        "Salim thinks for a moment. ‘I could check where I last used mine. If it's there, this one isn't it.’ Mara nods; she can check her own things as well. He looks at her closed hand, then back at her face. ‘Would you wait here while I do that?’ She says she will, and Elin says she can wait too."
        "Salim proposed looking for his own tin."
        :after #("pass-tin")
        :pattern "find another clue with ?thing")

      (Beat "hand-end" "hand-end" mara.id
        "Mara keeps her hand closed around the tin. ‘I'll be right here,’ she says. Salim points down the row, already thinking about where he last used his. Elin tells him not to forget to look in his other pocket first. He checks it, finds nothing, and gives her a smile. Mara waits beside the empty tray."
        "Mara holds the tin while Salim looks for a better clue."
        :after #("hand-clue")
        :pattern "leave the tin in hand with ?thing")

      (Beat "choose-tray" "choose-tray" elin.id
        "You ask Elin to watch the tin on the tray. ‘I can do that,’ she says, and brings the tray close to the curb. Mara and Salim agree that both will be able to see the tin there while they think of another clue. Elin doesn't lift it yet. It remains on the curb until you move it."
        "Elin agreed to watch the tin on the tray."
        :after #("weigh-claims")
        :group "tin-plan"
        :pattern "choose the tray with ?thing")

      (Beat "slide-tin" "slide-tin" elin.id
        "You lift the tin from the curb and set it back on the tray, with the scratch on the bottom facing up. Elin holds the tray flat on the paving. ‘There. I can see if it starts to move,’ she says. Mara and Salim crouch on opposite sides. The one scratch is visible to all three of you without anyone holding the tin."
        "The visitor placed the tin on the tray."
        :after #("choose-tray")
        :reveal #(#(tin tray))
        :pattern "return the tin with ?thing")

      (Beat "tray-clue" "tray-clue" salim.id
        "Salim studies the scratch without touching it. ‘I know why I was so sure now. I saw that line of light when I looked at a tin before.’ He moves his head again and watches it shift. Mara tries the same thing from her side. ‘We can both see how it happened,’ she says. Elin keeps the tray level."
        "Salim recognized how the reflection led to his mistake."
        :after #("slide-tin")
        :pattern "follow the light with ?thing")

      (Beat "tray-end" "tray-end" elin.id
        "Elin settles beside the tray, her boot clear of its edge. ‘I'll watch this while you look,’ she tells the neighbors. Mara points toward her front path; Salim pats his other pocket and shakes his head. Neither takes the tin. The scratch and the bright line are still there, and Elin can see the difference when she moves her head."
        "Elin watches the tin on the tray."
        :after #("tray-clue")
        :pattern "leave the tin on display with ?thing")

      (Beat "lid-talk" "lid-talk" elin.id
        "‘The lid looked different when I moved,’ Elin says. ‘I nearly called that line a scratch before I tried it from the other side.’ She tips her head to show you the little movement she made earlier. ‘I'm glad we looked twice. I didn't know a bit of light could make a line so straight on metal.’"
        "Elin described how she noticed the reflection."
        :after #("trace-mark")
        :pattern "ask ?thing about the lid")

      (Beat "memory-talk" "memory-talk" salim.id
        "Salim rubs a thumb along his empty pocket. ‘I remember a tin, and I remember two lines. I put those things together very quickly.’ He lifts his shoulders a little. ‘When Elin asked me to say it aloud, I thought I had a good answer. I'm glad she wanted to look underneath rather than just listen to me.’"
        "Salim described the memory behind his guess."
        :after #("guess-salim")
        :pattern "ask ?thing about remembering")

      (Beat "path-talk" "path-talk" mara.id
        "Mara glances toward the low step at 21 Miller Row. ‘I came out along the front path. I can't tell you exactly where I last had my tin, though. I was thinking about something else.’ She smiles at Elin. ‘You saw the roll. I only heard the click and turned around.’"
        "Mara distinguished what she heard from what Elin saw."
        :after #("hear-mara")
        :pattern "ask ?thing about the path")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {mara.id road.id elin.id road.id salim.id road.id}
    :props {tin curb curb road.id tray road.id}
    :local {tin (Entity "feature" "the lost tin" #("tin" "lost tin")
                        "A small metal pocket tin with a lid.")
            curb (Entity "feature" "the low curb" #("curb")
                         "A low curb beside the paving.")
            tray (Entity "feature" "the small tray" #("tray")
                         "A small flat tray with a low edge.")}
    :fixtures [tin curb tray]
    :open-holders {curb "on" tray "on"}
    :aliases {mara.id #("mara") elin.id #("elin") salim.id #("salim")}
    :answers {"where is the lost tin" tin-place
              "can i see the lost tin" tin-view
              "what is known about the mark" mark-state
              "whose tin is it" claim-state
              "what is the plan for the tin" plan-state
              "what happened at the curb" roll-state}
    :village v))

(setv common
  #("hear the roll with elin"
    "where is the lost tin"
    "steady the tin with mara"
    "where is the lost tin"
    "trace the light with elin"
    "hear the baker with mara"
    "hear the carpenter with salim"
    "set the test with elin"
    "collect the guess from salim"
    "record the guess from mara"
    "what is known about the mark"
    "where is the lost tin"
    "turn the tin with elin"
    "where is the lost tin"
    "what is known about the mark"
    "weigh the claims with elin"))

(setv hand-route
  #("choose the hand with mara"
    "what is the plan for the tin"
    "where is the lost tin"
    "settle the tin with mara"
    "where is the lost tin"
    "can i see the lost tin"
    "find another clue with salim"
    "leave the tin in hand with mara"))

(setv tray-route
  #("choose the tray with elin"
    "what is the plan for the tin"
    "where is the lost tin"
    "return the tin with elin"
    "where is the lost tin"
    "can i see the lost tin"
    "follow the light with salim"
    "leave the tin on display with elin"))

(setv extra-talk
  #("ask elin about the lid"
    "ask salim about remembering"
    "ask mara about the path"))

(setv walkthroughs
  {"hand-end" (+ common hand-route)
   "tray-end" (+ common tray-route)})

(setv optional-walkthroughs
  {"hand-end" (+ common extra-talk hand-route)
   "tray-end" (+ common extra-talk tray-route)})
