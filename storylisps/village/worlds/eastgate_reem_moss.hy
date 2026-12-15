"A joke at the junction gives Reem two ways to get an answer."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      reem (v.fact "reem-moss")
      faris (v.fact "faris-moss")
      enzo (v.fact "enzo-lane")
      avenue (v.fact "east-avenue")
      market (v.fact "market-walk")
      parcel-room (v.fact "eastgate-parcel-room")
      parcel "moss-junction-parcel"
      sheet "moss-junction-sheet"
      ledge "moss-junction-ledge"
      east-tray "moss-junction-east-tray"
      market-stand "moss-junction-market-stand"
      market-tray "moss-junction-market-tray")

(assert (and (= (get reem.fields "pronouns") "she")
             (= (reem.attribute "voice") "soft")))
(assert (in reem.id (faris.targets "parent")))
(assert (and (in enzo.id (reem.targets "neighbor"))
             (= (get enzo.fields "pronouns") "he")))
(assert (and (in market.id (avenue.targets "joins"))
             (= (avenue.attribute "access") "open")))
(assert (and (in parcel-room.id (reem.targets "works-at"))
             (parcel-room.allowed? "manage" reem.id)))

(setv entry-room avenue.id
      anchor-facts #("reem-moss" "faris-moss" "enzo-lane"
                     "east-avenue" "market-walk" "eastgate-parcel-room"))

(defn parcel-place [w]
  (at-item w parcel))

(defn sheet-place [w]
  (at-item w sheet))

(defn call-result [w]
  (if (in "call" w.story)
    "The call was lost in the road noise. Faris raised his hand, but that wasn't an answer from Enzo."
    "No one has tried the call yet."))

(defn chosen-way [w]
  (cond
    (in "choose-sheet" w.story)
      "Reem chose to send a written question. The choice alone didn't move the parcel or the sheet."
    (in "choose-carry" w.story)
      "Reem chose to send the parcel to Enzo on Market Walk. The choice alone didn't move it."
    True "Reem hasn't chosen a way yet."))

(defn enzo-reply [w]
  (cond
    (in "receive-parcel" w.story)
      "Enzo asked for the parcel to go on the tray beside him on Market Walk."
    (in "answer-sheet" w.story)
      "Enzo wrote that Reem should leave the parcel on the East Avenue tray; he'll collect it there."
    True "Enzo hasn't given a useful reply about where to leave the parcel yet."))

(defn joke-result [w]
  (cond
    (in "call" w.story)
      "Faris's first point was a joke. Later, his raised hand wasn't a reply from Enzo."
    (in "joke" w.story)
      "Faris pointed the wrong way for a joke, then told Reem what he'd done."
    True
      "Faris has just pointed the wrong way. Reem hasn't heard his explanation yet."))

