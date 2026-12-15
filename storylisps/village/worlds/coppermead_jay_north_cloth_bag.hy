(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "jay-north-cloth-bag")
      jay (v.fact "jay-north")
      mika (v.fact "mika-north")
      zaki (v.fact "zaki-ames")
      home (v.fact "coppermead-27-nettle-end")
      street (v.fact "nettle-end")
      road (v.fact "pond-walk")
      tray "jay-call-tray"
      paving "jay-call-paving"
      bird "jay-call-bird"
      wedge "jay-call-wedge")

(assert (and (= (bag.one "owner") jay.id)
             (bag.allowed? "shift" jay.id)
             (= (bag.attribute "base") "cloth")))
(assert (and (= (get jay.fields "pronouns") "they")
             (= (get mika.fields "pronouns") "they")
             (= (get zaki.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (in road.id (street.targets "joins")))
(assert (in jay.id (mika.targets "child")))

(setv entry-room street.id
      anchor-facts #("jay-north-cloth-bag" "jay-north" "mika-north"
                     "zaki-ames" "coppermead-27-nettle-end" "nettle-end"
                     "pond-walk"))

(defn bag-place [w]
  (at-item w bag.id))

(defn bird-place [w]
  (cond
    (not (in "spill" w.story))
      "You haven't seen a bird yet."
    (= (.get w.positions bird) bag.id)
      "The paper bird is tucked inside Jay's bag, out of sight."
    True (at-item w bird)))

(defn call-state [w]
  (cond
    (in "quiet-call" w.story)
      "Zaki stopped before calling out the private detail."
    (in "hear-call" w.story)
      "Zaki is ready to call, but hasn't called out the detail."
    True
      "Zaki is drawing breath to call; you haven't heard the detail."))

(defn promise-state [w]
  (cond
    (in "choose-show" w.story)
      "Jay has agreed that Mika may hear about the bird. Zaki's earlier promise was to wait for Jay's word."
    (in "promise" w.story)
      "Zaki promised Jay he wouldn't open the bag or tell what was inside until Jay agreed."
    True
      "Zaki hasn't told you about a promise yet."))

(defn mika-state [w]
  (cond
    (in "tell-mika" w.story)
      "Mika knows Jay made the paper bird for them."
    (in "spill" w.story)
      "Mika saw a blue paper bird fall, but hasn't been told what Jay made it for."
    True
      "Mika hasn't been told what is inside Jay's bag."))

(defn tray-state [w]
  (if (in "brace-tray" w.story)
    "A folded piece of card is under the low corner; the tray stands firm."
    "The street tray has a low corner and rocks when pressed."))

(setv story-type
  (connected-story
    "Jay and the Call Across Nettle End"
    street.id
    "Zaki takes a breath and raises a hand on Nettle End. ‘Mika! Jay has made you a—’ Jay catches his sleeve. Their small gray cloth bag swings against their knee. Farther along the pavement, Mika turns at the sound of their name. A low tray stands beside the path. Zaki looks from Jay to Mika, still ready to finish his call."
    "Help Jay decide what Mika needs to hear, and what should happen to the paper bird."
    {"quiet-end" #("bird-hidden" "Jay keeps the surprise in their own bag.")
     "show-end" #("bird-given" "Mika holds the bird Jay chose to show them.")}
    #(
      (Beat "hear-call" "hear-call" zaki.id
        "‘I thought Jay wanted me to call Mika over,’ Zaki says, his hand still raised. ‘I'm a cook, not a quiet bell. I can make myself heard.’ Jay shakes their head so hard their glasses slip. Mika has turned, but is still a little way down the pavement. Zaki hasn't finished the sentence he started."
        "Zaki was about to call a detail across the street."
        :pattern "ask ?thing about the call")

      (Beat "quiet-call" "quiet-call" zaki.id
        "You catch Zaki's attention before he calls again. ‘Just their name,’ you suggest, keeping your voice low. He closes his mouth and gives you a quick nod. Mika waves from farther along the path, then waits. Jay lets go of Zaki's sleeve. ‘Thank you,’ they say. ‘I didn't want the rest of that to travel.’"
        "The visitor stopped Zaki before the private detail was called out."
        :after #("hear-call")
        :pattern "stop the call with ?thing")

      (Beat "rest-bag" "rest-bag" jay.id
        "Jay rubs their fingers where the bag handle pressed them. They set the bag on the low street tray so they can straighten their glasses. The gray cloth looks plain against the wood. ‘I only gave a nod when Zaki asked if he should get Mika's attention,’ Jay says. ‘I didn't mean he could tell everyone the rest.’"
        "Jay set their bag on the street tray."
        :after #("quiet-call")
        :reveal #(#(bag.id tray))
        :pattern "make room for the bag with ?thing")

      (Beat "spill" "spill-bird" jay.id
        "Jay presses the tray edge while reaching for their glasses. It rocks. The bag tips open and a small blue paper bird slides out onto the paving. ‘Oh, I thought that was level!’ Jay says. Mika sees the blue shape fall but stays where they are. Jay reaches toward it, then notices a shoe coming along the path."
        "Jay's mistaken test of the tray sent the paper bird onto the paving."
        :after #("rest-bag")
        :reveal #(#(bird paving))
        :pattern "test the tray with ?thing")

      (Beat "lift-bird" "lift-bird" jay.id
        "‘Please lift it by the middle,’ Jay says. You crouch and raise the paper bird before the passing shoe reaches it. One wing has a sharp fold; the other opens a little in your hand. Jay watches closely. ‘That's all right. I can fold the wing again. Please hold it while I work out where it should go.’"
        "Jay asked the visitor to lift and hold the bird."
        :after #("spill")
        :reveal #(#(bird "pack"))
        :pattern "lift the bird with ?thing")

      (Beat "promise" "recall-promise" zaki.id
        "Zaki lowers his voice. ‘Jay showed me the bird earlier. I promised I wouldn't open their bag or tell what was inside until they said I could.’ He looks at the bird in your hand. ‘I thought that nod was my answer. It wasn't, was it?’ Jay says no. Zaki folds his arms and leaves the bag where Jay set it."
        "Zaki remembered his promise and understood Jay's nod."
        :after #("lift-bird")
        :pattern "recall the promise with ?thing")

      (Beat "secret" "hear-secret" jay.id
        "Jay draws you and Zaki close enough to speak without calling. ‘I made the bird for Mika,’ they say. ‘I wanted to give it to them myself, when I was ready. Seeing a bit of blue isn't the same as knowing that.’ Jay looks toward Mika, then at the open bag. ‘I'm not sure I want to wait now.’"
        "Jay told the visitor privately why they made the bird."
        :after #("promise")
        :pattern "hear the secret from ?thing")

      (Beat "mika-wait" "ask-mika" mika.id
        "You walk a few steps toward Mika without showing them the bird. ‘Jay needs a moment. Could you wait?’ Mika nods. ‘Of course. I saw something blue fall, and I nearly came over to help.’ They smile at Jay instead. ‘I can wait here, or I can hold something if Jay wants me to. No need to call across the road.’"
        "Mika agreed to wait and offered to help if Jay asks."
        :after #("secret")
        :pattern "ask ?thing to wait")

      (Beat "plans" "weigh-plans" jay.id
        "Jay looks at the bag and then at Mika. ‘You could tuck the bird back in my bag, and I'll give it to them another time. Or you could tell them quietly that it's for them, and let them hold it now.’ Zaki keeps his hands at his sides. Jay takes a breath. ‘I want to choose. Nothing has to move yet.’"
        "Jay offered two ways to deal with the bird."
        :after #("mika-wait")
        :pattern "weigh the ways with ?thing")

      (Beat "brace-tray" "brace-tray" jay.id
        "You press the low corner of the tray, and it rocks against the paving. Jay holds the other edge while you fold a bit of spare card and slide it underneath. The tray stops rocking. ‘That little bit?’ Jay asks, then presses it again and grins. The card stays under the corner, where both of you can see it."
        "The visitor and Jay braced the rocking tray with folded card."
        :after #("spill")
        :reveal #(#(wedge street.id))
        :pattern "brace the tray with ?thing")

      (Beat "bag-detail" "discuss-bag" jay.id
        "Jay runs a finger along the gray cloth handle. ‘I use that bag for shopping. It's light, and it fits my hand.’ They glance at Zaki. ‘You can ask me about it. Please don't decide for me who gets to move it.’ Zaki gives a small bow. ‘I can remember that without making a speech,’ he says."
        "Jay described their bag and asked to make decisions about it."
        :after #("rest-bag")
        :pattern "discuss the cloth bag with ?thing")

      (Beat "mika-saw" "recall-fall" mika.id
        "Mika points to the patch of paving where the blue shape fell. ‘I saw it slide there when the tray tilted back and forth. I couldn't tell why Jay had made it, just from seeing it fall.’ They pull their hand back and leave the path clear. ‘Jay looked worried. I'm glad someone was close enough to catch it before a shoe did.’"
        "Mika described what they saw when the bird fell."
        :after #("spill")
        :pattern "recall the fall with ?thing")

      (Beat "zaki-detail" "ask-zaki" zaki.id
        "‘In a kitchen I call when a pan is ready,’ Zaki says. ‘My voice gets there before I do.’ He gives a quiet laugh. ‘But Jay's nod meant something smaller than I thought. Next time I can ask what words they want me to use.’ He watches Mika waiting and manages a wave without adding a shout."
        "Zaki thought about how he got Jay's nod wrong."
        :after #("promise")
        :pattern "ask ?thing about the nod")

      (Beat "choose-quiet" "choose-quiet" jay.id
        "‘Let's keep it for later,’ Jay says after you suggest the quiet way. Their shoulders drop a little. ‘Please put the bird back in my bag. I'll take it from there.’ The bird is still in your hand, and the bag remains on the tray. Jay looks toward Mika. ‘They can know I needed a moment, without knowing why.’"
        "Jay chose to keep the bird hidden for now."
        :after #("plans")
        :group "bird-choice"
        :pattern "choose the quiet way with ?thing")

      (Beat "tuck-bird" "tuck-bird" jay.id
        "Jay holds the bag open while you slide the bird inside. The blue wings disappear below the gray cloth. You fold the top over as Jay asks, without pressing on the paper. ‘There,’ they say softly. ‘I can carry it without the wind getting at it.’ The bag is still on the tray; Jay has not picked it up yet."
        "The visitor tucked the bird into Jay's bag."
        :after #("choose-quiet")
        :carry #(bird)
        :reveal #(#(bird bag.id))
        :pattern "tuck the bird away with ?thing")

      (Beat "jay-lifts" "jay-lifts" jay.id
        "Jay takes both handles and lifts their bag from the tray. They hold it close, with the folded top facing in. Zaki watches the bag clear the edge but doesn't reach for it. ‘That was the part I could do,’ Jay says. They give the bag a gentle turn, listening for the soft paper inside, then settle the handle in one hand."
        "Jay lifted and holds their bag with the bird inside."
        :after #("tuck-bird")
        :reveal #(#(bag.id jay.id))
        :pattern "ask ?thing to lift the bag")

      (Beat "quiet-end" "finish-quiet" mika.id
        "You tell Mika, ‘Jay needed a moment with their bag. They're ready now.’ Mika comes a little closer and offers Jay an arm, which Jay takes with their free hand. ‘I thought you might need help,’ Mika says. ‘I did,’ Jay answers with a smile. Zaki keeps the rest to himself, and Jay carries the bag beside them."
        "Mika heard that Jay needed a moment; Jay kept the surprise."
        :after #("jay-lifts")
        :pattern "finish quietly with ?thing")

      (Beat "choose-show" "choose-show" jay.id
        "Jay watches Mika waiting, then gives you a quick smile. ‘I'd like them to know now. You can tell Mika what the bird is for, just to them. Zaki can hear too; he already knows.’ Jay points to the tray. ‘Please rest it there first. I want Mika to see it before they pick it up.’ The bird remains in your hand."
        "Jay chose to show Mika and permitted a quiet explanation."
        :after #("plans")
        :group "bird-choice"
        :pattern "choose to show the bird with ?thing")

      (Beat "display-bird" "display-bird" jay.id
        "At Jay's request, you set the bird on the tray beside the gray bag. You turn its folded head toward Mika and lift your hand away. Its open wing catches a little light. Jay steps back to see it from Mika's side. ‘Yes, like that,’ they say. Mika can see the bird, but you haven't yet explained it."
        "The visitor placed the bird visibly on the tray."
        :after #("choose-show")
        :carry #(bird)
        :reveal #(#(bird tray))
        :pattern "set the bird out with ?thing")

      (Beat "tell-mika" "tell-mika" mika.id
        "You invite Mika close and speak quietly. ‘Jay made this bird for you. They want you to see it now.’ Mika bends to look, keeping their hands behind their back. ‘For me?’ Their voice is almost a whisper. Jay nods, suddenly shy. Mika smiles at the little blue head. ‘I like the way it's looking up.’"
        "Mika learned privately that Jay made the bird for them."
        :after #("display-bird")
        :pattern "tell the bird secret to ?thing")

      (Beat "show-end" "finish-show" mika.id
        "Jay says, ‘You can pick it up.’ Mika cups both hands around the bird and lifts it from the tray. The open wing shakes, then rests against their thumb. ‘I'll keep it just like this for a while,’ they say. Jay leaves the bag on the tray and leans close to show Mika the fold under the bird's beak."
        "Mika holds the bird; Jay's bag remains on the tray."
        :after #("tell-mika")
        :reveal #(#(bird mika.id))
        :pattern "finish with the bird with ?thing")
    )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {jay.id street.id mika.id street.id zaki.id street.id}
    :props {bag.id jay.id tray street.id paving street.id bird bag.id wedge None}
    :local {tray (Entity "feature" "the street tray" #("tray")
                        "A low wooden tray beside the public path.")
            paving (Entity "feature" "the clear paving" #("paving")
                          "A clear patch beside the tray.")
            bird (Entity "item" "the paper bird" #("bird")
                        "A small bird folded from blue paper.")
            wedge (Entity "feature" "the folded card" #("card")
                         "A small folded piece of card.")}
    :details {street.id "The paved path bends along Nettle End. A low tray stands beside it."
              road.id "Pond Walk joins Nettle End."
              home.id "Jay and Mika's home stands beside Nettle End."
              bag.id "Jay's small gray cloth bag has a firm handle and a plain face."
              jay.id "Jay's glasses sit over their quick blue eyes."
              mika.id "Mika waits with a quiet smile."
              zaki.id "Zaki has a warm voice and a quick smile."}
    :aliases {jay.id #("jay") mika.id #("mika") zaki.id #("zaki")
              bag.id #("bag" "cloth bag")}
    :fixtures [bag.id tray paving bird wedge]
    :open-holders {tray "on" paving "on"}
    :answers {"where is the bag" bag-place
              "where is the bird" bird-place
              "what happened to the call" call-state
              "what was the promise" promise-state
              "what does mika know" mika-state
              "what supports the tray" tray-state}
    :village v))

(setv common
  #("ask zaki about the call"
    "what happened to the call"
    "stop the call with zaki"
    "where is the bag"
    "make room for the bag with jay"
    "where is the bag"
    "where is the bird"
    "test the tray with jay"
    "where is the bird"
    "lift the bird with jay"
    "where is the bird"
    "recall the promise with zaki"
    "hear the secret from jay"
    "ask mika to wait"
    "weigh the ways with jay"))

(setv quiet-route
  #("choose the quiet way with jay"
    "where is the bird"
    "tuck the bird away with jay"
    "where is the bird"
    "where is the bag"
    "ask jay to lift the bag"
    "where is the bag"
    "finish quietly with mika"))

(setv show-route
  #("choose to show the bird with jay"
    "where is the bird"
    "set the bird out with jay"
    "where is the bird"
    "tell the bird secret to mika"
    "what does mika know"
    "where is the bird"
    "finish with the bird with mika"))

(setv walkthroughs
  {"quiet-end" (+ common quiet-route)
   "show-end" (+ common show-route)})

(setv optional-walkthroughs
  {"quiet-end"
     (+ common
        #("go to pond walk"
          "go to nettle end"
          "discuss the cloth bag with jay"
          "recall the fall with mika"
          "ask zaki about the nod"
          "what supports the tray"
          "brace the tray with jay"
          "what supports the tray")
        quiet-route)
   "show-end"
     (+ common
        #("discuss the cloth bag with jay"
          "recall the fall with mika"
          "ask zaki about the nod"
          "brace the tray with jay")
        show-route)})
