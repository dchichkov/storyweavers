"Erin's Two Ways to Tell"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) erin (village.fact "erin-cole") mae (village.one erin.id "parent") home (village.one erin.id "home") rise (village.one home.id "street") iona (village.fact "iona-bell") page "erin-story-page" card "erin-story-order" )
(assert (= 7 (get erin.fields "age")))
(assert (= mae.id (erin.one "parent")))
(assert (= home.id (mae.one "home")))
(defn result-answer [w] (cond (in "finish-voice" w.story) "Erin told the story aloud; Mae held the order card and Iona kept the picture page." (in "finish-picture" w.story) "Erin showed the picture page and pointed through the story; Mae held the order card and Iona kept the page." True "Erin has not chosen how to tell the story."))
(defn order-answer [w] (if (in "practice-order" w.story) "Erin's story starts with a boat at the bank, crosses the water, and ends when it returns." "The group has not practiced the order."))
(defn help-answer [w] (if (in "agree-pause" w.story) "Erin can raise a hand to pause, and Mae will show the order card if Erin asks." "The group has not agreed how to pause."))
(setv story-type
 (connected-story "Erin's Two Ways to Tell" rise.id
 "On Kite Rise, Erin has made up a short story about a boat. She wants to share it with Iona but has not decided whether to tell it aloud or point to pictures. Mae can hold a separate order card, and Erin wants to choose how much help to ask for."
 "Practice the story and help Erin choose how to share it."
 {"finish-voice" #("finish-voice" "Erin tells the story aloud and chooses when to pause.") "finish-picture" #("finish-picture" "Erin points through the pictures and chooses when to pause.")}
 #((Beat "ask-erin" "ask-erin" erin.id
    "Erin holds a page with three small pictures. ‘First my boat waits at the bank. Then it goes over the water. Then it comes back,’ she says. She wants Iona to hear the story but is not sure whether she wants to speak all the words or point to the pictures. Mae asks Erin to try both before choosing."
    "Erin described a three-part boat story and two ways to share it." :pattern "ask ?thing about the story" :reveal #(#(page erin.id) #(card mae.id)))
   (Beat "ask-iona" "ask-iona" iona.id
    "Iona asks whether Erin wants questions during the story. Erin says she would like Iona to wait until the end, unless Erin asks for help. Iona agrees and looks at the page without taking it. Mae offers to hold an order card with the three parts, separate from Erin's pictures. The card is for a reminder, not a script Erin has to follow word for word."
    "Iona agreed to wait for questions; Mae offered a separate order card." :pattern "ask ?thing about listening" :after #("ask-erin"))
   (Beat "practice-order" "practice-order" erin.id
    "Erin points to the bank, the water, and the bank again. Mae points to the three boxes on the order card in the same sequence. Erin notices that the first and last pictures both show the bank, but the boat faces different ways. She turns the page toward Iona and explains which is the beginning and which is the return."
    "Erin practiced the bank, crossing, and return in order." :pattern "practice the order with ?thing" :after #("ask-iona"))
   (Beat "try-voice" "try-voice" erin.id
    "Erin tells the first two parts aloud. At the crossing she pauses and looks at Mae. Mae waits rather than supplying the next line. Erin asks to see the order card, points to the last box, and finishes the sentence herself. Iona says she heard the order and will still wait until the end to ask a question."
    "Erin tried telling aloud and asked Mae to show the order card at a pause." :pattern "try telling aloud with ?thing" :after #("practice-order"))
   (Beat "try-pictures" "try-pictures" erin.id
    "Erin holds the page so Iona can see and points from the first picture to the second. Iona follows the pointing finger. At the last picture Iona asks whether the boat is leaving again. Erin points to the direction it faces and says this is the return. The picture tells part of the story, and Erin can add a word when a listener needs one."
    "Erin tried pointing to pictures and explained the direction of the return." :pattern "try the pictures with ?thing" :after #("try-voice"))
   (Beat "compare" "compare" mae.id
    "Mae asks Erin what was different. Erin says speaking let her add a sound for the water, while pointing let Iona look at the page as the story went along. Iona says both were clear when Erin showed the return direction. Mae does not choose for Erin. She will hold the order card for either way."
    "Erin compared adding a water sound with showing the pictures." :pattern "compare the two ways with ?thing" :after #("try-pictures"))
   (Beat "agree-pause" "agree-pause" erin.id
    "Erin raises her hand to practice a pause. Mae waits and keeps the order card where Erin can ask for it. Iona waits too. When Erin lowers her hand, she decides whether to continue or ask a question. Everyone agrees that a pause does not end the story or give someone else the next line."
    "Erin chose a raised hand for a pause and can ask Mae for the card." :pattern "agree a pause with ?thing" :after #("compare"))
   (Beat "choose-voice" "choose-voice" erin.id
    "Erin chooses to tell the story aloud. She gives the picture page to Iona to look at after the telling and asks Mae to keep the order card ready. Iona agrees to listen without interrupting. Erin takes a moment before beginning; the group waits for her."
    "Erin chose to speak while Mae holds the order card." :pattern "choose telling aloud with ?thing" :after #("agree-pause") :group "plan" :reveal #(#(page iona.id)))
   (Beat "finish-voice" "finish-voice" erin.id
    "Erin tells how the boat leaves the bank, makes a soft water sound during the crossing, and comes back. She raises a hand once; Mae waits until Erin asks to see the card. Erin finds the last box and finishes. Iona then asks her question and keeps the picture page that Erin offered. Mae keeps the order card."
    "Erin told the story aloud, paused by choice, and offered Iona the picture page." :pattern "finish the spoken story with ?thing" :after #("choose-voice") :group "ending")
   (Beat "choose-picture" "choose-picture" erin.id
    "Erin chooses to show the pictures. She holds the page where Iona can see it and asks Mae to keep the order card ready. Iona agrees to follow Erin's pointing and wait for the end before asking another question. Erin can add words but need not describe every line on the page."
    "Erin chose to guide Iona through the pictures." :pattern "choose the pictures with ?thing" :after #("agree-pause") :group "plan")
   (Beat "finish-picture" "finish-picture" erin.id
    "Erin points to the bank, the crossing, and the boat facing home. She raises a hand once; Mae waits until Erin asks to see the order card. Erin points to the last picture and says ‘back.’ Iona waits for the end, asks her question, and accepts the picture page Erin offers. Mae keeps the order card."
    "Erin showed the pictures, paused by choice, and offered Iona the page." :pattern "finish the picture story with ?thing" :after #("choose-picture") :group "ending" :reveal #(#(page iona.id)))
   (Beat "ask-start" "ask-start" erin.id
    "Erin points to the boat at the first bank. Iona asks how she knows it is the beginning, since the last picture also has a bank. Erin shows the direction the boat faces: in the first picture it points toward the water. Iona repeats the observation and lets Erin keep the page. They have identified the start without changing the picture."
    "Erin showed how the first boat faces toward the water." :pattern "ask ?thing about the beginning" :after #("practice-order"))
   (Beat "ask-return" "ask-return" erin.id
    "Erin points to the last boat and turns her hand toward herself. ‘It comes back,’ she says. Mae asks whether it is a different boat. Erin says it is the same one on its return, and points to the matching mark she drew. The direction and mark together help Iona follow the story, though neither picture shows the whole trip by itself."
    "Erin used the matching mark and direction to show the returning boat." :pattern "ask ?thing about the return" :after #("practice-order"))
   (Beat "ask-water" "ask-water" erin.id
    "Erin makes a soft sound for the water and then tries a louder one. Iona says she could hear both from where she sits. Erin prefers the softer one because she wants Iona to hear the next words too. Mae reminds her that she may change her mind while telling the story. The sound is Erin's choice, not a required part of either version."
    "Erin tried two water sounds and preferred the softer one." :pattern "ask ?thing about the water sound" :after #("try-voice"))
   (Beat "ask-card" "ask-card" mae.id
    "Mae shows the order card to Erin. Its three boxes stand for the beginning, the crossing, and the return; they do not contain a full set of sentences. Erin points to the last box and supplies her own words. Mae agrees to hold the card where Erin can ask for it, and not to point at a box unless Erin wants help."
    "Mae will hold the order card and wait for Erin to ask for it." :pattern "ask ?thing about the order card" :after #("try-voice"))
   (Beat "ask-listener" "ask-listener" iona.id
    "Iona says she could hear Erin's water sound and follow the order when Erin spoke. She also says she first read the last picture as another departure until Erin showed the boat's direction. Erin thanks her for saying exactly where she was unsure. Iona asks if she may ask a question during the final telling; Erin prefers that she wait until the end."
    "Iona described what she heard and where the picture direction first confused her." :pattern "ask ?thing what was clear" :after #("try-pictures"))
   (Beat "ask-point" "ask-point" erin.id
    "Erin holds the page at two different angles. From the first, Iona can see the pictures but not where Erin points; from the second, both the page and her finger are visible. Iona tells her which angle worked. Erin can use that position if she chooses the picture telling, and can move the page again if Iona needs a different view."
    "Erin and Iona found a page position where the pictures and pointing finger were visible." :pattern "ask ?thing about showing the page" :after #("try-pictures"))
   (Beat "ask-question" "ask-question" iona.id
    "You ask Iona what she wants to know at the end. She says she would like to ask where the boat went after returning. Erin says she has not decided that part, and Iona agrees that ‘I don't know yet’ is an answer. They keep the question until the telling is finished, as Erin requested."
    "Iona will ask her question after the story and accepts that Erin may not have an answer yet." :pattern "ask ?thing about her question" :after #("compare"))
   (Beat "ask-words" "ask-words" erin.id
    "Erin says she sometimes wants a word while pointing at a picture. Mae asks whether that would turn it into the spoken version. Erin says no: she can point and add a word when she wants, or speak and use the pictures afterward. The choice tells Iona what to follow first, not a rule against mixing the two."
    "Erin can add words to the picture telling if she wants." :pattern "ask ?thing about adding words" :after #("compare"))
   (Beat "ask-help" "ask-help" mae.id
    "Mae describes how she will help: wait through a pause, show the card if Erin asks, and leave the next line to Erin. Iona asks if she should finish the sentence when she thinks she knows it. Erin says she would rather finish it herself. Mae and Iona agree to let the hand signal make room for that choice."
    "Mae and Iona will wait and let Erin decide whether to ask for help." :pattern "ask ?thing about helping" :after #("agree-pause"))
   (Beat "ask-stop" "ask-stop" erin.id
    "Erin practices raising her hand and then saying she wants to stop. Iona puts her question aside. Mae asks whether Erin wants the order card or a longer break; Erin says a break. The group waits. A pause may end with more story, a request for help, or stopping altogether, and Erin does not have to decide immediately."
    "Erin practiced asking for a break without having to finish the story." :pattern "ask ?thing about stopping" :after #("agree-pause"))
   (Beat "ask-space" "ask-space" mae.id
    "Mae moves the chair to the side of Kite Rise so Iona can sit without blocking the path. Erin stands where she can see both Iona and the page. They check that people can pass before continuing the practice. The group can speak or show pictures from this spot; neither plan needs them to fill the street."
    "Mae found a place to listen while leaving the path clear." :pattern "ask ?thing about the listening place" :after #("agree-pause"))
   (Beat "ask-ending" "ask-ending" erin.id
    "Erin points again to the final boat. Iona asks if returning to the bank means the story must always end there. Erin says it ends there today; she might add another trip later. Mae writes nothing on the picture page. The order card records today's three parts without claiming to control what Erin will tell next time."
    "Erin chose the return as today's ending and may change a later story." :pattern "ask ?thing about the ending" :after #("agree-pause"))
   (Beat "ask-choice" "ask-choice" erin.id
    "Erin names the options in her own words: tell it aloud with a water sound, or show Iona the pictures and point. Mae will hold the order card either way, and Iona will wait until the end to ask her question. Erin asks you to choose which one she should try first; she can still pause or stop while telling it."
    "Erin accepted either way and retained control of pauses and the story." :pattern "ask ?thing which way to tell" :after #("agree-pause"))
   (Beat "ask-page" "ask-page" erin.id
    "You ask to take the picture page before Erin tells the story. Erin says she wants it available while she decides. She can offer it to Iona afterward if she chooses, but the page is hers and the visitor should ask before taking it. Mae keeps the separate order card, so the two pieces of paper have different jobs."
    "Erin kept her picture page for the choice and Mae held the separate order card." :pattern "ask ?thing about the page" :after #("ask-erin")))
 :rooms [rise.id home.id] :cast {erin.id rise.id mae.id rise.id iona.id rise.id}
 :props {page None card None}
 :local {page (Entity "feature" "Erin's picture page" #("page" "pictures") "Three pictures show a boat at the bank, crossing, and returning.") card (Entity "feature" "the story order card" #("card") "Three boxes remind Erin of the order of her story.")}
 :fixtures [page card] :closed [home.id] :aliases {erin.id #("erin") mae.id #("mae") iona.id #("iona")}
 :answers {"how did erin tell the story" result-answer "what is the story order" order-answer "how can erin pause" help-answer} :village village))
(setv entry-room rise.id anchor-facts #("erin-cole" "mae-cole" "iona-bell" "birchfield-23-kite-rise" "kite-rise")
 walkthroughs {"finish-voice" #("ask erin about the story" "ask iona about listening" "practice the order with erin" "try telling aloud with erin" "try the pictures with erin" "compare the two ways with mae" "agree a pause with erin" "choose telling aloud with erin" "finish the spoken story with erin") "finish-picture" #("ask erin about the story" "ask iona about listening" "practice the order with erin" "try telling aloud with erin" "try the pictures with erin" "compare the two ways with mae" "agree a pause with erin" "choose the pictures with erin" "finish the picture story with erin")})
(setv optional-walkthroughs {"finish-voice" #("ask erin about the story" "ask erin about the page" "ask iona about listening" "practice the order with erin" "ask erin about the beginning" "ask erin about the return" "try telling aloud with erin" "ask erin about the water sound" "ask mae about the order card" "try the pictures with erin" "ask iona what was clear" "ask erin about showing the page" "compare the two ways with mae" "ask iona about her question" "ask erin about adding words" "agree a pause with erin" "ask mae about helping" "ask erin about stopping" "ask mae about the listening place" "ask erin about the ending" "ask erin which way to tell" "choose telling aloud with erin" "finish the spoken story with erin")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
