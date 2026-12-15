"A torn packet, a pocket tin, and two ways to get three buttons home."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "hamid-reed-pocket-tin")
      hamid (v.fact "hamid-reed")
      em (v.fact "em-daw")
      nell (v.fact "nell-reed")
      street (v.fact "dove-street")
      spinney (v.fact "church-spinney"))

(assert (= (tin.one "owner") hamid.id))
(assert (and (= (tin.attribute "base") "tin")
             (tin.allowed? "lend" hamid.id)
             (tin.allowed? "shift" hamid.id)))
(assert (and (= (get hamid.fields "pronouns") "he")
             (= (get em.fields "pronouns") "they")
             (= (get nell.fields "pronouns") "she")))
(assert (in em.id (nell.targets "neighbor")))
(assert (in spinney.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("hamid-reed-pocket-tin" "hamid-reed" "em-daw"
                     "nell-reed" "dove-street" "church-spinney")
      patch "button-run-patch"
      tray "button-run-tray"
      packet "button-run-packet"
      buttons "button-run-buttons"
      paper "button-run-paper")

(defn tin-place [w]
  (at-item w tin.id))

(defn button-place [w]
  (cond
    (in "scoop-end" w.story)
      "Em has the tin, with the three buttons inside it."
    (in "fold-end" w.story)
      "Em has the folded paper, with the three buttons inside it."
    True (at-item w buttons True)))

(defn paper-place [w]
  (at-item w paper))

(defn spill-state [w]
  (if (in "spill" w.story)
    "Em shook the torn packet; the three buttons rolled onto the patch."
    "Em has caught the buttons, but the packet has a tear."))

(defn loan-state [w]
  (cond
    (in "scoop-end" w.story)
      "Hamid lent the tin to Em for the buttons. Em has it now."
    (in "fold-end" w.story)
      "Hamid lent the tin for the work and has it back now."
    (in "loan" w.story)
      "Hamid agreed to lend the tin for this job."
    True
      "Hamid has not yet agreed to lend the tin."))

(defn plan-state [w]
  (cond
    (in "scoop-end" w.story)
      "The buttons went into the tin, which Em is carrying."
    (in "fold-end" w.story)
      "The buttons went into folded paper, which Em is carrying."
    (in "gather-paper" w.story)
      "The buttons are on the folded paper, held down by the tin."
    (in "weight-paper" w.story)
      "The tin holds the paper down; the buttons have not been moved onto it."
    (in "fold-paper" w.story)
      "The paper is folded on the patch; the tin has not been moved onto it."
    (in "lift-tin" w.story)
      "The buttons are in the tin on the tray."
    (in "sweep-buttons" w.story)
      "The buttons are in the tin on the patch."
    (in "choose-fold" w.story)
      "Em chose to fold the paper; nothing has moved for that choice yet."
    (in "choose-scoop" w.story)
      "Em chose to use the tin as a scoop; nothing has moved for that choice yet."
    True
      "Em has not chosen a way to gather the buttons."))

(setv story-type
  (connected-story
    "Em's Three Runaway Buttons"
    street.id
    "A button jumps from Em Daw's torn paper packet. Em catches it against their coat, but two more press at the tear. ‘These are for my coat,’ they say. ‘I can't carry them loose all the way home.’ Hamid Reed is beside them with a small gray tin. Around the bend, Nell Reed is on Church Spinney with a sheet of paper."
    "Help Em get the buttons ready to carry, using Hamid's tin in a new way."
    {"scoop-end" #("buttons-in-tin"
                    "Em carries the buttons in Hamid's lent tin.")
     "fold-end" #("buttons-in-paper"
                   "Em carries the buttons in folded paper; Hamid has his tin back.")}
    #(
      (Beat "hear-trouble" "hear-trouble" em.id
        "Em holds the packet against their coat, one thumb over the tear. ‘I was going to sew these on tonight. I thought the packet would last the walk.’ The paper gives a little dry crackle. Hamid offers his hand, but Em shakes their head. ‘Wait. Let me see if I can get the buttons away from that edge first.’"
        "Em wants to get the buttons home for their coat."
        :pattern "hear the trouble from ?thing")

      (Beat "spill" "spill-buttons" em.id
        "You steady the packet while Em gives it a small shake. The tear opens wider. Three pale buttons skip out, click against the paving, and stop on a dry patch. Em looks at the empty packet. ‘Oh. I thought they'd go the other way.’ Hamid crouches, keeping his boots clear. You lay the torn packet beside the buttons."
        "Em's shake sent the buttons onto the patch."
        :after #("hear-trouble")
        :reveal #(#(buttons patch) #(packet patch))
        :pattern "steady the packet with ?thing")

      (Beat "get-paper" "get-paper" nell.id
        "Nell listens to your account at the bend. ‘Em needs something with sides, then. A flat sheet won't do much by itself.’ She offers you a clean sheet from her bag. ‘You can fold it, if that helps. Tell Em I hope the coat gets its buttons back.’ The paper is crisp and a little wider than your hand."
        "Nell gave you a sheet for Em."
        :after #("spill")
        :reveal #(#(paper "pack"))
        :pattern "ask ?thing for paper")

      (Beat "assess" "assess-buttons" em.id
        "Back by the patch, Em crouches and points without touching the buttons. One lies close to the torn packet; the other two have stopped a little farther apart. ‘I can see all three, anyway,’ they say. ‘I'd rather not try another shake.’ You show them Nell's paper. Hamid turns his small tin over in his hand."
        "Em can see the three buttons and wants another way to gather them."
        :after #("get-paper")
        :pattern "study the buttons with ?thing")

      (Beat "tin-info" "hear-tin" hamid.id
        "Hamid opens his hand to show you the small oval tin. Its gray surface is dull, its edge round. ‘I usually keep things in it,’ he says softly. ‘I hadn't thought of using the edge to gather anything.’ Em looks from the tin to the buttons. Hamid smiles. ‘It might also hold that paper still while you make a fold.’"
        "Hamid suggested two new uses for his tin."
        :after #("assess")
        :pattern "hear the tin idea from ?thing")

      (Beat "loan" "arrange-loan" hamid.id
        "‘May we use it?’ you ask. Hamid nods. ‘Yes. You can use the tin here, and Em can carry it home if the buttons go inside. Please give it back to me afterward.’ Em says, ‘I'll remember.’ Hamid still has the tin in his hand. The paper is with you, and the buttons have not been gathered."
        "Hamid agreed to lend his tin for the button job."
        :after #("tin-info")
        :pattern "request the loan from ?thing")

      (Beat "set-tin" "set-tin" hamid.id
        "Hamid opens the tin and sets it on a small tray beside the patch. The inside is dry and empty. He keeps the tray clear of the loose buttons. ‘There,’ he says. ‘Now you can reach it without taking it out of my hand.’ Em leans in to see the shallow round edge and then looks at your sheet of paper."
        "Hamid opened his tin and placed it on the tray."
        :after #("loan")
        :reveal #(#(tin.id tray))
        :pattern "invite ?thing to set out the tin")

      (Beat "compare" "compare-ways" em.id
        "Em holds a finger just above the paving. ‘We could use the edge of the tin like a little scoop, then I could carry the buttons in it. Or we could fold Nell's paper into a trough, hold it with the tin, and roll the buttons onto the paper.’ They look at you. ‘Which would you like to try? I'll help either way.’"
        "Em offered a plan to scoop and a plan to fold."
        :after #("set-tin")
        :pattern "compare the two ways with ?thing")

      (Beat "choose-scoop" "choose-scoop" em.id
        "‘Let's try the tin as a scoop,’ you say. Em nods and makes room beside the patch. ‘I'll watch the far edge so none of them gets away while you move it.’ Hamid is interested in how the round edge will meet the paving. The open tin is still on the tray; the buttons are still on the patch."
        "Em chose the plan to scoop."
        :after #("compare") :group "button-method"
        :pattern "choose the scoop with ?thing")

      (Beat "sweep-buttons" "sweep-buttons" em.id
        "You bring the open tin down to the patch and ease its round edge beneath the first button. Em nudges the other two toward it with a fingertip. They click into the tin, one after another. The last makes a bright little sound against the metal. ‘That's a better noise than paper tearing,’ Em says. The tin rests on the patch."
        "You and Em gathered the buttons in the tin."
        :after #("choose-scoop")
        :reveal #(#(tin.id patch) #(buttons tin.id))
        :pattern "sweep the buttons with ?thing")

      (Beat "lift-tin" "lift-tin" hamid.id
        "At Hamid's invitation, you lift the open tin back onto the tray. The buttons slide together but stay inside. Hamid bends to see. ‘I only expected it to keep things after I'd put them in,’ he says. ‘That edge did the gathering as well.’ Em counts the three buttons by sight, without tipping the tin to make them move."
        "The tin and buttons are on the tray."
        :after #("sweep-buttons")
        :reveal #(#(tin.id tray))
        :pattern "lift the filled tin with ?thing")

      (Beat "scoop-end" "finish-scoop" em.id
        "Hamid closes the tin and hands it to Em. They slip it into a deep pocket, holding the pocket edge for a moment. ‘Three buttons and no paper to shake,’ they say. Hamid laughs quietly and asks for the tin back when the sewing is done. Em promises, then turns toward Church Spinney with one hand over the pocket."
        "Em took the lent tin and the buttons."
        :after #("lift-tin")
        :reveal #(#(tin.id em.id))
        :pattern "send the tin home with ?thing")

      (Beat "choose-fold" "choose-fold" em.id
        "‘Let's make a trough from the paper,’ you say. Em considers the sheet, then the tin. ‘The paper can be mine to carry, and Hamid can have his tin back straight away.’ Hamid nods. The sheet is still with you, the tin is still on the tray, and the buttons remain where they stopped."
        "Em chose the folding plan."
        :after #("compare") :group "button-method"
        :pattern "choose the fold with ?thing")

      (Beat "fold-paper" "fold-paper" em.id
        "You fold both long edges of Nell's sheet upward and press a crease along each side. Em holds one end while you make the second crease. The paper pops open a little when they let go. You set the trough on the patch near the buttons. ‘It wants to be flat again,’ Em says. ‘That's where the tin comes in.’"
        "You folded the paper and set it on the patch."
        :after #("choose-fold") :carry #(paper)
        :reveal #(#(paper patch))
        :pattern "crease the paper with ?thing")

      (Beat "weight-paper" "weight-paper" hamid.id
        "With Hamid watching, you set his open tin across one end of the paper. Its weight holds that end against the paving while the folded sides stay up. Hamid presses the other crease once, then lifts his hand away. The paper stays in place. ‘A small tin can be a useful weight,’ he says, and his voice sounds pleased by what he has discovered."
        "The tin holds the folded paper on the patch."
        :after #("fold-paper")
        :reveal #(#(tin.id paper))
        :pattern "weight the paper with ?thing")

      (Beat "gather-paper" "gather-paper" em.id
        "You guide the nearest button over the low end of the paper. Em nudges the other two along the paving and into the trough. They settle side by side between the creases. The tin keeps the far end from lifting as Em gives the paper a gentle tap. ‘That's all three,’ they say. ‘Now I can close the ends.’"
        "The three buttons are on the folded paper."
        :after #("weight-paper")
        :reveal #(#(buttons paper))
        :pattern "guide the buttons with ?thing")

      (Beat "fold-end" "finish-fold" em.id
        "Hamid lifts his tin away. You fold the ends of the paper over the buttons, and Em takes the little folded parcel in both hands. It gives a soft rattle when they turn it. ‘Much better than my torn packet,’ they say. Hamid puts his tin back in his pocket, and Em tucks the paper inside their coat."
        "Em took the folded paper and buttons; Hamid took back his tin."
        :after #("gather-paper")
        :reveal #(#(paper em.id) #(tin.id hamid.id))
        :pattern "close the paper with ?thing")

      (Beat "paper-detail" "hear-paper" nell.id
        "Nell rubs a crease in a corner of another sheet. ‘A fold gives the paper an edge. It doesn't need to be a perfect fold to stop a little button for a moment.’ She gives you a quick smile. ‘Em will know what they want to carry. I just wanted to offer something they could try.’"
        "Nell explained why a fold might help."
        :after #("get-paper")
        :pattern "hear about the fold from ?thing")

      (Beat "button-detail" "hear-buttons" em.id
        "‘There are three because that's how many came off this coat,’ Em says. ‘I kept the buttons, but I didn't have time to sew them on before I went out.’ They touch the empty places on the coat. ‘I don't need them in any particular order. I just need to get them home together.’"
        "Em explained why the three buttons matter."
        :after #("spill")
        :pattern "hear about the coat from ?thing")

      (Beat "spill-detail" "recall-spill" em.id
        "Em gives a short laugh. ‘I shook the packet because I thought the buttons would move away from the tear. They did move, just not where I wanted.’ They show you how their thumb had covered one side. ‘I didn't see the tear open under the other side until the buttons were already on the paving.’"
        "Em described the mistake they saw."
        :after #("spill")
        :pattern "recall the shake with ?thing")

      (Beat "tin-detail" "hear-care" hamid.id
        "Hamid traces an oval in the air with one finger. ‘The tin is light enough for a pocket, and the edge feels smooth in my hand. I can wipe it after this.’ He smiles at Em. ‘I like finding another use for a thing I already have, particularly when I can still have it back afterward.’"
        "Hamid described his tin and how he cares for it."
        :after #("tin-info")
        :pattern "hear about tin care from ?thing")

      (Beat "neighbor-detail" "hear-neighbor" em.id
        "‘Nell is a good neighbor,’ Em says. ‘She notices when something needs a hand.’ They remember the sheet you brought from Church Spinney. ‘Please thank her for the paper when you see her. She didn't have to stop what she was doing for my coat buttons, but she did.’ Their voice is bright despite the torn packet."
        "Em was glad of Nell's offer of paper."
        :after #("get-paper")
        :pattern "hear about nell from ?thing")
    )
    :rooms [street.id spinney.id]
    :cast {hamid.id street.id em.id street.id nell.id spinney.id}
    :props {tin.id hamid.id
            patch street.id
            tray street.id
            packet em.id
            buttons em.id
            paper nell.id}
    :local {
      patch (Entity "feature" "the dry patch" #("patch")
              "A dry, clear patch of paving beside the path.")
      tray (Entity "feature" "the small tray" #("tray")
             "A shallow tray beside the patch.")
      packet (Entity "feature" "the torn packet" #("packet")
               "A small paper packet with a tear along one edge.")
      buttons (Entity "feature" "the three buttons" #("buttons")
                "Three pale buttons for Em's coat.")
      paper (Entity "feature" "Nell's paper" #("paper" "sheet")
              "A clean sheet of paper, a little wider than a hand.")}
    :fixtures [tin.id patch tray packet buttons paper]
    :open-holders {patch "on" tray "on" tin.id "in" paper "on"}
    :aliases {hamid.id #("hamid")
              em.id #("em")
              nell.id #("nell")
              tin.id #("tin" "pocket tin")}
    :answers {
      "where is hamids tin" tin-place
      "where are the buttons" button-place
      "where is the paper" paper-place
      "what happened to the packet" spill-state
      "what did hamid lend" loan-state
      "which way did em choose" plan-state}
    :village v))

