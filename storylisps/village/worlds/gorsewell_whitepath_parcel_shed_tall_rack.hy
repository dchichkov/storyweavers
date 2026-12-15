"An almost public parcel on Whitepath."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      rack (v.fact "whitepath-parcel-shed-tall-rack")
      road (v.fact "whitepath")
      shed (v.fact "whitepath-parcel-shed")
      osman (v.fact "osman-yildiz")
      sena (v.fact "sena-yildiz")
      eva (v.fact "eva-piper")
      lane (v.fact "haw-lane")
      parcel "parcel-call-parcel"
      notice "parcel-call-notice"
      tray "parcel-call-tray")

(assert (and (= (get rack.fields "access") "staff")
             (= (get rack.fields "setting") "inside")))
(assert (= (rack.one "building") shed.id))
(assert (shed.allowed? "manage" osman.id))
(assert (and (= (road.attribute "access") "open")
             (in lane.id (road.targets "joins"))))
(assert (and (= (get osman.fields "pronouns") "he")
             (= (get sena.fields "pronouns") "she")
             (= (get eva.fields "pronouns") "she")))

(setv entry-room road.id
      anchor-facts #("whitepath-parcel-shed-tall-rack"
                     "whitepath" "whitepath-parcel-shed"
                     "osman-yildiz" "sena-yildiz" "eva-piper"
                     "haw-lane"))

(defn parcel-place [w]
  (at-item w parcel))

(defn notice-place [w]
  (cond
    (in "write-notice" w.story)
      (+ "The short notice is on the tray. It asks Eva to see Osman, "
         "without saying what is in the parcel.")
    (in "fold-notice" w.story)
      "Osman holds the folded notice. Its first words are inside the fold."
    (in "test-notice" w.story)
      "Osman holds the notice; he has not yet folded the first words inside."
    True "Osman has not yet brought out the notice."))

(defn call-state [w]
  (if (in "catch-call" w.story)
    (if (in "test-notice" w.story)
      (+ "Sena heard Osman call Eva about a parcel, but not its contents. "
         "Later, she did not see what he wrote on the notice.")
      "Sena heard Osman call Eva about a parcel, but not its contents.")
    "Osman has called Eva about a parcel; he has not yet said what is inside."))

(defn plan-state [w]
  (cond
    (in "private-end" w.story)
      "Eva has the parcel. She can give it to Sena herself."
    (in "notice-end" w.story)
      "Eva has returned to Whitepath. The parcel is on the tray."
    (in "offer-parcel" w.story)
      "Eva has the parcel; the visitor has told her about the stopped call."
    (in "collect-parcel" w.story)
      "The visitor is carrying the sealed parcel to Eva."
    (in "choose-private" w.story)
      "Osman has agreed to a private delivery, but still has the parcel."
    (in "meet-eva" w.story)
      "Eva has come to the tray; the parcel remains there."
    (in "invite-eva" w.story)
      "Eva is on her way to the tray on Whitepath."
    (in "write-notice" w.story)
      "The short notice is on the tray, beside the parcel."
    (in "set-parcel" w.story)
      "The parcel is on the tray; the short notice is not there yet."
    (in "choose-notice" w.story)
      "Osman has agreed to a short notice, but has not moved the parcel."
    (in "discuss-ways" w.story)
      "Osman has offered a private delivery or a short public notice."
    True "Osman has not yet settled how to reach Eva."))

(defn eva-place [w]
  (at-item w eva.id))

