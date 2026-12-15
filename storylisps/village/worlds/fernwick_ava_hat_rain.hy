"Ava changes a walk when rain reaches the paper she is carrying."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) hat (v.fact "ava-watt-rain-hat") ava (v.one hat.id "owner") home (v.one hat.id "kept-at") road (v.one home.id "street") lane (v.fact "cress-lane") brae (v.fact "school-brae") kiosk (v.fact "school-brae-kiosk") bothy (v.fact "bracken-bothy") beth (v.fact "beth-knox") mara (v.fact "mara-gill") counter "ava-hat-kiosk-counter" shelter (v.fact "school-brae-kiosk-overhang") bag (v.fact "ava-watt-cloth-bag") parcel "ava-hat-paper-parcel" cover "ava-hat-paper-cover" wet "ava-hat-wet-mark" dry "ava-hat-dry-place" hook "ava-hat-rest-hook" table "ava-hat-rest-table" note "ava-hat-plan-note")
(assert (= (hat.one "owner") ava.id))
(assert (hat.allowed? "shift" ava.id))
(assert (= (hat.one "kept-at") home.id))
(assert (= (get kiosk.fields "access") "public"))
(assert (= (get bothy.fields "access") "public"))
(assert (in beth.id (ava.targets "neighbor")))
(assert (in kiosk.id (ava.targets "visits")))
(setv entry-room road.id anchor-facts #("ava-watt-rain-hat" "ava-watt" "fernwick-29-fern-road" "fern-road" "cress-lane" "school-brae" "school-brae-kiosk" "bracken-bothy" "beth-knox" "mara-gill" "ava-watt-cloth-bag" "school-brae-kiosk-overhang"))
(defn hat-place [w] (if (= (.get w.positions hat.id) ava.id) "Ava is wearing her rain hat." (at-item w hat.id)))
(defn rain-state [w] (cond (in "cover-checked" w.story) "Ava and the visitor saw rain reach the cover; Ava checked and found the paper parcel inside dry." (in "rain-seen" w.story) "Ava and the visitor saw a wet mark on the cover; the paper inside has not been checked." (in "walk" w.story) "Ava has started the walk; no rain has yet been checked." True "Ava has not started the walk yet."))
(defn plan [w] (cond (in "choose-handoff" w.story) "After seeing the rain, Ava and Beth agreed to meet under the kiosk overhang and hand over the parcel there." (in "choose-wait" w.story) "After seeing the rain, Ava and Beth agreed that Ava would keep the parcel at the bothy while Beth waits with her." (in "talk-plan" w.story) "Ava and Beth considered a handoff under the kiosk overhang or waiting together at the bothy." (in "ask-ava" w.story) "Ava's first plan is to take the paper parcel to Beth at the kiosk." True "Ava has not explained her plan yet."))
(defn parcel-state [w] (cond (in "handed" w.story) "Beth has the dry paper parcel; Ava handed it to her under the kiosk overhang." (in "rest-placed" w.story) "Ava placed the dry paper parcel on the table inside the bothy; Beth has not received it." (in "cover-checked" w.story) "The outside of the cover is wet, but Ava checked that the paper parcel inside is dry." (in "prepare" w.story) "Ava put the paper parcel in a separate paper cover inside her bag." True "Ava has not yet prepared the paper parcel for the walk."))
(setv story-type (connected-story "Ava's Hat and the Wet Cover" road.id
 "Ava plans to bring a paper parcel to her neighbor Beth at the kiosk. She wears her own rain hat and puts the parcel in a cover for the walk. Ava and Beth will decide where to meet after Ava makes the walk."
 "Walk with Ava, check what the rain reached, and carry out the plan Ava and Beth agree."
 {"handoff-end" #("parcel-under-overhang" "Beth receives the dry paper parcel under the kiosk overhang.") "wait-end" #("parcel-waits-inside" "Ava keeps the dry paper parcel at the bothy while Beth waits with her.")}
 #((Beat "ask-ava" "ask-ava" ava.id
 "On Fern Road, Ava holds a paper parcel for her neighbor Beth. 'I said I would meet her at the kiosk,' she says. 'The paper must stay dry enough for her to use.' Her own rain hat is on her head. She will carry the parcel herself and can change the plan if the walk makes that necessary."
 "Ava plans to bring the paper parcel to Beth at the kiosk." :pattern "ask ?thing about the walk")
 (Beat "ask-beth" "ask-beth" beth.id
 "Beth says the parcel contains her own paper for a piece of work. 'I would like it today, but I would rather wait than take it wet,' she tells Ava. She agrees to meet Ava near the kiosk and hear what happened on the walk before deciding where to receive it."
 "Beth wants the paper dry and will hear Ava's report." :after #("ask-ava") :pattern "ask ?thing about the paper")
 (Beat "prepare" "prepare" ava.id
 "Ava puts the paper parcel into a separate paper cover, then puts both into her own cloth bag. She checks that her rain hat sits on her head. 'The cover can show us whether rain reaches the bag,' she says. Beth starts toward the kiosk while you and Ava follow; the hat and bag remain Ava's."
 "Ava covered the paper and put it in her bag." :after #("ask-beth") :reveal #(#(bag.id ava.id) #(cover bag.id) #(parcel cover) #(beth.id lane.id)) :pattern "prepare the parcel with ?thing")
 (Beat "walk" "walk" ava.id
 "Ava walks from Fern Road toward Cress Lane with you. Her hat stays on her head and her bag hangs at her side. Beth has gone ahead toward the kiosk. Ava says the cover is only a way to notice water; she will look at the paper itself if it gets wet outside."
 "Ava started the walk toward Cress Lane." :after #("prepare") :reveal #(#(ava.id lane.id)) :pattern "start the walk with ?thing")
 (Beat "rain-seen" "rain-seen" ava.id
 "On Cress Lane, rain begins. Ava feels drops on her hat and sees a wet mark on the outside of the cover where it shows at the top of her bag. She stops beneath a nearby edge and sets her bag down, leaving the cover visible for you to inspect. 'That is the outside,' she says. 'I do not yet know whether the paper inside is wet.'"
 "Ava and the visitor saw a wet mark on the cover." :after #("walk") :reveal #(#(bag.id lane.id) #(wet cover)) :pattern "notice the rain with ?thing")
 (Beat "cover-checked" "cover-checked" ava.id
 "Ava opens her bag and carefully lifts the edge of the cover. The outside has a wet mark, but the paper parcel inside is dry. She closes the cover again. 'It is dry now,' she says, 'not necessarily if I leave it out in the rain.' Her hat remains on her head; she picks up her bag with the parcel inside."
 "Ava checked the paper inside the wet cover and found it dry." :after #("rain-seen") :reveal #(#(bag.id ava.id)) :pattern "check the paper with ?thing")
 (Beat "tell-beth" "tell-beth" beth.id
 "Beth meets Ava on Cress Lane by the kiosk. Ava tells her about the rain and the wet outside of the cover, then says she checked the paper inside and found it dry. Beth has heard the report; she has not opened the parcel or taken it. 'Let us decide where to stand before we move it,' Beth says."
 "Ava told Beth what she saw and checked." :after #("cover-checked") :pattern "tell beth about the rain with ?thing")
 (Beat "ask-mara" "ask-mara" mara.id
 "Mara is at the public bothy on School Brae. She says Ava and Beth may come inside and use a dry table while they decide what to do. 'I can make space, but I cannot say when the rain will stop,' Mara adds. Ava and Beth can also use the kiosk overhang for a handoff if Beth agrees."
 "Mara offered space inside the public bothy." :after #("tell-beth") :pattern "ask ?thing about a dry place")
 (Beat "talk-plan" "talk-plan" beth.id
 "Beth compares the two plans with Ava. Under the kiosk overhang she could receive the parcel now, while Ava keeps the cover over it until they are sheltered. Or they could go to the bothy and wait together with the parcel on a dry table. Beth says she can wait if Ava prefers; Ava says Beth must agree before any handoff. No one has moved the parcel yet."
 "Ava and Beth discussed an immediate sheltered handoff or a wait." :after #("ask-mara") :pattern "discuss the rain plan with ?thing")
 (Beat "choose-handoff" "choose-handoff" ava.id
 "Ava offers the kiosk overhang for the handoff. Beth agrees to meet her there and take the paper only after they are both under it. Ava keeps the covered parcel in her bag for the short walk; agreeing has not transferred it."
 "Ava and Beth agreed to hand over the parcel under the overhang." :after #("talk-plan") :group "choice" :reveal #(#(ava.id kiosk.id) #(beth.id kiosk.id)) :pattern "agree the kiosk handoff with ?thing")
 (Beat "reach-kiosk" "reach-kiosk" beth.id
 "Beth stands with Ava under the kiosk overhang. She points to the dry counter, and Ava puts her bag there while keeping the cover around the parcel. Rain is still outside the overhang. Beth has not yet taken the paper."
 "Ava and Beth reached the kiosk overhang with the parcel still covered." :after #("choose-handoff") :reveal #(#(bag.id counter) #(dry kiosk.id)) :pattern "meet under the overhang with ?thing")
 (Beat "handed" "handed" ava.id
 "Ava opens the cover under the overhang and gives Beth her dry paper parcel. Beth checks the paper she can see and says she is ready to take it. The wet cover stays with Ava's bag; the parcel is now in Beth's hands. Ava still wears her own rain hat."
 "Ava handed the dry parcel to Beth under the overhang." :after #("reach-kiosk") :reveal #(#(parcel beth.id)) :pattern "hand beth the parcel with ?thing")
 (Beat "handoff-end" "handoff-end" beth.id
 "Beth thanks Ava for stopping to check the paper and for telling her before the handoff. Ava takes her bag with its wet cover and keeps her hat on for the walk. Beth has the parcel; they have made the handoff they both chose."
 "Beth has the parcel and Ava has her bag and hat." :after #("handed") :reveal #(#(bag.id ava.id) #(note kiosk.id)) :pattern "finish the sheltered handoff with ?thing")
 (Beat "choose-wait" "choose-wait" ava.id
 "Ava says she would rather take the covered parcel indoors and wait before handing it over. Beth agrees to come with her; she will not claim the parcel while it is still in Ava's care. Mara has offered the public bothy table."
 "Ava and Beth agreed to wait together at the bothy." :after #("talk-plan") :group "choice" :reveal #(#(ava.id bothy.id) #(beth.id bothy.id)) :pattern "agree to wait indoors with ?thing")
 (Beat "reach-bothy" "reach-bothy" mara.id
 "Mara welcomes Ava and Beth into the public bothy. Ava brings her own bag inside. Mara shows them a dry table and a hook for Ava's hat; the hat remains on Ava's head until she takes it off. Beth waits beside the table without taking the parcel."
 "Mara showed a dry table inside the bothy." :after #("choose-wait") :reveal #(#(table bothy.id) #(hook bothy.id) #(dry table)) :pattern "make room in the bothy with ?thing")
 (Beat "rest-placed" "rest-placed" ava.id
 "Ava takes off her rain hat and hangs it on the hook. She opens her bag at the dry table and places the covered parcel there, still in her care. Beth can see the wet outside of the cover and waits for Ava to decide when to give her the paper."
 "Ava hung her hat and placed the covered parcel on the dry table." :after #("reach-bothy") :reveal #(#(hat.id hook) #(cover table) #(bag.id ava.id)) :pattern "set the parcel on the table with ?thing")
 (Beat "wait-end" "wait-end" beth.id
 "Beth sits with Ava at the bothy table. The covered parcel remains on the dry table in Ava's care; Beth has agreed to wait rather than take it yet. Ava's hat hangs on the hook, and Mara keeps the table available for their visit. No one says the rain has stopped."
 "The parcel waits on the bothy table and Ava's hat is on the hook." :after #("rest-placed") :reveal #(#(note table)) :pattern "finish waiting at the bothy with ?thing")
 (Beat "detail-hat" "detail-hat" ava.id "Ava says the rain hat is hers. She put it on before starting and will decide when to remove it; she has not lent it to the visitor. It keeps rain off her head, but it is not a cover for the paper parcel." "Ava explained her own hat." :after #("prepare") :pattern "ask ?thing about the rain hat")
 (Beat "detail-cover" "detail-cover" ava.id "Ava says the separate cover is around the paper in her bag. She will check the paper itself if rain reaches the outside. A dry cover would not prove every part of the walk will stay dry." "Ava explained the cover." :after #("prepare") :pattern "ask ?thing about the cover")
 (Beat "detail-paper" "detail-paper" beth.id "Beth says the paper is for her work and she wants to receive it dry. She does not need Ava to hurry through rain to hand it over. She is willing to hear what Ava found before choosing a place." "Beth explained what she needs." :after #("ask-beth") :pattern "ask ?thing why the paper matters")
 (Beat "detail-rain" "detail-rain" ava.id "Ava says she saw a wet mark on the outside of the cover. She checked the paper inside and found it dry at that moment. She cannot promise it would stay dry if left out in rain." "Ava described the rain check." :after #("cover-checked") :pattern "ask ?thing what the rain reached")
 (Beat "detail-place" "detail-place" mara.id "Mara says the public bothy is a place to wait and she can make a dry table available. She cannot promise that the rain will end at a particular time. Ava and Beth decide what happens to their parcel." "Mara explained the bothy offer." :after #("ask-mara") :pattern "ask ?thing about waiting")
 (Beat "detail-plan" "detail-plan" beth.id "Beth says she considers the kiosk overhang for a handoff or the bothy table for a wait. Either plan needs Ava's agreement, and the parcel remains in Ava's care until Beth accepts it." "Beth compared the two plans." :after #("talk-plan") :pattern "ask ?thing what the plans change")
 ) :rooms [road.id lane.id brae.id kiosk.id bothy.id] :cast {ava.id road.id beth.id road.id mara.id bothy.id} :props {hat.id ava.id bag.id ava.id counter kiosk.id shelter.id kiosk.id parcel None cover None wet None dry None hook None table None note None}
 :local {counter (Entity "feature" "the kiosk counter" #("counter") "A counter under the kiosk overhang.") parcel (Entity "feature" "Beth's paper parcel" #("paper parcel" "parcel") "The paper parcel Ava is carrying for Beth.") cover (Entity "feature" "the paper cover" #("cover") "A separate cover around the paper parcel.") wet (Entity "feature" "the wet mark" #("wet mark") "A wet mark on the outside of the paper cover.") dry (Entity "feature" "the dry place" #("dry place") "A sheltered place for the paper.") hook (Entity "feature" "the hat hook" #("hat hook" "hook") "A hook offered for Ava's rain hat.") table (Entity "feature" "the bothy table" #("table") "Mara's dry table inside the public bothy.") note (Entity "feature" "the plan note" #("plan note") "A note of what Ava and Beth chose.")}
 :fixtures [hat.id bag.id counter shelter.id parcel cover wet dry hook table note] :open-holders {bag.id "in" cover "in" table "on" hook "on" counter "on"} :aliases {ava.id #("ava") beth.id #("beth") mara.id #("mara") hat.id #("rain hat" "hat") bag.id #("bag")}
 :answers {"where is avas rain hat" hat-place "what did the rain reach" rain-state "what did ava and beth agree" plan "what happened to the paper parcel" parcel-state "where is the paper parcel" (fn [w] (at-item w parcel)) "where is the paper cover" (fn [w] (at-item w cover)) "where is avas bag" (fn [w] (at-item w bag.id))} :village v))
(defclass AvaHatRain [story-type]
 (defn play-beat [self beat]
  (cond
   (= beat.id "detail-hat") (.play-beat (super) (beat._replace :reply (+ "Ava says the rain hat is hers; she has not lent it to the visitor. " (hat-place self))))
   (= beat.id "detail-cover") (.play-beat (super) (beat._replace :reply (+ "Ava says the cover is separate from the paper. " (parcel-state self))))
   (= beat.id "detail-paper") (.play-beat (super) (beat._replace :reply (+ "Beth wants her paper to stay dry. " (parcel-state self))))
   (= beat.id "detail-plan") (.play-beat (super) (beat._replace :reply (+ (plan self) " " (parcel-state self))))
   True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item hat.id) (+ "Ava's own rain hat. " (hat-place self)) (= item cover) (+ (if (in "rain-seen" self.story) "A wet mark shows on the outside of the separate paper cover. " "The separate paper cover is unmarked. ") (parcel-state self)) (= item parcel) (parcel-state self) True (.description (super) item))))
(setv story-type AvaHatRain)
(setv walkthroughs {"handoff-end" #("ask ava about the walk" "ask beth about the paper" "prepare the parcel with ava" "start the walk with ava" "go to cress lane" "notice the rain with ava" "check the paper with ava" "tell beth about the rain with beth" "go to school brae" "go to bracken bothy" "ask mara about a dry place" "go to school brae" "go to cress lane" "discuss the rain plan with beth" "agree the kiosk handoff with ava" "go to school brae kiosk" "meet under the overhang with beth" "hand beth the parcel with ava" "finish the sheltered handoff with beth") "wait-end" #("ask ava about the walk" "ask beth about the paper" "prepare the parcel with ava" "start the walk with ava" "go to cress lane" "notice the rain with ava" "check the paper with ava" "tell beth about the rain with beth" "go to school brae" "go to bracken bothy" "ask mara about a dry place" "go to school brae" "go to cress lane" "discuss the rain plan with beth" "agree to wait indoors with ava" "go to school brae" "go to bracken bothy" "make room in the bothy with mara" "set the parcel on the table with ava" "finish waiting at the bothy with beth")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
