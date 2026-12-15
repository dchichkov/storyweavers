"Em and Ivo agree on how a pocket tin may be used in their game."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) em (v.fact "em-daw") ivo (v.fact "ivo-daw") nell (v.fact "nell-reed") tin (v.fact "em-daw-pocket-tin") home (v.one em.id "home") road (v.one home.id "street") table "tin-agreement-table" paper "tin-agreement-folded-card" lid "tin-agreement-lid" shut "tin-agreement-shut" open-place "tin-agreement-open" first "tin-agreement-first-place" second "tin-agreement-second-place" wait "tin-agreement-wait-place" agree-note "tin-agreement-keep-note" game-note "tin-agreement-game-note")
(assert (= em.id (tin.one "owner")))
(assert (= home.id (tin.one "kept-at")))
(assert (= #(home.id "shelf") (v.initial-placement tin.id)))
(assert (tin.allowed? "take" em.id))
(assert (tin.allowed? "lend" em.id))
(assert (not (tin.allowed? "take" ivo.id)))
(assert (= em.id (ivo.one "parent")))
(assert (in nell.id (em.targets "neighbor")))
(assert (= "family" (get home.fields "access")))
(setv asking-card "nell-owner-asking-card"
      asking-detail "Nell's card for the picture rail on Maple Drive. ASK THE OWNER. AGREE WHAT TO SHOW. GIVE IT BACK WHEN ASKED.")
(defn paper-answer [w]
 (cond (= (.get w.positions paper) tin.id) (if (= (.get w.positions lid) open-place) "Ivo's folded card is inside Em's open tin. Em agreed to leave it folded and return it on request." "Ivo's folded card is inside Em's closed tin. Em agreed to leave it folded and return it on request.") (= (.get w.positions paper) ivo.id) "Ivo has his own folded card; its contents have not been shown." True "Ivo has not yet brought out his folded game card."))
(defn tin-answer [w]
 (cond (= (.get w.positions tin.id) ivo.id) "Ivo has Em's tin for the agreed game and will return it afterward." (= (.get w.positions tin.id) first) "The tin is at the first speaking place during the agreed game." (= (.get w.positions tin.id) second) "The tin is at the second speaking place during the agreed game." (= (.get w.positions tin.id) em.id) (if (= (.get w.positions lid) open-place) (if (= (.get w.positions paper) tin.id) "Em holds their open tin with Ivo's folded card inside." "Em has their tin open for Ivo to place his card, if he chooses.") "Em has their own closed tin.") (= (.get w.positions tin.id) home.id) "Em's tin is at their family home." True "Em has not yet set out the tin."))
(defn agreement-answer [w]
 (cond (in "close-tin" w.story) "Em agreed to leave Ivo's card folded and return it on request; Ivo placed it in the tin, and Em closed the tin." (in "place-card" w.story) "Em agreed to leave the card folded and return it on request; Ivo placed it in the open tin." (in "accept-keeping" w.story) "Em agreed to leave the card folded and return it on request; Ivo has not yet placed it in the tin." (in "return-tin" w.story) "Em lent the tin for the agreed passing game; Ivo returned it. His folded card stayed with him." (in "agree-game" w.story) "Em agreed to lend the tin for this game, and Ivo agreed to return it afterward. His card remains his." (in "choose-keep" w.story) "Ivo wants the keeping agreement, but Em has not yet accepted it." (in "choose-game" w.story) "Ivo chose to keep his card and ask to use the tin for a game; Em has not yet lent it." True "No keeping agreement or game loan has been made."))
(setv base (connected-story "A Tin for the Turn" road.id
 "On Church Spinney, Em brings their own pocket tin outside. Their child Ivo has a folded game card he does not want anyone to open without asking. He can ask Em to keep the card under an explicit agreement, or keep it himself and ask to borrow the tin briefly for a different passing game. Both decisions remain with their owners."
 "Hear what Ivo and Em want, make an agreement they both accept, and carry out the agreed action."
 {"finish-keep" #("finish-keep" "Ivo places his folded card in Em's tin under their agreement.") "finish-game" #("finish-game" "Ivo keeps his card and returns the tin after the passing game.")}
 #(
 (Beat "ask-em" "ask-em" em.id
 "Em lives at 23 Church Spinney with their children Ivo and Alda. Their own pocket tin normally stays on a shelf at home. Today Em has brought it outside in their hand. ‘I thought it might be useful for a small game,’ they tell you. ‘It is mine to offer, but that does not give me a say over something Ivo brings.’ Nell, a neighbor, is nearby and offers to listen."
 "Em brought their own tin outside and will ask before using Ivo's card." :pattern "ask ?thing about the tin")
 (Beat "ask-ivo" "ask-ivo" ivo.id
 "Ivo, who is nine, shows the outside of a small folded card. ‘I made a game for later,’ he says. ‘I don't want the inside shown before I choose.’ He keeps the card in his hand. Em says they can discuss keeping it safe without opening it, and Nell says she will not ask to see the inside. No one has been given the card."
 "Ivo keeps his folded card private and has not given it away." :after #("ask-em") :pattern "ask ?thing about the folded card")
 (Beat "ask-nell" "ask-nell" nell.id
 "Nell asks whether Ivo wants the card put somewhere or would rather keep it. ‘I haven't decided,’ Ivo replies. Em notices that the tin might hold the folded card, but does not reach for it. Nell suggests first saying who may do what and when the card comes back. Ivo agrees that hearing the plan before a move would help him choose."
 "Nell suggests agreeing on the action and return before moving the card." :after #("ask-ivo") :pattern "ask ?thing about the plan")
 (Beat "set-work" "set-work" em.id
 "Em sets a small table on Church Spinney and holds their closed tin above it. Ivo keeps his own folded card. Nell marks two separate speaking places beside the table for a possible passing game. She does not put anything in the tin or read the card. Em says the visitor is welcome at the outside table; the family's home remains private."
 "The tin, folded card and two speaking places are set out." :after #("ask-nell") :pattern "set the outside game with ?thing" :reveal #(#(table road.id) #(tin.id em.id) #(shut tin.id) #(open-place table) #(lid shut) #(paper ivo.id) #(first table) #(second table) #(wait table)))
 (Beat "ask-boundary" "ask-boundary" ivo.id
 "Ivo says the folded card is his and he does not want anyone to open it now. ‘I might ask to get it back before the game,’ he adds. Em repeats those two points: leave it folded and return it whenever Ivo asks. They have not yet made a promise or taken the card. Nell asks Ivo whether hearing those words would make the tin an option; he says he wants to decide after Em answers."
 "Ivo asks that the card stay folded and be returned on request." :after #("set-work") :pattern "ask ?thing what he needs")
 (Beat "ask-owner" "ask-owner" em.id
 "Em says the tan tin belongs to them and normally stays at their family's home. They can lend it for a particular game or hold Ivo's folded card if both agree. ‘I will not take his card just because it fits,’ Em says. Ivo looks at the closed tin while keeping the card himself. Neither a loan nor a keeping agreement has happened yet."
 "Em can offer their tin but has not yet received Ivo's card." :after #("ask-boundary") :pattern "ask ?thing who owns the tin")
 (Beat "offer-keeping" "offer-keeping" em.id
 "Em offers one possible arrangement: they would keep the tin closed after Ivo places his card, leave the card folded, and give it back whenever he asks. ‘You can say no,’ they tell him. Ivo says he wants to think about that offer; he has not placed the card or asked Em to open the tin. Nell checks that Em is offering a choice, not claiming the card."
 "Em offers a keeping agreement without taking the card." :after #("ask-owner") :pattern "hear the keeping offer from ?thing")
 (Beat "offer-game" "offer-game" nell.id
 "Nell suggests a different use: Ivo could keep his card and ask Em to lend the empty closed tin as a passing object. The person holding the tin would make one short game move, then pass it to the other speaking place. Em says they would decide whether to lend it when asked, and Ivo would decide whether to accept the return condition. Nobody has moved the tin for the game yet."
 "Nell offers a passing game that does not use Ivo's card." :after #("offer-keeping") :pattern "hear the passing game from ?thing")
 (Beat "check-card" "check-card" ivo.id
 "Ivo shows the folded outside of the card without opening it. It is small enough to try in the tin, but Em stops short of claiming it fits: the tin is closed and no placement has been made. ‘I can keep holding it while we talk,’ Ivo says. Nell agrees that the contents do not need to be known to decide who may handle the folded card."
 "Ivo keeps the card folded; no one has tested it in the closed tin." :after #("offer-game") :pattern "check the folded card with ?thing")
 (Beat "check-game" "check-game" nell.id
 "Nell points to the two speaking places. One is for Em's move and the other for Ivo's. A person with the tin can say a word, then carry the tin to the other place; the other person can answer there. Neither place contains a promise about the folded card. Ivo says he likes having an option that lets him keep it in his own hand."
 "The separate game places support a passing turn without using the card." :after #("check-card") :pattern "check the game places with ?thing")
 (Beat "discuss" "discuss" ivo.id
 "Ivo considers the choices aloud. If he wants Em to keep the card, he first needs Em to agree to leave it folded and return it whenever he asks; even then he will place it himself only if he wants. If he chooses the passing game, he can keep his card and ask for a limited tin loan. Em says both are real choices and they will answer the request he makes."
 "Ivo can request keeping terms or a separate limited game loan." :after #("check-game") :pattern "discuss the two requests with ?thing")
 (Beat "choose-keep" "choose-keep" ivo.id
 "Ivo says he would like to use Em's tin for his folded card, but only under the terms they discussed. ‘Please leave it folded, keep the tin closed after I put it in, and give it back whenever I ask,’ he says. Em listens before answering. Ivo still holds the card and the tin is still closed in Em's hand."
 "Ivo requested specific keeping terms; Em has not yet agreed." :after #("discuss") :group "choice" :pattern "request the keeping terms with ?thing")
 (Beat "accept-keeping" "accept-keeping" em.id
 "Em answers Ivo directly: ‘Yes. I will leave your card folded, close the tin after you put it in, and give the card back whenever you ask.’ Ivo says that is the agreement he wanted, but he will decide whether to place the card once the tin is open. Nell repeats the return condition; Em confirms it. The card remains with Ivo and the tin remains closed."
 "Em accepted the keeping terms; Ivo still holds his card." :after #("choose-keep") :pattern "answer the keeping request with ?thing")
 (Beat "open-tin" "open-tin" em.id
 "Em opens their own tin and holds it for Ivo. Its empty inside is visible; nothing has been put in it by this action. ‘Would you still like to put it here?’ they ask. Ivo says yes, but keeps hold of the folded card for this moment. Nell notes that the promise was spoken before the tin opened, and the card has not yet moved."
 "Em opened the empty tin after agreeing; Ivo still holds the card." :after #("accept-keeping") :pattern "open the tin for ivo with ?thing" :reveal #(#(lid open-place)))
 (Beat "place-card" "place-card" ivo.id
 "Ivo chooses to place his own folded card inside Em's open tin. It fits without being unfolded, and he lets go only after seeing where it rests. Em holds the tin still and does not touch the card's inside. ‘I can ask for it whenever I want,’ Ivo says. Em agrees again; the tin remains open so the group can inspect the actual placement."
 "Ivo placed his folded card in the open tin under the agreement." :after #("open-tin") :pattern "place the folded card with ?thing" :reveal #(#(paper tin.id)))
 (Beat "close-tin" "close-tin" em.id
 "Em asks Ivo whether to close the tin now. ‘Yes, please,’ he says. Em closes the lid over his folded card and holds the tin. Ivo can no longer see the card through the closed lid, but the agreed return condition still holds. Nell writes a short note of the two terms without writing or guessing the card's private contents."
 "Em closed the tin after Ivo agreed; his card remains inside." :after #("place-card") :pattern "close the tin with ?thing" :reveal #(#(lid shut) #(agree-note table)))
 (Beat "share-asking-card" "share-asking-card" nell.id
 "Nell asks about making a separate card for people who show pictures at the rail on Maple Drive. ‘Write what we did before I put it in,’ Ivo says. ‘Ask me first, agree what you can show, then give it back if I ask.’ Em agrees. Nell writes those steps on a new card and puts it in your hand. Ivo's folded card stays in Em's closed tin."
 "Nell gave the visitor a separate card for asking before a showing." :after #("close-tin") :pattern "ask ?thing for an asking card" :reveal #(#(asking-card "pack")))
 (Beat "finish-keep" "finish-keep" ivo.id
 "Ivo reads Nell's note: LEAVE FOLDED; RETURN WHEN IVO ASKS. ‘That is what I meant,’ he says. Em keeps the closed tin with his folded card inside and repeats that Ivo may ask for it back. No one opens the card or claims what it contains. The tin still belongs to Em; Ivo's card remains his."
 "Ivo's card stays in Em's closed tin under the agreed terms." :after #("close-tin") :pattern "finish the keeping agreement with ?thing")
 (Beat "choose-game" "choose-game" ivo.id
 "Ivo decides to keep his folded card in his own hand. Instead, he asks Em whether he may borrow the closed tin for the passing game Nell described. ‘You can say no,’ he adds. Em has not yet answered, and Ivo does not take the tin while waiting. Nell points to the two speaking places and keeps them empty."
 "Ivo asked for a game loan while keeping his own card." :after #("discuss") :group "choice" :pattern "request the passing game with ?thing")
 (Beat "agree-game" "agree-game" em.id
 "Em says Ivo may borrow their closed tin for this one game if he returns it to them afterward. Ivo agrees to that return and says he will keep his folded card separate. Em offers the tin in their hand but has not passed it yet. Nell repeats the limits: one game, then the same tin goes back to Em."
 "Em and Ivo agreed to a one-game loan and return." :after #("choose-game") :pattern "agree to the game loan with ?thing")
 (Beat "lend-tin" "lend-tin" em.id
 "Em hands their closed tin to Ivo for the agreed game. Ivo keeps his folded card in his other hand. He thanks Em and checks that the tin is still closed; they have not put his card inside. Nell points to the first speaking place but waits for Ivo to choose the first move. The original tin is now actually with Ivo."
 "Em lent the actual tin to Ivo for the agreed game." :after #("agree-game") :pattern "lend the tin for the game with ?thing" :reveal #(#(tin.id ivo.id)))
 (Beat "first-turn" "first-turn" ivo.id
 "Ivo puts the closed tin at the first speaking place and says ‘river.’ He keeps his folded card with him. Em listens from the other place; Nell asks whether Em would like the next turn. ‘Yes, pass it to me,’ Em says. The tin remains at the first place long enough to inspect before anyone moves it."
 "Ivo placed the tin at the first speaking place for his turn." :after #("lend-tin") :pattern "make the first tin turn with ?thing" :reveal #(#(tin.id first)))
 (Beat "second-turn" "second-turn" ivo.id
 "Ivo carries the same closed tin to the second speaking place for Em, who asked for the next turn. Em says ‘bridge’ and points back toward Ivo. Nell can see that the tin moved to the other place and that Ivo's card stayed with him. Em says the pair of words makes a beginning for a game, without requiring anyone to read the private card."
 "The tin moved to the second speaking place for Em's turn." :after #("first-turn") :pattern "pass the tin to em with ?thing" :reveal #(#(tin.id second)))
 (Beat "return-tin" "return-tin" ivo.id
 "When the one game ends, Ivo picks up the same closed tin and hands it back to Em as agreed. Em accepts it and thanks him. Ivo's folded card remains in his own hand and was never placed inside the tin. Nell writes ONE GAME; TIN RETURNED on a separate note, then asks both players whether that describes what they did. They agree."
 "The game ended and Ivo returned Em's original tin." :after #("second-turn") :pattern "return the game tin with ?thing" :reveal #(#(tin.id em.id) #(game-note table)))
 (Beat "finish-game" "finish-game" nell.id
 "Nell reads the game note back. Em holds their own closed tin again; Ivo keeps his folded card, still private. Ivo says he enjoyed making a game without putting the card away, and Em says a loan for one game did not give anyone permission to open Ivo’s card. The players may make another agreement another time."
 "Ivo kept his card and returned the tin after the agreed game." :after #("return-tin") :pattern "finish the passing game with ?thing")
 (Beat "ask-privacy-late" "ask-privacy-late" ivo.id
 "Ivo says the folded card is his and he did not show its inside during this visit. He wanted people to ask before opening it. The group discussed keeping and a passing game as separate possibilities; neither required him to reveal what he wrote. He thanks Nell for not guessing the private part."
 "Ivo recalls his rule about the card." :after #("discuss") :pattern "ask ?thing about the private card")
 (Beat "ask-offer-late" "ask-offer-late" em.id
 "Em remembers offering to keep Ivo's card folded and return it whenever he asks, if he wanted that arrangement. They also said they could consider a separate game loan. ‘An offer is not the same as moving his card or lending my tin,’ Em says. Both actions need both people to agree."
 "Em distinguishes a proposed arrangement from an agreed move." :after #("discuss") :pattern "ask ?thing about the earlier offer")
 (Beat "ask-places-late" "ask-places-late" nell.id
 "Nell says the two speaking places were set out for a possible passing game. They are separate from Ivo's folded card and do not give anyone permission to open it. In the game one player moves the tin to the other person's place after that person asks for a turn. ‘The people can still agree on when to stop,’ she adds."
 "Nell describes the possible passing game and its separate places." :after #("discuss") :pattern "ask ?thing about the speaking places")
 ) :rooms [road.id home.id] :cast {em.id road.id ivo.id road.id nell.id road.id}
 :props {tin.id home.id table None paper None lid None shut None open-place None first None second None wait None agree-note None game-note None asking-card None}
 :local {asking-card (Entity "item" "Nell's asking card" #("asking card") asking-detail)
         table (Entity "feature" "outside game table" #("table" "game table") "The table on Church Spinney for the family's outside game.") paper (Entity "item" "Ivo's folded game card" #("folded card" "game card") "Ivo's card is folded; its inside is private.") lid (Entity "feature" "pocket tin lid" #("lid" "tin lid") "The lid of Em's pocket tin.") shut (Entity "feature" "closed tin position" #("closed position") "The place where the lid covers the tin.") open-place (Entity "feature" "open lid position" #("open position") "The place for the lid while Em holds the tin open.") first (Entity "feature" "first speaking place" #("first place") "The first place for the tin in the passing game.") second (Entity "feature" "second speaking place" #("second place") "The second place for the tin in the passing game.") wait (Entity "feature" "waiting place" #("waiting place") "A clear place beside the two game positions.") agree-note (Entity "item" "keeping agreement note" #("keeping note") "LEAVE FOLDED; RETURN WHEN IVO ASKS.") game-note (Entity "item" "game loan note" #("game note") "ONE GAME; TIN RETURNED.")}
 :fixtures [tin.id table paper lid shut open-place first second wait agree-note game-note] :open-holders {table "on" tin.id "in" shut "on" open-place "on" first "on" second "on" wait "on"} :aliases {em.id #("em") ivo.id #("ivo") nell.id #("nell") tin.id #("tin" "pocket tin")} :answers {"card" paper-answer "tin" tin-answer "agreement" agreement-answer "where is the tin" (fn [w] (at-item w tin.id))} :village v))
(defclass TinAgreement [base]
 (defn before-travel [self target]
  (when (= target home.id) (raise (RuleError "This is the family's home; today's game is outside.")))
  (.before-travel (super) target))
 (defn here? [self id]
  (if (and (= id paper) (= (.get self.positions paper) tin.id) (= (.get self.positions lid) shut)) False
   (do (setv pos (.get self.positions id) seen #{id})
    (while (and (in pos #(tin.id shut em.id ivo.id)) (not (in pos seen))) (.add seen pos) (setv pos (.get self.positions pos)))
    (or (= pos self.location) (.here? (super) id)))))
 (defn description [self id]
  (if (= id tin.id)
   (cond (and (= (.get self.positions lid) open-place) (= (.get self.positions paper) tin.id)) "Em's tin is open; Ivo's folded card is inside." (= (.get self.positions lid) open-place) "Em's tin is open and empty." (= (.get self.positions lid) shut) "Em's pocket tin is closed." True "Em's pocket tin, normally kept at the family home.")
   (.description (super) id))))
(setv story-type TinAgreement entry-room road.id anchor-facts #("em-daw-pocket-tin" "em-daw" "ivo-daw" "nell-reed" "dovecote-23-church-spinney" "church-spinney"))
(setv common #("ask em about the tin" "ask ivo about the folded card" "ask nell about the plan" "set the outside game with em" "ask ivo what he needs" "ask em who owns the tin" "hear the keeping offer from em" "hear the passing game from nell" "check the folded card with ivo" "check the game places with nell" "discuss the two requests with ivo"))
(setv walkthroughs {"finish-keep" (+ common #("request the keeping terms with ivo" "answer the keeping request with em" "open the tin for ivo with em" "place the folded card with ivo" "close the tin with em" "finish the keeping agreement with ivo")) "finish-game" (+ common #("request the passing game with ivo" "agree to the game loan with em" "lend the tin for the game with em" "make the first tin turn with ivo" "pass the tin to em with ivo" "return the game tin with ivo" "finish the passing game with nell"))})
(setv optional-walkthroughs {"finish-keep" (+ common #("ask ivo about the private card" "ask em about the earlier offer" "ask nell about the speaking places" "request the keeping terms with ivo" "answer the keeping request with em" "open the tin for ivo with em" "place the folded card with ivo" "close the tin with em" "ask nell for an asking card" "finish the keeping agreement with ivo"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
