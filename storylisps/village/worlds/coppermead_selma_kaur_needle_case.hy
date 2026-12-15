"A missed tap on Copper Way becomes a choice between a high sign and a closer sound."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      case (v.fact "selma-kaur-needle-case")
      selma (v.fact "selma-kaur")
      mira (v.fact "mira-kaur")
      ravi (v.fact "ravi-kaur")
      home (v.fact "coppermead-21-copper-way")
      road (v.fact "copper-way")
      screen "needle-call-screen"
      far-stand "needle-call-far-stand"
      near-stand "needle-call-near-stand"
      cloth "needle-call-cloth"
      tray "needle-call-tray")

(assert (= (case.one "owner") selma.id))
(assert (and (= (case.attribute "base") "wood")
             (= (case.attribute "sound") "none")
             (= (get case.fields "slot") "shelf")
             (case.allowed? "shift" selma.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in "bell-green" (road.targets "joins"))))
(assert (and (= (get selma.fields "pronouns") "she")
             (= (get mira.fields "pronouns") "she")
             (= (get ravi.fields "pronouns") "he")
             (= (mira.one "grandparent") selma.id)))

(setv entry-room road.id
      anchor-facts #("selma-kaur-needle-case" "selma-kaur" "mira-kaur"
                     "ravi-kaur" "coppermead-21-copper-way" "copper-way"))

(defn case-place [w]
  (at-item w case.id))

(defn cloth-place [w]
  (at-item w cloth))

(defn tray-place [w]
  (at-item w tray))

(defn choice-state [w]
  (cond
    (in "sight-choice" w.story) "Mira chose a high cloth as the call."
    (in "sound-choice" w.story) "Mira chose a closer tap as the call."
    (in "compare-cues" w.story) "Mira is thinking about a high cloth or a closer tap."
    True "Mira has not chosen a different call."))

(defn sight-state [w]
  (cond
    (in "sight-cue" w.story)
      "Selma saw the cloth above the screen and waved to Mira."
    (in "hang-cloth" w.story)
      "The cloth is above the screen; Selma has not yet tried looking for it."
    True
      "The screen is between Selma and the cloth on the far stand."))

(defn sound-state [w]
  (cond
    (in "close-tap" w.story)
      "Selma heard Mira's tap from the near stand."
    (in "second-tap" w.story)
      "Selma missed the first tap and the later tap from the far stand."
    True
      "Selma missed Mira's first tap from the far stand."))

(defn readiness [w]
  (cond
    (in "sound-end" w.story)
      "The case is on the tray by Selma; Mira can bring the cloth over."
    (in "set-case" w.story)
      "Selma has set the case on the tray, ready for the cloth."
    (in "sight-end" w.story)
      "Selma has her case; the high cloth is still on the screen."
    (in "sight-answer" w.story)
      "Mira has answered Selma's wave; the cloth is still on the screen."
    (in "sight-cue" w.story)
      "Selma saw the high cloth, but Mira has not answered her wave yet."
    (in "close-tap" w.story)
      "Selma heard the closer tap; she has not set down the case."
    True
      "Selma has not yet received a clear new call from Mira."))

