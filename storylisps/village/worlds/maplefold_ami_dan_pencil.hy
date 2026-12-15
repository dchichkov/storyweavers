"An almost spoken surprise on Red Sill."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "ami-dan-pencil")
      ami (v.fact "ami-dan")
      moss (v.fact "moss-dan")
      rin (v.fact "rin-dan")
      home (v.fact "maplefold-23-red-sill")
      street (v.fact "red-sill"))

(assert (and (= (pencil.one "owner") ami.id)
             (= (pencil.attribute "base") "wood")
             (pencil.allowed? "shift" ami.id)))
(assert (= (get ami.fields "pronouns") "she"))
(assert (and (= (get moss.fields "pronouns") "they")
             (= (get rin.fields "pronouns") "they")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (street.attribute "access") "open")
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("ami-dan-pencil" "ami-dan" "moss-dan" "rin-dan"
                     "maplefold-23-red-sill" "red-sill")
      tray "ami-call-tray"
      patch "ami-call-patch"
      board "ami-call-board"
      card "ami-call-card")

(defn pencil-place [w]
  (at-item w pencil.id))

(defn card-place [w]
  (at-item w card))

(defn card-marks [w]
  (cond
    (in "public-write" w.story)
      "Ami wrote WAIT on one side of the card. She has not drawn her picture on it."
    (in "private-draw" w.story)
      "Ami drew boots with a little green seedling inside the card."
    True
      "Ami has not yet drawn or written on the card."))

(defn moss-knows [w]
  (cond
    (in "private-open" w.story)
      "Moss heard Rin say green boots earlier. They have since seen Ami's picture of boots with a seedling."
    (in "catch-call" w.story)
      "Moss heard Rin say green boots. They have not seen Ami's picture or heard about the seedling."
    True
      "Rin has not yet finished the call. Moss has not heard the words green boots."))

(defn card-plan [w]
  (cond
    (in "private-pass" w.story)
      "Ami's folded picture has been handed to Moss."
    (in "private-choice" w.story)
      "Ami chose a folded picture for Moss. The choice alone did not move the card."
    (in "public-place" w.story)
      "The card is on the board with Ami's waiting word showing."
    (in "public-choice" w.story)
      "Ami chose a public waiting word. The choice alone did not move the card."
    (in "offer-plans" w.story)
      "Ami can make a private picture for Moss or a public waiting word."
    True
      "Ami has not yet chosen what to do with the card."))

(defn step-story [w]
  (cond
    (in "restore-card" w.story)
      "Moss stepped aside after hearing Rin, and their boot knocked the card off the tray. The card was then settled back on the tray."
    (in "moss-step" w.story)
      "Moss stepped aside after hearing Rin, and their boot knocked the card off the tray."
    (in "catch-call" w.story)
      "Moss heard Rin but has not yet stepped aside."
    True
      "Moss has not yet heard Rin's call or stepped aside."))

(defn waiting-word [w]
  (cond
    (in "public-read" w.story)
      "Moss has read WAIT on the card."
    (in "public-place" w.story)
      "WAIT is showing on the board; Moss has not yet read it."
    (in "public-write" w.story)
      "Ami wrote WAIT, but the card has not been set on the board."
    (in "private-choice" w.story)
      "Ami chose a private picture instead of a public waiting word."
    True
      "There is no written waiting word yet."))

