"Eva's pencil gives a mixed-up arrow a new job."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "eva-piper-pencil")
      eva (v.fact "eva-piper")
      ott (v.fact "ott-piper")
      osman (v.fact "osman-yildiz")
      home (v.fact "gorsewell-27-whitepath")
      road (v.fact "whitepath")
      card "piper-arrow-card"
      board "piper-arrow-board"
      stand "piper-arrow-stand"
      crate "piper-arrow-crate")

(assert (and (= (pencil.one "owner") eva.id)
             (pencil.allowed? "lend" eva.id)))
(assert (and (= (pencil.attribute "base") "wood")
             (= (pencil.attribute "shape") "oval")
             (= (get pencil.fields "state") "ready")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")))
(assert (in osman.id (eva.targets "neighbor")))
(assert (and (= (get eva.fields "pronouns") "she")
             (= (get ott.fields "pronouns") "he")
             (= (get osman.fields "pronouns") "he")))

(setv entry-room road.id
      anchor-facts #("eva-piper-pencil" "eva-piper" "ott-piper"
                     "osman-yildiz" "gorsewell-27-whitepath" "whitepath"))

(defn card-place [w]
  (at-item w card))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn sign-words [w]
  (cond
    (in "write-turning" w.story)
      (if (in "turn-test" w.story)
        "The two sides say WAIT HERE and BACK SOON. After the test, WAIT HERE faces the path."
        "The two sides say WAIT HERE and BACK SOON. The turning sign has not been tested yet.")
    (in "write-fixed" w.story)
      "The clean side says WAIT HERE, with an arrow pointing to Osman's waiting place."
    True
      "The card has Ott's arrow on one side and a clean side on the other. There are no waiting words yet."))

(defn joke-state [w]
  (cond
    (in "wrong-way" w.story)
      "Ott turned the arrow as a joke. Osman followed it a few steps, then saw that it pointed away from his waiting place."
    (in "hear-joke" w.story)
      "Ott turned the arrow as a joke. Osman has not yet tried to follow it."
    True
      "The arrow points away from Osman's waiting place. Ott is trying not to laugh."))

(defn loan-state [w]
  (cond
    (in "return-pencil" w.story)
      "Eva lent the pencil for the sign, and the visitor returned it to her."
    (in "mount-turning" w.story)
      "Eva lent the pencil for the turning sign. She agreed that it could stay there for Osman's short wait."
    (in "choose-turning" w.story)
      "Eva agreed to lend the pencil as an axle for Osman's short wait. It has not been fixed in place yet."
    (in "lend-pencil" w.story)
      "Eva lent the pencil to the visitor for the card. She wants it back when the work is done."
    True
      "Eva has not lent her pencil yet. It is hers to lend."))

(defn osman-plan [w]
  (cond
    (in "turn-end" w.story)
      "Osman can turn the sign between WAIT HERE and BACK SOON while he waits by the crate."
    (in "fixed-end" w.story)
      "Osman will wait beside the crate with the fixed card facing the path."
    (in "choose-turning" w.story)
      (if (in "mount-turning" w.story)
        "Osman chose a turning sign, and it is fixed on the pencil."
        "Osman chose a turning sign, but the card is not fixed in place yet.")
    (in "choose-fixed" w.story)
      (if (in "place-fixed" w.story)
        "Osman chose a fixed card, and it is on the crate."
        "Osman chose a fixed card, but it is still on the board.")
    (in "need" w.story)
      "Osman wants his neighbor to know where to wait without following an arrow down the wrong part of the path."
    True
      "Osman has not yet explained what he needs from the sign."))

