"An answer travels from Haw Lane to a peg on Whitepath."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      peg (v.fact "whitepath-parcel-shed-short-rack-rack-peg")
      shed (v.fact "whitepath-parcel-shed")
      rack (v.fact "whitepath-parcel-shed-short-rack")
      street (v.fact "whitepath")
      haw (v.fact "haw-lane")
      osman (v.fact "osman-yildiz")
      sena (v.fact "sena-yildiz")
      parcel "haw-reply-parcel"
      crate "haw-reply-crate"
      board "haw-reply-board"
      ledge "haw-reply-ledge"
      card "haw-reply-card")

(assert (= (peg.one "owner") shed.id (rack.one "building")))
(assert (and (= (peg.one "kept-at") rack.id) (peg.allowed? "shift" osman.id)))
(assert (and (= (peg.attribute "base") "wood") (= (street.attribute "access") "open")))
(assert (in haw.id (street.targets "joins")))
(assert (and (= (get rack.fields "access") "staff")
             (= (get osman.fields "pronouns") "he")
             (= (get sena.fields "pronouns") "she")))

(setv entry-room street.id
      anchor-facts #("whitepath-parcel-shed-short-rack-rack-peg"
                     "whitepath-parcel-shed"
                     "whitepath-parcel-shed-short-rack"
                     "whitepath"
                     "haw-lane"
                     "osman-yildiz"
                     "sena-yildiz"))

(defn peg-place [w] (at-item w peg.id))
(defn card-place [w] (at-item w card))
(defn parcel-place [w] (at-item w parcel))

(defn heard-state [w]
  (cond
    (in "show-reply" w.story)
      "Osman first heard no through the noise. He has since read Sena's reply: Haw Lane, and wait by the curb."
    (in "call-across" w.story)
      "Osman heard no and thought the Haw Lane turn was not the one Sena meant. He has not read her reply."
    True
      "Osman has not called across the road yet."))

(defn reply-state [w]
  (cond
    (in "write-reply" w.story)
      "Sena wrote Haw Lane and wait by the curb on the card."
    (in "hear-sena" w.story)
      "Sena said Haw Lane and wait by the curb. She has not written it yet."
    True
      "Sena has not given the visitor her reply yet."))

(defn plan-state [w]
  (cond
    (in "choose-hang" w.story)
      "Osman chose the board. The choice itself did not move the peg or the card."
    (in "choose-crate" w.story)
      "Osman chose the crate. The choice itself did not move the peg or the card."
    (in "bring-peg" w.story)
      "Osman has brought the peg out. He has not chosen where to leave the reply."
    (in "show-reply" w.story)
      "Osman has read the reply but has not brought out the peg or chosen a place for the card."
    True
      "Osman has not yet read Sena's reply."))