(setv story-type
  (connected-story
    "Selma and the Tap Beyond the Screen"
    road.id
    "Mira taps a wooden tray, but Selma does not turn. A low rumbling passes along Copper Way, and a cardboard screen stands between them. Selma has brought her needle case outside to help Mira mend a cloth. Mira wants a call that reaches her grandmother when the cloth is ready. Ravi holds the screen steady and looks from one end to the other."
    "Help Mira and Selma find a call that works across the screen."
    {"sight-end" #("high-cloth" "The cloth is visible above the screen, and Selma keeps her case in hand.")
     "sound-end" #("near-tap" "The tray is by the near stand, with Selma's case on it.")}

    #((Beat "hear-mira" "hear-mira" mira.id
        "Mira taps the edge of the tray once more with a finger, then catches your eye. ‘We usually tap when the cloth is ready,’ she says. ‘Gran didn't turn that time. I thought she would hear it.’ Selma waits on the other side of the screen with her blue needle case. Ravi keeps one hand on the cardboard as a cart passes."
        "Mira wants Selma to notice when the cloth is ready."
        :pattern "listen to the missed call with ?thing")

      (Beat "second-tap" "second-tap" mira.id
        "You stand near Selma and listen while Mira taps the tray from the far stand. The wood gives a small, sharp sound, but another cart rattles past. Selma turns toward the cart, not Mira. ‘Did you tap?’ she asks afterward. Mira looks at the tray. ‘I did. I thought doing it again would be enough.’ She sounds surprised rather than cross."
        "A second tap from the far stand did not reach Selma clearly."
        :after #("hear-mira")
        :pattern "try the far tap with ?thing")

      (Beat "compare-cues" "compare-cues" selma.id
        "Selma looks at the top of the screen. ‘I can see above it, but not through it,’ she says. Mira holds up a corner of her cloth; Selma cannot see the corner from her place. Ravi suggests moving the tray closer instead. Mira considers both ideas. The cloth and tray are still on the far stand, and nobody has chosen either plan."
        "Selma and Mira considered a high cloth and a closer tap."
        :after #("second-tap")
        :pattern "compare the calls with ?thing")

      (Beat "sight-choice" "sight-choice" mira.id
        "‘Let's try the cloth up high,’ Mira says. ‘Then Gran can look when she is ready, even if something is going past.’ She points to the top of the screen, where Ravi can keep it steady. Selma likes the idea of a sign she can look for. The cloth remains on the far stand while Mira shows you where she wants it."
        "Mira chose the high cloth without moving it yet."
        :after #("compare-cues") :group "call-choice"
        :pattern "choose the high cloth with ?thing")

      (Beat "hang-cloth" "hang-cloth" mira.id
        "At Mira's request, you lift the folded cloth from the far stand and lay it over the top of the screen. A blue corner hangs down on Selma's side. Ravi braces the cardboard while you let go; the cloth stays there. Mira steps back to see its edge. Selma is looking down at her case, so she has not seen the sign yet."
        "The visitor moved the cloth from the far stand to the screen."
        :after #("sight-choice")
        :reveal #(#(cloth screen))
        :pattern "hang the cloth with ?thing")

      (Beat "sight-cue" "sight-cue" selma.id
        "Mira asks Selma to look toward the screen. Selma lifts her eyes, sees the blue corner above the cardboard and gives a quick wave. ‘There you are,’ she says. ‘I couldn't see Mira's hand down below.’ Mira answers with a laugh from the far side. The cloth has not come down, and Selma keeps the needle case in her hand."
        "Selma saw the high cloth and waved."
        :after #("hang-cloth")
        :pattern "try the high sign with ?thing")

      (Beat "sight-answer" "sight-answer" mira.id
        "Mira lifts her hand above the screen and waves back. ‘I can see your hand now, too!’ she calls. She does not pull the cloth down: she wants to leave the sign in place until Selma knows which side to come to. Ravi looks along the edge of the cardboard and grins. Selma says she knows where Mira is."
        "Mira answered Selma's wave above the screen."
        :after #("sight-cue")
        :pattern "answer the high sign with ?thing")

      (Beat "sight-end" "sight-end" selma.id
        "Selma comes alongside the screen, still holding her case. ‘When we want the cloth, we can take it down together,’ she tells Mira. The blue corner remains in sight over the cardboard. Mira points out the small tear they plan to mend once they have the cloth back. Ravi keeps his hand on the screen while they make room beside it."
        "Selma has her case and the cloth remains on the screen."
        :after #("sight-answer")
        :pattern "finish the high sign with ?thing")

      (Beat "sound-choice" "sound-choice" mira.id
        "Mira points to the near stand. ‘Could we bring the tray over there? I like our tap, and Gran could hear it from closer by.’ Selma says she would like to try it before they change the call. Ravi leaves a clear space on the near stand. The tray is still on the far stand; Mira has only chosen where she wants it."
        "Mira chose a closer tap without moving the tray yet."
        :after #("compare-cues") :group "call-choice"
        :pattern "choose the closer tap with ?thing")

      (Beat "move-tray" "move-tray" mira.id
        "You lift the wooden tray from the far stand and carry it around the end of the screen. Mira follows, keeping a finger on its edge until you set it on the near stand. It lands with a little clack. Selma is beside this stand now; the folded cloth remains on the far side. Ravi lets the screen settle against his hand."
        "The visitor moved the tray to the near stand."
        :after #("sound-choice")
        :reveal #(#(tray near-stand))
        :pattern "move the tray closer with ?thing")

      (Beat "close-tap" "close-tap" mira.id
        "Mira waits for a cart to pass, then taps the tray beside Selma. This time Selma turns at once. ‘That one I heard,’ she says. Mira taps again, softly, and Selma raises a finger on the second sound. Ravi smiles at them both. The sound came from the near stand, not from behind the screen where Mira made the first call."
        "Selma heard Mira tap the tray at the near stand."
        :after #("move-tray")
        :pattern "try the closer tap with ?thing")

      (Beat "set-case" "set-case" selma.id
        "Selma places her needle case on the tray herself. Its blue wood rests against the pale surface, and she keeps a hand nearby. ‘Now bring me the cloth when you're ready,’ she says to Mira. The tray has room for the case without covering its edge. Mira looks around the screen toward the far stand, where the folded cloth is waiting."
        "Selma moved her needle case from her hand to the tray."
        :after #("close-tap")
        :reveal #(#(case.id tray))
        :pattern "set the case with ?thing")

      (Beat "sound-end" "sound-end" ravi.id
        "Ravi lets go of the screen after Mira takes hold of its edge. ‘I'll give you room to bring the cloth round,’ he says. Selma can see her case on the tray beside her. Mira gives the tray a last light tap, then heads toward the far stand. The tray stays near Selma rather than going back behind the screen."
        "The case remains on the tray at the near stand."
        :after #("set-case")
        :pattern "finish the closer tap with ?thing")

      (Beat "case-story" "case-story" selma.id
        "‘It's my needle case,’ Selma says. ‘I keep it on a shelf at home, so I know where to find it when a seam needs attention.’ She describes its round edge and smooth blue wood. ‘It fits comfortably in my hand. I brought it out for Mira's cloth, but I don't want anyone to have to guess when she's ready.’"
        "Selma described her needle case and why she brought it."
        :pattern "ask ?thing about the needle case")

      (Beat "screen-story" "screen-story" ravi.id
        "Ravi touches the cardboard with one finger. ‘I put this up for a little shade while we work,’ he says. ‘I didn't think about the view from Selma's side.’ He remembers seeing Mira's hand below the top while Selma was on the other side. ‘I could see both of them from the end. That didn't mean they could see each other.’"
        "Ravi described the view from the end of the screen."
        :after #("second-tap")
        :pattern "ask ?thing about the screen")

      (Beat "cloth-story" "cloth-story" mira.id
        "Mira shows you the edge of the blue cloth. A short seam has come apart, leaving two loose edges. ‘I tried to line them up, but they kept slipping,’ she says. ‘Gran said she'd help me mend it.’ She pinches her fingers together to show how small a stitch she wants, then opens her hand. ‘Not a great big one like that.’"
        "Mira showed the seam she wants to mend."
        :after #("compare-cues")
        :pattern "ask ?thing about the cloth")

      (Beat "old-call" "old-call" selma.id
        "‘A tap is our little call for this sort of work,’ Selma says. ‘Mira can keep both hands near the cloth, and I don't have to keep asking if she's ready.’ She smiles toward the sound of Mira's voice. ‘Today I missed the first one. Mira was quite right to tell me instead of waiting and wondering why I hadn't come.’"
        "Selma explained the familiar tap."
        :pattern "ask ?thing about the old call")

      (Beat "quiet-story" "quiet-story" ravi.id
        "Ravi listens to the road for a moment. Boots pass, then a cart rattles over the paving. ‘There are gaps between sounds,’ he says. ‘We can wait for one, but we can't make every cart quiet.’ He speaks in his usual low voice and moves a little nearer so you can hear him. ‘The first tap was small against that rattle.’"
        "Ravi noticed the gaps between sounds on the road."
        :after #("second-tap")
        :pattern "ask ?thing about the road sounds")

      (Beat "mending-story" "mending-story" selma.id
        "Selma holds two fingers a little way apart. ‘First Mira and I will bring the edges together,’ she says. ‘Then we can see how much thread we need.’ She laughs. ‘Mira has very definite ideas about the size of a stitch. I'm glad she tells me.’ She does not ask you to open her case or choose a needle for her."
        "Selma described how she and Mira plan to begin mending."
        :after #("compare-cues")
        :pattern "ask ?thing about the mending")

      (Beat "sight-wind" "sight-wind" ravi.id
        "A little air lifts one corner of the cloth, and Ravi watches it settle again. ‘I thought it might slide straight off,’ he says. He keeps the screen steady instead of reaching across the top. From the end, he can see cloth on both sides of the cardboard. ‘There's enough on each side to hold it for this try,’ he says."
        "Ravi watched the cloth settle on the screen."
        :after #("hang-cloth")
        :pattern "watch the cloth edge with ?thing")

      (Beat "sound-gap" "sound-gap" ravi.id
        "Ravi stands beside the end of the screen and points toward the near stand. ‘From here I can see where the tray is,’ he says. ‘Mira can come round this end to reach it.’ A pair of boots passes between the stand and the curb. He waits until they are gone before stepping aside, leaving the way round the cardboard clear."
        "Ravi showed the way around the screen to the near stand."
        :after #("move-tray")
        :pattern "trace the way around with ?thing"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {selma.id road.id mira.id road.id ravi.id road.id}
    :props {case.id selma.id
            screen road.id
            far-stand road.id
            near-stand road.id
            cloth far-stand
            tray far-stand}
    :local {screen (Entity "feature" "the cardboard screen" #("screen")
                           "A cardboard screen gives a little shade. Its top is above the stands.")
            far-stand (Entity "feature" "the far stand" #("far stand")
                              "A small stand on Mira's side of the screen.")
            near-stand (Entity "feature" "the near stand" #("near stand")
                               "A small stand on Selma's side of the screen.")
            cloth (Entity "feature" "the blue cloth" #("cloth")
                          "Blue cloth with a short seam to mend.")
            tray (Entity "feature" "the wooden tray" #("tray")
                         "A pale wooden tray with an edge that gives a small sound when tapped.")}
    :fixtures [case.id screen far-stand near-stand cloth tray]
    :open-holders {screen "on" far-stand "on" near-stand "on" tray "on"}
    :aliases {selma.id #("selma") mira.id #("mira") ravi.id #("ravi")
              case.id #("needle case" "case")}
    :answers {"where is selmas needle case" case-place
              "where is the cloth" cloth-place
              "where is the tray" tray-place
              "what did mira choose" choice-state
              "what can selma see" sight-state
              "what did selma hear" sound-state
              "are they ready to mend" readiness}
    :village v))

(setv common
  #("listen to the missed call with mira"
    "what did selma hear"
    "try the far tap with mira"
    "what did selma hear"
    "compare the calls with selma"))

(setv sight-route
  #("where is the cloth"
    "what did mira choose"
    "choose the high cloth with mira"
    "where is the cloth"
    "what did mira choose"
    "hang the cloth with mira"
    "where is the cloth"
    "what can selma see"
    "try the high sign with selma"
    "what can selma see"
    "answer the high sign with mira"
    "finish the high sign with selma"))

