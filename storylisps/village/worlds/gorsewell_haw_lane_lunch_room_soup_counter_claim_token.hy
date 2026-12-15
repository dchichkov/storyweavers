"The bell, the sheet, and Usha's soup."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      token (v.fact "haw-lane-lunch-room-soup-counter-claim-token")
      lunch (v.fact "haw-lane-lunch-room")
      counter (v.fact "haw-lane-lunch-room-soup-counter")
      street (v.fact "well-steps")
      usha (v.fact "usha-patel")
      meera (v.fact "meera-patel")
      lou (v.fact "lou-hart"))

(assert (and (= (token.attribute "base") "wood")
             (= (token.attribute "shape") "oval")))
(assert (and (= (token.one "owner") lunch.id)
             (= (token.one "kept-at") counter.id)))
(assert (and (token.allowed? "shift" usha.id)
             (token.allowed? "lend" usha.id)))
(assert (and (= (get usha.fields "pronouns") "she")
             (= (get meera.fields "pronouns") "she")
             (= (get lou.fields "pronouns") "they")))
(assert (and (= (street.attribute "access") "open")
             (= (counter.one "building") lunch.id)
             (= (get counter.fields "access") "public")))

(setv entry-room street.id
      anchor-facts #("haw-lane-lunch-room-soup-counter-claim-token"
                     "haw-lane-lunch-room" "haw-lane-lunch-room-soup-counter"
                     "well-steps" "usha-patel" "meera-patel" "lou-hart")
      shelf "bell-sheet-high-shelf"
      stand "bell-sheet-paper-stand"
      puddle "bell-sheet-puddle"
      ledge "bell-sheet-dry-ledge"
      tray "bell-sheet-serving-tray"
      sheet "bell-sheet-message"
      bowl "bell-sheet-soup-bowl")

