"A Message at the Service Door"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) door (v.fact "dovecote-pantry-service-door") pantry (v.one door.id "building") street (v.one pantry.id "street") anna (v.one pantry.id "stewards") cora (v.fact "cora-yu") marker (v.fact "dovecote-pantry-service-door-location-marker") outside "pantry-outside-place" inside "pantry-inside-place" card "pantry-door-message" cover "pantry-message-cover" signal "pantry-door-signal")
(assert (= "staff" (get door.fields "access") (get pantry.fields "access")))
(assert (pantry.allowed? "manage" anna.id))
(assert (= door.id (get (v.initial-placement marker.id) 0)))
(defn result-answer [w] (cond (in "finish-covered" w.story) "Anna took the covered message through the staff Service Door to read inside; Cora kept the agreed return signal." (in "finish-spoken" w.story) "Cora kept her message and spoke only the agreed request to Anna outside; nothing was taken through the staff Service Door." True "Cora has not yet chosen how Anna will receive the request."))
(defn signal-answer [w] (cond (in "finish-covered" w.story) "Anna will return to Cora outside after reading; the signal means a reply is ready, not that Anna agreed to the request." (in "finish-spoken" w.story) "Anna answered the agreed spoken request outside; no later signal is needed." True "A signal has not yet been used."))
(defn privacy-answer [w] "Cora chooses what to share. A cover hides the writing from an ordinary view but does not stop Anna from reading it after Cora gives it to her.")
(setv story-type
 (connected-story "A Message at the Service Door" street.id
 "Outside Dovecote Pantry, Cora has written a request for Anna, her family member. Cora wants to decide exactly what Anna may read and whether to say it aloud. Anna manages the Pantry and can pass through its staff Service Door; the visitor and Cora will remain outside."
 "Help Cora decide how to give Anna the request, and agree what happens next."
 {"finish-covered" #("finish-covered" "Anna takes Cora's covered request inside and returns with a reply signal.") "finish-spoken" #("finish-spoken" "Cora keeps her paper and speaks the request outside.")}
 #((Beat "ask-anna" "ask-anna" anna.id
   "Anna steps out of Dovecote Pantry and closes the staff Service Door behind her. Cora is waiting with a folded page. Anna says, ‘I can take a message inside, or stay here while you tell me what you want me to know. Either way, you decide what is shared.’ The visitor is welcome on Stone Arch but does not enter the staff place."
   "Anna offered to receive Cora's request outside and kept the staff Service Door for staff." :pattern "ask ?thing about the request" :reveal #(#(card cora.id) #(cover cora.id) #(signal outside)))
   (Beat "ask-cora" "ask-cora" cora.id
   "Cora explains that her page has a request on one side and an separate note on the other. She would like Anna to know the request, but she does not want to hand over the whole page without thinking. ‘If I speak it, I can keep the page. If I cover it, Anna can read the request inside,’ she says."
   "Cora described a request and a separate note on opposite sides of her page." :pattern "ask ?thing about the page" :after #("ask-anna"))
   (Beat "check-page" "check-page" cora.id
   "Cora shows you the blank outside of her folded page, then opens it herself. She points to the request and turns the page to show that the separate note is on the other side. She does not ask you to read the private note. Anna waits while Cora decides which words she wants to share."
   "Cora checked the two sides herself and kept control of the page." :pattern "check the two sides with ?thing" :after #("ask-cora"))
   (Beat "ask-words" "ask-words" cora.id
   "Cora checks the words of her request herself: she wants to ask whether Anna can meet her outside after the Pantry work. She tells you quietly that this is the one question she may share. She keeps the other side to herself. Anna waits without looking over her shoulder or asking for the words yet."
   "Cora settled on one request for a meeting after the Pantry work." :pattern "agree the request with ?thing" :after #("check-page"))
   (Beat "check-cover" "check-cover" anna.id
   "Anna lays Cora's spare cover on the outside place and asks Cora to put the folded page inside herself. Cora tries it, then turns the cover over: no writing shows from outside. Anna says the cover is not a lock; if Cora gives it to her, she can open it and read. Cora takes the page back while they consider the choice."
   "Cora tested a removable cover and understood that Anna could open it." :pattern "test the cover with ?thing" :after #("ask-words"))
   (Beat "check-signal" "check-signal" anna.id
   "Anna puts a small signal card on the outside place. If she takes the covered message inside, she will come back out and turn the card over when she has a reply. The card does not say yes or no, and it does not stand in for speaking to Cora. Cora can wait outside or return to see Anna later."
   "Anna and Cora agreed on an outside signal for a reply, not a promise of an answer." :pattern "agree the reply signal with ?thing" :after #("check-cover"))
   (Beat "choose-covered" "choose-covered" cora.id
   "Cora folds the page with the request toward the opening and puts it inside the cover. She gives the covered page to Anna and says Anna may open and read the request. She also asks Anna not to copy the separate note. Anna accepts that limit and will return with a reply rather than leave the message at the public door."
   "Cora chose to give Anna the covered page for the stated request." :pattern "give the covered request to ?thing" :after #("check-signal") :group "choice" :reveal #(#(card cover) #(cover anna.id)))
   (Beat "finish-covered" "finish-covered" anna.id
   "Anna carries the covered page through the staff Service Door. Inside she opens it to read the request, without copying the other side. She then comes back outside and turns the signal card over: a reply is ready. She tells Cora that she can meet her after the Pantry work. The covered page remains in the staff place for Anna to return directly to Cora; the visitor has stayed outside."
   "Anna took the covered page inside, returned outside, and offered Cora a meeting after work." :pattern "finish the covered request with ?thing" :after #("choose-covered") :group "ending" :reveal #(#(cover door.id) #(signal cora.id)))
   (Beat "choose-spoken" "choose-spoken" cora.id
   "Cora keeps both page and cover. She says the agreed request aloud to Anna outside: could they meet after the Pantry work? Anna confirms that the separate note is still Cora's to keep and does not ask to read it. Cora has shared the question, not the page."
   "Cora kept the page and spoke only her request outside." :pattern "speak the request to ?thing" :after #("check-signal") :group "choice" :reveal #(#(card cora.id) #(cover cora.id)))
   (Beat "finish-spoken" "finish-spoken" anna.id
   "Anna considers her work and tells Cora she can meet her outside afterward. Cora keeps the page with its separate note and the cover. Anna leaves the signal card unused on the outside place because she has already answered in person. No page has passed through the Service Door."
   "Anna answered outside while Cora retained both page and cover." :pattern "finish the spoken request with ?thing" :after #("choose-spoken") :group "ending")
   (Beat "ask-door" "ask-door" anna.id
   "Anna points to the Service Door. It leads to a staff place inside the Pantry, not a public waiting room. She can manage the Pantry and carry a message in herself. Cora and the visitor can wait on Stone Arch; neither needs to enter the staff place for Anna to answer a request."
   "Anna explained who may use the staff Service Door." :pattern "ask ?thing about the service door" :after #("ask-anna"))
   (Beat "ask-family" "ask-family" cora.id
   "Cora says she knows Anna well, which makes it easier to ask for a meeting but does not mean she has to share every line on her page. Anna agrees: knowing each other is a reason to listen, not a reason to read without asking. Cora turns the folded page so the separate side stays toward her."
   "Cora and Anna distinguished knowing each other from permission to read the page." :pattern "ask ?thing about asking anna" :after #("ask-cora"))
   (Beat "ask-other-side" "ask-other-side" cora.id
   "Cora says the other side is her own note and is not needed to arrange a meeting. She keeps its words to herself. Anna can understand the request without knowing that note. If Cora hands over the whole page, Anna must turn and handle it carefully and respect the agreed limit."
   "Cora kept the separate note outside the agreed request." :pattern "ask ?thing about the other side" :after #("check-page"))
   (Beat "ask-inside" "ask-inside" anna.id
   "Anna explains why she might take a covered message inside: she can check when the Pantry work ends before giving a reply. The cover keeps the writing from showing as she carries it. It does not stop her from opening it, so Cora must choose whether she trusts Anna to read the agreed side."
   "Anna described the benefit and limit of carrying the covered page inside." :pattern "ask ?thing about reading inside" :after #("check-cover"))
   (Beat "ask-outside" "ask-outside" cora.id
   "Cora says she can speak the request without giving Anna the page. They are outside, so someone nearby could hear the words they choose to say. They can speak only the meeting question; the separate note need not be spoken. Cora may instead choose to cover the page for Anna."
   "Cora considered the spoken route and the possibility of being heard." :pattern "ask ?thing about speaking outside" :after #("check-cover"))
   (Beat "ask-cover" "ask-cover" cora.id
   "Cora opens and closes the spare cover herself. Its opening is wide enough for the folded page. She says hiding the writing from a passerby is useful, but anyone holding the cover can open it. Anna nods and waits for an explicit choice before accepting it."
   "Cora checked that the cover hides writing but does not lock it." :pattern "ask ?thing about the cover" :after #("check-cover"))
   (Beat "ask-wait" "ask-wait" cora.id
   "Cora can stay at the outside place or return later. She asks whether the turned card would tell her that Anna agreed to meet. Anna says no: it says only that Anna is ready to reply. Cora must hear the reply from Anna, not guess it from the signal."
   "Cora checked the limited meaning of the reply signal." :pattern "ask ?thing about waiting" :after #("check-signal"))
   (Beat "ask-return" "ask-return" anna.id
   "Anna says she will return the page directly to Cora if she takes it inside. She will not leave it on the public outside place. Anna will bring it out herself when Cora is ready to take it. Cora says that being offered the page back matters because she has not given Anna ownership of it. The signal can remain outside because it contains no request or separate note; Cora's page remains a separate object."
   "Anna agreed to return Cora's page directly rather than leave it outside." :pattern "ask ?thing about returning the page" :after #("check-signal"))
   (Beat "ask-marker" "ask-marker" anna.id
   "The Pantry location marker belongs at the staff Service Door. Anna can shift it if needed, but today it stays where it is. The small reply signal is their separate card at the outside place. It is not the Pantry marker and it cannot give anyone access to the staff room."
   "Anna kept the Pantry marker at its staff place and used a separate outside signal." :pattern "ask ?thing about the pantry marker" :after #("ask-anna"))
   (Beat "ask-agreement" "ask-agreement" anna.id
   "Anna repeats the limits: Cora has one question, and her other note is not part of it. If Cora speaks, she keeps the page. If she gives the covered page to Anna, Anna may open it to read the request but will not copy the other side. Anna will wait for Cora's choice. Cora can change her mind until she gives the page away or says the question. Anna says she will still answer in person, so neither a folded page nor a turned card can stand in for a conversation."
   "Anna repeated Cora's two choices and the limit on the separate note." :pattern "ask ?thing about the agreement" :after #("check-signal")))
 :rooms [street.id pantry.id door.id] :cast {anna.id street.id cora.id street.id}
 :props {marker.id None outside street.id inside door.id card None cover None signal None}
 :local {outside (Entity "feature" "the outside place" #("outside place") "A clear place on Stone Arch for a separate reply signal.") inside (Entity "feature" "the inside place" #("inside place") "Anna's staff place behind the Service Door.") card (Entity "feature" "Cora's folded page" #("page" "request") "A folded page with Cora's request and an separate note on opposite sides.") cover (Entity "feature" "Cora's page cover" #("cover") "A removable cover that hides the folded page but can be opened.") signal (Entity "feature" "the reply signal card" #("signal card" "signal") "A separate card that indicates only that Anna has a reply.")}
 :fixtures [marker.id outside inside card cover signal] :closed [pantry.id door.id] :open-holders {cover "in" outside "on"} :aliases {anna.id #("anna") cora.id #("cora")}
 :answers {"what happened to cora's request" result-answer "what does the reply signal mean" signal-answer "what does the cover protect" privacy-answer} :village v))
(setv entry-room street.id anchor-facts #("dovecote-pantry-service-door" "dovecote-pantry-service-door-location-marker" "dovecote-pantry" "anna-yu" "cora-yu" "stone-arch")
 walkthroughs {"finish-covered" #("ask anna about the request" "ask cora about the page" "check the two sides with cora" "agree the request with cora" "test the cover with anna" "agree the reply signal with anna" "give the covered request to cora" "finish the covered request with anna") "finish-spoken" #("ask anna about the request" "ask cora about the page" "check the two sides with cora" "agree the request with cora" "test the cover with anna" "agree the reply signal with anna" "speak the request to cora" "finish the spoken request with anna")})
(setv optional-walkthroughs {"finish-covered" #("ask anna about the request" "ask anna about the service door" "ask anna about the pantry marker" "ask cora about the page" "ask cora about asking anna" "check the two sides with cora" "ask cora about the other side" "agree the request with cora" "test the cover with anna" "ask anna about reading inside" "ask cora about speaking outside" "ask cora about the cover" "agree the reply signal with anna" "ask cora about waiting" "ask anna about returning the page" "ask anna about the agreement" "give the covered request to cora" "finish the covered request with anna")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
