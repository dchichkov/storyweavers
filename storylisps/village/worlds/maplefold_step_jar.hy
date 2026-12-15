"Two people find two ways to turn the same jar open."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) step (v.fact "red-sill-grocer-step-dispenser") shop (v.one step.id "building") road (v.one step.id "street") mat (v.fact "red-sill-grocer-step-dispenser-grip-mat") moss (v.one shop.id "stewards") tom (v.fact "tom-soto") rin (v.fact "rin-dan") table "step-jar-table" jar "step-jar-jar" lid "step-jar-lid" card "step-jar-card" star "step-jar-star" practice "step-jar-practice" practice-lid "step-jar-practice-lid" lid-place "step-jar-lid-place" base-place "step-jar-base-place" body-grip "step-jar-body-grip" sample-place "step-jar-sample-place" lid-note "step-jar-lid-note" base-note "step-jar-base-note" first-note "step-jar-first-note")
(assert (= "public" (get shop.fields "access")))
(assert (= "public" (get step.fields "access")))
(assert (shop.allowed? "manage" moss.id))
(assert (= shop.id (mat.one "owner")))
(assert (= step.id (mat.one "kept-at")))
(assert (mat.allowed? "shift" moss.id))
(assert (not (mat.allowed? "take" tom.id)))
(assert (in moss.id (rin.targets "parent")))
(defn result-answer [w] (cond (in "finish-lid" w.story) "Tom turned the lid while Moss steadied the jar; the opened jar shows the card and the mat is at the lid place." (in "finish-base" w.story) "Tom turned the jar while Moss held the lid; the opened jar shows the card and the mat is around the jar body." (in "choose-lid" w.story) "The lid-turn method is chosen; the actual jar has not yet been opened." (in "choose-base" w.story) "The jar-turn method is chosen; the actual jar has not yet been opened." True "Tom has not yet chosen how to open his jar."))
(defn card-answer [w] (cond (or (in "open-lid" w.story) (in "open-base" w.story)) "The opened jar contains Tom's card with a red star." (in "visit-step" w.story) "Tom's card remains inside his closed jar; the picture has not yet been revealed." True "Tom has not yet placed his closed jar at the step."))
(defn practice-answer [w] (cond (in "try-base" w.story) "On the separate practice jar, the group tried turning the lid and turning the jar body; both opened it in their short tests." (in "try-lid" w.story) "On the separate practice jar, turning the lid opened it; the jar-body method has not yet been tried." True "The two methods have not yet been tried on the separate practice jar."))
(setv story-type (connected-story "Which Part Will Turn?" road.id
 "Tom brings his own closed jar to the public Step Dispenser at Red Sill Grocer. Its smooth lid slips in his fingers. Moss offers the shop's small grip mat, and Rin suggests that either the lid or the jar body might turn. The group tests both movements on a separate practice jar before Tom chooses how to open his own."
 "Try turning the lid and the jar body on a separate jar, then use Tom's chosen method on his actual jar."
 {"finish-lid" #("finish-lid" "Tom opens the actual jar by turning its lid with the grip mat.") "finish-base" #("finish-base" "Tom opens the actual jar by turning its body while Moss holds the lid.")}
 #(
 (Beat "ask-tom" "ask-tom" tom.id
 "Tom arrives outside Red Sill Grocer with his own closed jar. A card he put inside is waiting there, but its picture cannot be seen through the jar. ‘The lid slips when I try it with my dry hand,’ he says. ‘I would like to open it without pulling on the card inside.’ He asks Moss for help, and Rin wants to watch which part actually turns."
 "Tom wants to open his own jar without pulling the hidden card." :pattern "ask ?thing about the jar")
 (Beat "ask-moss" "ask-moss" moss.id
 "Moss manages the public grocer at 44 Acorn Row. The Step Dispenser and its small rubber grip mat are outside and public, but the mat belongs to the shop. Moss may shift or lend it; Tom may not take it without agreement. Moss offers to bring the mat to a clear table and watch a separate practice jar before Tom tries his own."
 "Moss offers the shop grip mat for a supervised practice." :after #("ask-tom") :pattern "ask ?thing about the grip mat")
 (Beat "ask-rin" "ask-rin" rin.id
 "Rin asks whether a person has to turn the lid, or whether another person can hold the lid still while the jar body turns. Tom says both would separate the parts if the lid and body turn against each other. Moss suggests trying each movement on an empty practice jar first. Rin agrees to point to the part that moves rather than assume both hands do the same job."
 "Rin proposes comparing a moving lid with a moving jar body." :after #("ask-moss") :pattern "ask ?thing about turning")
 (Beat "visit-step" "visit-step" moss.id
 "Moss leads Tom and Rin to the public Step Dispenser and checks its grip mat. Moss takes the shop mat from its place with permission and sets it on a separate clean table. Tom puts his closed jar there; Moss brings an empty practice jar with its own lid. Rin checks the table is clear of the walking path and that Tom's actual jar stays closed during practice."
 "The shop mat, Tom's closed jar and a separate practice jar are at the clear table." :after #("ask-rin") :pattern "visit the step with ?thing" :reveal #(#(moss.id step.id) #(tom.id step.id) #(rin.id step.id) #(table step.id) #(jar table) #(lid jar) #(practice table) #(practice-lid practice) #(lid-place table) #(base-place table) #(sample-place table) #(mat.id table)))
 (Beat "check-actual" "check-actual" tom.id
 "Tom points to his actual jar and its closed lid. He turns the lid gently with a dry hand while Moss steadies the body. His hand slips before the lid turns, so he stops. The jar remains closed and the card remains unseen inside. Moss says that this one attempt is enough reason to try a grip aid; Tom need not keep pushing at it."
 "Tom's dry hand slipped; his actual jar remains closed." :after #("visit-step") :pattern "try the dry lid with ?thing" :reveal #(#(first-note table)))
 (Beat "check-practice" "check-practice" rin.id
 "Rin points to the separate empty practice jar and its lid. It is not Tom's jar and contains no card. Moss checks that its lid is seated, then asks Rin to watch from the side. They will close the practice jar between trials so the two movements start with the same two parts together. Tom's actual jar stays untouched on the table."
 "The separate practice jar is closed and Tom's jar remains untouched." :after #("check-actual") :pattern "check the practice jar with ?thing")
 (Beat "try-lid" "try-lid" moss.id
 "Moss wraps the shop grip mat around the practice lid and holds the practice jar body still. Tom turns the covered lid; it comes free. Rin points to the lid as the moving part. Moss leaves the lid and mat at the separate practice place so Rin can inspect the open practice jar. Tom's own jar has not been opened."
 "The practice lid came free when Tom turned it with the mat." :after #("check-practice") :pattern "try turning the practice lid with ?thing" :reveal #(#(practice-lid sample-place) #(mat.id practice-lid)))
 (Beat "reset-lid" "reset-lid" moss.id
 "Moss returns the mat to the table and closes the empty practice jar with its own lid. Rin checks the lid is seated again. Tom's actual jar remains closed and untouched. The group can now start the second practice from the same closed condition."
 "The practice jar is closed again and the mat is separate." :after #("try-lid") :pattern "reset the practice lid with ?thing" :reveal #(#(mat.id table) #(practice-lid practice)))
 (Beat "try-base" "try-base" tom.id
 "Moss wraps the mat around the separate practice jar body and holds its lid still. Tom grips the mat and turns the practice jar body; the lid comes free without turning in Moss's hand. Rin points to the body as the moving part this time. Moss leaves the separated lid beside the practice jar, with the mat around the jar body, so Rin can inspect the result. The test does not prove that Tom's own jar will open in the same way."
 "The practice lid came free when Tom turned the jar body instead." :after #("reset-lid") :pattern "try turning the practice jar with ?thing" :reveal #(#(mat.id practice) #(practice-lid sample-place)))
 (Beat "reset-base" "reset-base" moss.id
 "Moss removes the mat from the empty practice jar and closes its lid again. She returns the jar and the mat to separate places on the table. Rin confirms that Tom's own jar has remained closed throughout both trials. The group can compare what moved without leaving the practice parts open."
 "The practice jar is reset after the body-turn trial." :after #("try-base") :pattern "reset the practice jar with ?thing" :reveal #(#(practice table) #(practice-lid practice) #(mat.id table)))
 (Beat "compare" "compare" rin.id
 "Rin compares the two trials. In one, Moss held the body and Tom turned the lid with the mat. In the other, Moss held the lid and Tom turned the body on the mat. Both separated the practice parts, but different hands and parts moved. Tom's own lid is still closed; the group must check his actual jar after he chooses."
 "Both practice methods separated the same practice lid and body." :after #("reset-base") :pattern "compare the turning methods with ?thing")
 (Beat "check-card" "check-card" tom.id
 "Tom says the card inside his jar is his own. He wants to see its picture once the lid is off, but does not ask anyone to guess what it shows. The jar is not food storage and contains no water. Moss agrees to keep the actual jar on the table until Tom chooses, then to let him remove the lid without pulling at the card."
 "Tom's card remains inside the closed actual jar." :after #("compare") :pattern "ask ?thing about the card")
 (Beat "discuss" "discuss" tom.id
 "Tom considers the two practiced movements. He can turn his actual lid using the mat while Moss steadies the body, or he can turn his actual jar body while Moss holds the lid and the mat helps Tom grip the body. Moss agrees to either supervised use of the shop mat. Rin will watch which part moves and whether the lid actually separates before anyone looks inside."
 "Tom can choose a lid turn or a jar-body turn on his actual jar." :after #("check-card") :pattern "discuss the jar methods with ?thing")
 (Beat "choose-lid" "choose-lid" tom.id
 "Tom chooses to turn the lid. Moss places the shop mat around his actual lid and steadies the jar body on the table. Rin confirms the lid is still on the jar; the card has not yet been seen. Tom will make the turn in a separate step so the group can inspect the prepared grip before the jar is opened."
 "The mat is around the actual lid; the jar remains closed." :after #("discuss") :group "choice" :pattern "choose to turn the lid with ?thing" :reveal #(#(mat.id lid)))
 (Beat "open-lid" "open-lid" tom.id
 "Tom turns the actual lid while Moss steadies his jar. The mat helps Tom hold the lid, and it separates from the jar. He sets the lid and mat at the separate lid place. Inside the opened jar is his card with a red star. Rin points to the star after the opening; the card stays in the jar for the group to inspect."
 "Tom opened the actual jar by turning the lid; the card is visible inside." :after #("choose-lid") :pattern "turn the actual lid with ?thing" :reveal #(#(lid lid-place) #(card jar) #(star card)))
 (Beat "finish-lid" "finish-lid" rin.id
 "Rin points to the open jar, the card inside it, and the separate lid beside the grip mat. Tom confirms that he turned the lid while Moss held the body, as in the practice. Moss keeps the shop mat at the lid place for now and will return it to the Step Dispenser after the visit. The card has not been pulled or given away."
 "The opened jar, visible card and lid-turn setup remain at the table." :after #("open-lid") :group "ending" :pattern "finish the lid turn with ?thing" :reveal #(#(lid-note table)))
 (Beat "choose-base" "choose-base" tom.id
 "Tom chooses to turn the jar body. Moss places his actual jar at the base place, wraps the shop mat around its body, and holds the lid still. Rin confirms the lid is still on the jar; the card has not yet been seen. Tom will turn the body in a separate step so the prepared grip can be checked first."
 "The mat is around the actual jar body and its lid remains closed." :after #("discuss") :group "choice" :pattern "choose to turn the jar with ?thing" :reveal #(#(jar base-place) #(body-grip base-place) #(mat.id body-grip)))
 (Beat "open-base" "open-base" tom.id
 "Moss holds the actual lid steady while Tom grips the mat and turns the jar body. The lid separates without turning in Moss's hand. Tom sets the lid beside the jar. Inside is his card with a red star. Rin points to the star after the opening; the card stays in the jar for the group to inspect."
 "Tom opened the actual jar by turning its body; the card is visible inside." :after #("choose-base") :pattern "turn the actual jar with ?thing" :reveal #(#(lid table) #(card jar) #(star card)))
 (Beat "finish-base" "finish-base" rin.id
 "Rin points to the open jar with the grip mat around its body, the card inside it, and the lid set separately on the table. Tom confirms that he turned the jar body while Moss held the lid, as in the practice. Moss keeps the shop mat under the jar for now and will return it to the Step Dispenser after the visit. The card has not been pulled or given away."
 "The opened jar, visible card and jar-turn setup remain at the table." :after #("open-base") :group "ending" :pattern "finish the jar turn with ?thing" :reveal #(#(base-note table)))
 (Beat "ask-mat" "ask-mat" moss.id
 "Moss identifies the small rubber grip mat as owned by the shop and kept at the public Step Dispenser. Moss may shift or lend it for a supervised task; Tom may not simply take it. The mat was offered here to help the hands grip, not as a claim that every lid will open. Moss will return the mat after this visit."
 "The shop grip mat is offered for this supervised check." :after #("visit-step") :pattern "ask ?thing about the shop mat")
 (Beat "ask-practice" "ask-practice" rin.id
 "Rin recalls the practice trials: first Tom turned the lid while Moss held the body, then Tom turned the body while Moss held the lid. Both separated the empty parts of the practice jar. Tom's own jar still needed its own check. Rin says they watched which part moved rather than assuming the two movements were the same."
 "The two practice trials used different moving parts." :after #("try-base") :pattern "ask ?thing about the practice turns")
 (Beat "ask-opening" "ask-opening" moss.id
 "Moss recalls Tom's first actual attempt: his dry hand slipped and the jar stayed closed. The separate practice jar then helped the group compare two movements. Moss says the earlier slip and the later opening attempt should be recorded separately; one does not establish in advance what the other will do."
 "The first actual attempt ended with the jar still closed." :after #("compare") :pattern "ask ?thing about the first attempt")
 ) :rooms [road.id shop.id step.id] :cast {moss.id road.id tom.id road.id rin.id road.id} :props {mat.id step.id table None jar None lid None card None star None practice None practice-lid None lid-place None base-place None body-grip None sample-place None lid-note None base-note None first-note None}
 :local {table (Entity "feature" "step work table" #("work table") "A clean table at the public Step Dispenser.") jar (Entity "feature" "Tom's actual jar" #("actual jar" "jar") "Tom's own jar for this opening check.") lid (Entity "feature" "Tom's jar lid" #("jar lid" "lid") "The lid of Tom's actual jar.") card (Entity "feature" "Tom's picture card" #("picture card" "card") "Tom's card inside the opened jar.") star (Entity "item" "card star" #("card star" "star") "A red star on Tom's picture card.") practice (Entity "feature" "empty practice jar" #("practice jar") "A separate empty jar for comparing the two turning methods.") practice-lid (Entity "feature" "practice jar lid" #("practice lid") "The lid of the separate practice jar.") lid-place (Entity "feature" "lid grip place" #("lid place") "A separate place for the lid-turn setup and removed lid.") base-place (Entity "feature" "jar base place" #("base place") "A separate place for Tom's actual jar during the body turn.") body-grip (Entity "feature" "jar body grip" #("body grip") "The grip around the outside of Tom's actual jar.") sample-place (Entity "feature" "practice place" #("practice place") "The place for the separate practice jar.") lid-note (Entity "item" "lid turn note" #("lid note") "Tom turned the lid while Moss steadied the jar body.") base-note (Entity "item" "jar turn note" #("jar note") "Tom turned the jar body while Moss held the lid.") first-note (Entity "item" "first hand test note" #("first note") "Tom's dry hand slipped and his actual jar stayed closed.")}
 :fixtures [mat.id table jar lid card star practice practice-lid lid-place base-place body-grip sample-place lid-note base-note first-note] :open-holders {table "on" jar "in" lid "on" card "on" practice "on" practice-lid "on" lid-place "on" base-place "on" body-grip "on" sample-place "on" mat.id "on"} :aliases {moss.id #("moss") tom.id #("tom") rin.id #("rin") mat.id #("grip mat")} :answers {"result" result-answer "card" card-answer "practice" practice-answer "where is the jar" (fn [w] (at-item w jar)) "where is the lid" (fn [w] (at-item w lid)) "where is the mat" (fn [w] (at-item w mat.id))} :village v))
(setv entry-room road.id anchor-facts #("red-sill-grocer-step-dispenser" "red-sill-grocer-step-dispenser-grip-mat" "red-sill-grocer" "acorn-row" "moss-dan" "tom-soto" "rin-dan"))
(setv common #("ask tom about the jar" "ask moss about the grip mat" "ask rin about turning" "visit the step with moss" "go to red sill grocer" "go to step dispenser" "try the dry lid with tom" "check the practice jar with rin" "try turning the practice lid with moss" "reset the practice lid with moss" "try turning the practice jar with tom" "reset the practice jar with moss" "compare the turning methods with rin" "ask tom about the card" "discuss the jar methods with tom"))
(setv walkthroughs {"finish-lid" (+ common #("choose to turn the lid with tom" "turn the actual lid with tom" "finish the lid turn with rin")) "finish-base" (+ common #("choose to turn the jar with tom" "turn the actual jar with tom" "finish the jar turn with rin"))})
(setv optional-walkthroughs {"finish-lid" (+ common #("ask moss about the shop mat" "ask rin about the practice turns" "ask moss about the first attempt" "choose to turn the lid with tom" "turn the actual lid with tom" "finish the lid turn with rin"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
