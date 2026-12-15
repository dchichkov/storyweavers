"Two Endings Under Iona's Hat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "iona-bell-rain-hat")
      iona (v.fact "iona-bell")
      lee (v.fact "lee-bell")
      oona (v.fact "oona-bell")
      home (v.fact "birchfield-21-birch-walk")
      street (v.fact "birch-walk")
      street-access (street.attribute "access")
      iona-pronouns (get iona.fields "pronouns")
      lee-pronouns (get lee.fields "pronouns")
      oona-pronouns (get oona.fields "pronouns")
      patch "bell-ending-patch"
      tray "bell-ending-tray"
      board "bell-ending-board"
      lee-space "bell-ending-lee-space"
      oona-space "bell-ending-oona-space"
      lookout "bell-ending-lookout"
      shelter "bell-ending-shelter"
      slip "bell-ending-slip")

(assert (= (hat.attribute "base") "nylon"))
(assert (= (hat.one "owner") iona.id))
(assert (hat.allowed? "shift" iona.id))
(assert (and (= (get home.fields "access") "family")
             (= street-access "open")))
(assert (and (= iona-pronouns "she")
             (= lee-pronouns "they")
             (= oona-pronouns "she")))

(setv entry-room street.id
      anchor-facts #("iona-bell-rain-hat" "iona-bell" "lee-bell"
                     "oona-bell" "birchfield-21-birch-walk" "birch-walk"))

(defn hat-place [w]
  (at-item w hat.id))

(defn slip-place [w]
  (at-item w slip))

(defn prediction [w]
  (cond
    (in "breath-test" w.story)
      "You predicted that the slip would stay on the tray. Your breath sent it off the edge."
    (in "predict-still" w.story)
      "You predicted that the slip would stay on the tray. You haven't tested it yet."
    True
      "You haven't made a prediction about the slip yet."))

(defn teller [w]
  (cond
    (in "lee-finish" w.story)
      "Lee told the lookout ending, and Oona added a little to it."
    (in "oona-finish" w.story)
      "Oona told the shelter ending, and Lee added a little to it."
    (in "lee-tells" w.story)
      "The slip chose Lee. They have told their ending; there is still an answer to hear."
    (in "oona-tells" w.story)
      "The slip chose Oona. She has told her ending; there is still an answer to hear."
    (in "vote-lee" w.story)
      "The slip is in Lee's space. Lee gets to tell the ending."
    (in "vote-oona" w.story)
      "The slip is in Oona's space. Oona gets to tell the ending."
    True
      "No one has been chosen to tell the ending."))

(defn mistake [w]
  (cond
    (in "breath-test" w.story)
      "Lee thought the slip would stay at the edge of the tray. It didn't when you blew on it."
    (in "edge-slip" w.story)
      "Lee thinks the slip will stay at the edge of the tray. That hasn't been tested yet."
    True
      "Lee hasn't tried the slip at the edge of the tray yet."))

(defn hat-plan [w]
  (if (in "offer-vote" w.story)
    "Iona offered her hat for the little story. She will move it herself; the audience can move the slip."
    "Iona brought her own hat outside. She hasn't yet offered it for the little story."))

