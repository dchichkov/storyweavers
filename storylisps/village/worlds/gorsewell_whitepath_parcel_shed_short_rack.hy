"A quiet parcel at the Whitepath turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      rack (v.fact "whitepath-parcel-shed-short-rack")
      road (v.fact "whitepath")
      shed (v.fact "whitepath-parcel-shed")
      osman (v.fact "osman-yildiz")
      eva (v.fact "eva-piper")
      lane (v.fact "haw-lane")
      sena (v.fact "sena-yildiz")
      parcel "quiet-parcel-wrapped-gift"
      stand "quiet-parcel-low-stand"
      patch "quiet-parcel-curb-patch"
      cart "quiet-parcel-screening-cart"
      tray "quiet-parcel-outside-tray"
      ledge "quiet-parcel-lane-ledge")

(assert (= (get rack.fields "access") "staff"))
(assert (= (rack.one "building") shed.id))
(assert (shed.allowed? "manage" osman.id))
(assert (in lane.id (road.targets "joins")))
(assert (and (= (get osman.fields "pronouns") "he")
             (= (get eva.fields "pronouns") "she")
             (= (get sena.fields "pronouns") "she")))

(setv entry-room road.id
      anchor-facts #("whitepath-parcel-shed-short-rack"
                     "whitepath"
                     "whitepath-parcel-shed"
                     "osman-yildiz"
                     "eva-piper"
                     "haw-lane"
                     "sena-yildiz"))

(defn parcel-place [w]
  (at-item w parcel))

(defn parcel-plan [w]
  (cond
    (in "tray-finish" w.story)
      "Eva has left the parcel on the outside tray for now."
    (in "tray-place" w.story)
      "Eva has put the parcel on the outside tray; she has not finished speaking with Osman."
    (in "tray-lift" w.story)
      "Eva chose the tray and has picked up the parcel."
    (in "tray-choice" w.story)
      "Eva chose the outside tray. The choice did not move the parcel."
    (in "lane-finish" w.story)
      "Sena has set the parcel on the lane ledge and is beside it."
    (in "lane-give" w.story)
      "Sena has received the parcel."
    (in "lane-handoff" w.story)
      "Eva has given you the parcel to carry to Sena."
    (in "lane-choice" w.story)
      "Eva chose to have you carry the parcel to Sena. It has not been handed over yet."
    (in "compare-plans" w.story)
      "Eva is thinking about the outside tray or a quiet handoff to Sena."
    True
      "Eva has not chosen what to do with the parcel."))

(defn mistake-state [w]
  (cond
    (in "read-fold" w.story)
      "Osman first read Eva's name as the name of the person receiving the parcel. Eva showed him the folded part: her name is the name of the sender. He knows now that the parcel is for Sena."
    (in "wrong-place" w.story)
      "Osman read Eva's name as the name of the person receiving the parcel and shifted the parcel to the curb patch. He has not yet seen the name under the fold."
    (in "stop-call" w.story)
      "Osman has stopped his call, but he still thinks Eva is receiving the parcel."
    True
      "Osman has seen Eva's name on the folded label and is about to call out."))

(defn knowledge-state [w]
  (cond
    (in "lane-give" w.story)
      "Eva, Osman and you know the parcel is for Sena and contains a scarf. Sena has received it; she has not been told what is inside."
    (in "read-fold" w.story)
      "Eva, Osman and you know the parcel is for Sena and contains a scarf. Sena has not been told about it by you."
    True
      "Eva knows what is inside. Osman has only seen Eva's name on the folded label."))

(defn sena-state [w]
  (cond
    (in "lane-finish" w.story)
      "Sena has set the unopened parcel on the lane ledge. She can open it when she chooses."
    (in "lane-give" w.story)
      "Sena holds the unopened parcel. The visitor gave it to her quietly."
    (in "lane-approach" w.story)
      "Sena has heard your request for a quiet word, but has not yet been given the parcel."
    True
      "Sena has not heard a message about the parcel from you."))

(defn corner-state [w]
  (if (in "test-corner" w.story)
    "Osman and you tested the corner. The parked cart blocks the view between the parcel and Sena's place in Haw Lane; a call from here would carry past the cart."
    "The cart is parked near the turn. You have not yet tested what it blocks from view."))

