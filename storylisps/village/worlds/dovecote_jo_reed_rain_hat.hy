"A paper fish and a message meant for the wrong eyes."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "jo-reed-rain-hat")
      jo (v.fact "jo-reed")
      nell (v.fact "nell-reed")
      hamid (v.fact "hamid-reed")
      home (v.fact "dovecote-21-dove-street")
      street (v.fact "dove-street"))

(assert (= (hat.attribute "base") "nylon"))
(assert (and (= (hat.one "owner") jo.id)
             (hat.allowed? "shift" jo.id)))
(assert (and (= (get jo.fields "pronouns") "they")
             (= (get nell.fields "pronouns") "she")
             (= (get hamid.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in jo.id (home.targets "residents"))))

(setv entry-room street.id
      anchor-facts #("jo-reed-rain-hat" "jo-reed" "nell-reed"
                     "hamid-reed" "dovecote-21-dove-street" "dove-street")
      crate "fish-notice-crate"
      fish "fish-notice-fish"
      draft "fish-notice-draft"
      card "fish-notice-card"
      stand "fish-notice-stand"
      hook "fish-notice-hook")

(defn hat-place [w]
  (at-item w hat.id))

(defn fish-place [w]
  (at-item w fish))

(defn draft-place [w]
  (at-item w draft))

(defn card-state [w]
  (+ (at-item w card) " "
     (if (in "write-card" w.story)
       "The card says READY."
       "The card is blank.")))

(defn private-plan [w]
  (if (in "jo-confidence" w.story)
    "Jo told you quietly that they are practising a song for Nell. They want it to be a surprise."
    "Jo has not told you what they want to keep private."))

(defn choice-state [w]
  (cond
    (in "choose-card" w.story)
      "Jo chose a plain card. The choice itself did not move it."
    (in "choose-hat" w.story)
      "Jo chose to use their hat. The choice itself did not move it."
    True "Jo has not chosen a signal."))

(defn signal-state [w]
  (cond
    (in "card-end" w.story)
      "Nell has seen the ready card."
    (in "hat-end" w.story)
      "Nell has seen the hat on the hook."
    (in "display-card" w.story)
      "The ready card is on the stand; Nell has not yet been asked to read it."
    (in "hang-hat" w.story)
      "Jo's hat is on the hook; Nell has not yet been asked to look."
    True "Nell has not yet been shown a signal."))