(setv story-type
  (connected-story
    "Ami's Almost Spoken Surprise"
    street.id
    "‘Moss, Ami drew your green—’ Rin's voice rings across Red Sill. Ami reaches for the folded card on a small tray, but Rin is still trying to call out. Moss turns toward them. Ami has her green pencil in her hand; she brought it from her desk at home. The card is blank so far, and her quiet ‘Wait’ is almost lost under Rin's bright voice."
    "Help Ami decide what Moss needs to hear, then make her chosen message."
    {"private-end" #("private-picture" "Moss holds Ami's folded picture, and the little seedling stays between them.")
     "public-end" #("waiting-word" "Ami's waiting word stands on the board; her picture is still her own surprise.")}
    #(
      (Beat "catch-call" "catch-call" rin.id
        "You catch Rin's attention with a raised hand. ‘Green boots!’ they finish, then stop with their mouth open. Moss has heard those two words and turns a boot to see it. Ami presses her lips together. ‘Not all of it,’ she says quietly. Rin looks from Ami to the blank card. ‘Oh. I thought I was helping her start.’"
        "Rin stopped after Moss heard the words green boots."
        :pattern "catch the call from ?thing")

      (Beat "moss-step" "moss-step" moss.id
        "Moss takes Rin's words for a request to move a boot. ‘Am I in your way?’ they ask, stepping aside before anyone can answer. Their heel taps the tray. The folded card slips off and lands on a clear patch of paving. Rin makes a small sound of surprise. Ami keeps hold of her pencil and looks down at the card."
        "Moss got the call wrong and knocked the card onto the patch."
        :after #("catch-call")
        :reveal #(#(card patch))
        :pattern "watch ?thing step aside")

      (Beat "listen-ami" "listen-ami" ami.id
        "You crouch beside Ami, away from Moss's ear. She points at her own boots, then at Moss. ‘Boots, with a little green seedling,’ she whispers. She wants to draw that picture for Moss, but she does not want Rin to tell the whole street first. She glances at the card on the paving. ‘I haven't drawn it yet.’"
        "Ami privately described the picture she wants to draw."
        :after #("moss-step")
        :pattern "listen to ?thing softly")

      (Beat "restore-card" "restore-card" card
        "You lift the card by its folded edge and settle it back on the tray. A little grit stays on the paving; the card looks clean. Ami watches your hands and nods. She keeps the pencil for herself. Moss is still standing a little way off, looking confused, and Rin has gone quite still beside the tray."
        "The visitor returned the card to the tray."
        :after #("listen-ami")
        :reveal #(#(card tray))
        :pattern "settle ?thing on the tray")

      (Beat "moss-cue" "moss-cue" moss.id
        "You ask Moss to wait a moment without asking Rin to call out again. ‘I can do that,’ they say, with a quick smile. ‘I only need to know whether I'm waiting or moving on.’ They look at their boots once more, then away from the tray. Ami can still work beside it without holding her picture up to the street."
        "Moss agreed to wait and asked for a clear cue."
        :after #("restore-card")
        :pattern "offer ?thing a moment")

      (Beat "offer-plans" "offer-plans" rin.id
        "Rin points first at the fold and then at the little board beside the tray. ‘We could give Moss a picture inside the card,’ they say softly. ‘Or Ami could write WAIT and we could stand it up where Moss can see.’ Ami considers both. The first would give Moss her surprise now; the second would keep the picture for another time."
        "Rin offered a private picture or a public waiting word."
        :after #("moss-cue")
        :pattern "weigh the plans with ?thing")

      (Beat "private-choice" "private-choice" ami.id
        "You ask Ami which she wants, and she touches the fold with one finger. ‘Picture for Moss,’ she says. Rin leans close enough to hear but does not call out. Moss waits a little way off, watching the street. The card stays on the tray, still blank. Ami has chosen what to make; she has not made it yet."
        "Ami chose the private picture without moving the card."
        :after #("offer-plans")
        :group "message-choice"
        :pattern "choose the folded picture with ?thing")

      (Beat "private-draw" "private-draw" ami.id
        "Ami opens the card on the tray and draws two big boots inside. Between them she adds a little green seedling, its leaves reaching up. Her pencil makes a soft sound on the paper. ‘Moss plants things,’ she says to you and Rin, almost under her breath. When she has finished, she lays her green pencil on the tray."
        "Ami drew the private picture and set her pencil on the tray."
        :after #("private-choice")
        :reveal #(#(pencil.id tray))
        :pattern "make the little picture with ?thing")

      (Beat "private-pass" "private-pass" card
        "Ami folds the card over the picture. At her nod, you carry it the few steps to Moss and place it in their hand with the fold closed. Moss feels the edge but does not open it yet. Behind you, Ami picks up her pencil from the tray. Rin keeps their voice low. ‘Now Moss can see it close up.’"
        "The visitor handed Moss the folded card; Ami took back her pencil."
        :after #("private-draw")
        :reveal #(#(card moss.id) #(pencil.id ami.id))
        :pattern "hand ?thing to moss")

      (Beat "private-open" "private-open" moss.id
        "Moss opens the card where they stand. ‘My boots! And something is growing between them.’ Their voice is low enough for Ami to hear without a call across the street. Ami gives a quick smile. Rin points to a leaf, then remembers not to say more. Moss folds the card again and keeps it in their hand."
        "Moss saw the boots and seedling, then folded the card again."
        :after #("private-pass")
        :pattern "share the close view with ?thing")

      (Beat "private-end" "private-end" ami.id
        "Ami takes a step toward Moss and points at one of their real boots. ‘Big,’ she says. Moss puts one foot beside the other, very slowly this time. Rin gives a little laugh. Moss keeps the folded card in their hand, and Ami keeps her pencil. There is nothing on the board for a passerby to read."
        "Ami's picture remains folded in Moss's hand."
        :after #("private-open")
        :pattern "finish the small surprise with ?thing")

      (Beat "public-choice" "public-choice" ami.id
        "You ask Ami which she wants, and she points at the board. ‘Wait,’ she says. She wants Moss to know what to do, but she wants to keep her picture for later. Rin nods and holds their hands behind their back. The blank card is still on the tray. No one has raised it or written on it yet."
        "Ami chose a public waiting word without moving the card."
        :after #("offer-plans")
        :group "message-choice"
        :pattern "choose the waiting word with ?thing")

      (Beat "public-write" "public-write" ami.id
        "Ami opens the card on the tray. She makes a few green marks, then asks Rin to help her form the word WAIT. Rin points while Ami moves her own pencil. The letters are large enough to see from Moss's place. Ami puts her pencil down beside the card. She has not drawn the boots or seedling on it."
        "Ami wrote WAIT and set her pencil on the tray."
        :after #("public-choice")
        :reveal #(#(pencil.id tray))
        :pattern "write the waiting word with ?thing")

      (Beat "public-place" "public-place" card
        "You raise the card from the tray and settle it against the little board, with WAIT facing the street. Its fold helps it stand. Ami watches the top edge wobble once, then stop. Rin points at the word rather than calling it. The pencil remains on the tray, and the card has no picture inside for anyone to see."
        "The visitor set the waiting card on the board."
        :after #("public-write")
        :reveal #(#(card board))
        :pattern "raise ?thing on the board")

      (Beat "public-read" "public-read" moss.id
        "Moss looks over and reads the card. ‘Wait. I can do that.’ They settle both boots on the paving and smile at Ami. Rin starts to point at the boots, stops, and points at the word instead. Ami laughs. Moss can see the public cue, but the little green seedling is still a surprise they have not been told."
        "Moss read the public waiting word."
        :after #("public-place")
        :pattern "show the waiting word to ?thing")

      (Beat "public-end" "public-end" ami.id
        "Ami takes her pencil from the tray and holds it close. The card remains standing on the board, its green word facing out. ‘I can draw later,’ she says to you and Rin. Moss waits without asking what the boots meant. Rin tries a tiny silent call, opening their mouth wide and making no sound at all; Ami laughs again."
        "Ami took back her pencil; the waiting card remains on the board."
        :after #("public-read")
        :reveal #(#(pencil.id ami.id))
        :pattern "finish the waiting sign with ?thing")

      (Beat "pencil-talk" "pencil-talk" ami.id
        "Ami tells you the green pencil is hers. She brought it from her desk because she wanted to make marks outside. She turns her hand as if drawing a long line in the air. ‘Mine,’ she says, and smiles. Rin says the pencil is good for little leaves. Ami nods, but does not ask anyone else to take it."
        "Ami explained why she brought her own pencil."
        :after #("listen-ami")
        :pattern "ask ?thing about her pencil")

      (Beat "heard-talk" "heard-talk" moss.id
        "Moss remembers the first call. ‘I heard green boots, so I thought someone wanted my feet out of the way. Then I felt the tray move.’ They lift one boot just enough to show you the edge of the heel, then set it down again. ‘Next time I can ask before I step,’ they say, looking toward Rin."
        "Moss described what they heard and why they stepped."
        :after #("moss-step")
        :pattern "ask ?thing about the first call")

      (Beat "rin-talk" "rin-talk" rin.id
        "Rin rubs a finger along the edge of their sleeve. ‘I wanted Moss to hear Ami. She was being so quiet, and I thought a big voice would help.’ They look at Ami. ‘But the boots came out before I asked her.’ Ami gives their hand a brief touch. Rin tries saying ‘wait’ in a voice just for the two of you."
        "Rin explained why they began the loud call."
        :after #("catch-call")
        :pattern "ask ?thing why they called")

      (Beat "fold-talk" "fold-talk" ami.id
        "Ami shows you with her hands how the card can close: one palm comes down over the other. ‘Inside,’ she says. The fold was there before she made any marks. Rin copies her with two hands and nearly catches a finger between them. Ami smiles at that and shows the motion again, more slowly, without touching the card."
        "Ami showed how the existing fold can hide a picture."
        :after #("listen-ami")
        :pattern "ask ?thing about the fold")

      (Beat "wait-talk" "wait-talk" moss.id
        "Moss says they do not mind a little wait on Red Sill. ‘I was ready to move because I thought my boot was in the way. A small sign or a quiet word would have helped me know what you wanted.’ They look along the paving, where the light is soft, and let Rin have room beside the tray."
        "Moss described the cue they wanted when the call was unclear."
        :after #("moss-cue")
        :pattern "ask ?thing about waiting")
     )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {ami.id street.id moss.id street.id rin.id street.id}
    :props {pencil.id ami.id
            tray street.id patch street.id board street.id card tray}
    :local {
      tray (Entity "feature" "the small tray" #("tray")
        "A small tray beside the path has room for a card and a pencil.")
      patch (Entity "feature" "the clear patch" #("patch")
        "A clear patch of paving beside the tray.")
      board (Entity "feature" "the little board" #("board")
        "A little board beside the tray can support a folded card.")
      card (Entity "feature" "the folded card" #("card")
        "A small card has a fold across its middle.")}
    :fixtures [pencil.id tray patch board card]
    :open-holders {tray "on" patch "on" board "on"}
    :aliases {ami.id #("ami") moss.id #("moss") rin.id #("rin")
              pencil.id #("pencil")}
    :answers {"where is amis pencil" pencil-place
              "where is the card" card-place
              "what is on the card" card-marks
              "what does moss know" moss-knows
              "what is the plan for the card" card-plan
              "what happened to the card" step-story
              "what is the waiting word" waiting-word}
    :village v))

(setv common
  #("catch the call from rin"
    "watch moss step aside"
    "listen to ami softly"
    "settle card on the tray"
    "offer moss a moment"
    "weigh the plans with rin"))

(setv walkthroughs
  {"private-end"
    (+ common #("choose the folded picture with ami"
                "make the little picture with ami"
                "hand card to moss"
                "share the close view with moss"
                "finish the small surprise with ami"))
   "public-end"
    (+ common #("choose the waiting word with ami"
                "write the waiting word with ami"
                "raise card on the board"
                "show the waiting word to moss"
                "finish the waiting sign with ami"))})

(setv optional-walkthroughs
  {"private-end"
    (+ common #("ask rin why they called"
                "ask moss about the first call"
                "ask ami about her pencil"
                "ask ami about the fold"
                "ask moss about waiting"
                "choose the folded picture with ami"
                "make the little picture with ami"
                "hand card to moss"
                "share the close view with moss"
                "finish the small surprise with ami"))
   "public-end"
    (+ common #("choose the waiting word with ami"
                "write the waiting word with ami"
                "raise card on the board"
                "show the waiting word to moss"
                "ask rin why they called"
                "ask moss about the first call"
                "ask ami about her pencil"
                "ask ami about the fold"
                "ask moss about waiting"
                "finish the waiting sign with ami"))})
