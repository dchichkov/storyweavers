"A First Turn Kept"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) counter (v.fact "haw-lane-lunch-room-soup-counter") room (v.one counter.id "building") road (v.one room.id "street") step (v.fact "haw-lane-lunch-room-back-step") usha (v.one room.id "stewards") kiran (v.fact "kiran-patel") meera (v.fact "meera-patel") dev (v.fact "dev-patel") token (v.fact "haw-lane-lunch-room-soup-counter-claim-token") k-place "soup-promise-kiran-place" m-place "soup-promise-meera-place" pot "soup-promise-pot" first "soup-promise-first-portion" second "soup-promise-second-portion" k-bowl "soup-promise-kiran-bowl" m-bowl "soup-promise-meera-bowl")
(assert (= "public" (get counter.fields "access")))
(assert (= "public" (get room.fields "access")))
(assert (= "public" (get step.fields "access")))
(assert (room.allowed? "manage" usha.id))
(assert (token.allowed? "shift" usha.id))
(assert (= counter.id (get (v.initial-placement token.id) 0)))
(assert (in usha.id (kiran.targets "parent")))
(assert (in usha.id (meera.targets "parent")))
(assert (in dev.id (kiran.targets "parent")))
(defn promise-answer [w] (cond (in "serve-meera-second" w.story) "Kiran received the promised first portion after returning; Meera waited and received the second." (in "serve-kiran-second" w.story) "Kiran released the first turn to Meera, and Usha served Kiran the second portion she kept." (in "promise-reserve" w.story) "Usha promised to keep Kiran's first place until they returned; Meera agreed to wait." (in "promise-release" w.story) "Kiran released first to Meera, and Usha promised to keep the second portion for Kiran." True "Usha has not yet made the counter promise for Kiran's choice."))
(defn servings-answer [w] (cond (in "serve-meera-second" w.story) "Kiran's bowl holds the first portion and Meera's holds the second." (in "serve-kiran-second" w.story) "Meera's bowl holds the first portion and Kiran's holds the kept second." (in "serve-kiran-first" w.story) "Kiran's bowl holds the first portion; the second remains in the pot for Meera." (in "serve-meera-first" w.story) "Meera's bowl holds the first portion; the second remains in the pot for Kiran." (in "prepare" w.story) "Both portions remain in the pot and both bowls are empty." True "The portions and bowls have not yet been prepared."))
(defn token-answer [w] (cond (= (.get w.positions token.id) k-place) "The lunch room token marks Kiran's first-turn place." (= (.get w.positions token.id) m-place) "The lunch room token marks Meera's first-turn place." (in "prepare" w.story) "Usha returned the lunch room token to its Soup Counter place." True "The claim token is kept at the Soup Counter."))
(setv story-type (connected-story "A First Turn Kept" road.id
 "Usha promised Kiran the first turn for soup, but Kiran needs a short visit to Dev at the Back Step while Meera is ready. Kiran can keep the first place until returning, or release it so Meera goes first if Usha keeps the second portion. Both children agree, and Usha must actually carry out the chosen promise."
 "Ask Kiran directly, hear Meera, and keep the chosen promise through both actual bowls."
 {"finish-reserve" #("finish-reserve" "Kiran receives the promised first portion and Meera the second.") "finish-release" #("finish-release" "Meera receives the released first turn and Kiran the kept second portion.")}
 #(
 (Beat "ask-usha" "ask-usha" usha.id
  "Usha runs the public lunch room. She promised Kiran the first turn for soup before learning that Kiran needs a short visit to Dev at the Back Step. Meera is ready now. The counter can serve only one bowl at a time, so Usha asks both children how to keep the promise with care rather than silently changing the order."
  "Usha runs the public lunch room." :pattern "ask ?thing about the soup turns")
 (Beat "ask-meera" "ask-meera" meera.id
  "Meera says she can wait until Kiran returns and takes the promised first turn. She would also accept going first if Kiran freely releases that place and Usha keeps a second portion for Kiran. She does not want Kiran's absence to be treated as giving up the turn."
  "Meera says she can wait until Kiran returns and takes the promised first turn." :pattern "ask ?thing about waiting" :after #("ask-usha"))
 (Beat "ask-kiran" "ask-kiran" kiran.id
  "Kiran says they need to speak briefly with Dev at the public Back Step. They want to know that Usha will not give away their promised place without asking. Kiran can either keep first place until they return or release it to Meera if the second portion is kept for them."
  "Kiran says they need to speak briefly with Dev at the public Back Step." :pattern "ask ?thing about the first turn" :after #("ask-meera"))
 (Beat "visit" "visit" usha.id
  "Usha brings Kiran and Meera into the public lunch room and to its Soup Counter. Dev is waiting at the public Back Step. Usha will handle the room's claim token; it is not offered to the visitor. The group will use it to mark the first turn for this agreement, not to pay or to make a claim about anyone else in line."
  "Usha brings Kiran and Meera into the public lunch room and to its Soup Counter." :pattern "visit the soup counter with ?thing" :after #("ask-kiran") :reveal #(#(usha.id counter.id) #(meera.id counter.id) #(kiran.id counter.id) #(dev.id step.id)))
 (Beat "prepare" "prepare" usha.id
  "At the counter Usha sets two separate portions in the soup pot and an empty bowl for each child. She places the room's claim token at Kiran's first-turn place, as promised. The second portion remains in the pot for the later turn. No soup has been served and neither child has lost a place."
  "At the counter Usha sets two separate portions in the soup pot and an empty bowl for each child." :pattern "prepare the two soup turns with ?thing" :after #("visit") :reveal #(#(k-place counter.id) #(m-place counter.id) #(pot counter.id) #(k-bowl counter.id) #(m-bowl counter.id) #(first pot) #(second pot) #(token.id k-place)))
 (Beat "check-token" "check-token" meera.id
  "Meera checks the actual claim token at Kiran's first-turn place. Usha says the token belongs to the lunch room and only marks this agreed place; she can move it if the people agree. Meera sees both empty bowls and the two separate portions still in the pot."
  "Meera checks the actual claim token at Kiran's first-turn place." :pattern "check the promised token with ?thing" :after #("prepare"))
 (Beat "step-out" "step-out" kiran.id
  "Kiran walks from the Soup Counter to the public Back Step to speak with Dev. Usha and Meera remain at the counter; the token stays at Kiran's first-turn place. The visitor may follow to ask Kiran directly. Their absence has not moved the token or served either bowl."
  "Kiran walks from the Soup Counter to the public Back Step to speak with Dev." :pattern "send kiran to the back step with ?thing" :after #("check-token") :reveal #(#(kiran.id step.id)))
 (Beat "hear-kiran" "hear-kiran" kiran.id
  "At the Back Step Kiran says Dev has heard their brief message. Kiran can keep the promised first place until returning, or release it so Meera may take the first portion now if Usha keeps the second portion for Kiran. Kiran asks for a definite answer, not a vague promise that there might be some left."
  "At the Back Step Kiran says Dev has heard their brief message." :pattern "ask ?thing about the two orders" :after #("step-out"))
 (Beat "choose-reserve" "choose-reserve" kiran.id
  "Kiran chooses to keep the promised first turn and asks Meera to wait until they return. Dev hears the choice. The actual token remains at Kiran's place, and both portions are still in the pot. The visitor can tell Usha and Meera; the choice does not itself serve a bowl."
  "Kiran chooses to keep the promised first turn and asks Meera to wait until they return." :pattern "choose to keep the first turn with ?thing" :after #("hear-kiran") :group "choice")
 (Beat "choose-release" "choose-release" kiran.id
  "Kiran explicitly releases the first turn to Meera, on the condition that Usha keep the second portion for Kiran. Dev hears the new terms. The token is still at Kiran's place until Usha makes the change, and both portions remain in the pot."
  "Kiran explicitly releases the first turn to Meera, on the condition that Usha keep the second portion for Kiran." :pattern "choose to release the first turn with ?thing" :after #("hear-kiran") :group "choice")
 (Beat "hear-meera-reserve" "hear-meera-reserve" meera.id
  "Meera hears that Kiran chose to keep first. She agrees to wait until Kiran returns and takes that turn."
  "Meera agreed to wait for Kiran's first turn." :pattern "tell meera kiran kept first with ?thing" :after #("choose-reserve"))
 (Beat "hear-meera-release" "hear-meera-release" meera.id
  "Meera hears that Kiran released first if Usha keeps the second portion. She agrees to those terms."
  "Meera agreed to Kiran's released turn with a kept portion." :pattern "tell meera kiran released first with ?thing" :after #("choose-release"))
 (Beat "promise-reserve" "promise-reserve" usha.id
  "Usha agrees that Kiran keeps first place and Meera agrees to wait. The claim token stays at Kiran's place, and neither portion is served while Kiran is at the Back Step. Usha promises that Kiran will be called back for the first bowl before Meera's turn."
  "Usha agrees that Kiran keeps first place and Meera agrees to wait." :pattern "promise the reserved first turn with ?thing" :after #("hear-meera-reserve"))
 (Beat "promise-release" "promise-release" usha.id
  "Usha accepts Kiran's released first turn and Meera's agreement. She moves the room's claim token from Kiran's first-turn place to Meera's, and promises to keep the second actual portion in the pot for Kiran. Moving the token does not itself serve Meera."
  "Usha accepts Kiran's released first turn and Meera's agreement." :pattern "promise the kept second portion with ?thing" :after #("hear-meera-release") :reveal #(#(token.id m-place)))
 (Beat "serve-meera-first" "serve-meera-first" usha.id
  "Usha serves the first actual portion from the pot into Meera's bowl. The second portion remains in the pot for Kiran, just as promised. Meera's bowl is at her place and the claim token marks her completed first turn. Kiran has not yet returned from the Back Step."
  "Usha serves the first actual portion from the pot into Meera's bowl." :pattern "serve meera first with ?thing" :after #("promise-release") :reveal #(#(first m-bowl)))
 (Beat "return-reserved" "return-reserved" kiran.id
  "You tell Kiran that Usha kept their promised first place. Kiran returns to the counter; no soup has yet been served."
  "Kiran returned for the promised first turn." :pattern "return for the first turn with ?thing" :after #("promise-reserve") :reveal #(#(kiran.id counter.id)))
 (Beat "return-released" "return-released" kiran.id
  "You tell Kiran that Meera went first and Usha kept the second portion. Kiran returns to the counter."
  "Kiran returned for the kept second portion." :pattern "return for the kept portion with ?thing" :after #("serve-meera-first") :reveal #(#(kiran.id counter.id)))
 (Beat "serve-kiran-first" "serve-kiran-first" usha.id
  "Usha checks that Kiran is back, then serves the first actual portion into Kiran's bowl. Meera has waited as agreed, and the second portion remains in the pot for her. The claim token still marks Kiran's completed first turn until Usha returns it."
  "Usha checks that Kiran is back, then serves the first actual portion into Kiran's bowl." :pattern "serve kiran first with ?thing" :after #("return-reserved") :reveal #(#(first k-bowl)))
 (Beat "serve-meera-second" "serve-meera-second" usha.id
  "Usha serves the remaining second portion into Meera's bowl and returns the lunch room claim token to its place at the Soup Counter. Kiran received the first bowl after returning; Meera waited and then received the second. The two empty turns have become two actual bowls."
  "Usha serves the remaining second portion into Meera's bowl and returns the lunch room claim token to its place at the Soup Counter." :pattern "serve meera second with ?thing" :after #("serve-kiran-first") :reveal #(#(second m-bowl) #(token.id counter.id)))
 (Beat "finish-reserve" "finish-reserve" meera.id
  "Meera checks the actual two bowls and the token back at its counter place. Kiran kept the promised first turn, and Meera received the second after waiting. Usha did not treat Kiran's short absence as permission to change the agreement."
  "Meera checks the actual two bowls and the token back at its counter place." :pattern "finish the reserved soup turns with ?thing" :after #("serve-meera-second") :group "ending")
 (Beat "serve-kiran-second" "serve-kiran-second" usha.id
  "After Kiran returns, Usha serves the kept second portion from the pot into Kiran's bowl. Meera already received the first. Usha returns the lunch room claim token to its place at the counter. The second portion was actually kept, not merely promised."
  "After Kiran returns, Usha serves the kept second portion from the pot into Kiran's bowl." :pattern "serve kiran the kept second portion with ?thing" :after #("return-released") :reveal #(#(second k-bowl) #(token.id counter.id)))
 (Beat "finish-release" "finish-release" kiran.id
  "Kiran checks that Meera received the first portion and they received the kept second portion. The claim token is back at the Soup Counter. Kiran released first place by agreement, and Usha kept the new promise instead of assuming that release meant no soup for Kiran."
  "Kiran checks that Meera received the first portion and they received the kept second portion." :pattern "finish the changed soup turns with ?thing" :after #("serve-kiran-second") :group "ending")
 (Beat "ask-token" "ask-token" usha.id
  "Usha says the claim token belongs to the lunch room and is kept at the Soup Counter. She may shift or lend it, but has not offered it to the visitor. For this one agreement she uses it to mark the first turn; a token alone does not say that a serving has happened."
  "Usha says the claim token belongs to the lunch room and is kept at the Soup Counter." :pattern "ask ?thing about the claim token" :after #("prepare"))
 (Beat "ask-pot" "ask-pot" meera.id
  "Meera says the pot has two separate portions for these two children. A place marker cannot make another portion. They need to say which person goes first and, if Kiran releases that turn, whether the second portion will actually be kept."
  "Meera says the pot has two separate portions for these two children." :pattern "ask ?thing about the portions" :after #("prepare"))
 (Beat "ask-promise" "ask-promise" meera.id
  "Meera says Usha promised Kiran the first turn. The group has not yet settled what will happen while Kiran is away."
  "Meera recalls Usha's original promise." :pattern "ask ?thing about the promise" :after #("prepare"))
 ) :rooms [road.id room.id counter.id step.id] :cast {usha.id road.id kiran.id road.id meera.id road.id dev.id step.id}
 :props {token.id counter.id k-place None m-place None pot None first None second None k-bowl None m-bowl None}
 :local {k-place (Entity "feature" "Kiran's first turn place" #("kirans place" "kiran place") "The place marking Kiran's first turn.") m-place (Entity "feature" "Meera's first turn place" #("meeras place" "meera place") "The place marking Meera's first turn.") pot (Entity "feature" "the two portion soup pot" #("soup pot" "pot") "The pot holding the two separate portions.") first (Entity "feature" "the first soup portion" #("first portion") "The portion to be served first.") second (Entity "feature" "the second soup portion" #("second portion") "The portion to be served second.") k-bowl (Entity "feature" "Kiran's soup bowl" #("kirans bowl" "kiran bowl") "Kiran's separate bowl.") m-bowl (Entity "feature" "Meera's soup bowl" #("meeras bowl" "meera bowl") "Meera's separate bowl.")}
 :fixtures [token.id k-place m-place pot first second k-bowl m-bowl] :open-holders {k-place "on" m-place "on" pot "in" k-bowl "in" m-bowl "in"} :aliases {usha.id #("usha") kiran.id #("kiran") meera.id #("meera") dev.id #("dev") token.id #("claim token" "token")}
 :answers {"what promise did usha keep" promise-answer "where are the soup portions" servings-answer "where is the claim token" token-answer} :village v))
(defclass SoupPromise [story-type]
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "serve-meera-first") (not (in "promise-release" self.story))) "First agree to release Kiran's first turn and keep the second portion.")
      (when (and (= beat.id "serve-meera-second") (not (in "serve-kiran-first" self.story))) "First serve Kiran the promised first portion.")
      (when (and (in beat.id #("serve-kiran-first" "serve-kiran-second")) (!= (.get self.positions kiran.id) counter.id)) "First ask Kiran to return from the Back Step.")
      (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-pot") (or (in "serve-kiran-first" self.story) (in "serve-meera-first" self.story))) (.play-beat (super) (beat._replace :reply (servings-answer self)))
        (and (= beat.id "ask-promise") (or (in "promise-reserve" self.story) (in "promise-release" self.story))) (.play-beat (super) (beat._replace :reply (promise-answer self)))
        (and (= beat.id "ask-promise") (or (in "hear-meera-reserve" self.story) (in "hear-meera-release" self.story))) (.play-beat (super) (beat._replace :reply "Meera accepted Kiran's choice; Usha has not yet made the matching counter promise."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item first) (cond (= (.get self.positions first) pot) "The first portion remains in the soup pot." (= (.get self.positions first) k-bowl) "The first portion is in Kiran's bowl." True "The first portion is in Meera's bowl.")
        (= item second) (cond (= (.get self.positions second) pot) "The second portion remains in the soup pot." (= (.get self.positions second) k-bowl) "The second portion is in Kiran's bowl." True "The second portion is in Meera's bowl.")
        (= item k-bowl) (cond (= (.get self.positions first) k-bowl) "Kiran's bowl holds the first portion." (= (.get self.positions second) k-bowl) "Kiran's bowl holds the kept second portion." True "Kiran's bowl is empty.")
        (= item m-bowl) (cond (= (.get self.positions first) m-bowl) "Meera's bowl holds the first portion." (= (.get self.positions second) m-bowl) "Meera's bowl holds the second portion." True "Meera's bowl is empty.")
        (= item pot) (cond (and (= (.get self.positions first) pot) (= (.get self.positions second) pot)) "The pot holds both separate portions." (= (.get self.positions second) pot) "The pot holds the second portion." True "The two portions have left the pot.")
        (= item token.id) (token-answer self)
        (= item k-place) (if (= (.get self.positions token.id) k-place) "Kiran's first-turn place holds the lunch room claim token." "Kiran's place does not hold the claim token.")
        (= item m-place) (if (= (.get self.positions token.id) m-place) "Meera's first-turn place holds the lunch room claim token." "Meera's place does not hold the claim token.")
        True (.description (super) item))))
(setv story-type SoupPromise entry-room road.id anchor-facts #("haw-lane-lunch-room-soup-counter" "haw-lane-lunch-room-soup-counter-claim-token" "haw-lane-lunch-room-back-step" "haw-lane-lunch-room" "well-steps" "usha-patel" "kiran-patel" "meera-patel" "dev-patel")
 walkthroughs {"finish-reserve" #("ask usha about the soup turns" "ask meera about waiting" "ask kiran about the first turn" "visit the soup counter with usha" "go to haw lane lunch room" "go to soup counter" "prepare the two soup turns with usha" "check the promised token with meera" "send kiran to the back step with kiran" "go to haw lane lunch room" "go to back step" "ask kiran about the two orders" "choose to keep the first turn with kiran" "go to haw lane lunch room" "go to soup counter" "tell meera kiran kept first with meera" "promise the reserved first turn with usha" "go to haw lane lunch room" "go to back step" "return for the first turn with kiran" "go to haw lane lunch room" "go to soup counter" "serve kiran first with usha" "serve meera second with usha" "finish the reserved soup turns with meera")
 "finish-release" #("ask usha about the soup turns" "ask meera about waiting" "ask kiran about the first turn" "visit the soup counter with usha" "go to haw lane lunch room" "go to soup counter" "prepare the two soup turns with usha" "check the promised token with meera" "send kiran to the back step with kiran" "go to haw lane lunch room" "go to back step" "ask kiran about the two orders" "choose to release the first turn with kiran" "go to haw lane lunch room" "go to soup counter" "tell meera kiran released first with meera" "promise the kept second portion with usha" "serve meera first with usha" "go to haw lane lunch room" "go to back step" "return for the kept portion with kiran" "go to haw lane lunch room" "go to soup counter" "serve kiran the kept second portion with usha" "finish the changed soup turns with kiran")})
(setv optional-walkthroughs {"finish-reserve" #("ask usha about the soup turns" "ask meera about waiting" "ask kiran about the first turn" "visit the soup counter with usha" "go to haw lane lunch room" "go to soup counter" "prepare the two soup turns with usha" "ask usha about the claim token" "ask meera about the portions" "check the promised token with meera" "send kiran to the back step with kiran" "go to haw lane lunch room" "go to back step" "ask kiran about the two orders" "choose to keep the first turn with kiran" "go to haw lane lunch room" "go to soup counter" "tell meera kiran kept first with meera" "ask meera about the promise" "promise the reserved first turn with usha" "go to haw lane lunch room" "go to back step" "return for the first turn with kiran" "go to haw lane lunch room" "go to soup counter" "serve kiran first with usha" "serve meera second with usha" "finish the reserved soup turns with meera")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
