"An almost airborne surprise on Orchard Bank."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "ari-kim-gloves")
      ari (v.fact "ari-kim")
      noel (v.fact "noel-kim")
      anwar (v.fact "anwar-hess")
      home (v.fact "birchfield-27-orchard-bank")
      road (v.fact "orchard-bank"))

(assert (and (= (gloves.one "owner") ari.id)
             (gloves.allowed? "shift" ari.id)
             (= (gloves.attribute "base") "wool")))
(assert (and (= (get ari.fields "pronouns") "they")
             (= (get noel.fields "pronouns") "he")
             (= (get anwar.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in noel.id (home.targets "residents"))))
(assert (and (in anwar.id (noel.targets "neighbor"))
             (= (gloves.one "kept-at") home.id)))

(setv entry-room road.id
      anchor-facts #("ari-kim-gloves" "ari-kim" "noel-kim" "anwar-hess"
                     "birchfield-27-orchard-bank" "orchard-bank")
      board "glove-bird-board"
      sketch "glove-bird-sketch"
      cover "glove-bird-cover"
      tray "glove-bird-tray"
      bird "glove-bird-paper-bird"
      patch "glove-bird-patch"
      ledge "glove-bird-ledge"
      envelope "glove-bird-envelope")

(defn sketch-state [w]
  (cond
    (in "cover-sketch" w.story)
      "The sketch is under the cover. You can't see it now."
    (in "show-sketch" w.story)
      "The sketch is on the board, uncovered. You can study it now."
    True "Ari hasn't shown the sketch."))

(defn bird-place [w] (at-item w bird))
(defn glove-place [w] (at-item w gloves.id))

(defn tray-state [w]
  (cond
    (in "tip-tray" w.story)
      "Anwar pressed the tray's edge. It tipped, and the bird and gloves fell onto the patch."
    (in "weight-tray" w.story)
      "Ari has set the gloves on the tray beside the paper bird."
    (in "lay-bird" w.story)
      "The paper bird is on the tray; Ari hasn't added the gloves."
    True "The tray is empty."))

(defn help-state [w]
  (cond
    (in "compare-places" w.story)
      "Anwar has offered a ledge and an envelope. He is waiting for a choice or for it to be carried out."
    (in "brief-anwar" w.story)
      "Anwar knows the bird needs a place where Noel can see it when Ari is ready."
    (in "show-sketch" w.story)
      "Anwar has seen Ari's sketch, but he hasn't yet heard what help Ari wants."
    True "Anwar knows Ari has a surprise, but he doesn't yet know what help to give."))

(defn plan-state [w]
  (cond
    (in "envelope-end" w.story)
      "Noel has seen the paper bird in the envelope."
    (in "ledge-end" w.story)
      "Noel has seen the paper bird on the ledge."
    (in "gloves-envelope" w.story)
      "The bird and gloves are in the envelope, ready for Noel to see."
    (in "gloves-ledge" w.story)
      "The bird and gloves are on the ledge, ready for Noel to see."
    (in "tuck-bird" w.story)
      "The bird is in the envelope; Ari hasn't moved the gloves there yet."
    (in "lift-bird" w.story)
      "The bird is on the ledge; Ari hasn't moved the gloves there yet."
    (in "choose-envelope" w.story)
      "Ari chose the envelope; the choice itself moved nothing."
    (in "choose-ledge" w.story)
      "Ari chose the ledge; the choice itself moved nothing."
    True "Ari hasn't chosen a place for the surprise."))