(setv story-type
  (connected-story
    "Faris Points the Wrong Way"
    avenue.id
    "Faris points down East Avenue and says, 'Enzo went that way!' Reem takes a quick step before he gives a small laugh. Across the noisy junction, Enzo is in fact on Market Walk. Reem has his small parcel, but she needs to know where he wants it left. A cart rattles between their voices."
    "Help Reem get a useful reply and leave Enzo's parcel where he can find it."
    {"sheet-end" #("east-tray"
                   "The parcel rests on the East Avenue tray for Enzo to collect.")
     "carry-end" #("market-tray"
                   "The parcel rests on the Market Walk tray beside Enzo.")}
    #(
      (Beat "joke" "hear-joke" faris.id
        "Faris puts both hands behind his back. 'I knew he was there,' he says, looking toward Market Walk. 'I wanted to see if Mum would turn.' Reem gives him a quick smile, then looks at the parcel in her hand. 'You got me. Now I need a real answer from him.' Faris looks across the junction too."
        "Faris admitted that his point was a joke."
        :pattern "ask ?thing about the joke")

      (Beat "need" "hear-need" reem.id
        "Reem lifts the brown parcel a little. 'I brought this for Enzo. I can leave it here for him, or someone can bring it over. I don't know which he wants.' She works at the parcel room, but this is a small favor for her neighbor, not a parcel room delivery. Her soft voice is nearly lost under the cart wheels."
        "Reem needs Enzo to choose where to receive his parcel."
        :after #("joke") :pattern "ask ?thing what she needs")

      (Beat "call" "call-across" faris.id
        "You call toward Enzo with Faris. A cart clatters over the road, and Enzo cups a hand to his ear. Faris raises his hand to catch his eye; Reem starts to step toward the junction, thinking he has heard an answer. 'No, that was me!' Faris says. Enzo is still waiting on Market Walk, not able to hear the question."
        "The call failed; Faris's raised hand was not Enzo's answer."
        :after #("need") :pattern "call across with ?thing")

      (Beat "stop" "stop-at-corner" reem.id
        "You catch Reem's attention before she goes on. She stops, puts the parcel on a low ledge beside the path, and turns back to Faris. 'I thought that hand meant yes,' she says. Faris shakes his head. The brown paper is still dry on the ledge. Reem looks across at Enzo, then at the parcel, and waits."
        "Reem stopped and placed the parcel on the ledge."
        :after #("call") :reveal #(#(parcel ledge))
        :pattern "stop ?thing at the corner")

      (Beat "compare" "weigh-ways" reem.id
        "Reem points to a small tray on this side and another beside Enzo. 'We could send him a written question and bring his answer back. Or you could carry the parcel over and ask him there.' Faris likes the idea of a message. Reem says either way is useful, but she wants you to choose before anyone moves the parcel again."
        "Reem offered a written question or a direct delivery."
        :after #("stop") :pattern "weigh the ways with ?thing")

      (Beat "choose-sheet" "choose-sheet" reem.id
        "'Let's write to him,' Reem says. Faris gives an eager nod and offers to hold the paper still while she writes. Reem wants a question with two clear places in it, not another point that could mean anything. The parcel remains on the ledge. She has not written the question or sent it across yet."
        "Reem chose the written question; nothing moved."
        :after #("compare") :group "parcel-way"
        :pattern "choose a written question with ?thing")

      (Beat "write-sheet" "write-sheet" reem.id
        "Reem takes a small sheet from her pouch. Faris holds one corner against the ledge while she writes: 'Should I leave your parcel on the East Avenue tray, or bring it to Market Walk?' She leaves space below for a reply and sets the sheet on the ledge beside the parcel. 'Please let him see both choices,' she says."
        "Reem wrote the question and placed the sheet on the ledge."
        :after #("choose-sheet") :reveal #(#(sheet ledge))
        :pattern "write the question with ?thing")

      (Beat "collect-question" "collect-question" reem.id
        "You lift the question sheet from the ledge and keep it with you. Reem holds a corner for a moment while you get a firm grip, then lets go. Faris reads the two place names aloud and grins at the space left for Enzo's answer. The parcel stays on the ledge, where Reem can watch it."
        "The visitor collected the question sheet."
        :after #("write-sheet") :reveal #(#(sheet "pack"))
        :pattern "collect the question from ?thing")

      (Beat "give-question" "give-question" enzo.id
        "You find Enzo on Market Walk and hand him the sheet. He reads the question once, then turns it toward the light to read the two place names again. 'Good,' he says. 'I heard a call, but I couldn't make out a word.' He keeps the paper in his hand while he thinks about where he can collect the parcel."
        "Enzo received and read the written question."
        :after #("collect-question") :carry #(sheet)
        :reveal #(#(sheet enzo.id))
        :pattern "show ?thing the written question")

      (Beat "answer-sheet" "answer-sheet" enzo.id
        "Enzo writes below Reem's question: 'East Avenue tray, please. I'll collect it there.' He puts the sheet on the little stand beside him so you can read it. 'I'm going that way in a little while,' he says. The paper stays flat under his fingertip until you have seen which line is his answer."
        "Enzo wrote his answer and placed the sheet on the stand."
        :after #("give-question") :reveal #(#(sheet market-stand))
        :pattern "request a written answer from ?thing")

      (Beat "collect-answer" "collect-answer" enzo.id
        "You lift the sheet from the stand and keep it for Reem. Enzo lets go of the corner. 'The East Avenue tray,' he says once more, pointing at his own words rather than across the road. The cart has gone past, but another set of wheels is coming. You have the written answer to carry back."
        "The visitor collected Enzo's written answer."
        :after #("answer-sheet") :reveal #(#(sheet "pack"))
        :pattern "collect the answer from ?thing")

      (Beat "show-answer" "show-answer" reem.id
        "Back on East Avenue, you give Reem the sheet. She reads Enzo's words, then turns the paper so Faris can see them too. 'This tray, then,' she says, touching the edge of the tray beside her. Faris starts to point, catches himself, and reads the place name aloud instead. Reem keeps the sheet in her hand."
        "Reem received Enzo's written answer."
        :after #("collect-answer") :carry #(sheet)
        :reveal #(#(sheet reem.id))
        :pattern "show ?thing the written answer")

      (Beat "sheet-end" "leave-east" reem.id
        "Reem lifts the parcel from the ledge and sets it in the East Avenue tray. The brown paper fits inside without hanging over the edge. 'He said he'll collect it here,' she tells Faris. He looks toward Market Walk, then at the sheet in her hand. 'I can wait with you,' he says, and settles beside the tray."
        "Reem placed the parcel on the East Avenue tray."
        :after #("show-answer") :reveal #(#(parcel east-tray))
        :pattern "leave the parcel here with ?thing")

      (Beat "choose-carry" "choose-carry" reem.id
        "'Please bring it to him,' Reem says. 'Then you can ask where he wants it while you're there.' Faris looks a little disappointed not to send a message, but offers to show you the parcel on the ledge. Reem thanks him. The choice has not moved the parcel; it is still beside the path."
        "Reem chose direct delivery; nothing moved."
        :after #("compare") :group "parcel-way"
        :pattern "choose a direct delivery with ?thing")

      (Beat "lift-parcel" "lift-parcel" reem.id
        "Reem lifts the parcel from the ledge and passes it to you. It is small enough to hold against your side, and the paper gives a dry rustle under your hand. 'Ask Enzo before you leave it anywhere,' she says. Faris steps back to give you room. The ledge is clear where the parcel was."
        "Reem passed the parcel to the visitor."
        :after #("choose-carry") :reveal #(#(parcel "pack"))
        :pattern "receive the parcel from ?thing")

      (Beat "receive-parcel" "receive-parcel" enzo.id
        "You bring the parcel to Enzo and ask where he wants it. He takes it in both hands. 'Here, please, on this tray,' he says, touching the tray beside him with one finger. 'I can keep an eye on it while I finish here.' He looks across the junction. 'Was Reem trying to ask me that before?'"
        "Enzo received the parcel and chose the Market Walk tray."
        :after #("lift-parcel") :carry #(parcel)
        :reveal #(#(parcel enzo.id))
        :pattern "deliver the parcel to ?thing")

      (Beat "place-market" "place-market" enzo.id
        "Enzo lowers the parcel onto the Market Walk tray. He turns it so the folded edge of the paper faces up and the whole parcel rests inside. 'There. I don't have to make Reem wait on the other side,' he says. He gives the tray a small tap; the parcel stays where he set it."
        "Enzo placed the parcel on the Market Walk tray."
        :after #("receive-parcel") :reveal #(#(parcel market-tray))
        :pattern "settle the parcel with ?thing")

      (Beat "carry-end" "finish-market" enzo.id
        "Enzo looks over the parcel toward East Avenue. 'Please tell Reem it's here when you see her,' he says. He raises a hand, then laughs. 'Perhaps not from this far away.' The parcel remains on the tray beside him, within his reach. He stays there, ready to take it when he goes on."
        "Enzo kept the delivered parcel on the Market Walk tray."
        :after #("place-market")
        :pattern "finish the delivery with ?thing")

      (Beat "detail-point" "recall-point" faris.id
        "Faris shows you how he pointed down the avenue, then lets his arm fall. 'I thought Mum would see Enzo before she moved,' he says. 'She didn't.' Reem gives him a look, and he adds, 'I told her straight away.' His quick smile returns, though he keeps both hands at his sides this time."
        "Faris explained what he expected his joke to do."
        :after #("joke") :pattern "ask ?thing about his point")

      (Beat "detail-hand" "recall-hand" faris.id
        "Faris lifts his hand halfway, then stops. 'That was just me trying to get Enzo to look,' he says. 'I didn't know if he wanted the parcel here or there.' He had seen Reem start toward the junction after the call. 'I was glad you stopped her. I didn't mean to send her off again.'"
        "Faris described his earlier signal."
        :after #("stop") :pattern "ask ?thing about his raised hand")

      (Beat "detail-voice" "recall-voice" reem.id
        "Reem touches her neck and smiles. 'My voice is soft. I can call, but I can't make the cart any quieter.' She remembers seeing Enzo put a hand to his ear during the call. 'That told me he knew someone was there. It didn't tell me what he wanted.' Faris nods at the difference."
        "Reem distinguished hearing a call from hearing its words."
        :after #("stop") :pattern "ask ?thing about her voice")

      (Beat "detail-noise" "hear-noise" enzo.id
        "Enzo listens as wheels rattle along the junction. 'From here, I can see someone raise a hand,' he says. 'I can't always tell who is speaking, or what they're asking.' His bright voice carries for a moment, then the wheels cover it. He waits until they pass before adding, 'A few words on paper can help.'"
        "Enzo described what the road noise does to a call."
        :after #("compare") :pattern "ask ?thing about the road noise")
    )
    :rooms [avenue.id market.id]
    :cast {reem.id avenue.id faris.id avenue.id enzo.id market.id}
    :props {parcel reem.id sheet None ledge avenue.id east-tray avenue.id
            market-stand market.id market-tray market.id}
    :local {
      parcel (Entity "item" "the brown parcel" #("parcel")
                     "A small parcel wrapped in brown paper.")
      sheet (Entity "item" "the question sheet" #("sheet")
                    "A small sheet with room for a question and an answer.")
      ledge (Entity "feature" "the low ledge" #("ledge")
                    "A low ledge beside the East Avenue path.")
      east-tray (Entity "feature" "the East Avenue tray" #("east tray")
                         "A small tray beside the East Avenue path.")
      market-stand (Entity "feature" "the Market Walk stand" #("stand")
                           "A little stand beside the Market Walk path.")
      market-tray (Entity "feature" "the Market Walk tray" #("market tray")
                           "A small tray beside the Market Walk path.")}
    :fixtures [parcel sheet ledge east-tray market-stand market-tray]
    :open-holders {ledge "on" east-tray "on" market-stand "on" market-tray "on"}
    :aliases {reem.id #("reem") faris.id #("faris") enzo.id #("enzo")}
    :answers {"where is the parcel" parcel-place
              "where is the sheet" sheet-place
              "what happened to the call" call-result
              "which way was chosen" chosen-way
              "what did enzo reply" enzo-reply
              "what was fariss joke" joke-result}
    :village v))

(setv common
  #("ask faris about the joke"
    "ask reem what she needs"
    "call across with faris"
    "stop reem at the corner"
    "weigh the ways with reem"))

(setv sheet-route
  #("choose a written question with reem"
    "write the question with reem"
    "collect the question from reem"
    "go to market walk"
    "show enzo the written question"
    "request a written answer from enzo"
    "collect the answer from enzo"
    "go to east avenue"
    "show reem the written answer"
    "leave the parcel here with reem"))

(setv carry-route
  #("choose a direct delivery with reem"
    "receive the parcel from reem"
    "go to market walk"
    "deliver the parcel to enzo"
    "settle the parcel with enzo"
    "finish the delivery with enzo"))

(setv walkthroughs
  {"sheet-end" (+ common sheet-route)
   "carry-end" (+ common carry-route)})

(setv optional-walkthroughs
  {"sheet-end"
   (+ #("ask faris about the joke"
        "ask faris about his point")
      (cut common 1 4)
      #("ask faris about his raised hand"
        "ask reem about her voice"
        "weigh the ways with reem"
        "choose a written question with reem"
        "write the question with reem"
        "collect the question from reem"
        "go to market walk"
        "ask enzo about the road noise"
        "show enzo the written question"
        "request a written answer from enzo"
        "collect the answer from enzo"
        "go to east avenue"
        "show reem the written answer"
        "leave the parcel here with reem"))})