(setv story-type
  (connected-story
    "Two Endings Under Iona's Hat"
    street.id
    "A tan hat rolls across Birch Walk and stops against your shoe. Iona reaches after it, while Lee calls, ‘That's not the ending!’ Oona has both hands over her mouth, but she laughs. Beside them, a paper slip rests on a tray and a little board has two marked spaces. Iona brought her rain hat outside herself; now everyone is looking at you."
    "Test Lee's idea, then use the slip to choose who tells the ending."
    {"lee-finish" #("lookout-ending" "The slip stays in Lee's space, and Iona's hat rests at the lookout.")
     "oona-finish" #("shelter-ending" "The slip stays in Oona's space, and Iona's hat rests at the shelter.")}
    #((Beat "notice" "hear-call" iona.id
        "Iona stops short of your shoe and gives a quick smile. ‘Please don't step back yet. That's my hat.’ Lee points at the little board. ‘We were telling a story, and it ran away before we got to the end.’ Oona shakes her head. ‘The hat ran away. The story is still here.’ Iona laughs and reaches down."
        "Iona stopped the hat beside your shoe."
        :pattern "hear ?thing call")
      (Beat "rescue-hat" "lift-hat" iona.id
        "Iona picks up her rain hat from the paving and sets it on the tray. Its round edge rests beside the paper slip. ‘There. It was on the hook at home before I brought it out,’ she says. ‘I thought it could be a hat for the person traveling in our story.’ Lee leans in to see it; Oona moves the board a little nearer."
        "Iona moved her hat from the patch to the tray."
        :after #("notice")
        :reveal #(#(hat.id tray))
        :pattern "ask ?thing to lift the hat")
      (Beat "edge-slip" "edge-paper" lee.id
        "Lee draws the paper slip toward the edge of the tray. Half of it hangs over. ‘It'll stay there,’ they say. ‘The tray is flat, and the air is still.’ Oona peers along the edge with one eye closed. ‘It's nearly off already.’ Lee grins. ‘Nearly isn't off. We could find out instead of having an argument.’"
        "Lee left the slip at the edge and guessed it would stay."
        :after #("rescue-hat")
        :pattern "watch ?thing edge the paper")
      (Beat "predict-still" "predict-paper" lee.id
        "You tell Lee you think the slip will stay on the tray, even if you give it a little breath. Lee holds out a hand as if accepting a very important promise. ‘I agree. It's a good tray.’ Oona puts her hands behind her back. ‘I think it will go down,’ she says, quite softly."
        "You predicted that the slip would stay on the tray."
        :after #("edge-slip")
        :pattern "predict the paper will stay with ?thing")
      (Beat "breath-test" "breathe-paper" slip
        "You blow gently across the tray. The loose half of the slip lifts, folds over the edge and drops onto the paving beside your shoe. Lee's mouth stays open for a moment. Then they laugh. ‘My very good tray didn't hold it after all.’ Oona crouches to see where it landed, taking care not to cover it with her hand."
        "Your breath moved the slip from the tray to the patch."
        :after #("predict-still")
        :reveal #(#(slip patch))
        :pattern "breathe across ?thing")
      (Beat "admit-mistake" "hear-mistake" lee.id
        "Lee crouches beside Oona and looks at the slip. ‘I was sure because it was flat,’ they say. ‘I forgot the half that wasn't on anything.’ Oona points from the edge of the tray to the paper on the paving. ‘And I didn't have to catch it.’ Lee nods. ‘Next time I'll leave more on the tray.’"
        "Lee noticed why the slip fell."
        :after #("breath-test")
        :pattern "hear ?thing admit the mistake")
      (Beat "offer-vote" "offer-choice" iona.id
        "Iona picks up the slip and sets it in the middle of the tray. ‘Here's an audience of one,’ she says to the children. ‘Let our visitor slide this into one space or the other. That person tells the ending.’ She taps the little board. ‘I'll move my hat for the story. The slip is yours to place.’"
        "Iona offered the slip for the choice of the audience."
        :after #("admit-mistake")
        :reveal #(#(slip tray))
        :pattern "hear ?thing offer the choice")
      (Beat "hat-details" "ask-hat" iona.id
        "Iona turns the tray so you can see the hat's plain tan top and gray trim. ‘It's light nylon,’ she says. ‘I like that I can wipe it when it needs it.’ The round edge makes a small shadow on the tray. ‘I brought it out for this story. I didn't expect it to travel quite so far first.’"
        "Iona described her rain hat."
        :after #("rescue-hat")
        :pattern "ask ?thing about her hat")
      (Beat "lee-idea" "ask-lookout" lee.id
        "Lee points to the board's lookout, a little raised piece of wood. ‘The person traveling in my story finds a friend by leaving the hat up there,’ they say. ‘The friend sees it from far away and knows where to come.’ Lee stretches up on their toes to show how far. ‘I want the ending to have a good long wait, then a surprise.’"
        "Lee described the lookout idea."
        :after #("rescue-hat")
        :pattern "ask ?thing about the lookout")
      (Beat "oona-idea" "ask-shelter" oona.id
        "Oona puts a finger beside the board's little shelter. ‘Mine is here,’ she says. ‘The person traveling stays out of the rain, and the friend comes in too.’ She makes room with two fingers, side by side. ‘Then they can talk. I don't want the friend to have to stand outside waiting to be seen.’"
        "Oona described the shelter idea."
        :after #("rescue-hat")
        :pattern "ask ?thing about the shelter")
      (Beat "remember-breath" "recall-breath" lee.id
        "Lee holds a finger near the edge of the tray, without touching the paper. ‘I thought a flat tray was enough,’ they say. ‘But the slip was hanging over it. Your breath only had to lift that bit.’ They look at Oona. ‘You were right to look along the edge.’ Oona smiles, but doesn't say she knew everything."
        "Lee remembered what the breath showed."
        :after #("breath-test")
        :pattern "ask ?thing about the breath")
      (Beat "vote-lee" "slide-lookout" slip
        "You slide the slip from the tray into Lee's marked space on the board. Lee draws a long breath, then lets it out in a small laugh. Oona watches the paper settle. ‘You get to tell yours,’ she says. Lee nods, suddenly quieter. The hat is still on the tray; the paper, not the hat, has made the choice."
        "You placed the slip in Lee's space."
        :after #("offer-vote")
        :group "ending-choice"
        :reveal #(#(slip lee-space))
        :pattern "slide ?thing toward lee")
      (Beat "stage-lee" "set-lookout" iona.id
        "At your request, Iona lifts her hat from the tray and sets it beside the raised lookout on the board. The little piece of wood almost disappears under its round edge. Lee adjusts their view, not the hat. ‘That's it. The person traveling has left a sign.’ Oona kneels beside the board and looks toward the far end of the street."
        "Iona moved her hat to the lookout."
        :after #("vote-lee")
        :reveal #(#(hat.id lookout))
        :pattern "ask ?thing to set the lookout")
      (Beat "lee-tells" "tell-lookout" lee.id
        "Lee points past the hat. ‘The person traveling waits behind the lookout. The friend comes along the road and sees the hat, but not the person traveling. So the friend calls, “Is anybody here?”’ Lee pauses until Oona calls it too. ‘Then the person traveling jumps out. The friend is so surprised that they both sit down and laugh.’"
        "Lee told the lookout ending."
        :after #("stage-lee")
        :pattern "invite ?thing to tell the lookout ending")
      (Beat "oona-answers" "answer-lookout" oona.id
        "Oona keeps looking at the board. ‘The friend could think the hat was lost,’ she says. Lee's face falls for a moment. Then Oona adds, ‘The person traveling could call back before the friend gets worried.’ Lee tries a quiet ‘Here!’ from behind one hand. Oona answers with a louder one, and both of them laugh again."
        "Oona gave the person traveling in Lee's story a way to answer."
        :after #("lee-tells")
        :pattern "hear ?thing answer the lookout story")
      (Beat "lee-finish" "finish-lookout" iona.id
        "Iona stands beside the board and calls, ‘Here!’ in as soft a voice as she can manage. Lee has to lean close to hear her. Oona answers at once, much louder. Iona smiles. ‘I think the person traveling in our story has been found.’ Her hat remains at the lookout, with the slip in Lee's space, while the three of them try the calls again."
        "The lookout ending finished with the hat at the lookout."
        :after #("oona-answers")
        :pattern "finish the lookout story with ?thing")
      (Beat "vote-oona" "slide-shelter" slip
        "You slide the slip from the tray into Oona's marked space on the board. Oona touches the edge of her sleeve, then smiles at the paper. Lee leans back to give her room. ‘Your turn,’ they say. The hat is still on the tray; the paper, not the hat, has made the choice."
        "You placed the slip in Oona's space."
        :after #("offer-vote")
        :group "ending-choice"
        :reveal #(#(slip oona-space))
        :pattern "slide ?thing toward oona")
      (Beat "stage-oona" "set-shelter" iona.id
        "At your request, Iona lifts her hat from the tray and sets it beside the little shelter on the board. Its edge makes a broad roof over the two spaces Oona showed you. ‘There's room for both,’ Oona says. Lee bends down until their eyes are level with the board. ‘I can see the way in from here.’"
        "Iona moved her hat to the shelter."
        :after #("vote-oona")
        :reveal #(#(hat.id shelter))
        :pattern "ask ?thing to set the shelter")
      (Beat "oona-tells" "tell-shelter" oona.id
        "Oona points under the edge of the hat. ‘The person traveling gets to the shelter first and hears the rain. Then the friend comes in, all wet, and says, “I thought I'd missed you.”’ She puts two fingers together under the edge. ‘The person traveling says, “I've been saving you a place.” Then they sit and listen to the rain.’"
        "Oona told the shelter ending."
        :after #("stage-oona")
        :pattern "invite ?thing to tell the shelter ending")
      (Beat "lee-answers" "answer-shelter" lee.id
        "Lee taps the board outside the hat's edge. ‘How does the friend find the shelter in all that rain?’ Oona thinks. She cups a hand beside her mouth and makes a small whistle. Lee gives a whistle back, a little too loudly. ‘The person traveling heard that,’ Oona says. ‘Now the friend knows which way to come.’ Lee tries the whistle again, softer."
        "Lee gave Oona's friend a way to find the shelter."
        :after #("oona-tells")
        :pattern "hear ?thing answer the shelter story")
      (Beat "oona-finish" "finish-shelter" iona.id
        "Iona gives a little whistle, and Oona answers from beside the board. Lee joins in, so that for a moment no one can tell who is the person traveling and who is the friend. ‘There's room for another voice,’ Oona says. Iona's hat remains at the shelter, with the slip in Oona's space, as the last whistle grows quiet."
        "The shelter ending finished with the hat at the shelter."
        :after #("lee-answers")
        :pattern "finish the shelter story with ?thing"))
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {iona.id street.id lee.id street.id oona.id street.id}
    :props {hat.id patch
            patch street.id
            tray street.id
            board street.id
            lee-space board
            oona-space board
            lookout board
            shelter board
            slip tray}
    :local {patch (Entity "feature" "the paving patch" #("patch")
                         "A clear patch of paving beside your feet.")
            tray (Entity "feature" "the story tray" #("tray")
                        "A flat tray beside the board.")
            board (Entity "feature" "the story board" #("board")
                         "A little board with two marked spaces, a lookout and a shelter.")
            lee-space (Entity "feature" "Lee space" #("lee space")
                             "A marked space on the board for Lee's ending.")
            oona-space (Entity "feature" "Oona space" #("oona space")
                              "A marked space on the board for Oona's ending.")
            lookout (Entity "feature" "the lookout" #("lookout")
                            "A raised piece of wood at one end of the board.")
            shelter (Entity "feature" "the shelter" #("shelter")
                            "A little wooden shelter at the other end of the board.")
            slip (Entity "feature" "the story slip" #("slip" "paper")
                         "A small slip of paper for the choice of the audience.")}
    :fixtures [hat.id patch tray board lee-space oona-space lookout shelter slip]
    :open-holders {patch "on" tray "on" board "on"
                   lee-space "on" oona-space "on"
                   lookout "on" shelter "on"}
    :aliases {iona.id #("iona") lee.id #("lee") oona.id #("oona")
              hat.id #("rain hat" "hat")}
    :answers {"where is ionas hat" hat-place
              "where is the story slip" slip-place
              "what did i predict" prediction
              "who tells the ending" teller
              "what did lee get wrong" mistake
              "what did iona offer" hat-plan}
    :village v))