(setv story-type
  (connected-story
    "The Words Inside the Fold" road.id
    "‘Eva! Your parcel is—’ Osman calls across Whitepath, then catches his breath. Sena is beside him, looking up. A sealed parcel rests against his coat, and a small empty tray stands on the pavement. Eva is just along Haw Lane. Osman wants her to hear him; he has almost called out something that Eva wanted Sena to hear from her instead."
    "Help Osman reach Eva without calling the private detail down the street."
    {"private-end" #("parcel-with-eva"
                     "Eva holds the sealed parcel on Haw Lane.")
     "notice-end" #("parcel-on-tray"
                    "Eva stands by the tray on Whitepath; the parcel remains on it.")}
    #(
      (Beat "catch-call" "catch-call" osman.id
        "You lift a hand before Osman can finish. He closes his mouth and looks at Sena, then at the parcel against his coat. ‘Oh. I nearly said it all, didn't I?’ His voice drops. Sena has heard Eva's name and the word parcel, but not what is inside. A boot taps on the paving while Osman thinks of another way to call."
        "Osman stopped before naming the contents."
        :pattern "catch the call with ?thing")

      (Beat "invite-sena" "invite-sena" sena.id
        "Sena peers toward the bend. ‘I can help find Eva,’ she says. ‘I don't have to know what's in a parcel to do that.’ She has seen Eva on Haw Lane, close to the junction. Osman starts to answer, then lets her finish. Sena points along the pavement rather than calling; her eyes are bright with the wish to be useful."
        "Sena offered to help find Eva without hearing the contents."
        :after #("catch-call") :pattern "invite ?thing to help")

      (Beat "test-notice" "test-notice" osman.id
        "Osman draws out a sheet and writes quickly, holding it low between you and him. It says that Eva's blue scarf for Sena has arrived. Sena is looking toward Haw Lane, and cannot see his writing. ‘That'll tell her,’ he says. You point to the last words. His quick smile disappears. ‘And anyone else who reads it. I did it again.’"
        "Osman wrote the private detail on a notice and saw his mistake."
        :after #("invite-sena") :reveal #(#(notice osman.id))
        :pattern "test the notice with ?thing")

      (Beat "fold-notice" "fold-notice" osman.id
        "At your suggestion, Osman folds the sheet with the writing inside and holds it against his palm. The paper makes a small crisp sound. ‘A fold isn't a message,’ he says, looking at the blank outside. ‘But it gives me time to choose the words.’ Sena turns back at the sound; she sees the folded paper, not the writing inside."
        "Osman folded the private writing inside the sheet."
        :after #("test-notice") :pattern "fold the notice with ?thing")

      (Beat "discuss-ways" "discuss-ways" osman.id
        "Osman offers two ways to reach Eva. You could carry the sealed parcel to her on Haw Lane and speak to her there. Or he could set it on the tray and write only ‘Eva, please see Osman’ on the outside of the folded sheet; you could invite her back. ‘Either way, she decides when Sena hears,’ he says. He still holds both parcel and paper."
        "Osman offered a private delivery or a short public notice."
        :after #("fold-notice") :pattern "weigh the two ways with ?thing")

      (Beat "choose-private" "choose-private" osman.id
        "‘I'll take it to Eva,’ you say. Osman nods, keeping the parcel against his coat for the moment. ‘She'll know it when she sees it. Tell her I nearly called out more than I meant to.’ He looks along Haw Lane, then back at Sena. The folded sheet remains in his other hand; choosing a delivery has not moved either thing."
        "Osman agreed to a private delivery."
        :after #("discuss-ways") :group "parcel-plan"
        :pattern "choose the private delivery with ?thing")

      (Beat "collect-parcel" "collect-parcel" osman.id
        "Osman passes the sealed parcel into your hands. Its paper is smooth except for a crease at one corner, and it is lighter than you expected. He keeps the folded sheet. Sena makes room for you on the pavement and points once more toward Haw Lane. ‘Eva was just there,’ she says. The parcel is now yours to carry to Eva."
        "Osman handed the sealed parcel to the visitor."
        :after #("choose-private") :reveal #(#(parcel "pack"))
        :pattern "collect the parcel from ?thing")

      (Beat "offer-parcel" "offer-parcel" eva.id
        "Eva turns at your voice. When she sees the sealed parcel, her face lights up. You give it to her and quietly tell her that Osman stopped his call before naming its contents. ‘Oh, good,’ she says. ‘I wanted to give Sena the blue scarf myself.’ She holds the parcel close, still closed, and glances toward the junction rather than calling back."
        "Eva received the parcel and heard about the stopped call."
        :after #("collect-parcel") :carry #(parcel)
        :reveal #(#(parcel eva.id)) :pattern "offer the parcel to ?thing")

      (Beat "private-words" "private-words" eva.id
        "Eva rubs the creased corner with her thumb. ‘I can thank Osman in a minute. First I want to decide how to give it to Sena.’ She smiles at the paper, then at you. ‘You didn't have to make a speech for me.’ Footsteps pass at the junction, and she waits until they have gone before saying Sena's name again."
        "Eva chose to decide for herself how to give Sena the scarf."
        :after #("offer-parcel") :pattern "talk quietly with ?thing")

      (Beat "private-end" "private-end" eva.id
        "Eva tucks the parcel under her arm. ‘I'll bring it to her myself,’ she says. She does not open it on the street. From here you can see the turn back to Whitepath, but not the writing inside Osman's folded sheet. Eva gives you a quick smile and starts toward the junction with the parcel still held close."
        "Eva kept the sealed parcel for her own gift to Sena."
        :after #("private-words") :pattern "finish the private delivery with ?thing")

      (Beat "choose-notice" "choose-notice" osman.id
        "‘A short notice, then,’ you say. Osman repeats the proposed words under his breath: ‘Eva, please see Osman.’ Sena likes that she can help without being told more. Osman holds up the folded sheet, blank side out, but does not write on it yet. The parcel remains against his coat. He looks at the tray and waits for your help."
        "Osman agreed to use a short notice."
        :after #("discuss-ways") :group "parcel-plan"
        :pattern "choose the short notice with ?thing")

      (Beat "set-parcel" "set-parcel" osman.id
        "You steady the tray while Osman lowers the parcel onto it. The paper gives a soft scrape against the wood. He takes his hand away, and the parcel stays where he set it, sealed and visible from the pavement. ‘There,’ he says. ‘Eva can see which parcel I mean when she comes back.’ He still holds the folded sheet."
        "Osman set the sealed parcel on the tray."
        :after #("choose-notice") :reveal #(#(parcel tray))
        :pattern "steady the tray for ?thing")

      (Beat "write-notice" "write-notice" osman.id
        "On the blank outside of the folded sheet, Osman writes, ‘Eva, please see Osman.’ You read the words before he lays the sheet beside the parcel. The first writing stays inside the fold. Sena reads the outside and gives a short nod. ‘I can say that much too.’ Osman leaves the sheet on the tray, with the short words facing up."
        "Osman placed a short notice beside the parcel."
        :after #("set-parcel") :reveal #(#(notice tray))
        :pattern "write the short notice with ?thing")

      (Beat "invite-eva" "invite-eva" eva.id
        "You find Eva on Haw Lane and tell her that Osman would like to see her by the tray on Whitepath. You do not need to call out across the junction. ‘A notice too?’ she says, finding it funny. ‘He must have been trying hard to find me.’ She heads around the bend toward Osman, leaving you a moment to follow her."
        "Eva went to Whitepath after the visitor invited her."
        :after #("write-notice") :reveal #(#(eva.id road.id))
        :pattern "invite ?thing back to the tray")

      (Beat "meet-eva" "meet-eva" eva.id
        "Eva is beside the tray when you return. She reads the short notice, then looks at the sealed parcel. ‘That tells me enough to come and ask,’ she says. Osman admits that his first writing said too much, but keeps the inside of the fold turned away from Sena. Eva rests one hand on the tray. The parcel has not been opened or lifted."
        "Eva read the short notice and saw the parcel on the tray."
        :after #("invite-eva") :pattern "meet ?thing by the tray")

      (Beat "notice-end" "notice-end" eva.id
        "Eva thanks you for coming to find her and asks Sena to give her a moment with Osman. Sena steps a little way along the pavement, studying the bend in the road. Eva leaves the parcel on the tray while she speaks quietly with him. The short notice lies beside it, and the words inside the fold remain out of sight."
        "Eva spoke with Osman while the sealed parcel remained on the tray."
        :after #("meet-eva") :pattern "finish beside the tray with ?thing")

      (Beat "sena-heard" "sena-heard" sena.id
        "‘He called Eva and said something about a parcel,’ Sena tells you. ‘Then he stopped.’ She gives Osman a sideways look. ‘I'm curious, of course. But I can wait.’ She points out that she was looking toward Haw Lane when he wrote on the sheet; she did not see those words. A breeze lifts the end of her woven hair."
        "Sena described what she heard and what she did not see."
        :after #("test-notice") :pattern "ask ?thing what she heard")

      (Beat "rack-story" "rack-story" osman.id
        "Osman gestures toward the parcel shed. ‘The Tall Rack is inside, and it's for staff. I can manage the shed, but that doesn't mean you need to go in after this parcel.’ He pats his coat pocket, searching for his pencil, then finds it in his hand. ‘I brought the parcel out already. We can settle this on the street.’"
        "Osman explained why the parcel was brought outside."
        :after #("catch-call") :pattern "ask ?thing about the tall rack")

      (Beat "sena-idea" "sena-idea" sena.id
        "Sena traces the turn toward Haw Lane in the air. ‘If Eva can't hear us, someone could walk over and speak to her. It's not far.’ She grins. ‘And if she can hear us, we still don't have to tell the whole street.’ She offers to wait where Osman can see her, rather than run ahead and surprise Eva herself."
        "Sena suggested speaking to Eva rather than calling the detail."
        :after #("invite-sena") :pattern "hear the route idea from ?thing")

      (Beat "eva-wish" "eva-wish" eva.id
        "Eva lowers her voice when you mention the parcel. ‘The blue scarf is for Sena. I want to hand it to her myself, not have her hear about it from the other end of the road.’ She smooths her sleeve and smiles. ‘I'm glad you asked what I wanted. Osman is trying to help; sometimes he gets there before his words do.’"
        "Eva explained how she wants Sena to receive the scarf."
        :after #("test-notice") :pattern "ask ?thing about the scarf")

      (Beat "osman-words" "osman-words" osman.id
        "Osman holds his pencil up as if it might answer him. ‘I thought a clear message had to say everything,’ he says. ‘Then I saw Sena standing right there.’ He turns the pencil between his fingers. ‘Eva needs to know where to find me. Sena doesn't need to hear what's in Eva's parcel before Eva is ready to tell her.’"
        "Osman reconsidered what a useful message needs to say."
        :after #("test-notice") :pattern "ask ?thing about his words")
    )
    :rooms [road.id lane.id shed.id rack.id]
    :closed [shed.id rack.id]
    :cast {osman.id road.id sena.id road.id eva.id lane.id}
    :props {parcel osman.id notice None tray road.id}
    :local {parcel (Entity "item" "the sealed parcel" #("parcel")
                     "A light parcel wrapped in paper, with a crease at one corner.")
            notice (Entity "item" "the folded sheet" #("sheet" "notice")
                     "A sheet of paper folded in half.")
            tray (Entity "feature" "the small tray" #("tray")
                   "A small wooden tray beside the public pavement.")}
    :fixtures [parcel notice tray]
    :open-holders {tray "on"}
    :aliases {osman.id #("osman") sena.id #("sena") eva.id #("eva")}
    :answers {"where is the parcel" parcel-place
              "where is the notice" notice-place
              "what did sena hear" call-state
              "what is the plan" plan-state
              "where is eva" eva-place}
    :village v))

(setv common
  #("catch the call with osman"
    "where is the parcel"
    "what did sena hear"
    "invite sena to help"
    "where is the parcel"
    "test the notice with osman"
    "where is the parcel"
    "where is the notice"
    "fold the notice with osman"
    "where is the parcel"
    "where is the notice"
    "weigh the two ways with osman"
    "where is the parcel"
    "what is the plan"))

(setv walkthroughs
  {"private-end"
   (+ common
      #("choose the private delivery with osman"
        "where is the parcel"
        "what is the plan"
        "collect the parcel from osman"
        "where is the parcel"
        "go to haw lane"
        "where is eva"
        "offer the parcel to eva"
        "where is the parcel"
        "talk quietly with eva"
        "where is the parcel"
        "finish the private delivery with eva"
        "where is the parcel"))
   "notice-end"
   (+ common
      #("choose the short notice with osman"
        "where is the parcel"
        "what is the plan"
        "steady the tray for osman"
        "where is the parcel"
        "write the short notice with osman"
        "where is the parcel"
        "where is the notice"
        "go to haw lane"
        "invite eva back to the tray"
        "where is the parcel"
        "where is eva"
        "go to whitepath"
        "meet eva by the tray"
        "where is the parcel"
        "finish beside the tray with eva"
        "where is the parcel"))})

(setv optional-walkthroughs
  {"private-end"
   (+ common
      #("ask sena what she heard"
        "ask osman about the tall rack"
        "hear the route idea from sena"
        "ask osman about his words"
        "choose the private delivery with osman"
        "where is the parcel"
        "collect the parcel from osman"
        "where is the parcel"
        "go to haw lane"
        "ask eva about the scarf"
        "offer the parcel to eva"
        "where is the parcel"
        "talk quietly with eva"
        "finish the private delivery with eva"))
   "notice-end"
   (+ common
      #("ask sena what she heard"
        "ask osman about the tall rack"
        "hear the route idea from sena"
        "ask osman about his words"
        "choose the short notice with osman"
        "where is the parcel"
        "steady the tray for osman"
        "where is the parcel"
        "write the short notice with osman"
        "where is the notice"
        "go to haw lane"
        "ask eva about the scarf"
        "invite eva back to the tray"
        "where is eva"
        "go to whitepath"
        "meet eva by the tray"
        "where is the parcel"
        "finish beside the tray with eva"))})