(setv story-type
  (connected-story
    "Ott's Arrow and Eva's Pencil"
    road.id
    "An arrow points down Whitepath, away from a small crate. Osman takes a step after it. Ott has both hands over his mouth, but a laugh gets through. Eva sees the arrow and looks at her boy. ‘Ott, what have you done?’ A card on a little stand turns in the breeze, with the arrow on the side facing the path."
    "Help Osman make a sign his waiting neighbor can use."
    {"fixed-end" #("fixed-wait" "The card faces the path from Osman's crate. Eva has her pencil back.")
     "turn-end" #("turning-wait" "The card turns on Eva's pencil above the stand. Osman leaves WAIT HERE facing the path.")}
    #((Beat "hear-joke" "hear-joke" ott.id
       "Ott lets his hands fall. ‘I turned it round. I thought Osman would walk all the way to the bend!’ His laugh becomes a little quieter when Osman looks back at the crate. Eva's smile is quick, but she doesn't join in the joke. ‘Tell him which way it was pointing before you touched it,’ she says. Ott points toward the crate."
       "Ott admits that he turned the arrow as a joke."
       :pattern "hear the joke from ?thing")
      (Beat "wrong-way" "follow-arrow" osman.id
       "‘Let's see where it takes us,’ Osman says. You walk a few steps with him, following the arrow. The bend gives no view of his crate. A neighbor waiting there would miss him altogether. Osman stops and looks back. ‘Well, that doesn't work.’ Ott's smile goes away; he hadn't seen how quickly the crate would be out of sight."
       "Following the arrow fails to lead to Osman's waiting place."
       :after #("hear-joke") :pattern "follow the arrow with ?thing")
      (Beat "move-card" "lay-card" ott.id
       "You ask Ott to hold the board steady and lift the card off the stand. Its other side is clean. You lay it on the board beside the crate, where all three of you can see both edges. ‘I only meant to turn it for a minute,’ Ott says. The empty stand rocks once, then settles on the paving."
       "The card moved from the stand to the board."
       :after #("wrong-way") :reveal #(#(card board))
       :pattern "lay the card on the board with ?thing")
      (Beat "need" "hear-need" osman.id
       "Osman taps the crate with one finger. ‘A neighbor is meeting me here for a parcel. I may have to step away for a minute, and I don't want them waiting at the bend.’ He wants a sign that points to this spot, not a note about what's inside the parcel. The shed door is for staff; the meeting is outside on Whitepath."
       "Osman explains where his neighbor should wait."
       :after #("move-card") :pattern "ask ?thing what he needs")
      (Beat "lend-pencil" "borrow-pencil" eva.id
       "Eva takes a small brown pencil from her pocket. ‘I brought it from my desk. You may use it for the card,’ she says, and puts it in your hand. The wood is light, with a rounded oval shape. ‘It's mine, so please give it back when you've finished. If you want it for something else, ask me first.’"
       "Eva lent her pencil to the visitor."
       :after #("need") :reveal #(#(pencil.id "pack"))
       :pattern "ask ?thing to lend the pencil")
      (Beat "try-pencil" "test-pencil" ott.id
       "You hold the pencil above the card. Ott curls one edge of the paper around your finger, then lets it spring open. ‘It could go round that,’ he says, pointing at the pencil. You try the loose curl against the wood without fastening it. It can turn. Eva leans closer; she hadn't thought of her writing pencil as a little axle."
       "The visitor and Ott discover that the card can turn around the pencil."
       :after #("lend-pencil") :carry #(pencil.id)
       :pattern "try the pencil with ?thing")
      (Beat "compare" "compare-signs" osman.id
       "Osman studies the clean side of the card. ‘A fixed sign would tell my neighbor where to stand. I could wait right here with it.’ Ott traces a circle in the air. ‘Or it could turn! One side for waiting, one for when you've stepped away.’ Osman likes both ideas. He asks you to help him choose before anyone writes."
       "Osman considers a fixed card and a two-sided turning sign."
       :after #("try-pencil") :pattern "compare the signs with ?thing")
      (Beat "choose-fixed" "choose-fixed" osman.id
       "‘I'll stay by the crate,’ Osman decides. ‘A sign that says where to wait is enough.’ Ott starts to reach for the paper, but Osman stops him with a raised hand. ‘Let's write it first, so the words face the path.’ The card is still flat on the board. Eva waits beside you while you make room to write."
       "Osman chose a fixed card; it is still on the board."
       :after #("compare") :group "sign-choice"
       :pattern "choose the fixed sign with ?thing")
      (Beat "write-fixed" "write-fixed" osman.id
       "You turn the card to its clean side and write WAIT HERE with Eva's pencil. Under the words you draw an arrow toward the crate. Osman crouches to read it from the direction his neighbor will come. ‘That's better. The words tell them what the arrow is for.’ The card stays on the board while the pencil is in your hand."
       "The visitor wrote the fixed waiting sign."
       :after #("choose-fixed") :carry #(pencil.id)
       :pattern "write the waiting words with ?thing")
      (Beat "place-fixed" "fasten-fixed" ott.id
       "Ott holds the card while you tuck its folded edge into a gap at the top of the crate. The words face the path, and the arrow points down to the waiting place beside it. He lets go carefully. The card stays there. ‘I won't turn this one round,’ he says. The board is left clear beside the crate."
       "The visitor placed the written card on the crate."
       :after #("write-fixed") :reveal #(#(card crate))
       :pattern "fasten the card with ?thing")
      (Beat "return-pencil" "return-pencil" eva.id
       "You pass the pencil back to Eva. She turns it in her fingers and smiles at the writing on the crate. ‘I thought we might need a longer note,’ she says, ‘but I can read that from here.’ She slips the pencil into her pocket. Ott walks a few steps toward the bend and calls back the words he can see."
       "The visitor returned the pencil to Eva."
       :after #("place-fixed") :carry #(pencil.id)
       :reveal #(#(pencil.id eva.id))
       :pattern "return the pencil to ?thing")
      (Beat "fixed-end" "finish-fixed" osman.id
       "Osman stands beside the crate and looks along the path. From here he can see the card, and anyone coming from the bend can see its clean side. ‘I'll stay with the parcel,’ he says. Ott stays near Eva, trying to read the words upside down from their side. Osman laughs. ‘That would be a harder sign to follow.’"
       "Osman waits beside the fixed sign."
       :after #("return-pencil") :pattern "finish the fixed sign with ?thing")
      (Beat "choose-turning" "choose-turning" osman.id
       "Osman looks from the card to the little stand. ‘I'd like both sides,’ he says. ‘Then I can say when I'm here and when I've stepped away.’ Eva considers her pencil. ‘You may use it as the axle for this short wait. Please bring it back to me afterward.’ The pencil remains in your hand and the card remains on the board."
       "Osman chose a turning sign, and Eva agreed to lend the pencil for it."
       :after #("compare") :group "sign-choice"
       :pattern "choose the turning sign with ?thing")
      (Beat "write-turning" "write-turning" ott.id
       "Ott keeps a finger on the paper while you write WAIT HERE on the clean side. You turn the card over and write BACK SOON beside his old arrow, then cross the arrow out. ‘That arrow has had enough fun,’ Ott says. The two notes face opposite ways. You leave the card on the board while you plan how to hang it."
       "The visitor wrote two notes on the card."
       :after #("choose-turning") :carry #(pencil.id)
       :pattern "write the two sides with ?thing")
      (Beat "mount-turning" "mount-turning" ott.id
       "You curl the card's folded edge around the pencil and set the pencil across the top of the stand. The paper hangs from the wood without covering either message. Ott gives the card a gentle push; it turns around the pencil and comes to rest. Eva peers at the small axle. ‘My pencil has never held up a sign before.’"
       "The pencil is on the stand and the card hangs on the pencil."
       :after #("write-turning") :carry #(pencil.id)
       :reveal #(#(pencil.id stand) #(card pencil.id))
       :pattern "mount the turning card with ?thing")
      (Beat "turn-test" "turn-test" osman.id
       "Osman reads WAIT HERE, then turns the card to show BACK SOON. ‘That side is for when I have to step away,’ he says. He turns it back to WAIT HERE, since he is still beside the crate. Ott watches the pencil stay across the stand. ‘It turns without taking the card off,’ he says, and asks to try it later."
       "Osman tested both sides and left WAIT HERE facing the path."
       :after #("mount-turning") :pattern "test the turning sign with ?thing")
      (Beat "turn-end" "finish-turning" osman.id
       "Osman checks the stand beside the crate, where the card can be read from the path. Its WAIT HERE side faces the bend. ‘I'll turn it if I step away, then bring Eva's pencil back after the wait,’ he says. Ott walks a few steps off and reads the words aloud. Eva gives him a quick smile when he gets them right."
       "Osman keeps the turning sign for the short wait."
       :after #("turn-test") :pattern "finish the turning sign with ?thing")
      (Beat "ott-memory" "hear-ott-memory" ott.id
       "Ott looks toward the bend. ‘I thought Osman would see the crate all the time. I couldn't see it after those few steps, though.’ He puts his hands behind his back and rocks on his heels. ‘The joke was funny for a moment. I didn't think about the person who was going to wait for him.’ His voice is soft now."
       "Ott remembers what he learned by following the wrong arrow."
       :after #("wrong-way") :pattern "hear what ?thing noticed")
      (Beat "eva-wood" "hear-eva-wood" eva.id
       "Eva holds out her hand as if measuring the small oval shape of the pencil. ‘The wood is light, and I can get a firm grip on it,’ she says. ‘I use it to write, usually at my desk.’ She smiles at Ott. ‘A pencil can be useful in a new way without becoming somebody else's pencil.’ Ott nods and puts his hands in his pockets."
       "Eva describes her pencil and its usual use."
       :after #("lend-pencil") :pattern "hear ?thing describe the pencil")
      (Beat "osman-neighbor" "hear-osman-neighbor" osman.id
       "‘My neighbor knows my face, but not exactly where I'll be standing,’ Osman says. ‘That's why I wanted a clear place to wait.’ He points from the bend to the crate. ‘A few words can do more than an arrow on its own.’ He gives Ott a wink. ‘Even an arrow that hasn't been turned around by a very quick hand.’"
       "Osman explains why a waiting place matters."
       :after #("need") :pattern "hear ?thing explain the meeting")
      (Beat "ott-curl" "hear-ott-curl" ott.id
       "Ott curls his thumb and finger into a small ring. ‘I noticed paper can go round a pencil without being tied to it. If there's a little room, the paper can turn.’ He opens his hand again. ‘I didn't know if it would be useful. I just liked the way it moved when we tried it.’ Eva asks him to show her the shape once more."
       "Ott describes the loose paper curl he noticed."
       :after #("try-pencil") :pattern "hear ?thing explain the curl"))
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {eva.id road.id ott.id road.id osman.id road.id}
    :props {pencil.id eva.id card stand board road.id stand road.id crate road.id}
    :local {card (Entity "feature" "the arrow card" #("card" "arrow card")
                   "A small card with a folded edge and two sides.")
            board (Entity "feature" "the writing board" #("board" "writing board")
                    "A flat board beside the crate.")
            stand (Entity "feature" "the small stand" #("stand" "small stand")
                    "A small stand with a place across its top.")
            crate (Entity "feature" "the parcel crate" #("crate" "parcel crate")
                    "Osman's small crate stands beside his waiting place.")}
    :details {road.id "Whitepath is paved, with a bend and a low curb. A small crate stands beside the path."
              pencil.id "A small brown wooden pencil with a rounded oval shape."}
    :aliases {eva.id #("eva") ott.id #("ott") osman.id #("osman")
              pencil.id #("pencil" "eva pencil")}
    :fixtures [card board stand crate]
    :open-holders {board "on" stand "on" crate "on" pencil.id "on"}
    :answers {"where is the card" card-place
              "where is evas pencil" pencil-place
              "what is on the card" sign-words
              "what happened to the joke" joke-state
              "what did eva agree" loan-state
              "what is osmans plan" osman-plan}
    :village v))

(setv common
  #("hear the joke from ott"
    "where is the card"
    "where is evas pencil"
    "follow the arrow with osman"
    "what happened to the joke"
    "where is the card"
    "lay the card on the board with ott"
    "where is the card"
    "ask osman what he needs"
    "where is evas pencil"
    "ask eva to lend the pencil"
    "where is evas pencil"
    "try the pencil with ott"
    "compare the signs with osman"))

(setv fixed-path
  #("choose the fixed sign with osman"
    "what is osmans plan"
    "what is on the card"
    "write the waiting words with osman"
    "what is on the card"
    "where is the card"
    "fasten the card with ott"
    "where is the card"
    "where is evas pencil"
    "return the pencil to eva"
    "where is evas pencil"
    "finish the fixed sign with osman"))

(setv turning-path
  #("choose the turning sign with osman"
    "what is osmans plan"
    "what is on the card"
    "write the two sides with ott"
    "what is on the card"
    "where is the card"
    "where is evas pencil"
    "mount the turning card with ott"
    "where is the card"
    "where is evas pencil"
    "test the turning sign with osman"
    "what is on the card"
    "finish the turning sign with osman"))

(setv extras
  #("hear what ott noticed"
    "hear eva describe the pencil"
    "hear osman explain the meeting"
    "hear ott explain the curl"))

(setv walkthroughs
  {"fixed-end" (+ common fixed-path)
   "turn-end" (+ common turning-path)})

(setv optional-walkthroughs
  {"fixed-end" (+ common extras fixed-path)
   "turn-end" (+ common extras turning-path)})
