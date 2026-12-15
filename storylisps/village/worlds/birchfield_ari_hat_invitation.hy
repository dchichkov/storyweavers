"Ari decides how a visitor can help with their own hat."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) hat (v.fact "ari-kim-rain-hat") ari (v.one hat.id "owner") noel (v.one ari.id "parent") home (v.one ari.id "home") road (v.one home.id "street") shelter (v.fact "lime-fold-shelter") anwar (v.one shelter.id "stewards") hands "ari-hat-visitor-hands" cloth "ari-hat-soft-cloth" table "ari-hat-low-table" tray "ari-hat-low-tray" picture "ari-hat-picture" card "ari-hat-space-card" high "ari-hat-high-place" note "ari-hat-choice-note")
(assert (= (get ari.fields "age") 3))
(assert (= (get home.fields "access") "family"))
(assert (= (get shelter.fields "access") "public"))
(assert (hat.allowed? "shift" ari.id))
(assert (in ari.id (home.targets "residents")))
(assert (in noel.id (home.targets "residents")))
(assert (shelter.allowed? "manage" anwar.id))
(setv entry-room road.id anchor-facts #("ari-kim-rain-hat" "ari-kim" "noel-kim" "birchfield-27-orchard-bank" "orchard-bank" "lime-fold-shelter" "anwar-hess"))
(defn hat-place [w] (cond (= (.get w.positions hat.id) ari.id) "Ari has their rain hat." True (at-item w hat.id)))
(defn invitation [w] (cond (in "choose-watch" w.story) "Ari chose to place the hat on the low tray and invited the visitor to watch." (in "hat-on-cloth" w.story) "Ari invited the visitor to hold the cloth, and Ari placed the hat on it." (in "choose-help" w.story) "Ari invited the visitor to hold the cloth while Ari puts the hat on it." (in "withdraw" w.story) "Ari no longer wants the visitor to hold the hat; Noel offered to ask what help Ari wants instead." (in "unfold" w.story) "Ari invited the visitor to hold the hat briefly; Noel unfolded the cloth." (in "offer" w.story) "Ari invited the visitor to hold the hat briefly; Noel has not unfolded the cloth yet." True "Ari has not invited the visitor to help with the hat."))
(defn cloth-state [w] (cond (in "hat-on-cloth" w.story) "Ari placed the hat on the cloth the visitor held; Noel put the cloth on the table." (in "cloth-held" w.story) "The visitor holds the cloth open; Ari has not placed the hat on it yet." (in "unfold" w.story) "Noel unfolded the cloth on the table." True "Noel has not unfolded the cloth yet."))
(defn result [w] (cond (in "hat-on-tray" w.story) "Ari placed their own hat on the low tray; the visitor watched." (in "hat-on-cloth" w.story) "Ari placed their own hat on the cloth while the visitor held it open." True "Ari has not yet chosen a final place for the hat."))
(setv story-type (connected-story "Ari Changes the Invitation" road.id
 "Ari brings their own rain hat outside with Noel. At the public shelter, Noel listens while Ari decides what help they want with the hat. The family home stays private."
 "Follow Ari's changing invitation and help them place their own hat where they choose."
 {"cloth-end" #("ari-places-hat-on-cloth" "Ari puts the hat on a cloth held by the visitor.") "tray-end" #("ari-places-hat-on-tray" "Ari puts the hat on the low tray while the visitor watches.")}
 #((Beat "ask-noel" "ask-noel" noel.id
 "On Orchard Bank, Noel stands with Ari outside their family home. Ari has their rain hat. 'We are going to the public shelter to look at Ari's picture,' Noel says. 'Ari can choose where the hat rests while we look. Please ask before taking it.' Their home is for the family; the visit will take place outside and at the public shelter."
 "Noel says Ari will choose where their own hat rests." :pattern "ask ?thing about the hat")
 (Beat "ask-ari" "ask-ari" ari.id
 "Ari holds up the rain hat. 'Mine,' they say, and point toward the shelter. Noel nods. 'Yes, it is yours. You can show it without giving it away.' Ari keeps hold of the hat and carries a small picture with Noel."
 "Ari showed their own hat and kept it." :after #("ask-noel") :pattern "ask ?thing about their hat")
 (Beat "ask-anwar" "ask-anwar" anwar.id
 "Anwar comes from the public shelter. He offers a low table and a low tray inside, away from the entrance. 'The space is open to visitors,' he says. 'Keep the path clear for anyone coming in.' Noel says he will stay with Ari and ask what they want before moving their things."
 "Anwar offered a low table and tray at the public shelter." :after #("ask-ari") :pattern "ask ?thing about a place")
 (Beat "visit" "visit" noel.id
 "Noel and Ari go into the public shelter with the visitor. Ari keeps the hat; Noel carries Ari's picture and a soft cloth. Anwar points to a clear place for the table. Nobody has been invited into the family home."
 "Noel and Ari went to the public shelter with their things." :after #("ask-anwar") :reveal #(#(noel.id shelter.id) #(ari.id shelter.id) #(anwar.id shelter.id)) :pattern "visit the shelter with ?thing")
 (Beat "set-out" "set-out" anwar.id
 "Anwar sets a low table and low tray where the entrance stays clear. Noel puts Ari's picture and the folded cloth on the table. Ari still has the hat. Anwar shows the clear path and says he can make room if another visitor arrives."
 "The low table, tray, picture and folded cloth are ready." :after #("visit") :reveal #(#(table shelter.id) #(tray shelter.id) #(cloth table) #(picture table) #(card table) #(high shelter.id) #(hands shelter.id)) :pattern "set out the low places with ?thing")
 (Beat "show-picture" "show-picture" ari.id
 "Ari points to the picture on the table. 'Look,' they say. You look while Ari keeps the hat. Noel asks if Ari wants a place to put the hat while they look together. Ari nods, but has not yet said who may move it."
 "Ari invited the visitor to look at the picture." :after #("set-out") :pattern "share the picture with ?thing")
 (Beat "offer" "offer" ari.id
 "Ari holds out the hat to you. 'Hold,' they say, while Noel asks to open the cloth. You accept the hat for this brief task. Noel says Ari can ask for it back at any time. The hat is in your hands, not a gift or permission to keep it."
 "Ari asked the visitor to hold the hat briefly." :after #("show-picture") :reveal #(#(hat.id hands)) :pattern "hold the hat for ?thing")
 (Beat "unfold" "unfold" noel.id
 "Noel unfolds the soft cloth on the low table. Ari watches and points to the hat in your hands. The cloth is open, but the hat has not been placed on it. Noel says there is also a separate low tray if Ari wants another place."
 "Noel unfolded the cloth while the visitor held the hat." :after #("offer") :pattern "unfold the cloth with ?thing")
 (Beat "withdraw" "withdraw" ari.id
 "Ari reaches toward the hat. 'Back,' they say. You give it back at once; Ari holds it close. Noel says, 'You can change your mind. We can ask what you want next.' The visitor's earlier invitation to hold the hat has ended."
 "Ari asked for the hat back and the visitor returned it." :after #("unfold") :reveal #(#(hat.id ari.id)) :pattern "give the hat back to ?thing")
 (Beat "ask-next" "ask-next" noel.id
 "Noel points to the open cloth and the low tray. 'Ari, do you want the visitor to hold the cloth while you put your hat down, or should the visitor watch while you put it on the tray?' Ari looks at both. Noel does not treat the first invitation to hold the hat as an answer to this new question."
 "Noel offered Ari two new ways to place the hat." :after #("withdraw") :pattern "ask what help is wanted with ?thing")
 (Beat "choose-help" "choose-help" ari.id
 "Ari points to the cloth and says, 'Hold cloth.' Noel repeats the offer: the visitor may hold the cloth open, while Ari keeps and places the hat. Ari nods. The hat is still in Ari's hands; the cloth is still on the table until the visitor picks it up."
 "Ari invited the visitor to hold the cloth, not the hat." :after #("ask-next") :group "choice" :pattern "choose to hold the cloth with ?thing")
 (Beat "cloth-held" "cloth-held" noel.id
 "You lift the open cloth by its edges while Noel stays beside Ari. The cloth is in your hands, and Ari still has the hat. Noel asks Ari if they are ready to put it down; Ari points to the middle of the cloth."
 "The visitor holds the cloth open and Ari still has the hat." :after #("choose-help") :reveal #(#(cloth hands)) :pattern "hold the cloth open with ?thing")
 (Beat "hat-on-cloth" "hat-on-cloth" ari.id
 "Ari places the hat in the middle of the cloth you are holding. 'There,' they say. Noel asks before taking the cloth, and you and Noel put it on the low table with Ari's hat resting on it. Ari can see the hat beside the picture."
 "Ari put the hat on the cloth and Noel set it on the table." :after #("cloth-held") :reveal #(#(hat.id cloth) #(cloth table)) :pattern "place the hat on the cloth with ?thing")
 (Beat "cloth-end" "cloth-end" noel.id
 "Noel looks at the picture with Ari. The hat rests on the cloth on the low table. 'You asked for the hat back, then asked for help with the cloth,' Noel says. Ari points to the picture, and you stay beside them for the look they invited."
 "Ari's hat rests on the cloth and the picture is ready to view." :after #("hat-on-cloth") :reveal #(#(note table)) :pattern "finish with the cloth place with ?thing")
 (Beat "choose-watch" "choose-watch" ari.id
 "Ari points to the low tray and says, 'I do.' Noel asks whether the visitor should watch, and Ari nods. The visitor will not take the hat or hold the cloth. Ari still holds the hat until they put it on the tray."
 "Ari chose to place the hat on the tray while the visitor watches." :after #("ask-next") :group "choice" :pattern "choose to watch the tray with ?thing")
 (Beat "tray-ready" "tray-ready" anwar.id
 "Anwar checks that the low tray is within Ari's reach and clear of the entrance. He moves the separate space card beside the tray, not the hat. Ari holds the hat and waits for Anwar to finish before putting it down."
 "Anwar checked the low tray and left the hat with Ari." :after #("choose-watch") :reveal #(#(card tray)) :pattern "check the low tray with ?thing")
 (Beat "hat-on-tray" "hat-on-tray" ari.id
 "Ari puts the hat on the low tray without anyone else taking it. You watch as Ari asked. Noel says, 'You put it there yourself,' and Ari points from the hat to the picture. The open cloth stays on the table, unused for the hat."
 "Ari put their own hat on the low tray." :after #("tray-ready") :reveal #(#(hat.id tray)) :pattern "place the hat on the tray with ?thing")
 (Beat "tray-end" "tray-end" noel.id
 "Noel looks at the picture with Ari. The hat rests on the low tray where Ari put it. 'You wanted us to watch that part,' Noel says. Ari points to the picture and you stay for the look they invited; the visitor did not take the hat again."
 "Ari's hat rests on the tray and the picture is ready to view." :after #("hat-on-tray") :reveal #(#(note table)) :pattern "finish with the tray place with ?thing")
 (Beat "detail-own" "detail-own" noel.id "Noel says the rain hat belongs to Ari. Ari showed it but did not offer it as a gift. Noel stays nearby and asks Ari what help they want with their things." "Noel explained whose hat it is." :after #("set-out") :pattern "ask ?thing whose hat it is")
 (Beat "detail-picture" "detail-picture" ari.id "Ari points to the picture. 'Look,' they say. Noel says looking at the picture does not require anyone to take the hat; Ari can decide where it rests first." "Ari invited a look at the picture." :after #("set-out") :pattern "ask ?thing about the picture")
 (Beat "detail-space" "detail-space" anwar.id "Anwar says the low table and tray are in the public shelter for this visit. He keeps the entrance clear and can make room for others. The family home is not part of this invitation." "Anwar explained the public space." :after #("set-out") :pattern "ask ?thing about the low places")
 (Beat "detail-return" "detail-return" noel.id "Noel says Ari asked for the hat back and the visitor gave it back. An invitation to hold it for one task does not last after Ari asks for it back." "Noel recalled Ari's changed invitation." :after #("withdraw") :pattern "ask ?thing about giving it back")
 (Beat "detail-choice" "detail-choice" noel.id "Noel says Ari can ask for the cloth to be held or put the hat on the tray while the visitor watches. Each choice lets Ari place the hat; neither means the visitor may take it again." "Noel explained the two new offers." :after #("ask-next") :pattern "ask ?thing what help changes")
 (Beat "detail-tray" "detail-tray" anwar.id "Anwar says the low tray is a separate place from the table. He can check its position without moving Ari's hat. Ari and Noel decide what happens to their own things." "Anwar explained the low tray." :after #("ask-next") :pattern "ask ?thing about the tray")
 ) :rooms [road.id shelter.id home.id] :closed [home.id] :cast {ari.id road.id noel.id road.id anwar.id road.id} :props {hat.id ari.id hands None cloth None table None tray None picture None card None high None note None}
 :local {hands (Entity "feature" "the visitor's hands" #("hands") "The visitor can briefly hold an offered thing here.") cloth (Entity "feature" "the soft cloth" #("cloth") "A soft cloth for Ari's hat if Ari chooses it.") table (Entity "feature" "the low table" #("table") "A low table in the public shelter.") tray (Entity "feature" "the low tray" #("tray") "A separate low tray within Ari's reach.") picture (Entity "feature" "Ari's picture" #("picture") "Ari's picture, offered for a look.") card (Entity "feature" "the space card" #("space card") "A separate card for Anwar's check of the low place.") high (Entity "feature" "the clear entrance" #("entrance") "The public shelter entrance stays clear.") note (Entity "feature" "the choice note" #("choice note") "A note of the help Ari chose.")}
 :fixtures [hat.id hands cloth table tray picture card high note] :open-holders {hands "in" table "on" tray "on" cloth "on"} :aliases {ari.id #("ari") noel.id #("noel") anwar.id #("anwar") hat.id #("rain hat" "hat")}
 :answers {"where is aris rain hat" hat-place "what help did ari invite" invitation "what happened to the cloth" cloth-state "what happened to the hat" result "where is the cloth" (fn [w] (at-item w cloth)) "where is aris picture" (fn [w] (at-item w picture))} :village v))
(defclass AriHatInvitation [story-type]
 (defn before-travel [self room]
  (when (or (= (.get self.positions hat.id) hands) (= (.get self.positions cloth) hands)) (raise (RuleError "Finish helping Ari before leaving the shelter.")))
  (.before-travel (super) room))
 (defn before-departure [self gate]
  (when (or (= (.get self.positions hat.id) hands) (= (.get self.positions cloth) hands)) (raise (RuleError "Finish helping Ari before leaving the shelter.")))
  (.before-departure (super) gate))
 (defn drop [self item]
  (when (= (.get self.positions item) hands)
   (raise (RuleError (if (= item hat.id) "Give the hat back to Ari so they can choose where it goes." "Hold the cloth open until Ari puts the hat down."))))
  (.drop (super) item))
 (defn play-beat [self beat]
  (cond
   (= beat.id "detail-own") (.play-beat (super) (beat._replace :reply (+ "Noel says the rain hat belongs to Ari and was not offered as a gift. " (hat-place self))))
   (= beat.id "detail-picture") (.play-beat (super) (beat._replace :reply (+ "Ari points to the picture and says, 'Look.' " (result self))))
   (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ (invitation self) " " (result self))))
   True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item hat.id) (+ "Ari's own rain hat. " (hat-place self)) (= item cloth) (+ "The soft cloth. " (cloth-state self)) True (.description (super) item))))
(setv story-type AriHatInvitation)
(setv walkthroughs {"cloth-end" #("ask noel about the hat" "ask ari about their hat" "ask anwar about a place" "visit the shelter with noel" "go to lime fold shelter" "set out the low places with anwar" "share the picture with ari" "hold the hat for ari" "unfold the cloth with noel" "give the hat back to ari" "ask what help is wanted with noel" "choose to hold the cloth with ari" "hold the cloth open with noel" "place the hat on the cloth with ari" "finish with the cloth place with noel") "tray-end" #("ask noel about the hat" "ask ari about their hat" "ask anwar about a place" "visit the shelter with noel" "go to lime fold shelter" "set out the low places with anwar" "share the picture with ari" "hold the hat for ari" "unfold the cloth with noel" "give the hat back to ari" "ask what help is wanted with noel" "choose to watch the tray with ari" "check the low tray with anwar" "place the hat on the tray with ari" "finish with the tray place with noel")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