(setv story-type
 (connected-story
  "Sena's Answer on a Wooden Peg"
  street.id
  "A rush of engine noise rolls along Whitepath just as Osman calls toward Sena at the Haw Lane bend. He has a parcel in one hand and a question about his next turn. A small board and a crate stand beside him. Sena raises a hand, but her words disappear under the sound. Osman looks ready to decide from what little he heard."
  "Carry a clear reply between Sena and Osman, then help Osman keep it where he can use it."
  {"hang-end" #("reply-on-peg" "The card hangs on the peg beside the road.")
   "crate-end" #("reply-on-crate" "The card rests on the crate, and the peg is back at the Short Rack.")}
  #(
   (Beat "road-noise" "notice-road-noise" osman.id
    "A van rattles past, its loose load making a clatter. Osman waits with his mouth open, then gives you a quick smile. ‘I thought I could ask Sena from here. I don't want to set off on the wrong turn with this parcel.’ He holds it against his coat. At the bend, Sena has stopped and is watching for his question."
    "Osman wants a clear answer before setting off."
    :pattern "ask ?thing about the road")

   (Beat "call-across" "call-across" osman.id
    "You call with Osman as another engine rises. Sena answers, but only a short sound reaches him. ‘No?’ he says. ‘Then it isn't Haw Lane.’ He sets the parcel on the crate and reaches for the board as if to plan another way. Sena waves both arms. Her face says that something in his answer has gone wrong."
    "Osman heard wrong and set the parcel on the crate."
    :reveal #(#(parcel crate))
    :pattern "call across with ?thing")

   (Beat "ask-turn" "ask-turn" osman.id
    "You ask what he needs to know. Osman lets go of the board. ‘Does she mean Haw Lane, and where should I wait for her? I thought I heard no, but she doesn't look pleased with that answer.’ He asks you to go to the bend and hear her properly. The parcel stays on the crate while he waits."
    "Osman asked for the turn and a waiting place."
    :after #("call-across")
    :pattern "ask ?thing what to ask")

   (Beat "hear-sena" "hear-sena" sena.id
    "At the Haw Lane bend, Sena leans close enough to be heard without shouting. ‘Haw Lane. Wait by the curb,’ she says. ‘I said go, not no. The van got the start of it.’ She looks back toward Osman and makes a small, cross face, then laughs. She wants him to have the whole answer, not just a sound."
    "Sena gave the turn and waiting place."
    :after #("ask-turn")
    :pattern "tell ?thing what osman needs")

   (Beat "write-reply" "write-reply" sena.id
    "Sena takes a blank card from her pocket and writes in large, dark letters: HAW LANE. WAIT BY THE CURB. She sets it on the low ledge beside her, with the writing up. A small hole is already near one end. ‘There,’ she says. ‘If the road makes another noise, the letters won't have to shout over it.’"
    "Sena wrote the reply and set the card on the ledge."
    :after #("hear-sena")
    :reveal #(#(card ledge))
    :pattern "write the reply with ?thing")

   (Beat "request-card" "request-card" sena.id
    "You offer to carry the card back. Sena checks that the writing faces you, then nods. ‘Please take it to him. Let him read all of it, even if he says he knows the first bit.’ She taps the words about the curb. The card remains on the ledge for you to pick up; she does not put it in your hand."
    "Sena offered the written reply to the visitor."
    :after #("write-reply")
    :pattern "request the card from ?thing")

   (Beat "show-reply" "show-reply" osman.id
    "You give Osman the card. He reads it once, then again, moving a finger from HAW LANE to CURB. ‘Go, not no. I gave the van too much credit for knowing the way.’ He smiles, but leaves the parcel on the crate. He wants the words where he can see them while he gets ready, not hidden in a pocket."
    "Osman read the whole reply and took the card."
    :after #("request-card")
    :carry #(card)
    :reveal #(#(card osman.id))
    :pattern "show the card to ?thing")

   (Beat "bring-peg" "bring-peg" osman.id
    "Osman goes into the parcel shed and comes back with the small wooden peg from the Short Rack. Its tan face is plain and its trim is gray. ‘This one is ready to hang things,’ he says. He holds it beside the hole in the board, then beside the hole in the card. He has not fitted either one yet."
    "Osman brought the Short Rack peg out and holds it."
    :after #("show-reply")
    :reveal #(#(peg.id osman.id))
    :pattern "ask ?thing to bring the peg")

   (Beat "choose-hang" "choose-hang" osman.id
    "You point to the board, and Osman agrees to hang the reply there. ‘The letters will be up where I can see them when I lift the parcel,’ he says. He keeps the peg and the card in his hands for now. The board is still empty; agreeing on that place has not fastened anything to it."
    "Osman chose the board without moving the peg or card."
    :after #("bring-peg")
    :group "reply-place"
    :pattern "choose the board with ?thing")

   (Beat "mount-peg" "mount-peg" osman.id
    "You steady the board while Osman fits the peg into its small opening. The wood gives a soft knock. He lets go slowly, and the peg stays in place, its round edge turned out. ‘That fits,’ he says. The card is still in his other hand. He leaves it there until the board has stopped moving."
    "Osman fitted the actual peg to the board."
    :after #("choose-hang")
    :reveal #(#(peg.id board))
    :pattern "steady the board for ?thing")

   (Beat "hang-card" "hang-card" osman.id
    "Osman slips the hole in the card over the peg. The card swings once, showing its blank back, then turns with the writing toward you. You hold the board until it settles. ‘Haw Lane,’ he reads, ‘and wait by the curb.’ The reply now hangs in the open instead of being held in his hand."
    "Osman hung the reply card on the peg."
    :after #("mount-peg")
    :reveal #(#(card peg.id))
    :pattern "hang the reply with ?thing")

   (Beat "test-hanging" "test-hanging" osman.id
    "You step back with Osman and read from beside the crate. The bottom of the card moves in the breeze, but the words stay in view. Osman tries the place from the other side of the parcel too. ‘I can see it from here,’ he says. He leaves both the card and the peg where they are."
    "Osman found the hanging reply readable from beside the crate."
    :after #("hang-card")
    :pattern "read from the crate with ?thing")

   (Beat "hang-end" "finish-hanging" osman.id
    "Osman puts a hand on the parcel, ready to lift it when he sets off. The card hangs from the wooden peg on the board, with Sena's words toward the road. He looks once more at the turn. Then, in his quiet voice, he says, ‘Good. The board knows where we're going too.’"
    "The reply remains hanging on the peg."
    :after #("test-hanging")
    :pattern "finish by the board with ?thing")

   (Beat "choose-crate" "choose-crate" osman.id
    "You point to the clear side of the crate. Osman considers the card and the parcel, then nods. ‘I can read it there before I lift the parcel. The peg can go back to its rack.’ For the moment he still holds both the card and the peg. Nothing has moved merely because he chose the crate."
    "Osman chose the crate without moving the card or peg."
    :after #("bring-peg")
    :group "reply-place"
    :pattern "choose the crate with ?thing")

   (Beat "place-card" "place-card" osman.id
    "You hold the edge of the card while Osman lays it beside the parcel on the crate. He turns the writing up and sets one corner under the parcel's edge so the breeze cannot lift it. The words remain clear. He still has the peg in his hand; the board has not been used."
    "Osman placed the reply card on the crate."
    :after #("choose-crate")
    :reveal #(#(card crate))
    :pattern "lay the reply beside the parcel with ?thing")

   (Beat "return-peg" "return-peg" osman.id
    "Osman takes the peg back into the shed himself. You wait by the crate and hear the door close behind him. When he comes out, he says he has returned it to the Short Rack. The card is still beside the parcel. He brushes a little wood dust from his fingers and reads the first line again."
    "Osman returned the peg to the Short Rack."
    :after #("place-card")
    :reveal #(#(peg.id rack.id))
    :pattern "return the peg with ?thing")

   (Beat "check-crate" "check-crate" osman.id
    "You read the card from the side where Osman will pick up the parcel. The parcel holds one corner, but neither line is covered. Osman bends to see from your place. ‘Yes. I can read the whole thing before I move it.’ He straightens the free edge with a fingertip and leaves the card on the crate."
    "Osman checked that the reply is readable on the crate."
    :after #("return-peg")
    :pattern "read the crate card with ?thing")

   (Beat "crate-end" "finish-crate" osman.id
    "Osman rests a hand on the parcel and reads Sena's words one last time. The card stays on the crate, its corner held by the parcel; the peg is back at the Short Rack. He looks at the bend, then says quietly, ‘I hope the parcel doesn't mind holding a corner. It hasn't said it minds yet.’"
    "The reply remains on the crate; the peg is back at the rack."
    :after #("check-crate")
    :pattern "finish beside the crate with ?thing")

   (Beat "first-sound" "recall-first-sound" osman.id
    "Osman tells you about the moment he heard Sena. ‘I caught the end of a word and made it into no. Then I saw her arms go up.’ He gives a small shake of his head. ‘I was already planning another road.’ He is talking about that first call, not claiming he could hear every word she said."
    "Osman recalled mistaking part of Sena's answer."
    :after #("call-across")
    :pattern "ask ?thing what he heard")

   (Beat "sena-sound" "recall-sena-sound" sena.id
    "Sena points back toward the bend where the van passed. ‘I could see his mouth move before I heard anything. Then I heard him call no back to me.’ She makes the same wide gesture she made earlier. ‘I thought my arms might do better than my voice. They told him I was cross, anyway.’"
    "Sena recalled what she heard and saw during the call."
    :after #("hear-sena")
    :pattern "ask ?thing about the sound")

   (Beat "peg-detail" "recall-peg" osman.id
    "Osman describes the peg he brought from the Short Rack. ‘It is light, but the grip is firm. I thought its round edge would be kind to the hole in the card.’ He holds a finger and thumb a little way apart to show its size. His description is about the peg he brought out, wherever it is now."
    "Osman described the peg he brought out."
    :after #("bring-peg")
    :pattern "ask ?thing about the peg")

   (Beat "letter-detail" "recall-letters" sena.id
    "Sena shows you the space between her hands. ‘I made the letters big enough for him to read while standing up. He shouldn't have to bend over and guess at the curb part.’ She grins. ‘I nearly wrote only HAW, but that wouldn't tell him where to wait.’ She is describing the card she wrote earlier."
    "Sena explained why she wrote both parts in large letters."
    :after #("write-reply")
    :pattern "ask ?thing about the letters")
   )
  :rooms [street.id haw.id shed.id rack.id]
  :closed [shed.id rack.id]
  :cast {osman.id street.id sena.id haw.id}
  :props {peg.id rack.id
          parcel osman.id
          crate street.id
          board street.id
          ledge haw.id
          card sena.id}
  :local {parcel (Entity "feature" "the parcel" #("parcel")
                   "A parcel Osman is getting ready to carry.")
          crate (Entity "feature" "the crate" #("crate")
                  "A crate with a flat top and room beside the parcel.")
          board (Entity "feature" "the board" #("board")
                  "A small upright board with an opening for a peg.")
          ledge (Entity "feature" "the low ledge" #("ledge")
                  "A low ledge beside the Haw Lane bend.")
          card (Entity "item" "reply card" #("card")
                 "A card with a small hole near one end.")}
  :details {peg.id "A small tan wooden peg with gray trim and a round edge."
            osman.id "Osman has a quiet voice and a quick smile."
            sena.id "Sena has a quick smile and speaks in a quiet voice."
            street.id "Whitepath is paved. Haw Lane joins it at the bend."
            haw.id "The paved lane meets Whitepath at the bend."}
  :aliases {osman.id #("osman") sena.id #("sena") peg.id #("peg")}
  :fixtures [peg.id parcel crate board ledge]
  :open-holders {crate "on" board "on" ledge "on" peg.id "on"}
  :answers {"where is the peg" peg-place
            "where is the reply card" card-place
            "where is the parcel" parcel-place
            "what did osman hear" heard-state
            "what does sena say" reply-state
            "what is the plan" plan-state}
  :village v))

(setv common
 #("ask osman about the road"
   "where is the parcel"
   "where is the peg"
   "what did osman hear"
   "call across with osman"
   "where is the parcel"
   "what did osman hear"
   "ask osman what to ask"
   "go to haw lane"
   "tell sena what osman needs"
   "what does sena say"
   "where is the reply card"
   "write the reply with sena"
   "where is the reply card"
   "what does sena say"
   "request the card from sena"
   "take reply card"
   "where is the reply card"
   "go to whitepath"
   "show the card to osman"
   "where is the reply card"
   "what did osman hear"
   "ask osman to bring the peg"
   "where is the peg"
   "what is the plan"))

(setv hang-route
 #("choose the board with osman"
   "what is the plan"
   "where is the peg"
   "steady the board for osman"
   "where is the peg"
   "where is the reply card"
   "hang the reply with osman"
   "where is the reply card"
   "read from the crate with osman"
   "finish by the board with osman"))

(setv crate-route
 #("choose the crate with osman"
   "what is the plan"
   "where is the reply card"
   "lay the reply beside the parcel with osman"
   "where is the reply card"
   "where is the peg"
   "return the peg with osman"
   "where is the peg"
   "read the crate card with osman"
   "finish beside the crate with osman"))

(setv walkthroughs
 {"hang-end" (+ common hang-route)
  "crate-end" (+ common crate-route)})

(setv optional-walkthroughs
 {"hang-end"
  (+ common
     #("ask osman what he heard"
       "ask osman about the peg"
       "go to haw lane"
       "ask sena about the sound"
       "ask sena about the letters"
       "go to whitepath")
     hang-route)})
