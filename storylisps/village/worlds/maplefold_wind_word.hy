"A wind screen changes how a short request can be heard."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) screen (village.fact "elm-turn-shelter-wind-screen") marker (village.fact "elm-turn-shelter-wind-screen-location-marker") shelter (village.fact "elm-turn-shelter") street (village.one shelter.id "street") lise (village.fact "lise-clay") erin (village.fact "erin-muir") sami (village.fact "sami-park") blue "wind-blue-bag" red "wind-red-bag" note "wind-request-note")
(assert (= (screen.one "building") shelter.id))
(assert (= (get screen.fields "access") "public"))
(assert (in lise.id (shelter.targets "stewards")))
(assert (= (marker.one "kept-at") screen.id))
(assert (marker.allowed? "shift" lise.id))
(assert (in erin.id (sami.targets "neighbor")))
(setv entry-room street.id anchor-facts #("elm-turn-shelter-wind-screen" "elm-turn-shelter-wind-screen-location-marker" "elm-turn-shelter" "elm-turn" "lise-clay" "erin-muir" "sami-park"))
(defn result [w] (cond (in "listen-end" w.story) "Behind the wind screen, Sami heard Erin ask for the blue bag and brought that bag; the red bag stayed." (in "read-end" w.story) "Sami read Erin's note asking for the blue bag and brought it; the red bag stayed." True "Sami has not yet completed Erin's request."))
(defn first-hearing [w] (if (in "heard-part" w.story) "Sami heard that Erin wanted a bag but missed its color. He did not guess which bag she meant." "Sami has not yet described what he heard."))
(setv story-type
 (connected-story "The Word in the Wind" street.id
  "Erin has a blue bag and a red bag near Elm Turn Shelter. She asks Sami to bring one, but a gust covers the color word. Sami hears ‘bring the bag’ and does not want to guess. Lise points out the public shelter's Wind Screen. Erin can repeat the whole request behind it, or write the request on a separate note outside. Sami chooses how he wants to check before moving a bag."
  "Find out what Sami missed, choose how to check the request, and bring the correct bag."
  {"listen-end" #("heard-behind-screen" "Sami heard the request behind the screen.") "read-end" #("read-the-request" "Sami read the written request outside.")}
  #((Beat "heard" "ask-request" erin.id
      "Erin says, ‘I asked Sami to bring the blue bag, but the wind rose while I said the color. I don't know what he heard.’ Lise says the Wind Screen is inside the public shelter and can give them a quieter place to try. Erin also has paper if Sami would rather read the request."
      "Erin offered a spoken repeat or a written request." :reveal #(#(blue street.id) #(red street.id)) :pattern "ask ?thing about the request")
    (Beat "heard-part" "ask-hearing" sami.id
      "Sami says, ‘I heard “bring the bag,” but not which color. I could see two bags, so I stopped instead of guessing.’ Erin thanks him for asking. Lise offers to show them the screen; no one needs to move the shelter's location marker to use the public place."
      "Sami heard the request but missed the color." :after #("heard") :pattern "ask ?thing what he heard")
    (Beat "hear-choice" "ask-choice" lise.id
      "Lise says behind the screen Erin can repeat the whole request while they stand together, but they will need to walk into the shelter. Outside, Erin can write it for Sami to read, but that uses a piece of paper. Sami says both are useful and asks to choose rather than have someone guess for him."
      "Sami can hear a repeat behind the screen or read a note outside." :after #("heard-part") :pattern "ask ?thing about the two ways")
    (Beat "detail-first" "detail-first" sami.id
      "Sami heard “bring the bag” and knows a bag was requested, but he did not hear the color. He saw both bags and stopped. Erin says that was useful: he can ask rather than move a bag on a guess. They have not yet checked the complete request together."
      "The group discussed first." :after #("hear-choice") :pattern "ask ?thing about the first words")
    (Beat "detail-gust" "detail-gust" erin.id
      "Erin says the wind rose while she spoke the color. She heard herself say blue but cannot assume Sami heard it. Lise asks her to repeat the whole request rather than just say a color without the rest of the request. Sami agrees that he wants to know both the action and the bag."
      "The group discussed gust." :after #("hear-choice") :pattern "ask ?thing about the gust")
    (Beat "detail-screen" "detail-screen" lise.id
      "Lise helps manage the public shelter and points to the Wind Screen inside. The group can go behind it for a quieter repeat and then return to the bags. She will not move the shelter marker, which identifies the place. The screen can help this conversation without promising silence in every place."
      "The group discussed screen." :after #("hear-choice") :pattern "ask ?thing about the wind screen")
    (Beat "detail-marker" "detail-marker" lise.id
      "The Wind Screen location marker belongs to the shelter and is kept at the screen. Lise may shift it for shelter work, but there is no need to move it for a conversation. Sami can use the public place without taking the marker. Erin says the request note is separate from that marker."
      "The group discussed marker." :after #("hear-choice") :pattern "ask ?thing about the marker")
    (Beat "detail-blue" "detail-blue" erin.id
      "Erin says the blue bag is the one she asked Sami to bring. She asks the group not to hand it over until Sami has checked the full sentence by the method he chooses. That way he can identify it himself rather than relying on someone silently moving his hand."
      "The group discussed blue." :after #("hear-choice") :pattern "ask ?thing about the blue bag")
    (Beat "detail-red" "detail-red" erin.id
      "Erin points to the red bag beside the blue one. It is not part of her request and should stay where it is. Sami says hearing only the word “bag” did not tell him which one to move. Lise agrees that asking for the missing word was better than guessing."
      "The group discussed red." :after #("hear-choice") :pattern "ask ?thing about the red bag")
    (Beat "detail-repeat" "detail-repeat" sami.id
      "Sami says he would like Erin to repeat the whole sentence, not only the color. Behind the screen he can listen and say the request back to her. Erin can confirm whether he heard it. This plan requires a walk into the shelter and back to the bags."
      "The group discussed repeat." :after #("hear-choice") :pattern "ask ?thing about hearing it again")
    (Beat "detail-write" "detail-write" sami.id
      "Sami says a written request would let him check the words outside without guessing from the wind. Erin can write the whole sentence on separate paper. He will read it back and point to the bag before picking it up. The plan uses a sheet of paper."
      "The group discussed write." :after #("hear-choice") :pattern "ask ?thing about reading a note")
    (Beat "detail-choice" "detail-choice" lise.id
      "Lise says the spoken repeat needs the group to move behind the screen and return. The written plan needs paper but lets them stay outside. Sami says he can use either and wants to choose. Erin agrees not to hand him a bag before he checks the request."
      "The group discussed choice." :after #("hear-choice") :pattern "ask ?thing what each plan needs")
    (Beat "detail-hear" "detail-hear" erin.id
      "Erin plans to say “Please bring the blue bag” again if Sami chooses the screen. She will listen while he repeats the words and confirm or correct what he heard. Hearing one sentence in one place will not prove the screen blocks every sound."
      "The group discussed hear." :after #("hear-choice") :pattern "ask ?thing what a clear repeat means")
    (Beat "detail-card" "detail-card" erin.id
      "Erin has a separate blank piece of paper for the written plan. It is not the shelter marker. She can write the action and color together and give it to Sami to read. If they use the spoken plan, this piece remains unused."
      "The group discussed card." :after #("hear-choice") :pattern "ask ?thing about the paper")
    (Beat "detail-return" "detail-return" lise.id
      "Lise says the bags are on Elm Turn outside the shelter. If the group goes behind the screen, they must come back out before Sami can bring one. Erin will confirm the blue bag after he points. The screen does not move the bags or complete the request by itself."
      "The group discussed return." :after #("hear-choice") :pattern "ask ?thing about returning to the bags")
    (Beat "detail-wind" "detail-wind" sami.id
      "Sami says the gust covered one word, not necessarily every word Erin said. He does not know whether another gust will happen. Behind the screen he can try hearing the full sentence again; on paper he can read it without relying on the same sound. Neither method needs him to pretend he heard the first color."
      "The group discussed wind." :after #("hear-choice") :pattern "ask ?thing about the wind")
    (Beat "detail-trust" "detail-trust" sami.id
      "Sami stopped because two different bags were present and he had missed the word that distinguished them. Erin says she prefers the question to getting the wrong bag. Lise asks which way he wants the missing word checked; Sami says he will choose after hearing both options."
      "The group discussed trust." :after #("hear-choice") :pattern "ask ?thing why he stopped")
    (Beat "detail-path" "detail-path" lise.id
      "Lise checks that the bags leave a clear path on Elm Turn. If they enter the shelter, the group can walk around the bags and leave them in place. Erin says Sami will bring only the requested blue bag after the check. The red bag remains for its own purpose."
      "The group discussed path." :after #("hear-choice") :pattern "ask ?thing about the path")
    (Beat "detail-outcome" "detail-outcome" erin.id
      "Erin asks Sami to point to the bag he understood before carrying it. He agrees, whether he hears or reads the request. Lise can then see that the red bag was not moved. A written or spoken check is useful only if it guides the actual handoff."
      "The group discussed outcome." :after #("hear-choice") :pattern "ask ?thing about checking afterward")
    (Beat "listen-choice" "choose-listen" sami.id
      "Sami chooses to hear Erin repeat the request behind the Wind Screen. Lise leads the group into the public shelter and leaves its location marker in place. The blue and red bags stay outside for the moment. They will walk back for the correct one after Sami checks the words."
      "The group chose to repeat the request behind the screen." :after #("hear-choice") :group "method" :reveal #(#(lise.id screen.id) #(erin.id screen.id) #(sami.id screen.id)) :pattern "choose the quiet repeat with ?thing")
    (Beat "listen-test" "hear-repeat" erin.id
      "Behind the screen, Erin says, ‘Please bring the blue bag.’ Sami repeats the whole request, including blue. Erin says yes. Lise asks whether they proved the screen stops every sound. Sami says no: he heard this sentence here at this moment. The group heads back to the bags."
      "Sami heard and repeated the request for the blue bag." :after #("listen-choice") :reveal #(#(lise.id street.id) #(erin.id street.id) #(sami.id street.id)) :pattern "hear the full request from ?thing")
    (Beat "listen-end" "finish-listen" sami.id
      "Back on Elm Turn, Sami points to the blue bag. Erin confirms it, and he brings it to her. The red bag stays where it was. Sami got the missing word by hearing the repeated sentence behind the screen; the group used no paper, but walked inside and back."
      "Sami brought the blue bag after hearing the repeat." :after #("listen-test") :reveal #(#(blue erin.id)) :pattern "bring the heard bag with ?thing")
    (Beat "read-choice" "choose-read" sami.id
      "Sami chooses to read. Erin writes ‘Please bring the blue bag’ on a separate piece of paper and gives it to him outside. The bags stay where they are until he checks. Lise says the Wind Screen remains available, but they do not need to go inside for this plan."
      "Erin wrote the full request for Sami outside." :after #("hear-choice") :group "method" :reveal #(#(note sami.id)) :pattern "choose the written request with ?thing")
    (Beat "read-test" "read-note" sami.id
      "Sami reads the note aloud: ‘Please bring the blue bag.’ Erin confirms those are her words. Lise asks whether he can point to the blue bag before picking it up; he does. The note answered the missing word for this request, while the group stayed outside."
      "Sami read and checked the blue-bag request." :after #("read-choice") :pattern "read the request with ?thing")
    (Beat "read-end" "finish-read" sami.id
      "Sami brings the blue bag to Erin. The red bag stays where it was. He keeps the separate request note, and Lise leaves the screen marker in place. The written route used paper but let the group check the missing word without walking inside."
      "Sami brought the blue bag after reading the request." :after #("read-test") :reveal #(#(blue erin.id)) :pattern "bring the written bag with ?thing"))
  :rooms [street.id shelter.id screen.id] :cast {lise.id street.id erin.id street.id sami.id street.id}
  :props {marker.id screen.id blue None red None note None}
  :local {blue (Entity "item" "the blue bag" #("blue bag") "A blue bag Erin wants Sami to bring.") red (Entity "item" "the red bag" #("red bag") "A red bag that is not part of Erin's request.") note (Entity "item" "the written bag request" #("request note" "note") "A separate note: Please bring the blue bag.")}
  :fixtures [marker.id blue red note] :aliases {lise.id #("lise") erin.id #("erin") sami.id #("sami")}
  :answers {"how did sami check the request" result "what did sami hear first" first-hearing "where is the blue bag" (fn [w] (at-item w blue)) "where is the red bag" (fn [w] (at-item w red)) "where is the written request" (fn [w] (at-item w note))} :village village))
(defclass WindWord [story-type]
 (defn description [self item]
  (if (= item blue)
   (if (or (in "listen-end" self.story) (in "read-end" self.story)) "The blue bag has been brought to Erin after Sami checked her request." "The blue bag is waiting beside the red bag for Sami to check the request.")
   (.description (super) item))))
(setv story-type WindWord)
(setv walkthroughs {"listen-end" #("ask erin about the request" "ask sami what he heard" "ask lise about the two ways" "choose the quiet repeat with sami" "go to elm turn shelter" "go to wind screen" "hear the full request from erin" "go to elm turn shelter" "go to elm turn" "bring the heard bag with sami") "read-end" #("ask erin about the request" "ask sami what he heard" "ask lise about the two ways" "choose the written request with sami" "read the request with sami" "bring the written bag with sami")})
(setv optional-walkthroughs {"read-end" #("ask erin about the request" "ask sami what he heard" "ask lise about the two ways" "ask sami about the first words" "ask erin about the gust" "ask lise about the wind screen" "ask lise about the marker" "ask erin about the blue bag" "ask erin about the red bag" "ask sami about hearing it again" "ask sami about reading a note" "ask lise what each plan needs" "ask erin what a clear repeat means" "ask erin about the paper" "ask lise about returning to the bags" "ask sami about the wind" "ask sami why he stopped" "ask lise about the path" "ask erin about checking afterward" "choose the written request with sami" "read the request with sami" "bring the written bag with sami")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