(setv start-commands
  #("hear the trouble from em"
    "where are the buttons"
    "steady the packet with em"
    "where are the buttons"
    "go to church spinney"
    "ask nell for paper"
    "where is the paper"))

(setv return-commands
  #("go to dove street"
    "study the buttons with em"
    "hear the tin idea from hamid"
    "request the loan from hamid"
    "where is hamids tin"
    "invite hamid to set out the tin"
    "where is hamids tin"
    "compare the two ways with em"))

(setv common (+ start-commands return-commands))

(setv scoop-route
  #("choose the scoop with em"
    "where are the buttons"
    "sweep the buttons with em"
    "where are the buttons"
    "where is hamids tin"
    "lift the filled tin with hamid"
    "where is hamids tin"
    "where are the buttons"
    "send the tin home with em"
    "where is hamids tin"
    "where are the buttons"))

(setv fold-route
  #("choose the fold with em"
    "where is the paper"
    "crease the paper with em"
    "where is the paper"
    "where is hamids tin"
    "weight the paper with hamid"
    "where is hamids tin"
    "where are the buttons"
    "guide the buttons with em"
    "where are the buttons"
    "close the paper with em"
    "where is the paper"
    "where is hamids tin"
    "where are the buttons"))

(setv walkthroughs
  {"scoop-end" (+ common scoop-route)
   "fold-end" (+ common fold-route)})

(setv optional-common
  (+ start-commands
     #("hear about the fold from nell")
     return-commands
     #("hear about the coat from em"
       "recall the shake with em"
       "hear about tin care from hamid"
       "hear about nell from em")))

(setv optional-walkthroughs
  {"scoop-end" (+ optional-common scoop-route)
   "fold-end" (+ optional-common fold-route)})