(setv sound-route
  #("where is the tray"
    "what did mira choose"
    "choose the closer tap with mira"
    "where is the tray"
    "what did mira choose"
    "move the tray closer with mira"
    "where is the tray"
    "try the closer tap with mira"
    "what did selma hear"
    "where is selmas needle case"
    "set the case with selma"
    "where is selmas needle case"
    "finish the closer tap with ravi"))

(setv walkthroughs
  {"sight-end" (+ common sight-route)
   "sound-end" (+ common sound-route)})

(setv optional-common
  #("listen to the missed call with mira"
    "ask selma about the needle case"
    "ask selma about the old call"
    "what did selma hear"
    "try the far tap with mira"
    "ask ravi about the screen"
    "ask ravi about the road sounds"
    "compare the calls with selma"
    "ask mira about the cloth"
    "ask selma about the mending"))

(setv optional-walkthroughs
  {"sight-end"
   (+ optional-common
      #("where is the cloth"
        "choose the high cloth with mira"
        "where is the cloth"
        "hang the cloth with mira"
        "where is the cloth"
        "watch the cloth edge with ravi"
        "what can selma see"
        "try the high sign with selma"
        "what can selma see"
        "answer the high sign with mira"
        "are they ready to mend"
        "finish the high sign with selma"))
   "sound-end"
   (+ optional-common
      #("where is the tray"
        "choose the closer tap with mira"
        "where is the tray"
        "move the tray closer with mira"
        "where is the tray"
        "trace the way around with ravi"
        "try the closer tap with mira"
        "what did selma hear"
        "where is selmas needle case"
        "set the case with selma"
        "where is selmas needle case"
        "are they ready to mend"
        "finish the closer tap with ravi"))})
