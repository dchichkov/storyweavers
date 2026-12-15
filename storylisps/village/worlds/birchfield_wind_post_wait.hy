"A Signal at the Wind Post"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) post (village.fact "kite-field-pavilion-wind-post") pavilion (village.one post.id "building") danny (village.one pavilion.id "stewards") oona (village.fact "oona-bell") rise (village.one pavilion.id "street") marker (village.fact "kite-field-pavilion-wind-post-location-marker") card "wind-post-waiting-card" bell "wind-post-hand-bell")
(assert (= "public" (get post.fields "access") (get pavilion.fields "access")))
(assert (= "inside" (get post.fields "setting")))
(assert (= post.id (get (village.initial-placement marker.id) 0)))
(assert (marker.allowed? "shift" danny.id))
(defn result-answer [w] (cond (in "finish-card" w.story) "Oona holds the card up at the Wind Post to show that the group is ready." (in "finish-bell" w.story) "Danny gives one bell sound from the Wind Post to show that the group is ready." True "The group has not settled on a ready signal."))
(defn space-answer [w] (if (in "check-space" w.story) "The group left the pavilion entrance and the path to the Wind Post clear." "Danny has not yet checked the waiting space."))
(defn proof-answer [w] (if (in "test-bell" w.story) "The card was visible from the chosen place and the bell was heard there; neither test covers the whole field." "The two signals have not both been tested."))
(setv story-type
 (connected-story "A Signal at the Wind Post" pavilion.id
 "At the Wind Post inside Kite Field Pavilion, Danny and Oona are getting a small group ready for a game. Some people will wait under cover and one person will stand by the entrance. They need a way to tell that person when the group is ready, without blocking the way through."
 "Try two ready signals and choose one for this group."
 {"finish-card" #("finish-card" "Oona shows the ready card from the Wind Post.") "finish-bell" #("finish-bell" "Danny gives the agreed bell sound from the Wind Post.")}
 #((Beat "ask-danny" "ask-danny" danny.id
    "Danny points to the Wind Post inside the pavilion. ‘This is where our group can gather while we wait for the game,’ he says. ‘Oona wants to let the person by the entrance know when we are ready. We can show a card or give a bell sound. Before we pick, let's find out whether either signal reaches that person and leaves a clear way through.’"
    "Danny offered a card or bell signal for the group waiting at the Wind Post." :pattern "ask ?thing about the waiting group")
   (Beat "ask-oona" "ask-oona" oona.id
    "Oona holds up a plain card and gives Danny a small hand bell. ‘I could lift this when everyone is ready,’ she says. ‘Or Dad could ring once. The person by the entrance should know what the signal means before we start.’ Danny agrees that a signal without an agreed meaning would just be a card or a sound. They will test both from the actual places first."
    "Oona proposed a raised card or one bell sound, with an agreed meaning." :pattern "ask ?thing about the signal" :after #("ask-danny") :reveal #(#(card pavilion.id) #(bell pavilion.id)))
   (Beat "check-space" "check-space" danny.id
    "Danny walks from the entrance to the Wind Post and asks Oona to stand beside it. He checks that the group can gather without filling the doorway or covering the path. The Wind Post is inside, under cover; its location marker belongs at the post, not out on the field. Danny leaves the marker where it was and points to the open space beside the path."
    "Danny found a waiting space beside the post and kept the entrance and path clear." :pattern "check the waiting space with ?thing" :after #("ask-oona"))
   (Beat "test-card" "test-card" oona.id
    "Oona stands beside the post and holds the card above her shoulder. Danny stands by the entrance and can see the card when he turns toward her. He looks away toward the field and misses it until he turns back. Oona lowers the card. A raised card can be seen from this place, but it needs the person at the entrance to look."
    "Danny saw the raised card from the entrance when facing Oona." :pattern "test the card with ?thing" :after #("check-space"))
   (Beat "test-bell" "test-bell" danny.id
    "Danny stands beside the post and gives the hand bell one short sound. Oona listens from the entrance and raises a hand when she hears it. Danny waits before making any other sound, so they can distinguish one signal from a string of rings. They have tested this place while the pavilion is quiet; the test does not show what a person farther away or in a crowd would hear."
    "Oona heard one bell sound at the entrance in the quiet pavilion." :pattern "test the bell with ?thing" :after #("test-card"))
   (Beat "compare-signals" "compare-signals" oona.id
    "Oona says the card is quiet, but the person at the entrance must look toward the post. Danny says the bell can be heard while that person looks toward the field, but another sound might hide it. Neither test proves that everyone can see or hear. They agree to tell the entrance person which signal they choose and to check again if the group changes places."
    "Oona and Danny compared the conditions for seeing the card and hearing the bell." :pattern "compare the signals with ?thing" :after #("test-bell"))
   (Beat "agree-meaning" "agree-meaning" danny.id
    "Danny asks Oona what the signal should mean. ‘Everyone here is ready to start, not that the field is empty,’ she says. Danny repeats it and asks the person at the entrance to look back or listen for the chosen sign. If someone is not ready, Oona will tell Danny instead of giving the signal early. The group is now ready to choose one method."
    "The group agreed that the signal means the waiting group is ready, not that the field is empty." :pattern "agree the meaning with ?thing" :after #("compare-signals"))
   (Beat "choose-card" "choose-card" oona.id
    "You choose the raised card. Oona takes it and tells the entrance person to look toward the Wind Post when they are ready for the group. Danny puts the bell aside. Oona will wait until the people beside the post say they are ready, then hold the card where the entrance person can see it."
    "Oona took the card and Danny set the bell aside." :pattern "choose the card with ?thing" :after #("agree-meaning") :group "plan" :reveal #(#(card oona.id) #(bell danny.id)))
   (Beat "finish-card" "finish-card" oona.id
    "The waiting group says it is ready. Oona raises the card beside the Wind Post and keeps it up until the entrance person looks back and raises a hand. Danny leaves the path clear while they exchange the signal. The card means the group is ready; the person at the entrance still checks the field before inviting them out."
    "Oona held the card until the entrance person saw it; the group stayed clear of the path." :pattern "finish the card signal with ?thing" :after #("choose-card") :group "ending")
   (Beat "choose-bell" "choose-bell" danny.id
    "You choose the bell. Danny takes it and tells the entrance person that one short sound means the waiting group is ready. Oona puts the card down. Danny will wait for the people beside the post to say they are ready, then ring once and wait for a reply."
    "Danny took the bell and Oona set the card aside." :pattern "choose the bell with ?thing" :after #("agree-meaning") :group "plan" :reveal #(#(bell danny.id) #(card oona.id)))
   (Beat "finish-bell" "finish-bell" danny.id
    "The waiting group says it is ready. Danny gives one short bell sound beside the Wind Post. The entrance person turns and raises a hand to show they heard. Oona keeps the card down and the path clear. The sound means the group is ready; the person at the entrance still checks the field before inviting them out."
    "Danny rang once and received a reply; the group stayed clear of the path." :pattern "finish the bell signal with ?thing" :after #("choose-bell") :group "ending")
   (Beat "ask-cover" "ask-cover" danny.id
    "Danny shows you where the Wind Post stands inside the pavilion. The people waiting there are under cover, while the person at the entrance can look toward the field. Oona asks whether the name means the post has to stand out in the wind. ‘No,’ Danny says. The name helps people find this place; it does not describe a weather test or give permission to move the marker."
    "Danny showed that the Wind Post is an indoor waiting place under cover." :pattern "ask ?thing about the covered place" :after #("check-space"))
   (Beat "ask-look" "ask-look" oona.id
    "You ask Oona how long she should hold the card up. She says she will keep it raised until the person at the entrance turns and replies. Danny tries looking toward the field and then back. He can miss a quick movement but sees the card when it stays up. Oona agrees that a reply matters: lowering the card immediately could leave both people unsure."
    "Oona will hold the card until the entrance person acknowledges it." :pattern "ask ?thing about holding the card" :after #("test-card"))
   (Beat "ask-height" "ask-height" danny.id
    "Danny tries holding the card low beside the post, then raises it above his shoulder. Oona can see the raised card from the entrance, but Danny's body hides the low one when he turns. They agree to choose a position the entrance person can actually see. This is a check from their chosen places, not a promise that every height or every view will work."
    "Danny found a raised card visible from the entrance during the trial." :pattern "ask ?thing about the card height" :after #("test-card"))
   (Beat "ask-repeat" "ask-repeat" oona.id
    "Oona asks what happens if a bell sound is not answered. Danny says he will wait, then ask the entrance person directly rather than ring again and again. If the person did not hear, they can agree where to stand or choose the card. Oona practices raising a hand after one sound, so Danny has a clear reply without needing to guess."
    "Danny will ask for a reply instead of treating an unanswered sound as heard." :pattern "ask ?thing about an unanswered sound" :after #("test-bell"))
   (Beat "ask-noise" "ask-noise" danny.id
    "Danny taps the table softly while Oona stands by the entrance. He explains that other sounds may make the bell harder to hear when the pavilion is busy. Oona does not claim that this quiet test predicts a crowd. If the group becomes noisy, they can pause and test again or use a visible sign, with the entrance person's agreement."
    "Danny and Oona will check again if other sounds make the bell hard to hear." :pattern "ask ?thing about other sounds" :after #("test-bell"))
   (Beat "ask-wait" "ask-wait" oona.id
    "Oona names each person waiting beside the Wind Post and asks whether they are ready. Danny answers that he still needs to put the bell down after the trial. Oona waits. When Danny has set it aside, he says ready and Oona repeats the answer. This is practice only; the agreed final signal will be given after the group chooses a method."
    "Oona practiced checking that everyone was ready before giving the signal." :pattern "ask ?thing to practice waiting" :after #("compare-signals"))
   (Beat "ask-field" "ask-field" danny.id
    "Danny points out that the group at the Wind Post cannot see every part of the field from inside. The ready signal tells the entrance person about the people waiting here. It does not say whether another game is still going or whether the field is clear. The entrance person will look outside and invite the group through when there is room."
    "Danny separated the group's readiness from a check of the field." :pattern "ask ?thing about the field" :after #("agree-meaning"))
   (Beat "ask-change" "ask-change" oona.id
    "You ask what happens if the entrance person moves to another place. Oona says the earlier tests used one position by the entrance. Danny suggests agreeing on the new position, then checking the chosen signal again from there. They should not assume a card remains visible around a corner or that a bell can be heard farther away. The first test is useful within the place they tested."
    "Oona and Danny will test again if the entrance person changes position." :pattern "ask ?thing about changing places" :after #("agree-meaning"))
   (Beat "ask-card-owner" "ask-card-owner" oona.id
    "Oona turns the card over and shows its blank back. It is a separate practice card, not the Wind Post location marker. Danny says she can hold it for this game and give it back afterward. They do not need to attach it to the post or cover any sign. If they choose the bell, the card can stay with Oona while Danny gives the sound."
    "Oona can hold the separate card without moving or covering the post marker." :pattern "ask ?thing who keeps the card" :after #("agree-meaning"))
   (Beat "ask-bell-owner" "ask-bell-owner" danny.id
    "Danny holds the hand bell by its handle. It is a separate bell brought for the game, not a fixture at the Wind Post. He offers to use it only if the group chooses the sound. Afterward he will put it away. Oona asks him to make the one short sound again only after everyone has agreed that the test is starting."
    "Danny offered the separate hand bell for an agreed signal." :pattern "ask ?thing who keeps the bell" :after #("agree-meaning"))
   (Beat "ask-second" "ask-second" oona.id
    "Oona suggests giving both signals at once. Danny asks how the entrance person would know which one to watch for. Oona considers it and agrees to choose one for the first try. If it fails, they can speak to the person and agree on another. Keeping the first instruction simple makes a missing reply easier to notice."
    "Oona agreed to choose one signal first and speak again if it fails." :pattern "ask ?thing about using both" :after #("agree-meaning"))
   (Beat "ask-door" "ask-door" danny.id
    "Danny walks the path through the entrance again while Oona waits beside the post. He can pass without asking her to move. They agree not to put the chair or the game things across that path, even if the person at the entrance needs to turn back to see the card. A signal is useful only if the group can still leave when invited."
    "Danny checked that Oona's waiting place leaves a clear route through the entrance." :pattern "ask ?thing about the entrance" :after #("agree-meaning"))
   (Beat "ask-reply" "ask-reply" oona.id
    "Oona raises a hand to show the reply they have practiced. Danny asks if a raised hand means the field is clear. ‘It means the entrance person saw or heard us,’ Oona says. Danny agrees: the invitation to come out follows the field check. They keep the reply separate from the ready signal, so neither person has to guess whether a message arrived."
    "Oona's raised hand acknowledges the signal without saying the field is clear." :pattern "ask ?thing about the reply" :after #("agree-meaning"))
   (Beat "ask-marker" "ask-marker" danny.id
    "You ask whether the Wind Post marker should be carried outside as the ready sign. Danny says the marker identifies the place and belongs at the post. He may shift it while looking after the pavilion, but the group has a separate card and bell for this game. Oona leaves the marker in place so the next visitor can still find the waiting point."
    "Danny kept the post marker at the Wind Post and used separate signals." :pattern "ask ?thing about the marker" :after #("check-space")))
 :rooms [pavilion.id post.id rise.id] :cast {danny.id pavilion.id oona.id pavilion.id}
 :props {marker.id None card None bell None}
 :local {card (Entity "feature" "the ready card" #("card") "A plain card Oona can hold up as an agreed signal.") bell (Entity "feature" "the hand bell" #("bell") "Danny can give one short sound as an agreed signal.")}
 :fixtures [marker.id card bell] :aliases {danny.id #("danny") oona.id #("oona")}
 :answers {"what is the ready signal" result-answer "where can the group wait" space-answer "what did the signal tests show" proof-answer} :village village))
(setv entry-room pavilion.id anchor-facts #("kite-field-pavilion-wind-post" "kite-field-pavilion-wind-post-location-marker" "kite-field-pavilion" "danny-bell" "oona-bell" "kite-rise")
 walkthroughs {"finish-card" #("ask danny about the waiting group" "ask oona about the signal" "check the waiting space with danny" "test the card with oona" "test the bell with danny" "compare the signals with oona" "agree the meaning with danny" "choose the card with oona" "finish the card signal with oona") "finish-bell" #("ask danny about the waiting group" "ask oona about the signal" "check the waiting space with danny" "test the card with oona" "test the bell with danny" "compare the signals with oona" "agree the meaning with danny" "choose the bell with danny" "finish the bell signal with danny")})
(setv optional-walkthroughs {"finish-card" #("ask danny about the waiting group" "ask oona about the signal" "check the waiting space with danny" "ask danny about the marker" "ask danny about the covered place" "test the card with oona" "ask oona about holding the card" "ask danny about the card height" "test the bell with danny" "ask oona about an unanswered sound" "ask danny about other sounds" "compare the signals with oona" "ask oona to practice waiting" "agree the meaning with danny" "ask danny about the field" "ask oona about changing places" "ask oona who keeps the card" "ask danny who keeps the bell" "ask oona about using both" "ask danny about the entrance" "ask oona about the reply" "choose the card with oona" "finish the card signal with oona")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