(setv story-type
  (connected-story
    "Eva's Fold at the Turn"
    road.id
    "‘Eva!’ Osman calls, lifting his hand toward a wrapped parcel. A second word is already on his lips. Eva turns sharply: the folded label shows her name, but it hides another name beneath. The parcel rests on a low stand outside the shed. A cart by the turn cuts off the view into Haw Lane, where Sena is waiting."
    "Help Eva settle the parcel without calling its private contents across the street."
    {"tray-finish" #("parcel-on-tray"
                      "Eva stays beside the outside tray. The wrapped gift is within her reach, and she can decide when to give it to Sena.")
     "lane-finish" #("parcel-with-sena"
                      "Sena stays by the lane ledge with the unopened gift. Nobody has called its contents across the turn.")}
    #(
      (Beat "stop-call" "stop-call" osman.id
        "You lift a hand. ‘Wait a moment, Osman.’ He stops with his mouth open, then lowers his voice. ‘I thought this was for Eva. I was going to call her over.’ Eva comes close enough to speak without calling back. The paper gives a dry little rustle on the stand. Osman keeps his hands to himself while she looks at him."
        "Osman stopped before calling out more."
        :pattern "stop the call with ?thing")

      (Beat "wrong-place" "follow-fold" osman.id
        "Osman points to the name he can see. ‘Eva, there. I thought I could put it where you'd see it.’ Before Eva can answer, he lifts the parcel from the stand and sets it on a clear patch by the curb. He has mistaken the name of the sender for the name of the person receiving the parcel. Eva catches her breath; the parcel is still wrapped."
        "Osman moved the parcel to the curb after reading the label wrong."
        :after #("stop-call")
        :reveal #(#(parcel patch))
        :pattern "follow the fold with ?thing")

      (Beat "read-fold" "read-fold" eva.id
        "Eva crouches beside the parcel and lifts the folded corner of the label. ‘From Eva. For Sena,’ she says, close enough for you and Osman to hear. ‘It's a scarf I made. I want her to have the surprise, not hear about it across the street.’ Osman looks at the two names and lets out a breath. Eva folds the corner back."
        "Eva showed the hidden name and explained the private gift."
        :after #("wrong-place")
        :pattern "read the hidden name with ?thing")

      (Beat "test-corner" "test-corner" osman.id
        "You stand beside Osman and look past the cart. Its high side blocks the view of the place in Haw Lane where Sena is waiting. Osman takes a step to the edge of the cart and sees her there, then comes back. ‘I could shout,’ he says quietly, ‘but that would carry farther than I want.’ He leaves the parcel where it is."
        "The cart blocks the view; a shout would carry beyond the turn."
        :after #("read-fold")
        :pattern "test the corner with ?thing")

      (Beat "compare-plans" "compare-plans" eva.id
        "Eva points to an empty tray outside the shed. ‘I could leave it there beside me until I see Sena myself.’ Then she looks toward the turn. ‘Or, if you'll carry it, you could offer it to her quietly now.’ Osman nods. He needs to know where the parcel goes, not what is inside it. Eva waits for you to help her choose."
        "Eva offered a tray or a private handoff in the lane."
        :after #("test-corner")
        :pattern "weigh the two plans with ?thing")

      (Beat "tray-choice" "choose-tray" eva.id
        "‘The tray,’ you suggest. Eva looks at the clear space beside her and nods. ‘I'll keep it near me. I can give it to Sena myself when she's ready.’ Osman says he can make room without calling anyone over. The parcel remains on the curb patch; Eva's decision has not moved it. She bends her knees before reaching for it."
        "Eva chose to keep the parcel at the outside tray."
        :after #("compare-plans")
        :group "parcel-choice"
        :pattern "choose the tray with ?thing")

      (Beat "tray-lift" "lift-parcel" eva.id
        "Eva picks up the parcel with both hands. A corner of the paper has taken a little dust from the curb, and she brushes it with her thumb. The fold stays closed. ‘That's better than leaving it underfoot,’ she says. She holds the parcel against her coat while Osman clears his view of the tray. The patch is empty."
        "Eva lifted the parcel from the curb and holds it."
        :after #("tray-choice")
        :reveal #(#(parcel eva.id))
        :pattern "lift the parcel with ?thing")

      (Beat "tray-tell" "tell-keeper" osman.id
        "You tell Osman, ‘Eva will keep it by the tray.’ He nods toward Eva, who still holds the parcel. ‘That's all I needed to know,’ he says. He had been ready to call a name, but the folded label made him think he knew more than he did. Eva gives him a quick smile. No one asks him to take the gift."
        "Osman heard where Eva intends to keep the parcel."
        :after #("tray-lift")
        :pattern "tell the keeper with ?thing")

      (Beat "tray-place" "place-tray" eva.id
        "Eva lowers the parcel onto the outside tray, with the folded label against the paper. The tray gives a small wooden tap. She tests the edge with one finger; the parcel is well back from it. ‘I'll stay here for a little while,’ she says. Osman steps aside so she can see the turn without having to move the parcel again."
        "Eva placed the parcel on the outside tray."
        :after #("tray-tell")
        :reveal #(#(parcel tray))
        :pattern "set the parcel on the tray with ?thing")

      (Beat "tray-finish" "finish-tray" eva.id
        "Eva rests a hand beside the parcel, not on its label. ‘I'll tell her myself,’ she says, watching the turn. Osman gives a small wave and goes back to the stand. A breeze moves the edge of Eva's coat, but the wrapped gift stays where she put it. She asks you to leave her a little room to wait."
        "Eva remains beside the parcel on the outside tray."
        :after #("tray-place")
        :pattern "finish at the tray with ?thing")

      (Beat "lane-choice" "choose-lane" eva.id
        "‘I can carry it to Sena,’ you offer. Eva looks toward the cart, then nods. ‘Please ask if she wants it before you hand it over. You don't have to tell anyone what's inside.’ Osman agrees to stay with Eva by the shed. The parcel is still on the curb patch: the plan alone has not brought it to your hands."
        "Eva chose a quiet handoff to Sena in Haw Lane."
        :after #("compare-plans")
        :group "parcel-choice"
        :pattern "choose the lane with ?thing")

      (Beat "lane-handoff" "accept-parcel" eva.id
        "Eva lifts the parcel from the curb and passes it straight to you. The paper is cool and a little dusty at one corner. She keeps the folded label against the parcel as you take it. ‘Sena is on Haw Lane, past the cart,’ she says softly. ‘Please give her time to answer you.’ Your hands are full; the curb patch is clear."
        "Eva handed the actual parcel to the visitor."
        :after #("lane-choice")
        :reveal #(#(parcel "pack"))
        :pattern "accept the parcel from ?thing")

      (Beat "lane-approach" "request-word" sena.id
        "Past the cart, Sena is waiting on the paved lane, one boot against the low ledge. You come close rather than calling from the turn. ‘May I have a quiet word?’ you ask. She takes her boot down and makes room beside her. ‘Yes. What's up?’ From here, the cart hides Eva and Osman by the shed."
        "Sena agreed to a quiet word in the lane."
        :after #("lane-handoff")
        :carry #(parcel)
        :pattern "request a quiet word with ?thing")

      (Beat "lane-give" "offer-parcel" sena.id
        "‘Eva asked me to offer you this,’ you say, holding out the wrapped parcel. Sena looks at it, then at you. ‘For me? Yes, please.’ You pass it to her. She turns it just enough to see her name under the fold, then presses the paper closed again. She smiles but does not open it. You no longer hold the parcel."
        "The visitor handed the parcel to Sena."
        :after #("lane-approach")
        :carry #(parcel)
        :reveal #(#(parcel sena.id))
        :pattern "offer the parcel to ?thing")

      (Beat "lane-seal" "notice-seal" sena.id
        "Sena runs a finger just beside the seal. ‘She wrapped it herself, didn't she?’ she asks. You can see the neat fold but not what is inside. Sena holds the parcel to her ear, hears nothing, and laughs at her own attempt. ‘I can wait. I want to thank her before I open it.’ She keeps it in her hands."
        "Sena looked at the seal and chose not to open the parcel yet."
        :after #("lane-give")
        :pattern "notice the seal with ?thing")

      (Beat "lane-finish" "leave-with-sena" sena.id
        "Sena sets the unopened parcel on the low lane ledge, keeping one hand close while she turns toward the cart. ‘I'll go and find Eva in a moment,’ she says. The paper catches the soft light, and the folded name stays down. Sena remains beside the gift; it is no longer in your pack or in her hands."
        "Sena placed the unopened parcel on the lane ledge."
        :after #("lane-seal")
        :reveal #(#(parcel ledge))
        :pattern "leave the parcel with ?thing")

      (Beat "fold-memory" "ask-fold" osman.id
        "Osman traces a fold in the air with his finger. ‘I saw Eva's name first and stopped reading. I thought that was enough to tell me where it should go.’ He gives a short, sorry smile. ‘She showed me the other name close up. Next time I'll ask before I shift something on the strength of one word.’"
        "Osman described how he read the folded label wrong."
        :after #("read-fold")
        :pattern "ask ?thing about the fold")

      (Beat "gift-words" "ask-gift" eva.id
        "Eva speaks low enough that you have to lean a little closer. ‘I made the scarf for Sena. I don't mind Osman knowing now; he was trying to help. I just didn't want the whole street to hear before she had it.’ She rubs her thumb against a cuff. ‘A surprise can wait for the right person, can't it?’"
        "Eva explained why she wants the gift kept quiet."
        :after #("read-fold")
        :pattern "ask ?thing about the gift")

      (Beat "cart-memory" "ask-cart" osman.id
        "‘From the shed side, all I could see was the cart,’ Osman says. ‘At its edge I saw Sena on the lane. I came back to tell you rather than calling to her.’ He taps his boot against the paving. ‘The cart won't always be there. Today it makes a difference to what I can see from here.’"
        "Osman recalled testing the view around the cart."
        :after #("test-corner")
        :pattern "ask ?thing about the cart")

      (Beat "tray-words" "ask-tray" eva.id
        "Eva points out the raised edge of the outside tray. ‘It's a place to set something for a little while, not a promise that it will stay there forever.’ She likes being able to wait by it herself. ‘If Sena takes the parcel instead, she can choose where to put it. I don't need the tray to be part of her surprise.’"
        "Eva described the outside tray as one possible waiting place."
        :after #("compare-plans")
        :pattern "ask ?thing about the tray")

      (Beat "waiting-words" "ask-waiting" sena.id
        "Sena rests her hand on the lane ledge. ‘I don't mind waiting here,’ she says. ‘It's a good place to see someone come round the cart.’ She glances toward the turn and smiles. ‘But if somebody wants me, I'd rather they came close enough to talk. I can't see much through that cart, and I don't want to shout.’"
        "Sena described waiting by the turn."
        :after #("compare-plans")
        :pattern "ask ?thing about waiting")

      (Beat "shed-words" "ask-shed" osman.id
        "Osman glances toward the shed. ‘I manage things there, and the Short Rack is inside for staff. We don't need to go in for this.’ He points outside, toward the stand and tray. ‘I brought the parcel out to meet Eva. I haven't hung it on that rack.’ His voice stays low, even though the street is quiet."
        "Osman explained the staff rack and the outside meeting."
        :after #("stop-call")
        :pattern "ask ?thing about the shed")
     )
    :rooms [road.id lane.id shed.id rack.id]
    :closed [shed.id rack.id]
    :cast {osman.id road.id eva.id road.id sena.id lane.id}
    :props {parcel stand
            stand road.id
            patch road.id
            cart road.id
            tray road.id
            ledge lane.id}
    :local {parcel (Entity "feature" "the wrapped parcel" #("parcel" "gift")
                     "A paper parcel with a folded label and a neat seal.")
            stand (Entity "feature" "the low stand" #("stand")
                    "A low stand outside the shed.")
            patch (Entity "feature" "the curb patch" #("patch")
                    "A clear patch by the curb.")
            cart (Entity "feature" "the parked cart" #("cart")
                   "A high-sided cart parked near the turn into Haw Lane.")
            tray (Entity "feature" "the outside tray" #("tray")
                   "A wooden tray with a raised edge, outside the shed.")
            ledge (Entity "feature" "the lane ledge" #("ledge")
                    "A low stone ledge beside the paved lane.")}
    :fixtures [parcel stand patch cart tray ledge]
    :open-holders {stand "on" patch "on" tray "on" ledge "on"}
    :aliases {osman.id #("osman")
              eva.id #("eva")
              sena.id #("sena")}
    :answers {"where is the parcel" parcel-place
              "what is evas plan" parcel-plan
              "what did osman mistake" mistake-state
              "who knows about the gift" knowledge-state
              "what has sena heard" sena-state
              "what does the cart hide" corner-state}
    :village v))