(defn token-place [w]
  (at-item w token.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn soup-place [w]
  (at-item w bowl))

(defn bell-state [w]
  (cond
    (in "serve-soup" w.story)
      "The bell rang as the hot bowl reached the tray. Lou's message was still waiting."
    (in "settle-message" w.story)
      "The bell rang after Lou read the message. Usha's soup was still inside."
    (in "hear-bell" w.story)
      "The first bell has sounded. The next one is the time both errands were meant to be finished."
    True
      "The next bell has not sounded."))

(defn choice-state [w]
  (cond
    (in "choose-soup" w.story)
      "You chose to help Usha claim the soup first. Meera's message had to wait."
    (in "choose-message" w.story)
      "You chose to get Meera's message to Lou first. The soup had to wait."
    True
      "Neither errand has been chosen first."))

(defn catch-state [w]
  (cond
    (in "lift-sheet" w.story)
      "Your first catch missed. The sheet fell into the puddle, and you lifted it onto the dry ledge."
    (in "catch-sheet" w.story)
      "Your first catch missed, and the sheet fell into the puddle."
    True
      "The sheet is on the paper stand. You haven't tried to catch it."))

(defn message-state [w]
  (cond
    (in "settle-message" w.story)
      "Lou read Meera's change of time before the bell and left the sheet on the stand."
    (in "bring-message" w.story)
      "Lou has the sheet and has read the change of time before the bell."
    (in "late-message" w.story)
      "Lou received the sheet after the bell; they had waited past the time they meant to leave."
    (in "lift-sheet" w.story)
      "Meera's sheet has been lifted from the puddle. Lou hasn't read it yet."
    True
      "Meera's message hasn't reached Lou."))

(setv story-type
 (connected-story
  "Usha's Soup and Meera's Wet Sheet"
  street.id
  "A gust lifts Meera's sheet from a little stand outside the lunch room. It hangs for a moment above a puddle. ‘Catch it!’ she calls. Lou is waiting beside her, and Usha stands at the open door with a serving tray. From inside comes the smell of soup. Somewhere a clock is ready to strike."
  "Help with the sheet, then decide which errand can wait for the next bell."
  {"soup-end" #("hot-soup" "The soup is hot on the tray. Lou has the message, but the bell has already sounded.")
   "message-end" #("message-first" "Lou read the message before the bell. The soup waits inside, cooling beside its claim token.")}
  #((Beat "catch-sheet" "catch-sheet" meera.id
     "You reach for the sheet, but the gust turns it edge first. Your fingers close on air. The paper lands in the shallow puddle with a soft splash, and Meera makes a small, sharp sound. ‘I thought it would come this way,’ you say. ‘So did I,’ she answers, already bending to see which side is wet. The writing is still above the water."
     "The first catch missed; the sheet fell into the puddle."
     :reveal #(#(sheet puddle))
     :pattern "catch the sheet with ?thing")

    (Beat "lift-sheet" "lift-sheet" meera.id
     "Meera holds the wet corner between two fingers while you lift the other side. Together you lay the sheet on the dry ledge, writing up. A drop runs off the edge and hits your shoe. ‘Please don't rub it,’ she says. ‘The pencil is still there.’ Lou leans closer but waits for Meera to say what the sheet is for."
     "The visitor and Meera lifted the sheet onto the dry ledge."
     :after #("catch-sheet") :reveal #(#(sheet ledge))
     :pattern "lift the sheet with ?thing")

    (Beat "suggest-both" "suggest-both" usha.id
     "You suggest doing both errands at once: Usha can claim the soup while Lou reads the sheet. Usha shakes her head. ‘Lou needs to hear Meera's change of time, not guess at a wet page. And I need a hand with the hot bowl when I come out.’ Meera looks from one to the other. ‘I can help with the words,’ she says."
     "Usha didn't agree that the two errands could both be finished at once."
     :after #("lift-sheet")
     :pattern "suggest both errands to ?thing")

    (Beat "test-sheet" "test-sheet" meera.id
     "Meera touches a clear corner of the sheet. The paper bends, but the pencil stays put. She turns it just enough for you to see the line she wrote: the meeting at the pump is after lunch, not at noon. ‘Lou was going to leave at the bell,’ she says. ‘If they know in time, they can wait here instead of walking there early.’"
     "Meera showed that her change of meeting time could still be read."
     :after #("suggest-both")
     :pattern "test the wet sheet with ?thing")

    (Beat "hear-bell" "hear-bell" lou.id
     "A bell sounds from inside the lunch room. Lou counts it under their breath. ‘One more, and I meant to leave,’ they say. Usha tips her head toward the door. ‘That's when I wanted to have the soup out, too. It won't stay hot forever.’ Lou gives the ledge a quick look. ‘I'd rather know where I'm needed before I set off.’"
     "Lou and Usha identified the next bell as their shared time."
     :after #("test-sheet")
     :pattern "hear the first bell with ?thing")

    (Beat "compare-errands" "compare-errands" usha.id
     "Usha sets her tray on the small stand beside the door. ‘I can fetch the claim token and bring out the soup, if you'll receive the bowl. Or give Lou the sheet first, and I'll leave the soup inside until you've done that.’ Meera puts a finger beside the dry writing. Lou watches the door, then the sheet. Neither has moved toward an errand yet."
     "Usha offered the visitor a choice of which errand to do first."
     :after #("hear-bell") :reveal #(#(tray street.id))
     :pattern "weigh the errands with ?thing")

    (Beat "choose-soup" "choose-soup" usha.id
     "‘Soup first,’ you say. Usha nods, though Lou looks toward the wet sheet. ‘Then I can get the bowl out while it's hot,’ she says. Meera keeps the paper flat on the ledge and tells Lou, ‘I'll bring you the words as soon as we can.’ The token is still on its high shelf; choosing hasn't brought it outside."
     "The visitor chose soup first; the token remained on its shelf."
     :after #("compare-errands") :group "first-errand"
     :pattern "choose the soup with ?thing")

    (Beat "shift-token" "shift-token" usha.id
     "Usha goes inside and reaches up for the small red wooden token. At the soup counter she uses it to claim the bowl, then brings both back to the door. She sets the token on the tray and holds the bowl for you. ‘The edge is hot,’ she says, with a quick smile. The token hasn't been lent to you; Usha moved it herself."
     "Usha shifted the token and claimed the bowl."
     :after #("choose-soup")
     :reveal #(#(token.id tray) #(bowl usha.id))
     :pattern "ask ?thing to claim the soup")

    (Beat "serve-soup" "serve-soup" usha.id
     "Usha passes the bowl to you, and you set it beside the red token on the tray. Steam rises across your hand, and the smell of soup reaches Meera. Then the bell sounds again. Lou lifts their head. ‘That was when I meant to leave,’ they say. The sheet is still on the ledge, and its message hasn't reached them."
     "The visitor set the hot bowl on the tray as the bell sounded."
     :after #("shift-token") :reveal #(#(bowl tray))
     :pattern "set the soup beside ?thing")

    (Beat "late-message" "late-message" lou.id
     "You bring the sheet from the ledge and give it to Lou. Meera points to the pencil line. ‘After lunch, not noon.’ Lou reads it, then lets out a breath. ‘I'd have walked all the way there. I waited for this, but I've missed the time I meant to leave for my other errand.’ They fold the wet corner away from the writing."
     "Lou received the change of time after the bell."
     :after #("serve-soup") :reveal #(#(sheet lou.id))
     :pattern "bring the late sheet to ?thing")

    (Beat "soup-end" "soup-end" meera.id
     "Meera looks at the bowl, then at Lou's folded sheet. ‘The words stayed on, anyway,’ she says. Lou smiles at her. ‘And I didn't walk to the pump for the wrong time. I'll have to hurry on my other errand, though.’ Usha touches the tray beside the bowl. The red token and the soup with steam rising from it remain where you set them."
     "The soup was served hot; Lou got the message after the bell."
     :after #("late-message")
     :pattern "finish the soup errand with ?thing")

    (Beat "choose-message" "choose-message" lou.id
     "‘The message first,’ you say. Lou turns toward Meera, ready to listen. Usha looks at the lunch room door, then leaves the tray where it is. ‘All right. The soup can stay inside until Lou knows,’ she says. Meera keeps a hand beside the sheet. The choice hasn't moved the paper, and the token is still on the high shelf."
     "The visitor chose the message first; the sheet stayed on the ledge."
     :after #("compare-errands") :group "first-errand"
     :pattern "choose the message with ?thing")

    (Beat "bring-message" "bring-message" lou.id
     "You lift the sheet from the ledge and give it to Lou, keeping your fingers away from the damp writing. Meera points to the line. ‘After lunch, not noon.’ Lou reads it twice. ‘Then I don't need to walk to the pump yet. Thank you for getting that to me.’ The next bell hasn't sounded, and Usha is still outside."
     "Lou received and read Meera's message before the bell."
     :after #("choose-message") :reveal #(#(sheet lou.id))
     :pattern "bring the message to ?thing")

    (Beat "settle-message" "settle-message" lou.id
     "Lou lays the sheet flat on the paper stand, with its wet corner clear of the edge. ‘I'll leave it open to dry while I go on my other errand,’ they say. The bell sounds as they lift their hand. Usha looks through the door. ‘There's my time gone. The soup is still inside, and it will be cooling now.’"
     "Lou set the message on the stand; the bell sounded before the soup came out."
     :after #("bring-message") :reveal #(#(sheet stand))
     :pattern "settle the message with ?thing")

    (Beat "park-soup" "park-soup" usha.id
     "Usha goes inside and sets the bowl down at the soup counter. She returns without the token. ‘It's still on its shelf,’ she says. ‘I can claim the soup later, but I wanted to bring it out hot.’ Meera looks toward the door. ‘I'll wait for it,’ she says. The empty tray is outside, and the bowl is cooling inside."
     "Usha left the bowl at the counter; the token stayed on its shelf."
     :after #("settle-message") :reveal #(#(bowl counter.id))
     :pattern "ask ?thing to set the soup aside")

    (Beat "message-end" "message-end" meera.id
     "Meera smooths the air above the sheet without touching the pencil. ‘Lou knows the new time, and the writing can dry here,’ she says. Lou is already turning toward their other errand. Usha lifts the empty tray a little, then sets it back. ‘We'll have our soup later,’ she says. Through the door comes its faint, warm smell."
     "Lou learned the new time before the bell; the soup remained inside."
     :after #("park-soup")
     :pattern "finish the message errand with ?thing")

    (Beat "wind-memory" "wind-memory" meera.id
     "‘I saw the corner lift before the whole sheet went,’ Meera says. She holds her hands apart to show you how it turned. ‘I thought it would go straight up. You reached where I was looking, but it went sideways instead.’ She gives a little laugh. ‘Next time I'll keep my hand on the stand while I'm writing outside.’"
     "Meera described the movement of the sheet before the missed catch."
     :after #("catch-sheet")
     :pattern "ask ?thing about the gust")

    (Beat "writing-detail" "writing-detail" meera.id
     "Meera says she wrote the change of time in pencil because she wanted Lou to have the exact words. ‘After lunch is a long time to wait if you think you have to be there at noon,’ she says. ‘I made the line big enough to read quickly.’ She shows you the space between her hands. ‘About this big, anyway.’"
     "Meera explained why she wrote the change of time."
     :after #("test-sheet")
     :pattern "ask ?thing about the writing")

    (Beat "lou-plan" "lou-plan" lou.id
     "Lou points along Well Steps. ‘I have another errand after this. I meant to leave at the bell so I wouldn't have to hurry.’ They tuck one hand into a pocket. ‘If the meeting is after lunch, I can do that errand first. If it's at noon, I need to go to the pump. I don't like making someone wait while I guess.’"
     "Lou explained the two possible plans for their walk."
     :after #("hear-bell")
     :pattern "ask ?thing about the walk")

    (Beat "token-detail" "token-detail" usha.id
     "‘It's a little red oval, plain on both sides,’ Usha says. ‘It belongs to the lunch room. I keep it on the high shelf at the soup counter, and I can shift it when it's needed for a claim.’ She rubs a finger across her palm. ‘It's light wood, not a coin. It doesn't make much of a sound at all.’"
     "Usha described the lunch room's wooden claim token."
     :after #("compare-errands")
     :pattern "ask ?thing about the red token")

    (Beat "soup-detail" "soup-detail" usha.id
     "‘I wanted Meera to have the soup while it was hot,’ Usha says. ‘She likes to hold the warm bowl for a moment before she eats.’ Meera grins. ‘And I like to smell it first.’ Usha smiles back. ‘That's the part I can help with. I can't make the bell wait just because it smells good.’"
     "Usha explained why the warmth of the soup mattered."
     :after #("compare-errands")
     :pattern "ask ?thing why the soup matters")

    (Beat "lou-request" "lou-request" lou.id
     "‘I asked Meera to tell me if the time changed,’ Lou says. ‘A small change on a page can make a long walk different.’ They look at Meera and give her a quick smile. ‘She writes clearly. I just wanted the words themselves, rather than trying to read them from across the street or asking someone to guess.’"
     "Lou explained the request they had made to Meera."
     :after #("test-sheet")
     :pattern "ask ?thing about the request"))
  :rooms [street.id lunch.id counter.id]
  :cast {usha.id street.id meera.id street.id lou.id street.id}
  :props {token.id shelf
          shelf counter.id
          stand street.id
          puddle street.id
          ledge street.id
          tray None
          sheet stand
          bowl None}
  :local {shelf (Entity "feature" "the high shelf" #("high shelf" "shelf")
                       "A high shelf at the soup counter.")
          stand (Entity "feature" "the paper stand" #("paper stand" "stand")
                       "A small stand beside the lunch room door.")
          puddle (Entity "feature" "the shallow puddle" #("puddle")
                        "A shallow patch of water beside the stand.")
          ledge (Entity "feature" "the dry ledge" #("ledge")
                       "A dry, flat ledge beside the door.")
          tray (Entity "feature" "the serving tray" #("serving tray" "tray")
                      "A tray with room for a bowl and a small token.")
          sheet (Entity "feature" "Meera's sheet" #("sheet" "message")
                       "A sheet with a pencil message in Meera's writing.")
          bowl (Entity "feature" "the soup bowl" #("soup bowl" "bowl" "soup")
                      "A bowl of soup for Meera.")}
  :fixtures [token.id shelf stand puddle ledge tray sheet bowl]
  :open-holders {shelf "on" stand "on" puddle "in" ledge "on" tray "on"}
  :aliases {usha.id #("usha") meera.id #("meera") lou.id #("lou")
            token.id #("token" "claim token")}
  :answers {"where is the token" token-place
            "where is the sheet" sheet-place
            "where is the soup" soup-place
            "what did the bell mean" bell-state
            "which errand comes first" choice-state
            "what happened to the sheet" catch-state
            "has lou read the message" message-state}
  :village v))

(setv common
 #("catch the sheet with meera"
   "lift the sheet with meera"
   "suggest both errands to usha"
   "test the wet sheet with meera"
   "hear the first bell with lou"
   "weigh the errands with usha")
 soup-route
 #("choose the soup with usha"
   "ask usha to claim the soup"
   "set the soup beside usha"
   "bring the late sheet to lou"
   "finish the soup errand with meera")
 message-route
 #("choose the message with lou"
   "bring the message to lou"
   "settle the message with lou"
   "ask usha to set the soup aside"
   "finish the message errand with meera")
 extra
 #("ask meera about the gust"
   "ask meera about the writing"
   "ask lou about the walk"
   "ask usha about the red token"
   "ask usha why the soup matters"
   "ask lou about the request"))

(setv walkthroughs
 {"soup-end" (+ common soup-route)
  "message-end" (+ common message-route)})

(setv optional-walkthroughs
 {"soup-end" (+ common extra soup-route)
  "message-end" (+ common extra message-route)})
