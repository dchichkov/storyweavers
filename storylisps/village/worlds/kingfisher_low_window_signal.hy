"A Signal at the Low Window"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "leat-road") hide (village.fact "kingfisher-bird-hide") window (village.fact "kingfisher-bird-hide-low-window") desk (village.fact "kingfisher-bird-hide-sighting-desk") bell (village.fact "kingfisher-bird-hide-low-window-desk-bell") salma (village.fact "salma-saab") fia (village.fact "fia-saab") rami (village.fact "rami-saab") board "low-window-signal-board" card "low-window-request-card" bell-note "low-window-bell-note" card-note "low-window-card-note" holder "low-window-card-holder" picture "low-window-picture-card" high "low-window-picture-shelf")
(assert (= road.id (hide.one "street")))
(assert (= hide.id (window.one "building")))
(assert (= "public" (get hide.fields "access") (get window.fields "access")))
(assert (hide.allowed? "manage" salma.id))
(assert (= window.id (bell.one "kept-at")))
(assert (bell.allowed? "shift" salma.id))
(assert (not (bell.allowed? "take" fia.id)))
(assert (in fia.id (salma.targets "child")))
(assert (in rami.id (salma.targets "child")))
(defn result-answer [w] (cond (in "finish-bell" w.story) "Fia rang the bell once; Salma came to the low window and asked what help she wanted." (in "finish-card" w.story) "Fia raised the request card; Rami saw it and brought Salma to the low window." True "Fia has not chosen how to request help."))
(defn test-answer [w] (cond (in "test-card" w.story) "Salma heard one bell from the desk; Rami could also see the raised card from his watching place." (in "test-bell" w.story) "Salma heard one bell from the desk and answered before anyone rang again." True "The two request signals have not both been tested."))
(defn bell-answer [w] "The low-window bell belongs to the bird hide. Salma may shift it; Fia can ring it for this agreed test but does not take it.")
(setv story-type (connected-story "A Signal at the Low Window" road.id
 "At Kingfisher Bird Hide, Fia wants help at the low window while Salma is at the desk. Rami is watching nearby and hopes to keep the room quiet. Salma offers the window bell or a visible request card, and Fia will choose which way to ask."
 "Test the two signals and let Fia request the help she wants."
 {"finish-bell" #("finish-bell" "Fia rings once and Salma comes to ask what she needs.") "finish-card" #("finish-card" "Fia raises a card and Rami brings Salma to ask what she needs.")}
 #(
 (Beat "ask-salma" "ask-salma" salma.id
 "Salma welcomes Fia and Rami to the public bird hide. Fia wants help reaching a picture card at the low window while Salma is at the sighting desk. ‘The bell is there for a request,’ Salma says. ‘We can also make a visible card if Rami is watching and agrees to pass the request on.’ Rami wants a quiet watch, but says Fia must be able to ask for help. Salma asks them to try both signals before choosing."
 "Salma offers the low-window bell or a visible card carried by Rami's attention." :pattern "ask ?thing about the window")
 (Beat "visit-window" "visit-window" salma.id
 "Salma brings the group into the public hide and to the low window. The desk bell belongs to the hide and stays at the window; Salma may shift it, but Fia does not take it. Salma places a request card in a holder where Fia can raise it. Rami chooses a watching place from which he can see the holder. Salma moves to the desk so the group can test whether the signals reach the right person."
 "Salma sets the card holder and leaves the bell at the public low window." :pattern "visit the window with ?thing" :after #("ask-salma") :reveal #(#(salma.id window.id) #(fia.id window.id) #(rami.id window.id) #(board window.id) #(holder window.id) #(card holder)))
 (Beat "ask-fia" "ask-fia" fia.id
 "Fia points to the picture card she wants Salma to help her reach. She does not want anyone to move the window or choose a picture for her. ‘Please come and ask me,’ she says. Salma agrees that either signal means a request for a conversation, not permission to move anything. Rami says he will tell Salma if he sees the card raised, and will wait for Fia's answer before helping."
 "Fia wants Salma to come and ask before helping her reach a picture card." :pattern "ask ?thing about the help" :after #("visit-window") :reveal #(#(salma.id desk.id)))
 (Beat "test-bell" "test-bell" fia.id
 "With Salma ready at the desk and Rami expecting the sound, Fia rings the low-window bell once. Salma hears it, comes to the window, and asks what Fia needs. Fia says this was a test. Rami says one ring was noticeable during his watch, but he prefers one agreed ring to repeated calls when Salma is already coming. Salma returns to the desk; the bell stays at the window."
 "Salma heard one bell and answered; Rami knew the sound was a test." :pattern "test the bell with ?thing" :after #("ask-fia"))
 (Beat "test-card" "test-card" fia.id
 "Fia raises the request card in its holder. Rami sees it from his chosen watching place and tells Salma that Fia has a request. Salma comes to the window and asks; Fia says this was a test too. Rami lowers the card only after Fia agrees, then returns to his place. Salma says the card works only while someone is watching for it; the bell can reach her at the desk without that extra person."
 "Rami saw the raised card and brought Salma; the card requires a watcher." :pattern "test the card with ?thing" :after #("test-bell") :reveal #(#(card board) #(salma.id window.id)))
 (Beat "ask-choice" "ask-choice" salma.id
 "Salma compares the tests. The bell reaches her directly but makes one sound in the quiet room. The card is silent but depends on Rami seeing and passing it on. Rami agrees to watch if Fia wants that plan, and Salma will still respond to either request. Fia says she wants help with the picture card now. Salma asks her to choose the signal rather than guess on her behalf."
 "Fia can choose one bell or a visible card with Rami watching." :pattern "ask ?thing about the signals" :after #("test-card") :reveal #(#(salma.id desk.id)))
 (Beat "choose-bell" "choose-bell" fia.id
 "Fia chooses the bell and rings once. Salma hears it at the desk, comes to the low window, and asks what Fia wants. Fia points to the picture card and asks Salma to bring it within reach. Salma does so only after Fia asks. Rami hears the single ring and sees that Salma is coming; nobody rings again. A note records that the bell was used once."
 "Fia rings once and asks Salma to bring the picture within reach." :pattern "choose the bell with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(bell-note board) #(salma.id window.id)))
 (Beat "choose-card" "choose-card" fia.id
 "Fia chooses the visible card and raises it. Rami sees it from his watching place, tells Salma, and waits with the card raised until Fia agrees to lower it. Salma comes to the low window and asks what Fia wants. Fia points to the picture card and asks Salma to bring it within reach. A note records that Rami passed the request on."
 "Fia raises the card; Rami brings Salma, who asks before helping." :pattern "choose the card with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(card holder) #(card-note board) #(salma.id window.id)))
 (Beat "finish-bell" "finish-bell" salma.id
 "Salma brings the requested picture within Fia's reach and lets her decide what to look at. Fia says the single bell worked while Salma was at the desk. Rami knows what the sound meant and can resume his quiet watch. The bell remains at the low window, and the note records one ring rather than claiming that the picture was chosen by anyone else."
 "One bell brought Salma; Fia received the picture within reach and chose what to look at." :pattern "finish the bell request with ?thing" :after #("choose-bell") :group "ending" :reveal #(#(picture fia.id)))
 (Beat "finish-card" "finish-card" salma.id
 "Salma brings the requested picture within Fia's reach and lets her decide what to look at. Fia agrees that Rami may lower the request card now that Salma has answered. Rami returns to his quiet watch. The note records that he passed the visible request on; the group knows the card would need a watcher again next time. The bell remains available at the low window."
 "Rami passed the card request on; Salma helped after asking Fia." :pattern "finish the card request with ?thing" :after #("choose-card") :group "ending" :reveal #(#(card board) #(picture fia.id)))
 (Beat "ask-bell" "ask-bell" salma.id
 "You ask whether Fia may take the bell to the desk. Salma says it belongs to the hide and stays at the low window. She may shift it as steward, and has agreed that Fia may ring it once for this test. Fia asks whether she should keep ringing until Salma arrives. ‘One ring, then wait for my answer,’ Salma says. Rami agrees to tell Fia if he sees Salma already coming."
 "The bell stays at the window; one agreed ring is followed by a wait." :pattern "ask ?thing about the bell" :after #("visit-window"))
 (Beat "ask-watch" "ask-watch" rami.id
 "Rami points to his chosen watching place. From there he can see the request card holder without standing in Fia's way. He asks what happens if he looks away and misses a raised card. Salma says the card plan needs a person watching; Fia can use the bell if that arrangement is not available. Fia says she wants to test what Rami can see before deciding."
 "Rami can watch the holder, but the card needs someone paying attention." :pattern "ask ?thing about watching" :after #("ask-fia"))
 (Beat "ask-meaning" "ask-meaning" fia.id
 "Fia says neither signal tells Salma which picture she wants. It only asks Salma to come. Rami asks if he may fetch a picture as soon as he sees the card. Fia says she wants Salma to ask first. Rami agrees to pass on the request without guessing what help is needed. Salma repeats that the signal starts a conversation rather than giving permission to move things."
 "A signal asks Salma to come; it does not say what help is wanted or give permission." :pattern "ask ?thing about the request" :after #("ask-fia"))
 (Beat "ask-picture" "ask-picture" fia.id
 "Fia points to the picture on the shelf. She wants it within reach so she can choose what to look at herself. Salma asks whether she should bring the whole shelf closer. ‘Just the picture, please,’ Fia says. Rami repeats the request and agrees not to move the window or shelf. The signal will ask Salma to come; Fia can then make this request in her own words."
 "Fia wants the picture brought within reach, not the shelf or window moved." :pattern "ask ?thing about the picture" :after #("ask-fia"))
 (Beat "ask-one-ring" "ask-one-ring" rami.id
 "Rami asks how he can tell the difference between a test ring and another request. Salma says the group will say when a test is beginning. For an actual request, Fia can ring once and wait; Salma will answer from the desk and come. Rami agrees not to ring on Fia's behalf without asking her. Fia says she can use the bell herself if she chooses it."
 "Fia can ring once herself and wait for Salma's answer." :pattern "ask ?thing about one ring" :after #("ask-fia"))
 (Beat "ask-return" "ask-return" rami.id
 "Salma says she will return to the desk between tests so each signal has the same job: reach her from the low window. Fia asks if Salma will answer before coming. ‘Yes,’ she says. ‘Then you know I heard and need not ring again.’ Rami can also tell Fia when he has passed on the card request. The group agrees to say what it observed after each trial."
 "Salma will answer a signal and return to the desk between tests." :pattern "ask ?thing about returning to the desk" :after #("ask-fia"))
 (Beat "ask-card-place" "ask-card-place" rami.id
 "Rami points to the holder from his watching place and checks that Fia can raise the card without leaving the low window. Fia lifts it and puts it back as practice while Salma is beside her. Rami says he can see the difference between raised and lowered from here. Salma asks him to tell Fia when he has passed on a real request, so she is not left wondering whether anyone noticed."
 "Rami can distinguish the card positions and will tell Fia when he passes on a request." :pattern "ask ?thing about the holder" :after #("test-bell"))
 (Beat "ask-alternative" "ask-alternative" fia.id
 "Fia asks what happens if Rami needs to stop watching the card. Rami says he will tell her before leaving his place. Salma agrees that the bell remains at the window and Fia can use it to call her directly. Fia says she likes knowing both ways, even though she will choose one for this request. Rami says choosing the bell does not mean he must leave the room."
 "If Rami stops watching, Fia can use the bell to reach Salma directly." :pattern "ask ?thing about another way" :after #("test-card"))
 (Beat "ask-silence" "ask-silence" rami.id
 "Rami says he prefers quiet while watching, but does not want Fia to be without a way to reach Salma. The card gives him a useful role if he is ready to watch; one bell can work when Salma needs to hear directly. Fia thanks him for offering and says she will choose after the tests. Salma agrees that a quiet room and a clear request can both be part of the plan."
 "Rami values quiet but agrees Fia needs a reliable way to ask for help." :pattern "ask ?thing about quiet" :after #("test-card")))
 :rooms [road.id hide.id window.id desk.id] :cast {salma.id road.id fia.id road.id rami.id road.id} :props {bell.id window.id board None holder None card None bell-note None card-note None high window.id picture high}
 :local {high (Entity "feature" "picture shelf" #("picture shelf") "A shelf with the picture Fia wants within reach.") picture (Entity "item" "picture card" #("picture card") "The picture Fia asked Salma to bring within reach.") board (Entity "feature" "signal board" #("board") "A board for the request signal and result note.") holder (Entity "feature" "request card holder" #("holder") "A holder where Fia can raise the request card.") card (Entity "item" "request card" #("request card") "A card Fia can raise when a watcher is ready to pass on her request.") bell-note (Entity "item" "bell request note" #("note") "Fia rang once; Salma came and asked what help she wanted.") card-note (Entity "item" "card request note" #("note") "Fia raised the card; Rami brought Salma, who asked what help she wanted.")}
 :fixtures [bell.id board holder card bell-note card-note picture high] :open-holders {board "on" holder "on" high "on"} :aliases {salma.id #("salma") fia.id #("fia") rami.id #("rami") window.id #("low window")}
 :answers {"result" result-answer "test" test-answer "bell" bell-answer} :village village))
(setv entry-room road.id anchor-facts #("leat-road" "kingfisher-bird-hide" "kingfisher-bird-hide-low-window" "kingfisher-bird-hide-sighting-desk" "kingfisher-bird-hide-low-window-desk-bell" "salma-saab" "fia-saab" "rami-saab") walkthroughs {"finish-bell" #("ask salma about the window" "visit the window with salma" "go to kingfisher bird hide" "go to low window" "ask fia about the help" "test the bell with fia" "test the card with fia" "ask salma about the signals" "choose the bell with fia" "finish the bell request with salma") "finish-card" #("ask salma about the window" "visit the window with salma" "go to kingfisher bird hide" "go to low window" "ask fia about the help" "test the bell with fia" "test the card with fia" "ask salma about the signals" "choose the card with fia" "finish the card request with salma")})
(setv optional-walkthroughs {"finish-card" #("ask salma about the window" "visit the window with salma" "go to kingfisher bird hide" "go to low window" "ask salma about the bell" "ask fia about the help" "ask rami about watching" "ask fia about the request" "ask fia about the picture" "ask rami about one ring" "ask rami about returning to the desk" "test the bell with fia" "ask rami about the holder" "test the card with fia" "ask fia about another way" "ask rami about quiet" "ask salma about the signals" "choose the card with fia" "finish the card request with salma")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
