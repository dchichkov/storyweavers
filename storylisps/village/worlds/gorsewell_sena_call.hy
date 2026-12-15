"Sena and Ott find a way to share the call."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) sena (village.fact "sena-yildiz") ott (village.fact "ott-piper") eva (village.fact "eva-piper") pencil (village.fact "sena-yildiz-pencil") home (village.one sena.id "home") street (village.one home.id "street") cue "sena-call-cue" round-card "sena-round-card" turn "sena-call-turn")
(assert (= (get sena.fields "role") "student"))
(assert (in ott.id (eva.targets "child")))
(assert (= (pencil.one "owner") sena.id))
(assert (pencil.allowed? "lend" sena.id))
(assert (not (pencil.allowed? "take" ott.id)))
(setv entry-room street.id anchor-facts #("sena-yildiz" "sena-yildiz-pencil" "ott-piper" "eva-piper" "gorsewell-25-haw-lane" "haw-lane"))
(defn result [w] (cond (in "solo-end" w.story) "Ott called the two taps and raised-hand stop himself, using Sena's cue card; Sena waited for his signal." (in "pair-end" w.story) "Ott called the taps and Sena gave the stop signal; both kept a turn in the round." True "Sena and Ott have not finished the calling round."))
(defn need [w] (if (in "heard-ott" w.story) "Ott wants his own calling turn but is unsure when to stop; Sena promised to let him call." "Ott has not yet explained what he wants from the round."))
(setv story-type
 (connected-story "Ott's Turn to Call" street.id
  "Sena promised Ott that he could call a round of their tapping game on Haw Lane. A caller says when to tap twice and when to raise a hand to stop. Ott wants the turn, but lost his place last time and is unsure about the stop. Eva asks them to practice. Sena can make a cue that lets Ott call both parts, or they can split the call so Ott gives the taps and Sena gives the stop."
  "Hear Ott's concern, practice the rule, and let the pair choose how to call the round."
  {"solo-end" #("ott-calls" "Ott called both parts using a cue.") "pair-end" #("shared-call" "Ott and Sena shared the call.")}
  #((Beat "heard" "ask-game" sena.id
      "Sena says, ‘I promised Ott he could call a round. The rule is two taps, then a raised hand to stop; the players wait for the hand before starting another round.’ Eva asks whether Ott wants to be the caller now. Sena says she will ask him rather than decide for him."
      "Sena promised Ott a calling turn with two taps and a stop." :pattern "ask ?thing about the game")
    (Beat "heard-ott" "ask-turn" ott.id
      "Ott says, ‘I want to call, but last time I forgot when to stop and everyone kept tapping.’ Sena says he can use a picture cue for both parts, or ask her to give the stop after his two taps. ‘You still get to call,’ she says. Ott wants to try the rule before choosing."
      "Ott wants a calling turn and help knowing when to stop." :after #("heard") :pattern "ask ?thing about the turn")
    (Beat "practice" "practice-rule" eva.id
      "Eva taps twice on the separate practice card and raises her hand. Ott follows the two taps and stops at the raised hand. Sena tries next; Ott notices when she gives a third tap before the signal and asks her to begin again. Sena does. They have practiced the rule; Ott has not yet chosen who gives the stop."
      "Ott and Sena practiced two taps and the raised-hand stop." :after #("heard-ott") :reveal #(#(round-card street.id)) :pattern "practice the rule with ?thing")
    (Beat "heard-choice" "ask-choice" ott.id
      "Ott says calling both parts with a cue would be his own full turn, though he may need time to look at the card. Sharing the call would let Sena give the stop if he wants help, but that part would not be his alone. Sena offers either plan and waits for Ott to choose."
      "Ott can call alone with a cue or share the stop with Sena." :after #("practice") :pattern "ask ?thing about the two ways")
    (Beat "detail-promise" "detail-promise" sena.id
      "Sena promised Ott a turn as caller after he watched the last round. She wants him to choose how much help he uses. Eva asks her not to take over merely because he pauses to think. Sena says she can wait for him to check a cue or share a part if he asks."
      "Sena and Ott discussed promise." :after #("heard-choice") :pattern "ask ?thing about the promise")
    (Beat "detail-last" "detail-last" ott.id
      "Ott says he called the taps last time, then forgot the hand signal. The other players kept tapping until Sena stopped them. He felt as though his turn had gone wrong. Eva says they can practice the stop without pretending the earlier round went differently."
      "Sena and Ott discussed last." :after #("heard-choice") :pattern "ask ?thing about last time")
    (Beat "detail-rule" "detail-rule" eva.id
      "Eva repeats the rule: two taps, then the caller raises a hand and the players stop. A new round begins only when the caller starts it. Ott asks whether a third tap should count. Eva says no; they can stop and begin the practice again, as Sena just did."
      "Sena and Ott discussed rule." :after #("heard-choice") :pattern "ask ?thing about the rule")
    (Beat "detail-stop" "detail-stop" ott.id
      "Ott can raise his hand, but he is unsure when to do it after calling two taps. A card with two dots and a hand could remind him. Or Sena could wait for his two taps and give the stop herself. Ott likes having the choice rather than being told he cannot call."
      "Sena and Ott discussed stop." :after #("heard-choice") :pattern "ask ?thing about the stop")
    (Beat "detail-cue" "detail-cue" sena.id
      "Sena can draw a separate cue card with her own pencil. Two dots stand for the taps and a hand stands for the stop. If Ott calls alone, he can hold it; if they share, Sena can keep it where both can see. The cue helps them remember but is not itself the caller."
      "Sena and Ott discussed cue." :after #("heard-choice") :pattern "ask ?thing about the cue")
    (Beat "detail-pencil" "detail-pencil" sena.id
      "Sena owns the pencil and may lend it, but she will draw the cue herself today. Ott does not need to take it. She can give or lend a separate card for the round and keep the pencil. Eva asks Ott to point to the card rather than mark Sena’s pencil."
      "Sena and Ott discussed pencil." :after #("heard-choice") :pattern "ask ?thing about the pencil")
    (Beat "detail-alone" "detail-alone" ott.id
      "Ott likes the idea of saying both taps and giving the stop. He asks everyone to wait if he needs a moment to look at the card. Sena agrees. The full call gives him both parts, while the cue and the extra time help him keep his place."
      "Sena and Ott discussed alone." :after #("heard-choice") :pattern "ask ?thing about calling both parts")
    (Beat "detail-together" "detail-together" ott.id
      "Ott says he might ask Sena to give the stop if he is unsure. He still wants to say the two taps himself. Sena agrees she will not raise her hand until he finishes them. Sharing means the stop is her action, not something they should credit to Ott."
      "Sena and Ott discussed together." :after #("heard-choice") :pattern "ask ?thing about sharing the call")
    (Beat "detail-mistake" "detail-mistake" eva.id
      "Eva says a third tap before the stop is a reason to pause and try the rule again. It does not end anyone’s chance to call. Ott noticed Sena’s extra tap in practice and asked to restart. Sena says that showed he was listening to the rule, even while learning the call."
      "Sena and Ott discussed mistake." :after #("heard-choice") :pattern "ask ?thing about another mistake")
    (Beat "detail-wait" "detail-wait" sena.id
      "Sena says she can wait while Ott finds the next mark on the cue. Eva agrees not to fill a silence by giving the stop herself. Ott asks them to watch his hand rather than guess when he is ready. They can pause without changing who has the turn."
      "Sena and Ott discussed wait." :after #("heard-choice") :pattern "ask ?thing about waiting for ott")
    (Beat "detail-voice" "detail-voice" ott.id
      "Ott wants everyone to hear the two words “tap, tap.” Eva says she can sit close enough to listen and will not speak over him. Sena asks him to say when he wants the round to begin. Ott practices saying “ready” before the first tap."
      "Sena and Ott discussed voice." :after #("heard-choice") :pattern "ask ?thing about his voice")
    (Beat "detail-place" "detail-place" eva.id
      "Eva checks the small game place beside Haw Lane and asks the group to leave a way for people to pass. They can tap on a separate card and raise a hand without putting anything across the path. If someone needs room, they will pause the round together."
      "Sena and Ott discussed place." :after #("heard-choice") :pattern "ask ?thing about the calling place")
    (Beat "detail-choice" "detail-choice" ott.id
      "Ott says the full call gives him both the taps and stop, with time to read the cue. Sharing lets him pay attention to the taps while Sena gives the stop. He wants to decide after the practice. Sena says either choice counts as the turn he asked for, with the parts named honestly."
      "Sena and Ott discussed choice." :after #("heard-choice") :pattern "ask ?thing what each call gives")
    (Beat "detail-again" "detail-again" sena.id
      "Sena says they can ask Ott about a different kind of call on another day. Choosing a shared stop now does not stop him from trying both parts later. Choosing both parts now does not require him to call alone every time. Ott likes that today’s choice is for one round."
      "Sena and Ott discussed again." :after #("heard-choice") :pattern "ask ?thing about another round")
    (Beat "detail-note" "detail-note" eva.id
      "Eva keeps the separate rule card showing two taps and a raised-hand stop. It describes the game regardless of who calls. The cue card can show who gives each part of the call. At the end they will say which person did which part rather than assume."
      "Sena and Ott discussed note." :after #("heard-choice") :pattern "ask ?thing about the rule card")
    (Beat "detail-care" "detail-care" ott.id
      "Ott says he likes help when he can ask for it and know which part is still his. Sena says she will not grab the card or give the stop early. If he asks her to share the call, she will wait for both of his taps. Eva agrees to follow the chosen signal."
      "Sena and Ott discussed care." :after #("heard-choice") :pattern "ask ?thing what help feels like")
    (Beat "solo-choice" "choose-solo" ott.id
      "Ott chooses to call both parts. Sena uses her own pencil to draw two dots and a raised hand on a separate cue card. She lends the card to Ott but keeps her pencil. Ott points to the two dots and then the hand. He asks everyone to wait while he checks the card."
      "Ott chose the full call and received a cue card." :after #("heard-choice") :group "call" :reveal #(#(cue ott.id)) :pattern "choose the full call with ?thing")
    (Beat "solo-round" "call-solo" ott.id
      "Ott looks at the two dots. ‘Tap, tap,’ he says. Sena and Eva tap twice. Ott looks at the hand on the card, raises his own hand, and both stop. ‘I did the stop too,’ he says. Sena agrees and waits for him to say the round is finished; the cue has given him time, not taken his turn."
      "Ott called both taps and gave the stop himself." :after #("solo-choice") :pattern "call the full round with ?thing")
    (Beat "solo-end" "finish-solo" sena.id
      "Sena thanks Ott for calling and asks for her cue card back. Ott gives it to her; Eva keeps the round card with the rule. Ott had the full turn, with time to check the cue. Sena kept her promise and her pencil, and the group can ask Ott whether he wants another turn later."
      "Ott completed the full call with a cue." :after #("solo-round") :reveal #(#(cue sena.id) #(round-card eva.id)) :pattern "finish the full call with ?thing")
    (Beat "pair-choice" "choose-pair" ott.id
      "Ott chooses to share. Sena writes two dots on a cue for Ott and a hand on a separate side for herself. Ott will say the taps; Sena will wait until he has called both, then raise her hand. Ott says he likes knowing the stop is covered, even though Sena will give that part."
      "Ott chose to call the taps while Sena gives the stop." :after #("heard-choice") :group "call" :reveal #(#(cue sena.id)) :pattern "choose the shared call with ?thing")
    (Beat "pair-round" "call-pair" ott.id
      "Ott says, ‘Tap, tap.’ Eva taps twice. Sena waits until the second tap and raises her hand. Eva stops. Ott asks to try again because he wants to hear the two taps clearly. They repeat the same call; Sena gives the stop again. Ott says he knows exactly which part he gave."
      "Ott called the taps and Sena gave the stop." :after #("pair-choice") :pattern "call the shared round with ?thing")
    (Beat "pair-end" "finish-pair" sena.id
      "Sena keeps her cue and Eva keeps the round card. Ott says the call was shared: he gave the taps and Sena gave the stop. Sena kept her promise by giving him the part he chose, while he accepted help on the other part. They can practice a full call another day."
      "Ott and Sena completed the shared call." :after #("pair-round") :reveal #(#(round-card eva.id)) :pattern "finish the shared call with ?thing"))
  :rooms [street.id] :cast {sena.id street.id ott.id street.id eva.id street.id}
  :props {pencil.id sena.id cue None round-card None turn street.id}
  :local {cue (Entity "item" "the calling cue card" #("cue card" "cue") "A separate cue for the tapping game.") round-card (Entity "item" "the tapping rule card" #("rule card" "round card") "A card for two taps followed by a raised-hand stop.") turn (Entity "feature" "the calling place" #("calling place") "A clear place for the game on Haw Lane.")}
  :fixtures [pencil.id cue round-card turn] :aliases {sena.id #("sena") ott.id #("ott") eva.id #("eva")}
  :answers {"who called the round" result "what did ott want" need "where is the cue card" (fn [w] (at-item w cue)) "where is sena's pencil" (fn [w] (at-item w pencil.id))} :village village))
(defclass CallingGame [story-type]
 (defn description [self item]
  (if (= item cue)
   (cond (in "solo-choice" self.story) "The cue card shows two dots and a raised hand for Ott to call both parts." (in "pair-choice" self.story) "The cue card shows two dots for Ott and a hand for Sena's stop." True (.description (super) item))
   (.description (super) item))))
(setv story-type CallingGame)
(setv walkthroughs {"solo-end" #("ask sena about the game" "ask ott about the turn" "practice the rule with eva" "ask ott about the two ways" "choose the full call with ott" "call the full round with ott" "finish the full call with sena") "pair-end" #("ask sena about the game" "ask ott about the turn" "practice the rule with eva" "ask ott about the two ways" "choose the shared call with ott" "call the shared round with ott" "finish the shared call with sena")})
(setv optional-walkthroughs {"solo-end" #("ask sena about the game" "ask ott about the turn" "practice the rule with eva" "ask ott about the two ways" "ask sena about the promise" "ask ott about last time" "ask eva about the rule" "ask ott about the stop" "ask sena about the cue" "ask sena about the pencil" "ask ott about calling both parts" "ask ott about sharing the call" "ask eva about another mistake" "ask sena about waiting for ott" "ask ott about his voice" "ask eva about the calling place" "ask ott what each call gives" "ask sena about another round" "ask eva about the rule card" "ask ott what help feels like" "choose the full call with ott" "call the full round with ott" "finish the full call with sena")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
