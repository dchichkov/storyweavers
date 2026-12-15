"Three Reeds Before the Bend"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      shop (village.fact "northmere-barber-shop") chair (village.fact "northmere-barber-shop-waiting-chair")
      marker (village.fact "northmere-barber-shop-waiting-chair-location-marker") peg (village.fact "northmere-barber-shop-coat-peg")
      tag (village.fact "northmere-barber-shop-coat-peg-location-marker") aled (village.one shop.id "stewards")
      luka (village.fact "luka-pond") irma (village.fact "irma-pond") lane (village.one shop.id "street")
      mirror (village.fact "mirror-turn"))
(assert (= "public" (get shop.fields "access") (get chair.fields "access") (get peg.fields "access")))
(assert (= shop.id (chair.one "building") (peg.one "building") (marker.one "owner") (tag.one "owner")))
(assert (= (get (village.initial-placement marker.id) 0) chair.id))
(assert (= (get (village.initial-placement tag.id) 0) peg.id))
(assert (shop.allowed? "manage" aled.id))
(assert (marker.allowed? "shift" aled.id))
(assert (tag.allowed? "shift" aled.id))
(assert (= aled.id (luka.one "parent")))
(assert (in mirror.id (lane.targets "joins")))
(defn street-answer [w]
  (if (in "try-outside" w.story)
    "Irma heard the clue once the cart had passed; Luka will wait for quiet before reading it tomorrow."
    "The street reading has not been tested."))
(defn reading-answer [w]
  (cond (in "written-cue" w.story) "Luka left a written three-reeds cue with the pictures for future readers." (in "spoken-check" w.story) "Luka wrote PAUSE AND ASK in his copy; the pictures remain unmarked." (in "test-reeds" w.story) "Irma used the three reeds to choose the intended picture, and asked for time to count." (in "first-reading" w.story) "The first words fit both pictures, so the listener chose a different bend." True "Luka has not rehearsed the reading yet."))
(defn clue-answer [w]
  (cond (in "compare-pictures" w.story) "The intended picture has three reeds; the other has a single tree." True "The pictures have not yet been compared."))
(defn chair-answer [w]
  (cond (in "check-chair" w.story) "Aled kept the waiting chair free and put the drawings on the counter." True "The waiting chair is available for a person."))
(defn pause-answer [w]
  (cond (in "try-pause" w.story) "Luka will wait for the listener to finish looking instead of counting a fixed three." (in "test-reeds" w.story) "Irma asked for enough time to count the reeds." True "The listener has not yet tried the revised reading."))