(setv story-type
  (connected-story
    "Ari's Bird Against the Wind"
    road.id
    "A green paper wing rises beside Ari's boot. Ari catches it with both hands before it can blow away. ‘Don't turn round, Noel!’ they call. Noel stops on the paved path and looks toward the road. Anwar stands by a small tray, trying not to laugh. Ari's green wool gloves are with them, ready to keep little hands warm."
    "Help Ari keep a surprise for Noel, and find a place for it after the wind has other ideas."
    {"ledge-end" #("bird-on-ledge" "Noel sees Ari's paper bird on the ledge.")
     "envelope-end" #("bird-in-envelope" "Noel sees Ari's paper bird in the envelope.")}
    #(
      (Beat "signal-anwar" "signal-anwar" anwar.id
        "Anwar raises one finger to you, then points to Ari. ‘I said I'd help, but I don't know where they want this to go,’ he says softly. Noel keeps his back turned, hands in his pockets. Ari holds the paper bird close to their coat. ‘I made a picture first,’ they say. ‘You can see it, but don't tell Noel yet.’"
        "Anwar needs to learn what Ari wants."
        :pattern "signal to ?thing")

      (Beat "show-sketch" "show-sketch" ari.id
        "Ari lays a small sketch on the board beside the path. A few green lines make a bird with one wing high and the other low. ‘Like that,’ they whisper to you and Anwar. Noel is looking down the road, not at the board. Ari keeps one hand near the sketch as the breeze passes over it. ‘Only a little look,’ they say."
        "Ari showed the sketch while Noel looked away."
        :after #("signal-anwar")
        :reveal #(#(sketch board))
        :pattern "ask ?thing to show the picture")

      (Beat "study-sketch" "study-sketch" sketch
        "The green bird in the sketch has a round head and a long, bent wing. There is a small mark beneath its feet: three short lines for the ledge Ari had in mind when they drew it. Anwar bends close enough to see. ‘A bird, not a leaf,’ he whispers. Ari smiles quickly and puts a finger to their lips."
        "You and Anwar saw the uncovered sketch."
        :after #("show-sketch")
        :pattern "study ?thing closely")

      (Beat "cover-sketch" "cover-sketch" ari.id
        "Ari slides a plain cover over the sketch, keeping it flat with their palm. The green lines disappear. ‘Now Noel can turn when we say,’ they whisper. Anwar had seen the bird even if he didn't stop to study the small marks. He looks at Ari rather than lifting the cover. Across the path Noel calls, ‘I'm still not looking!’"
        "Ari covered the sketch."
        :after #("show-sketch")
        :reveal #(#(cover board))
        :pattern "ask ?thing to cover the picture")

      (Beat "brief-anwar" "brief-anwar" anwar.id
        "‘Is it to go in Noel's hand?’ Anwar asks. Ari shakes their head. ‘I want him to see the bird first. Then he can touch it.’ Anwar looks at the tray and the nearby ledge. ‘I can help make a place for it, then. You don't have to tell him what it is yet.’ Ari gives him a pleased nod."
        "Anwar learned that Noel should see the bird first."
        :after #("cover-sketch")
        :pattern "tell ?thing what help is needed")

      (Beat "lay-bird" "lay-bird" ari.id
        "Ari sets the paper bird on the tray. Its folded body rocks once, and the high wing makes a little shadow on the metal. Anwar holds the tray steady by its edge while Ari steps back to look. ‘It needs to stay up,’ they say. Noel hears the soft clink but keeps looking down the road, as he promised."
        "Ari placed the paper bird on the tray."
        :after #("brief-anwar")
        :reveal #(#(bird tray))
        :pattern "ask ?thing to set out the bird")

      (Beat "weight-tray" "weight-tray" ari.id
        "Ari takes their small green wool gloves and sets the pair beside the bird on the tray. ‘They can hold it,’ they say. The gray trim brushes the paper's low wing, though the gloves aren't actually on top of it. Anwar squints at the arrangement. The breeze seems to have dropped, and for a moment the little bird stands quite still."
        "Ari set their gloves beside the bird."
        :after #("lay-bird")
        :reveal #(#(gloves.id tray))
        :pattern "ask ?thing to weight the tray")

      (Beat "tip-tray" "tip-tray" anwar.id
        "Anwar presses the tray's near edge, thinking the gloves will keep the light paper in place while he turns it toward Noel. Instead the far edge rises. The gloves slide, the bird follows, and both fall onto the clear patch by the path. ‘Oh! I made it worse,’ he says. Ari crouches beside the patch. The bird's folded wing is still standing."
        "Anwar tipped the tray; the bird and gloves fell."
        :after #("weight-tray")
        :reveal #(#(gloves.id patch) #(bird patch))
        :pattern "watch ?thing turn the tray")

      (Beat "compare-places" "compare-places" anwar.id
        "Anwar lets the tray settle. ‘The ledge is flat,’ he says, ‘and Noel could see the bird at once. Or we could put it in this open envelope, where the sides might stop it sliding.’ Ari considers both. ‘I want my gloves with it,’ they say. ‘But I want to choose where.’ The bird and gloves remain on the patch."
        "Anwar offered two places; Ari wants to choose."
        :after #("tip-tray")
        :pattern "ask ?thing to compare the places")

      (Beat "choose-ledge" "choose-ledge" ari.id
        "Ari points to the low ledge. ‘There. I want the wing up where Noel can see it.’ Anwar checks that the ledge has enough flat space for the bird and the gloves. ‘I'll leave the choice to you,’ he says. Ari nods toward the bird on the patch and asks you to lift it. Nothing has moved yet."
        "Ari chose the ledge."
        :after #("compare-places")
        :group "bird-place-choice"
        :pattern "choose the ledge with ?thing")

      (Beat "lift-bird" "lift-bird" bird
        "You lift the paper bird by its folded body and set it on the ledge. The high wing shakes, then stays up. Ari leans close without touching it. ‘That's the way!’ they say. Anwar keeps his hands off the ledge and watches the wing. The gloves are still on the patch, where Ari can reach them."
        "You moved the paper bird onto the ledge."
        :after #("choose-ledge")
        :reveal #(#(bird ledge))
        :pattern "lift ?thing onto the ledge")

      (Beat "gloves-ledge" "gloves-ledge" ari.id
        "Ari picks up their own gloves and places them on the ledge beside the bird. This time they leave a little space between the wool and the paper wing. Anwar watches the pair settle. ‘No turning the ledge,’ he says, holding up both hands. Ari laughs. ‘No! Just tell Noel he can look when I say.’"
        "Ari moved their gloves onto the ledge."
        :after #("lift-bird")
        :reveal #(#(gloves.id ledge))
        :pattern "ask ?thing to bring the gloves to the ledge")

      (Beat "ledge-end" "ledge-end" noel.id
        "‘Now, Noel,’ you say. He turns and sees the paper bird standing on the ledge beside Ari's green gloves. He bends until his eyes are level with its raised wing. ‘You made that for me?’ Ari nods, and can't keep their smile small. Noel asks if he may touch it; Ari says yes, and points out the little folded head."
        "Noel saw Ari's bird on the ledge."
        :after #("gloves-ledge")
        :pattern "invite ?thing to see the ledge")

      (Beat "choose-envelope" "choose-envelope" ari.id
        "Ari touches the edge of the open envelope. ‘In here. He can look down and see the bird.’ Anwar holds the envelope still on the path while Ari checks that its mouth is wide enough. ‘I'll let you put it in,’ they tell you. The paper bird and the gloves are still on the patch; choosing has not moved them."
        "Ari chose the envelope."
        :after #("compare-places")
        :group "bird-place-choice"
        :pattern "choose the envelope with ?thing")

      (Beat "tuck-bird" "tuck-bird" bird
        "You lift the bird by its folded body and lower it into the open envelope. Its high wing rests against one side without folding flat. Anwar lets go once the envelope is still. ‘That side can hold it better than I held the tray,’ he says. Ari peers in, then looks back at their gloves on the patch."
        "You moved the paper bird into the envelope."
        :after #("choose-envelope")
        :reveal #(#(bird envelope))
        :pattern "tuck ?thing into the envelope")

      (Beat "gloves-envelope" "gloves-envelope" ari.id
        "Ari picks up their own gloves and puts them into the open envelope beside the bird. The soft wool fills the space at one side without pressing down the high wing. ‘A nest,’ they say. Anwar smiles. ‘A green nest, then.’ Ari checks the bird once more and asks you to bring Noel's attention to the envelope."
        "Ari moved their gloves into the envelope."
        :after #("tuck-bird")
        :reveal #(#(gloves.id envelope))
        :pattern "ask ?thing to bring the gloves to the envelope")

      (Beat "envelope-end" "envelope-end" noel.id
        "‘You can look now, Noel,’ you say. He turns and peers into the open envelope. Ari's paper bird rests beside the green wool gloves, its high wing still raised. ‘A bird in a nest!’ he says. Ari points to its folded head. Noel asks whether he may touch it, and Ari says yes. His careful finger follows the edge of the wing."
        "Noel saw Ari's bird in the envelope."
        :after #("gloves-envelope")
        :pattern "invite ?thing to see the envelope")

      (Beat "glove-talk" "glove-talk" ari.id
        "‘Those are mine,’ Ari says of the gloves. They show you the small size with their hands, then point out the gray trim. ‘They're for warm hands.’ Anwar says the wool looks soft, and Ari gives him a quick smile. They don't offer the gloves away; they want to decide what happens to their own pair."
        "Ari described their gloves."
        :pattern "ask ?thing about the gloves")

      (Beat "waiting-talk" "waiting-talk" noel.id
        "Noel keeps his eyes on the road while he talks to you. ‘I heard something move,’ he says quietly. ‘I nearly turned, but Ari asked me not to.’ He smiles without looking round. ‘I can wait for their word. If they need me to help, they can tell me what to do without telling me everything.’"
        "Noel is willing to wait for Ari."
        :after #("signal-anwar")
        :pattern "ask ?thing about waiting")

      (Beat "fall-talk" "fall-talk" anwar.id
        "Anwar rubs his thumb along the edge of the tray. ‘I thought the gloves were holding the paper. They were only beside it, and then I made the tray tilt.’ He gives a small, sorry laugh. ‘Next time I'll look at what is actually touching before I press.’ He leaves the tray where it is and listens for Ari's next idea."
        "Anwar explained why he tipped the tray."
        :after #("tip-tray")
        :pattern "ask ?thing about the fall")

      (Beat "surprise-talk" "surprise-talk" ari.id
        "Ari speaks very softly. ‘I want Noel to see the wing first. Then he can know I made it for him.’ They hold their hands apart to show how high the wing should stand. ‘Don't say bird to him yet.’ Anwar nods with a straight face, though his smile returns when Ari tries to make a wing with one hand."
        "Ari explained the surprise to you and Anwar."
        :after #("cover-sketch")
        :pattern "ask ?thing about the surprise")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {ari.id road.id noel.id road.id anwar.id road.id}
    :props {gloves.id ari.id
            board road.id sketch None cover None tray road.id bird ari.id
            patch road.id ledge road.id envelope road.id}
    :local {
      board (Entity "feature" "the small board" #("board")
               "A small flat board beside the path.")
      sketch (Entity "feature" "the green sketch" #("sketch" "picture")
                "Green lines make a bird with one raised wing.")
      cover (Entity "feature" "the plain cover" #("cover")
               "A plain cover large enough to hide the sketch.")
      tray (Entity "feature" "the small tray" #("tray")
              "A light metal tray with a low edge.")
      bird (Entity "feature" "the paper bird" #("bird")
              "A folded paper bird with one high wing.")
      patch (Entity "feature" "the clear patch" #("patch")
               "A clear patch beside the paved path.")
      ledge (Entity "feature" "the low ledge" #("ledge")
               "A flat low ledge beside the path.")
      envelope (Entity "feature" "the open envelope" #("envelope")
                  "An open envelope with room for a small paper bird.")
      }
    :fixtures [gloves.id board sketch cover tray bird patch ledge envelope]
    :open-holders {board "on" tray "on" patch "on" ledge "on" envelope "in"}
    :holder-covers {board cover}
    :aliases {ari.id #("ari") noel.id #("noel") anwar.id #("anwar")
              gloves.id #("gloves")}
    :answers {"where is the sketch" sketch-state
              "where are aris gloves" glove-place
              "where is the paper bird" bird-place
              "what happened to the tray" tray-state
              "what does anwar need to know" help-state
              "what is aris plan" plan-state}
    :village v))

(setv common
  #("signal to anwar"
    "where is the sketch"
    "ask ari to show the picture"
    "where is the sketch"
    "ask ari to cover the picture"
    "where is the sketch"
    "tell anwar what help is needed"
    "where is the paper bird"
    "ask ari to set out the bird"
    "where is the paper bird"
    "where are aris gloves"
    "ask ari to weight the tray"
    "where are aris gloves"
    "where is the paper bird"
    "watch anwar turn the tray"
    "where are aris gloves"
    "where is the paper bird"
    "ask anwar to compare the places"))

(setv walkthroughs
  {"ledge-end"
    (+ common
       #("choose the ledge with ari"
         "where is the paper bird"
         "lift bird onto the ledge"
         "where is the paper bird"
         "where are aris gloves"
         "ask ari to bring the gloves to the ledge"
         "where are aris gloves"
         "invite noel to see the ledge"))
   "envelope-end"
    (+ common
       #("choose the envelope with ari"
         "where is the paper bird"
         "tuck bird into the envelope"
         "where is the paper bird"
         "where are aris gloves"
         "ask ari to bring the gloves to the envelope"
         "where are aris gloves"
         "invite noel to see the envelope"))})