(setv common
  #("stop the call with osman"
    "where is the parcel"
    "follow the fold with osman"
    "where is the parcel"
    "read the hidden name with eva"
    "test the corner with osman"
    "weigh the two plans with eva"))

(setv tray-route
  #("where is the parcel"
    "choose the tray with eva"
    "where is the parcel"
    "lift the parcel with eva"
    "where is the parcel"
    "tell the keeper with osman"
    "where is the parcel"
    "set the parcel on the tray with eva"
    "where is the parcel"
    "finish at the tray with eva"))

(setv lane-route
  #("where is the parcel"
    "choose the lane with eva"
    "where is the parcel"
    "accept the parcel from eva"
    "where is the parcel"
    "go to haw lane"
    "request a quiet word with sena"
    "where is the parcel"
    "offer the parcel to sena"
    "where is the parcel"
    "notice the seal with sena"
    "where is the parcel"
    "leave the parcel with sena"
    "where is the parcel"))

(setv walkthroughs
  {"tray-finish" (+ common tray-route)
   "lane-finish" (+ common lane-route)})

(setv optional-walkthroughs
  {"tray-finish"
    (+ common
       #("ask osman about the fold"
         "ask eva about the gift"
         "ask osman about the cart"
         "ask eva about the tray"
         "ask osman about the shed"
         "go to haw lane"
         "ask sena about waiting"
         "go to whitepath")
       tray-route)
   "lane-finish"
    (+ common
       #("ask osman about the shed"
         "ask osman about the fold"
         "ask eva about the gift"
         "ask osman about the cart"
         "ask eva about the tray"
         "who knows about the gift"
         "go to haw lane"
         "ask sena about waiting"
         "go to whitepath")
       lane-route)})