(setv story-type
  (connected-story
    "Jo's Hat and the Paper Fish"
    street.id
    "A paper fish has grown from Jo's blue rain hat. It gives a little flap on a crate outside 21 Dove Street, and Hamid is trying not to laugh. Jo catches him at it. Farther along the pavement, Nell is setting a small stand outside the hall. She wants to know when the way is ready, but she has not heard what Jo is planning."
    "Help Jo give Nell a useful signal without giving away their surprise."
    {"card-end" #("ready-card" "Nell can read the plain card. Jo's surprise is still theirs to give.")
     "hat-end" #("hat-signal" "Nell has seen the hat on its hook. Jo's surprise is still theirs to give.")}
    #((Beat "fish-greeting" "greet-fish" hamid.id
        "Hamid presses his lips together, but the paper tail gives another small flap and he laughs. ‘I thought the hat needed a fish,’ he says. Jo puts a hand over their face, then peers between their fingers. ‘It needed rain, perhaps.’ The fish is only caught by a folded paper tab; the blue hat is still on the crate."
        "Hamid admitted making the paper fish."
        :pattern "greet ?thing about the fish")
      (Beat "tail-permission" "ask-tail" jo.id
        "Jo bends to see the paper tab. ‘That's yours, Hamid? I thought a very small fish had come up the street.’ They smile, then ask you to lift the tab off their hat. Hamid says he did not stick it down. Jo keeps one hand near the brim while you find the loose end of the paper."
        "Jo invited the visitor to remove the paper fish."
        :after #("fish-greeting") :pattern "ask ?thing about the tail")
      (Beat "peel-fish" "peel-fish" fish
        "You ease the folded tab over the round edge and lay the fish on the crate beside the hat. It pops almost flat, then its tail curls up again. ‘It can stay there and watch,’ Jo says. Hamid gives it a firm nod. The hat has not moved, and nothing was pulled from its blue nylon."
        "The visitor moved the paper fish from the hat to the crate."
        :after #("tail-permission") :reveal #(#(fish crate))
        :pattern "peel ?thing from the hat")
      (Beat "jo-confidence" "hear-confidence" jo.id
        "Jo draws you a few steps aside, out of Nell's hearing. ‘I'm practising a song for her. I want it to be a surprise, not something she reads before I can sing it.’ They told Hamid already, but have not told Nell. Jo glances toward the hall. ‘She only needs to know when we're ready outside.’"
        "Jo privately told the visitor about the surprise song."
        :after #("peel-fish") :pattern "hear what ?thing wants kept quiet")
      (Beat "read-draft" "read-draft" hamid.id
        "Hamid opens a folded scrap for you and Jo to see. It names Jo's surprise song. ‘I wrote it so I wouldn't forget what we're waiting for,’ he says. He had thought of using the same words on a sign for Nell. Jo points at her across the pavement. Hamid looks from the scrap to Nell and his smile disappears."
        "Hamid showed the visitor the private draft and noticed his mistake."
        :after #("jo-confidence") :pattern "read the draft with ?thing")
      (Beat "save-draft" "save-draft" hamid.id
        "‘Oh. She'd read it,’ Hamid says, folding the scrap small. ‘I was thinking about making the message clear, not about who would see it.’ At Jo's request, he passes the folded paper to them. Jo slips it into a pocket. Nell is still by the stand; she has not been shown the draft or told about the song."
        "Hamid gave the folded private draft to Jo."
        :after #("read-draft") :reveal #(#(draft jo.id))
        :pattern "save the draft with ?thing")
      (Beat "nell-wish" "hear-nell" nell.id
        "Nell brushes a hand across the little stand and looks toward the pavement. ‘I'm keeping this way clear for the welcome,’ she says. ‘When you're ready, I'd like to see a sign from here. I don't want to keep calling across the street.’ She speaks quietly, but the word welcome carries. Jo waves; Nell waves back."
        "Nell asked for a visible ready signal."
        :after #("save-draft") :pattern "hear what ?thing needs")
      (Beat "test-call" "test-call" nell.id
        "You ask Nell to try the distance once. She calls, ‘Ready?’ Jo hears ‘Read it?’ and Hamid reaches toward the pocket where he had kept the draft. Then he remembers that Jo has it. Jo shakes their head, and Nell waits by the stand. ‘A sign would be better,’ she says. Even a short call can be heard wrong."
        "The group tried a call and found that Jo heard it wrong."
        :after #("nell-wish") :pattern "test the call with ?thing")
      (Beat "offer-plans" "offer-plans" jo.id
        "You point to the blank card on the crate and then to the hook beside the stand. ‘We could write READY and set the card up. Or you could hang your hat there as a sign.’ Jo considers both. Nell could see either from where she is waiting. Jo has not chosen, and neither the card nor the hat has moved."
        "The visitor offered Jo two visible signals."
        :after #("test-call") :pattern "offer two signals to ?thing")
      (Beat "choose-card" "choose-card" jo.id
        "Jo taps the blank card. ‘Let's use that. It can say just what Nell needs to know.’ They leave their hat on the crate and ask you to write the word, not the reason behind it. Hamid finds a pencil and offers it to you. Nell watches the stand from farther along the pavement, waiting for a signal rather than a call."
        "Jo chose the card without moving it."
        :after #("offer-plans") :group "signal-choice"
        :pattern "choose the card with ?thing")
      (Beat "write-card" "write-card" card
        "You write READY in large, plain letters on the small card. Hamid holds the edge while you finish the last stroke. ‘That tells her enough,’ he says, and hands back the pencil. The card is still on the crate, next to the paper fish and Jo's hat. From the stand Nell cannot yet see what you have written."
        "The visitor wrote READY on the card."
        :after #("choose-card") :pattern "write ready on ?thing")
      (Beat "display-card" "display-card" card
        "You lift the card from the crate and set it on the little stand, with the word facing Nell. The stand holds it upright. The paper fish stays by the hat, and Jo rests a hand on the crate while you step back. Hamid checks the card from the side. ‘No small writing at the bottom,’ he says, with a sorry smile."
        "The visitor moved the ready card onto the stand."
        :after #("write-card") :reveal #(#(card stand))
        :pattern "display ?thing for nell")
      (Beat "card-end" "finish-card" nell.id
        "You point Nell toward the stand. She reads the one word and lifts her hand. ‘Ready. Good. I'll keep the way clear.’ Jo answers with a small wave, then looks down at the fish as if it might give them away. Nell smiles at the paper tail but asks no question about it. The card remains upright on the stand."
        "Nell saw the ready card."
        :after #("display-card") :pattern "show the ready word to ?thing")
      (Beat "choose-hat" "choose-hat" jo.id
        "Jo looks at the hook, then at their hat. ‘Mine is easy for Nell to see. I'll hang it there, and she can take that to mean we're ready.’ They leave it on the crate for now. Hamid offers to carry it, but Jo shakes their head. ‘I'll do it. You can help me see whether it shows from the stand.’"
        "Jo chose the hat without moving it."
        :after #("offer-plans") :group "signal-choice"
        :pattern "choose the hat with ?thing")
      (Beat "lift-hat" "lift-hat" jo.id
        "Jo picks up their rain hat by the brim. A little dust from the paper fish stays on the crate; the fish itself does not move. Jo turns the small blue cap in their hands and finds the loop they want to use. ‘I can reach the hook,’ they say. The hook is still empty, and Nell is waiting."
        "Jo lifted their hat from the crate."
        :after #("choose-hat") :reveal #(#(hat.id jo.id))
        :pattern "lift the hat with ?thing")
      (Beat "hang-hat" "hang-hat" jo.id
        "Jo reaches up and hangs their hat on the hook beside the stand. The blue cap settles with its round edge facing the street. You step back to the place where Nell is waiting and can see it clearly. Hamid starts to call out, then catches himself. Jo grins at him and points toward Nell instead."
        "Jo moved their hat from their hand to the hook."
        :after #("lift-hat") :reveal #(#(hat.id hook))
        :pattern "hang the hat with ?thing")
      (Beat "hat-end" "finish-hat" nell.id
        "You point out the blue hat. Nell sees it at once. ‘That's our ready sign, then,’ she says, and lifts her hand to Jo. Jo waves back, their face bright. The hat stays on the hook, not on the crate or in Jo's hand. Hamid gives the paper fish a little bow, and Nell laughs without asking what the fish is for."
        "Nell saw Jo's hat used as the ready signal."
        :after #("hang-hat") :pattern "show the hat signal to ?thing")
      (Beat "fish-story" "fish-story" hamid.id
        "‘I folded the tail twice so it would stand up,’ Hamid says. ‘I meant Jo to see it before Nell did.’ He shows you the shape with two fingers, then lowers his hand. Jo says the fish looked as if it was trying to swim through the hat. ‘A very dry swim,’ Hamid says. Jo laughs at that."
        "Hamid described how he made the paper fish."
        :after #("peel-fish") :pattern "ask ?thing how the fish was made")
      (Beat "hat-story" "hat-story" jo.id
        "Jo tells you they brought the hat out from home themselves. ‘It's light, and the edge keeps a little rain off my face.’ They like the plain blue even if Hamid thinks it needs a fish. ‘The fish was funny,’ they add, ‘but I don't want to wear it all the way down the street.’ Hamid says the fish understands."
        "Jo described bringing out their own rain hat."
        :after #("peel-fish") :pattern "ask ?thing about the blue hat")
      (Beat "draft-story" "draft-story" hamid.id
        "Hamid rubs his forehead. ‘I knew the song was a surprise. I still wrote the words as if the paper was only for me.’ He had noticed his mistake when Jo pointed out that Nell would read a public sign. ‘You can make a message very clear and still give it to the wrong person,’ he says, much more softly than before."
        "Hamid explained why the draft was a mistake."
        :after #("save-draft") :pattern "ask ?thing about the draft")
      (Beat "stand-story" "stand-story" nell.id
        "Nell points out the place by the hall where she can see the little stand. ‘I can watch from there and keep the pavement clear at the same time,’ she says. She does not need a list of what the others are doing. A sign she can see will let her know when to turn back toward them."
        "Nell explained where she can watch for a signal."
        :after #("nell-wish") :pattern "ask ?thing where she can watch")
      (Beat "song-story" "song-story" jo.id
        "Jo hums only two notes, so quietly that the sound is almost lost under a passing step. ‘I haven't finished practising,’ they whisper. They want to choose the moment when Nell first hears the song. ‘You don't have to tell her why I'm taking time. Just help me tell her when I'm ready.’ Jo presses a finger to their lips and smiles."
        "Jo shared two quiet notes with the visitor."
        :after #("jo-confidence") :pattern "ask ?thing for two notes"))
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {jo.id street.id nell.id street.id hamid.id street.id}
    :props {hat.id crate fish hat.id draft hamid.id card crate
            crate street.id stand street.id hook street.id}
    :local {crate (Entity "feature" "the small crate" #("crate")
                    "A small crate stands beside the pavement.")
            fish (Entity "feature" "the paper fish" #("fish")
                   "A folded paper fish has a curling tail and a loose tab.")
            draft (Entity "feature" "the folded draft" #("draft" "scrap")
                    "A small folded scrap of paper.")
            card (Entity "feature" "the small card" #("card")
                   "A small card has room for a short word.")
            stand (Entity "feature" "the little stand" #("stand")
                    "A little stand can hold a card upright.")
            hook (Entity "feature" "the signal hook" #("hook")
                   "A hook beside the stand is within Jo's reach.")}
    :details {hat.id "Jo's small blue nylon cap has a round edge and gray trim."
              jo.id "Jo has a quick smile and a warm voice."
              nell.id "Nell speaks quietly and watches the pavement."
              hamid.id "Hamid has a soft voice and a quick smile."
              street.id "The paved street bends past the hall and the houses."
              home.id "A green-trimmed home stands beside Dove Street."}
    :aliases {jo.id #("jo") nell.id #("nell") hamid.id #("hamid")
              hat.id #("hat" "rain hat")}
    :fixtures [hat.id fish draft card crate stand hook]
    :open-holders {crate "on" hat.id "on" stand "on" hook "on"}
    :answers {"where is jos hat" hat-place
              "where is the paper fish" fish-place
              "where is the folded draft" draft-place
              "what is on the card" card-state
              "what is jo keeping private" private-plan
              "which signal did jo choose" choice-state
              "what has nell seen" signal-state}
    :village v))

(setv common
  #("greet hamid about the fish"
    "ask jo about the tail"
    "where is jos hat"
    "where is the paper fish"
    "peel fish from the hat"
    "where is jos hat"
    "where is the paper fish"
    "hear what jo wants kept quiet"
    "read the draft with hamid"
    "where is the folded draft"
    "save the draft with hamid"
    "where is the folded draft"
    "hear what nell needs"
    "test the call with nell"
    "offer two signals to jo"))

(setv walkthroughs
  {"card-end"
   (+ common
      #("which signal did jo choose"
        "choose the card with jo"
        "which signal did jo choose"
        "what is on the card"
        "write ready on card"
        "what is on the card"
        "where is jos hat"
        "what is on the card"
        "display card for nell"
        "where is jos hat"
        "what is on the card"
        "show the ready word to nell"))
   "hat-end"
   (+ common
      #("which signal did jo choose"
        "choose the hat with jo"
        "which signal did jo choose"
        "where is jos hat"
        "lift the hat with jo"
        "where is jos hat"
        "hang the hat with jo"
        "where is jos hat"
        "show the hat signal to nell"))})

(setv optional-walkthroughs
  {"card-end"
   (+ common
      #("ask hamid how the fish was made"
        "ask jo about the blue hat"
        "ask hamid about the draft"
        "ask nell where she can watch"
        "ask jo for two notes"
        "choose the card with jo"
        "what is on the card"
        "write ready on card"
        "what is on the card"
        "display card for nell"
        "what is on the card"
        "show the ready word to nell"))
   "hat-end"
   (+ common
      #("ask hamid how the fish was made"
        "ask jo about the blue hat"
        "ask hamid about the draft"
        "ask nell where she can watch"
        "ask jo for two notes"
        "choose the hat with jo"
        "where is jos hat"
        "lift the hat with jo"
        "where is jos hat"
        "hang the hat with jo"
        "where is jos hat"
        "show the hat signal to nell"))})