(setv optional-common
  #("ask ari about the gloves"
    "signal to anwar"
    "ask noel about waiting"
    "where is the sketch"
    "ask ari to show the picture"
    "where is the sketch"
    "study sketch closely"
    "ask ari to cover the picture"
    "where is the sketch"
    "ask ari about the surprise"
    "tell anwar what help is needed"
    "where is the paper bird"
    "ask ari to set out the bird"
    "where is the paper bird"
    "where are aris gloves"
    "ask ari to weight the tray"
    "where are aris gloves"
    "where is the paper bird"
    "watch anwar turn the tray"
    "where are aris gloves"
    "where is the paper bird"
    "ask anwar about the fall"
    "ask anwar to compare the places"))

(setv optional-walkthroughs
  {"ledge-end"
    (+ optional-common
       #("choose the ledge with ari"
         "what is aris plan"
         "lift bird onto the ledge"
         "where is the paper bird"
         "ask ari to bring the gloves to the ledge"
         "where are aris gloves"
         "invite noel to see the ledge"))
   "envelope-end"
    (+ optional-common
       #("choose the envelope with ari"
         "what is aris plan"
         "tuck bird into the envelope"
         "where is the paper bird"
         "ask ari to bring the gloves to the envelope"
         "where are aris gloves"
         "invite noel to see the envelope"))})
