"The Place in Line, a parcel round with an early and a late collection."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      gray (village.fact "eastgate-27-gravel-cross")
      nash (village.fact "eastgate-29-east-avenue")
      lloyd (village.fact "eastgate-31-market-walk")
      bina (village.fact "bina-gray")
      meg (village.fact "meg-gray")
      nia (village.fact "nia-gray")
      jem (village.fact "jem-nash")
      ned (village.fact "ned-lloyd")
      parcel-room (village.fact "eastgate-parcel-room")
      queue (village.fact "eastgate-parcel-room-hatch-queue")
      reem (village.one parcel-room.id "stewards")
      gravel (village.one gray.id "street")
      avenue (village.one nash.id "street")
      market (village.one lloyd.id "street")
      slip "gray-claim-slip"
      box "gray-parcel"
      packet "ned-parcel"
      chair "hatch-chair"
      peg "number-peg"
      ticket "ned-place-ticket"
      keeper-shelf "later-collection-shelf")

(assert (= 9 (get nia.fields "age")))
(assert (= gray.id (nia.one "home") (bina.one "home") (meg.one "home")))
(assert (= #{bina.id meg.id} (set (nia.targets "parent"))))
(assert (= nash.id (jem.one "home")))
(assert (= lloyd.id (ned.one "home")))
(assert (and (in jem.id (bina.targets "neighbor")) (in ned.id (jem.targets "neighbor"))))
(assert (= "public" (get parcel-room.fields "access") (get queue.fields "access")))
(assert (= parcel-room.id (queue.one "building")))
(assert (= avenue.id (parcel-room.one "street")))
(assert (and (parcel-room.allowed? "manage" reem.id) (in reem.id (parcel-room.targets "workers"))))
(assert (and (in avenue.id (gravel.targets "joins")) (in market.id (avenue.targets "joins"))))

(defn queue-answer [world]
  (cond
    (= (.get world.positions packet) ned.id)
      "Ned used the chair and the number peg through his own turn at the hatch."
    (= (.get world.positions packet) jem.id)
      "Jem accepted Ned's packet with his permission and will hand it to him with its receipt."
    True "The first arrivals are still arranging their places."))

(setv PlaceInLine
  (connected-story
    "The Place in Line" gray.id
    (+ "You are Nia Gray at " gray.name ". Bina has found a parcel slip under your door. The shop has sent her a rolled dust sheet in a box as long as your arm. Meg says she can spare one trip before her next job. You want to be the person who tells the clerk the address. Outside, there's enough wind to lift the slip off the step.")
    "Take the slip to the parcel hatch. Decide how to collect Bina's box and help Ned get his packet."
    {"take-box-home" #("the-box-at-number-27" "Bina picks up the long box by its shorter end. You can still say the address in one breath, including the number.")
     "call-ned" #("a-chair-and-a-number" "Ned runs a thumb along the packet to find the corner of the label. When Reem asks his address he gives it himself, as quiet and clear as a person speaking in his own kitchen.")}
    #((Beat "asked-about-box" "check-claim" bina.id
         "Bina has moved the slip under a saucer. She picks it up by one corner and lets you fold it once. “The box should be light. Tell them 27 Gravel Cross. If the queue needs Meg for anything else, get my slip back with a time on it. I can come after six.”"
         "Bina gave Nia the claim slip and agreed to collect the box later if needed."
         :reveal #(#(slip "pack")) :pattern "check the claim slip with ?thing")
      (Beat "asked-meg" "ask-help" meg.id
         "Meg comes to the step and sees how far you've flattened the fold. “Keep it in your fist till we get there. I can bring the long box up the road with you. I've also got time to sit inside with Ned for one turn, if we save the carrying for Bina after her work.”"
         "Meg can either carry the box home now or sit with Ned through the line."
         :after #("asked-about-box") :pattern "ask ?thing about coming with you")
      (Beat "heard-jem" "ask-neighbor" jem.id
         "Jem is just out of the gate at 29 East Avenue. They have one space left at the top of their shopping bag. “Ned asked me to see if his packet came in. If he wants it brought to the door, I can take it. You ask him if he wants to read the label at the hatch himself.”"
         "Jem can bring Ned's packet on the way to Market Walk if Ned asks."
         :after #("asked-meg") :reveal #(#(meg.id avenue.id))
         :pattern "ask ?thing about the small packet")
      (Beat "heard-ned" "ask-own-turn" ned.id
         "Ned is at the gate of 31 Market Walk with a tiny piece of paper that says what he's waiting for. “I can go across if there's a chair. Last time I sat down they thought I'd gone. I'd like to see the label with the clerk. If Jem takes it this time, ask them to keep the receipt with it so I can put the two together myself.”"
         "Ned agreed Jem could collect his packet, and would prefer his own turn if he could wait seated."
         :after #("heard-jem") :pattern "ask ?thing how he wants to collect")
      (Beat "found-queue" "check-hatch" reem.id
         "Reem reads 27 Gravel Cross back to you inside the Hatch Queue. A person steps up to speak and the line gathers into the space they left. “I can hang Ned's number on this peg right beside the standing line, where everyone can see it. Meg can sit with him and tell him when it comes up. Or, if you and Meg take your box now, I'll put Ned's receipt into the string and hand the packet to Jem.”"
         "Reem offered a visible seated place for Ned or a handoff to his chosen neighbor."
         :after #("heard-ned") :carry #(slip)
         :reveal #(#(meg.id queue.id) #(jem.id queue.id) #(box queue.id) #(packet queue.id))
         :pattern "show the claim slip to ?thing")

      (Beat "collect-first" "choose-box" reem.id
         "You tell Reem that Ned said Jem could take his packet. Reem folds the receipt under the string in front of Jem, who checks the address they will deliver to. Reem marks your slip collected and Meg puts both arms under the long box so it doesn't swing into the line."
         "Jem took Ned's packet with its receipt. Meg took Bina's box and Reem kept the used slip."
         :after #("found-queue") :group "collection" :carry #(slip)
         :reveal #(#(box meg.id) #(packet jem.id) #(slip reem.id))
         :pattern "collect the long box from ?thing")
      (Beat "take-box-home" "hand-over-box" bina.id
         "Meg sets the box down inside number 27. Bina asks how it went. You tell her you gave both the number and the street name. “Then they'll know you next time,” she says. Meg puts her bag up on her shoulder. Jem has the lighter walk and is taking Ned's packet on to Market Walk."
         "Bina has her dust sheet at home. Jem is bringing Ned's packet and receipt to his own door."
         :after #("collect-first")
         :reveal #(#(box bina.id) #(meg.id gray.id) #(jem.id market.id))
         :pattern "hand the long box over to ?thing")

      (Beat "hold-long-box" "choose-chair" reem.id
         "Reem writes AFTER SIX on the back of your slip and tucks the long box on the keeper's shelf. She pins Ned's number to the peg at the place he would have taken in the standing line. You show Meg which number to watch. Jem leaves the gap clear and says they'll tell Ned about the chair when they pass his gate."
         "Reem kept Bina's box for later and reserved Ned's place at the time he would have joined."
         :after #("found-queue") :group "collection"
         :reveal #(#(box keeper-shelf) #(ticket peg) #(jem.id market.id))
         :pattern "ask ?thing to set up the seated wait")
      (Beat "ready-for-ned" "invite-ned" ned.id
         "Ned looks up when you say the number will stay on the peg even if he sits. “I can read that from a chair if it's big enough,” he says. He checks that he still has the piece of paper he brought, then starts toward East Avenue. You leave enough space for him to take the corner at his own pace."
         "Ned walked over to the parcel room for his own turn."
         :after #("hold-long-box") :reveal #(#(ned.id avenue.id))
         :pattern "tell ?thing his place is ready")
      (Beat "call-ned" "call-seated" chair
         "Ned sits by Meg where he can see the peg from the chair. When Reem gets to his number, you say it once where he can hear. He lies his paper flat on the counter and checks his name against the label. Reem gives him the packet with its receipt. Ned glances back at the chair. “Leave that there for the next one,” he says."
         "Ned collected his own packet. The chair stayed available and Bina's claim slip still gives a collection time."
         :after #("ready-for-ned") :carry #(slip)
         :reveal #(#(packet ned.id) #(ticket reem.id) #(ned.id queue.id))
         :pattern "show ned his turn at ?thing"))
    :rooms [gray.id nash.id lloyd.id gravel.id avenue.id market.id parcel-room.id queue.id]
    :cast {bina.id gray.id meg.id gray.id jem.id avenue.id ned.id market.id reem.id queue.id}
    :props {slip None box None packet None ticket None chair queue.id peg queue.id keeper-shelf queue.id}
    :local {slip (Entity "item" "the Gray claim slip" #("slip") "The address and claim number are legible along the fold.")
            box (Entity "item" "Bina's long box" #("long box") "A light box with a dust sheet rolled inside.")
            packet (Entity "item" "Ned's packet" #("packet") "A small parcel tied with enough string to hold a receipt.")
            ticket (Entity "item" "Ned's place number" #("ticket") "Reem can put this number where the entire line can see it.")
            chair (Entity "feature" "the waiting chair" #("chair") "A place near the line where someone can wait in sight of the peg.")
            peg (Entity "feature" "the place peg" #("peg") "The line can see a number clipped here from the doorway.")
            keeper-shelf (Entity "feature" "the keeper's shelf" #("shelf") "Parcels held back for collection stay on Reem's side of the hatch.")}
    :details {avenue.id "The path at number 29 opens on East Avenue, the same road as the Parcel Room."
              market.id "Ned is outside the gate at 31 Market Walk."
              queue.id "People wait before the hatch. A chair and a peg are easy to see from the line."}
    :aliases {bina.id #("bina") meg.id #("meg") jem.id #("jem") ned.id #("ned") reem.id #("reem")}
    :fixtures [box packet ticket]
    :closed [nash.id lloyd.id]
    :open-holders {peg "on"}
    :answers {"how did ned get his packet" queue-answer
              "where is the long box" (fn [world]
                (if (= (.get world.positions box) keeper-shelf)
                  "Bina's long box is on the keeper's shelf, on Reem's side of the hatch."
                  (at-item world box)))
              "where is the waiting chair" (fn [world] (at-item world chair))
              "where is the claim slip" (fn [world] (at-item world slip))
              "where is the place number" (fn [world] (at-item world ticket))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check PlaceInLine
    {"take-box-home" [["How did Ned get his packet?" "Jem accepted Ned's packet with his permission"]
                      ["Where is the long box?" "Bina Gray has"]
                      ["Where is the waiting chair?" "at Hatch Queue"]
                      ["Where is the claim slip?" "Reem Moss has"]]
     "call-ned" [["How did Ned get his packet?" "used the chair and the number peg"]
                 ["Where is the long box?" "on the keeper's shelf"]
                 ["Where is the waiting chair?" "at Hatch Queue"]
                 ["Where is the claim slip?" "You're carrying"]
                 ["Where is the place number?" "Reem Moss has"]]}))