(setv story-type
 (connected-story "Three Reeds Before the Bend" shop.id
 "At Northmere Barber Shop, Luka has brought a short boat story and two pictures. Tomorrow he wants to read it to Irma and let her choose the right picture. Aled is looking after the public shop. Luka asks you to listen first, while there is still time to change the story if something goes wrong."
 "Rehearse the reading, find what caused the mistake, and prepare for tomorrow."
 {"written-cue" #("written-cue" "A written clue stays with the story for later readers.") "spoken-check" #("spoken-check" "A note in Luka’s copy asks each reader to pause and invite a response.")}
 #(
  (Beat "heard-luka" "heard-luka" luka.id
   "Luka has made a short reading about a boat that comes home through two turns. ‘I'm going to read it for Irma tomorrow,’ he says. ‘When I say turn, she is supposed to point to the right picture.’ He lays out his two drawings. Both show a boat beside a bend, one from each side. You ask him to try it with you before Irma arrives. Luka agrees, but asks you not to tell him which picture you think he means until the end."
   "Luka wants a listener to follow a boat story using two similar drawings." :pattern "ask ?thing about the reading")
  (Beat "first-reading" "first-reading" luka.id
   "Luka reads, ‘The boat came round the bend and went home.’ You point to the left drawing. He stops. ‘I meant the other one. I thought you could tell because the boat is on that side.’ You show him that the boat points the same way in both pictures. Luka looks at the pages again. ‘Then I told you where it ended, not which bend it took.’ He does not want to blame the listener for a choice his words did not distinguish."
   "The first reading sent the listener to the wrong bend because both pictures fit the words." :pattern "try the reading with ?thing" :after #("heard-luka"))
  (Beat "heard-aled" "heard-aled" aled.id
   "Aled comes over from the barber shop's counter. ‘You caught a useful mistake before tomorrow,’ he says. He is looking after the shop and asks you to keep the waiting chair free if someone needs it. The chair marker remains where it belongs. He suggests trying the words with someone who has not seen the drawings yet. ‘If we tell Irma the answer first, we won't learn whether the words can guide her.’ Luka agrees to invite her without pointing at either picture."
   "Aled protects the waiting chair and suggests a fresh listener who has not been told the answer." :pattern "ask ?thing about the mistake" :after #("first-reading"))
  (Beat "heard-irma" "heard-irma" irma.id
   "Irma comes to the shop and listens to Luka's problem. ‘I'd like to choose for myself,’ she says. ‘If you show me the answer while you read, I can follow your hand instead of your story.’ Luka asks whether she would rather have a written clue or say back what she heard. ‘Either would help. I want to know when I'm supposed to choose, and I want you to wait for me.’ You agree to test the pictures before deciding how the final reading will work."
   "Irma wants time to choose without being shown the answer; either a clue or a spoken check could help." :pattern "ask ?thing how she wants to listen" :after #("heard-aled"))
  (Beat "compare-pictures" "compare-pictures" luka.id
   "Luka lays the drawings flat and covers the boat with his hand. One bend has three short lines on the bank; the other has a single tree. He had remembered drawing the lines but had never named them in the reading. Irma looks away while you and Luka identify the intended picture. ‘The three lines show the reeds,’ Luka says. He changes the sentence to ‘the boat passed three reeds before the bend.’ The story now gives a listener a detail that distinguishes the two drawings."
   "Luka found three reeds in the intended picture and added them before the bend in his sentence." :pattern "compare the pictures with ?thing" :after #("heard-irma"))
  (Beat "test-reeds" "test-reeds" irma.id
   "Irma turns back. Luka reads the new sentence without pointing: ‘The boat passed three reeds before the bend.’ She counts the short lines on each picture and chooses the one with three. ‘I needed time to count,’ she says. Luka puts a finger after the word reeds in his own copy. He will pause there. They have repaired the mistake, but still need a way for tomorrow's listener to know when and how to make a choice."
   "Irma chose the intended picture using the three reeds and asked Luka to pause." :pattern "test the new words with ?thing" :after #("compare-pictures"))
  (Beat "heard-options" "heard-options" aled.id
   "Aled listens to both of them. Luka could write ‘three reeds’ on a small cue beside the pictures, leaving Irma free to check it at her own pace. Or he could keep the pictures unmarked, pause after the clue, and invite her to say back what she heard before pointing. Irma says the written cue would remain for the next reader; the spoken check would let her practice telling Luka what made the choice clear. Luka says either is a better plan than pointing at the answer himself."
   "Aled offered a lasting written cue or a spoken check during each reading." :pattern "discuss the final reading with ?thing" :after #("test-reeds"))
  (Beat "show-reading-place" "show-reading-place" irma.id
   "Irma says the reading tomorrow will begin outside on Northmere Lane before anyone comes in for a haircut. ‘I want to see whether your quiet voice reaches me there,’ she tells Luka. Aled agrees to watch the shop while you go to the street. Irma walks outside; the drawings and the shop's markers stay where they are. Luka stays by the door until you call him, so you can first see what a listener can hear from the place where she will wait."
   "Irma went outside to test the listening place while Aled watched the shop." :pattern "ask ?thing to show the reading place" :after #("heard-options") :reveal #(#(irma.id lane.id)))
  (Beat "try-outside" "try-outside" irma.id
   "On the pavement Irma asks Luka to read the new sentence from the doorway. He says ‘three reeds’ while a cart passes and she catches only the word bend. He waits for the cart to go and reads it again. This time she hears the clue. ‘Don't shout over the cart,’ she says. ‘Wait for the quiet space, and then let me look.’ Luka promises to add WAIT FOR QUIET to the note for tomorrow. Irma goes back inside to make the final choice, and you can follow her."
   "Irma tested the street reading; Luka will wait for street noise to pass before giving the clue." :pattern "test the street reading with ?thing" :after #("show-reading-place") :reveal #(#(irma.id shop.id)))
  (Beat "written-cue" "written-cue" luka.id
   "Luka writes THREE REEDS beside the pair of pictures, with an arrow to neither one. He reads the revised sentence and waits. Irma checks the cue, counts the lines, and points to the right picture. ‘You gave me a question, not the answer,’ she says. Aled sets the cue with the story for tomorrow. It will help another listener as well, but Luka must remember to leave enough time to count rather than treating the card as a signal to hurry."
   "Luka left a written three-reeds cue with the story for future readers." :pattern "write the cue with ?thing" :after #("heard-options") :group "reading")
  (Beat "spoken-check" "spoken-check" irma.id
   "Luka reads the revised sentence, pauses, and asks Irma what she heard before she points. ‘Three reeds, then the bend,’ she replies. She counts the lines and chooses the intended picture. Luka makes a note in his own copy: PAUSE AND ASK. Tomorrow he will use the same invitation rather than pointing at the answer. The pictures remain unmarked, but the check depends on the reader remembering to offer it each time."
   "Luka noted the pause and spoken check in his copy; the pictures remain unmarked." :pattern "practice the spoken check with ?thing" :after #("heard-options") :group "reading")
  (Beat "ask-boat" "ask-boat" luka.id
   "You ask why Luka chose a boat for the story. He says he used to draw the bow first and could never decide where the boat had come from. ‘Now I start with the water behind it. That tells me which way it is going.’ He turns both drawings toward you. The boats point in the same direction, so that detail cannot tell the pictures apart. His reason for drawing them that way has become a useful warning for the reading."
   "Luka explained why both boats point the same way, so direction cannot distinguish the pictures." :pattern "ask ?thing about the boat" :after #("heard-luka"))
  (Beat "check-chair" "check-chair" aled.id
   "You ask Aled if the waiting chair can hold the drawings. He shakes his head. ‘Someone coming in may need the seat. The pictures can go on the counter, and the chair can stay ready for a person.’ He points to the location marker rather than shifting it. You move the drawings yourself to a clear patch of counter. Irma tries the view from beside it and can still see both pictures without covering either one."
   "Aled kept the public waiting chair free and the marker in its usual place." :pattern "ask ?thing about the chair" :after #("heard-aled"))
  (Beat "ask-guess" "ask-guess" irma.id
   "You ask Irma how it felt to choose the wrong picture in the practice. ‘I wasn't wrong to choose it,’ she says. ‘It matched the words I was given. I would rather Luka tell me what he meant than pretend I should have known.’ Luka says he was worried she would think his story was bad. ‘I think you found a way to make it clearer,’ Irma replies. He turns back to the drawings and looks at their banks instead of crossing out the story."
   "Irma explained that the first choice matched the unclear words; Luka kept working on the story." :pattern "ask ?thing about guessing" :after #("heard-irma"))
  (Beat "try-pause" "try-pause" luka.id
   "You count quietly after Luka says ‘three reeds.’ At one, Irma has found the bank. At two, she starts to count. At three, she is ready to point. Luka had begun the next sentence before two on his first try. He reads it again and waits until Irma looks up. ‘I don't need exactly three every time,’ she says. ‘I need you to let me finish looking.’ Luka changes his note from COUNT THREE to WAIT FOR THE LISTENER."
   "Luka learned to watch for the listener rather than forcing a fixed count." :pattern "practice the pause with ?thing" :after #("test-reeds"))
  (Beat "ask-next" "ask-next" aled.id
   "Aled asks who will use the story after tomorrow. Luka says he wants to leave it at the shop for the next child who waits for a haircut. Aled agrees if the pictures stay together and the chair remains free. ‘A written cue could travel with the pages. Your spoken check can be written in your copy for whoever reads it,’ he says. Both plans can outlast today, but they leave different things for the next person to do."
   "Aled agreed to keep the story together for another child after tomorrow." :pattern "ask ?thing about the next reader" :after #("heard-options"))
  (Beat "ask-three" "ask-three" irma.id
   "Irma covers one reed with her finger and asks whether two lines would still be enough. Luka considers the tree on the other bank. ‘Two would still be more than one, but the words say three. I should draw them clearly enough to count.’ He spaces the three lines farther apart on a practice scrap, not on either original picture. Irma can count them without moving her finger over the paper. He makes a note to leave that much space on future drawings."
   "Irma and Luka practiced spacing the three reeds clearly on a scrap." :pattern "ask ?thing to check the reeds" :after #("test-reeds"))
  (Beat "read-back" "read-back" luka.id
   "You ask Luka to read his changed sentence without showing the pictures. He says, ‘The boat passed three reeds before the bend.’ You repeat it, then ask what happens after the bend. Luka points to the next sentence, which says the boat comes home. ‘The reeds tell you which bend. Home tells you where the story ends,’ he says. He keeps both sentences in that order so the clue comes before the choice and the ending does not accidentally give away the picture."
   "Luka kept the reeds before the bend and the homeward ending after the choice." :pattern "read the new order with ?thing" :after #("test-reeds")))
 :rooms [shop.id chair.id peg.id lane.id mirror.id]
 :cast {aled.id shop.id luka.id shop.id irma.id shop.id}
 :props {marker.id None tag.id None}
 :local {}
 :fixtures [marker.id tag.id]
 :aliases {aled.id #("aled") luka.id #("luka") irma.id #("irma") chair.id #("waiting chair" "chair")}
 :answers {"what happened outside" street-answer "reading" reading-answer "clue" clue-answer "chair" chair-answer "pause" pause-answer}
 :village village))
(setv entry-room shop.id anchor-facts #("northmere-barber-shop-waiting-chair-location-marker" "northmere-barber-shop" "northmere-barber-shop-waiting-chair" "northmere-barber-shop-coat-peg" "northmere-barber-shop-coat-peg-location-marker" "aled-pond" "luka-pond" "irma-pond" "northmere-lane")
 walkthroughs {"written-cue" #("ask luka about the reading" "try the reading with luka" "ask aled about the mistake" "ask irma how she wants to listen" "compare the pictures with luka" "test the new words with irma" "discuss the final reading with aled" "write the cue with luka") "spoken-check" #("ask luka about the reading" "try the reading with luka" "ask aled about the mistake" "ask irma how she wants to listen" "compare the pictures with luka" "test the new words with irma" "discuss the final reading with aled" "practice the spoken check with irma")})
(setv optional-walkthroughs {"spoken-check" #("ask luka about the reading" "ask luka about the boat" "try the reading with luka" "ask aled about the mistake" "ask aled about the chair" "ask irma how she wants to listen" "ask irma about guessing" "compare the pictures with luka" "test the new words with irma" "practice the pause with luka" "ask irma to check the reeds" "read the new order with luka" "discuss the final reading with aled" "ask aled about the next reader" "ask irma to show the reading place" "go to northmere lane" "test the street reading with irma" "go to northmere barber shop" "practice the spoken check with irma")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