(setv positions-questions #("where is ionas hat" "where is the story slip")
      common (+ #("hear iona call")
                positions-questions
                #("ask iona to lift the hat")
                positions-questions
                #("watch lee edge the paper"
                  "predict the paper will stay with lee"
                  "what did i predict")
                positions-questions
                #("breathe across story slip")
                positions-questions
                #("what did i predict"
                  "hear lee admit the mistake")
                positions-questions
                #("hear iona offer the choice")
                positions-questions)
      lee-route (+ #("slide story slip toward lee")
                   positions-questions
                   #("ask iona to set the lookout")
                   positions-questions
                   #("invite lee to tell the lookout ending"
                     "hear oona answer the lookout story"
                     "finish the lookout story with iona"))
      oona-route (+ #("slide story slip toward oona")
                    positions-questions
                    #("ask iona to set the shelter")
                    positions-questions
                    #("invite oona to tell the shelter ending"
                      "hear lee answer the shelter story"
                      "finish the shelter story with iona"))
      walkthroughs {"lee-finish" (+ common lee-route)
                    "oona-finish" (+ common oona-route)}
      optional-walkthroughs
        {"lee-finish" (+ common
                         #("ask iona about her hat"
                           "ask lee about the lookout"
                           "ask oona about the shelter"
                           "ask lee about the breath")
                         lee-route)
         "oona-finish" (+ common
                          #("ask oona about the shelter"
                            "ask lee about the lookout"
                            "ask iona about her hat"
                            "ask lee about the breath")
                          oona-route)})
