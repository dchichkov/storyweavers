"Jay marks a known pot and decides how to show an unknown one."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) labels (v.fact "jay-north-plant-labels") jay (v.one labels.id "owner") home (v.one labels.id "kept-at") road (v.one home.id "street") wash (v.fact "nettle-washhouse") mika (v.fact "mika-north") ren (v.fact "ren-tan") table "jay-label-outside-table" tray "jay-label-plant-tray" work "jay-label-wash-table" pot-one "jay-label-first-pot" pot-two "jay-label-second-pot" first "jay-label-first" second "jay-label-second" card "jay-label-ask-card" pencil "jay-label-pencil" note "jay-label-plan")
(assert (= (get home.fields "access") "family"))
(assert (= (get wash.fields "access") "public"))
(assert (= (jay.one "parent") mika.id))
(assert (= (labels.one "owner") jay.id))
(assert (labels.allowed? "shift" jay.id))
(assert (wash.allowed? "manage" mika.id))
(assert (= (wash.one "street") road.id))
(setv question-detail "ASK ABOUT THE SECOND POT. Jay has yet to learn what the plant is."
      reply-key "bea-label-stem-reply"
      reply-detail "FOR JAY: WHICH POT? WHAT SHAPE IS THE STEM? WHO PLANTED IT?"
      reply-here "jay-label-bea-reply"
      stem-rest "jay-label-stem-rest")
(setv entry-room road.id anchor-facts #("jay-north-plant-labels" "jay-north" "mika-north" "ren-tan" "coppermead-27-nettle-end" "nettle-end" "nettle-washhouse"))
(defn label-set-place [w] (cond (= (.get w.positions labels.id) tray) "Jay's plant labels are on the plant tray." (= (.get w.positions labels.id) jay.id) "Jay has their plant labels." True (at-item w labels.id)))
(defn observed [w] (cond (in "check-pots" w.story) "Jay and Mika checked that Jay knows the first pot is pea, but neither knows the second pot's name." (in "ask-jay" w.story) "Jay said one pot is pea and the other is not yet named; the pots have not yet been checked together." True "Jay has not yet explained the two pots."))
(defn known-label [w] (cond (in "place-first" w.story) "Jay wrote PEA on the first label and placed it on the first pot." (in "write-first" w.story) "Jay wrote PEA on the first label; it is still on the tray." True "Jay has not yet written the first label."))
(defn unknown-label [w] (cond (in "place-ask" w.story) "Jay wrote ASK on the second label and placed it on the unnamed pot; ASK is not a plant name." (in "write-ask" w.story) "Jay wrote ASK on the second label; it has not yet been placed on the pot." (in "give-card" w.story) "Jay left the second label blank and gave Mika a separate ask card; the pot remains unnamed." (in "write-card" w.story) "Jay wrote a separate question card; the second label stays blank with the set." (in "choose-card" w.story) "Jay chose to keep the second label blank and make a separate card." (in "choose-ask" w.story) "Jay chose to write ASK on the second label; it is still blank." True "Jay has not yet chosen how to mark the unnamed pot."))
(defn choice [w] (cond (in "choose-ask" w.story) "Jay and Mika agreed to put an ASK label on the unnamed pot, without guessing its name." (in "choose-card" w.story) "Jay and Mika agreed to leave the pot without a label and give Mika a separate card for a later question." (in "discuss" w.story) "Jay and Mika are choosing an ASK label or a separate card; they have not chosen yet." True "Jay and Mika have not yet compared the two plans."))
(setv story-type (connected-story "Jay's Label for a Question" road.id
 "Jay has two small pots and a set of plant labels. Jay knows one pot is pea, but neither Jay nor Mika knows the name of the other plant. Mika wants a clear reminder to ask before naming it; Jay does not want a guess written as a fact. Together they choose whether to put ASK on that pot or keep it without a label and use a separate card."
 "Check what is known, let Jay use their labels, and carry out the plan Jay and Mika agree."
 {"ask-end" #("ask-label-on-pot" "Jay places an ASK label on the unnamed pot.") "card-end" #("unnamed-pot-and-card" "The pot stays without a label and Mika keeps a separate ask card.")}
 #((Beat "ask-jay" "ask-jay" jay.id
 "On Nettle End, Jay holds their own set of plant labels. Two small pots stand near the public path. 'This one is pea,' Jay says, pointing to the first. 'I don't know the other one's name yet.' Jay wants to label what is known without making a guess look certain."
 "Jay knows the first pot is pea and has not named the second." :pattern "ask ?thing about the pots")
 (Beat "ask-mika" "ask-mika" mika.id
 "Mika says they want a reminder that the second pot still needs a question. 'If I see a plant name there, I might think we already know it,' they say. Jay agrees that a clear question would help more than a made-up name. Mika will not write on Jay's labels without asking."
 "Mika wants a reminder without a guessed plant name." :after #("ask-jay") :pattern "ask ?thing what they need")
 (Beat "ask-ren" "ask-ren" ren.id
 "Ren offers a small outside table and tray. 'You can keep both pots separate while you talk,' he says. 'I can check which label is where, but Jay owns the labels and Mika manages the public washhouse.' Jay and Mika accept the help; the family home remains private."
 "Ren offered a tray and will check the separate places." :after #("ask-mika") :pattern "ask ?thing about a place")
 (Beat "set-out" "set-out" jay.id
 "Jay puts both pots and their own label set on a tray on the outside table. Two separate blank labels rest with the set, and a pencil lies beside them. The pots have separate first and second places; nothing has been written on either label yet. The visitor may look, but Jay has not lent the labels."
 "Jay set out both pots and the blank label set." :after #("ask-ren") :reveal #(#(table road.id) #(tray table) #(pot-one tray) #(pot-two tray) #(labels.id tray) #(first labels.id) #(second labels.id) #(pencil tray)) :pattern "set out the pots and labels with ?thing")
 (Beat "check-pots" "check-pots" mika.id
 "Mika points to the first pot. Jay says they planted pea there and recognizes their own pot. At the second pot Jay says, 'I don't know yet.' Ren confirms that there are two different places, but does not claim to identify either plant by looking. They agree not to write a plant name for the unknown one."
 "Jay and Mika checked one known pot and one still unnamed pot." :after #("set-out") :pattern "check the two pots with ?thing")
 (Beat "write-first" "write-first" jay.id
 "Jay takes the first blank label from their set and writes PEA on it. They put it on the tray for Mika and Ren to read. The label has not yet been put on a pot, and the second label is still blank. The name came from Jay's account of what they planted, not a guess from the leaves."
 "Jay wrote PEA on the first label." :after #("check-pots") :reveal #(#(first tray)) :pattern "write the known label with ?thing")
 (Beat "place-first" "place-first" jay.id
 "Jay places their PEA label on the first pot. Mika reads it beside that pot and agrees it says what Jay knows. The second pot still has no plant name; the second label remains blank with Jay's set."
 "Jay placed the known label on the first pot." :after #("write-first") :reveal #(#(first pot-one)) :pattern "place the known label with ?thing")
 (Beat "ask-space" "ask-space" mika.id
 "Mika offers a clear table inside the public Nettle Washhouse for the visit. The entrance and work places will stay clear. Jay wants to bring both pots on the tray so they can decide about the second label there. Ren says he will stay outside with the first table."
 "Mika offered a public table inside the washhouse." :after #("place-first") :pattern "ask ?thing about an inside table")
 (Beat "carry-tray" "carry-tray" jay.id
 "Jay picks up the tray with both pots, the label set and the pencil. The PEA label travels on the first pot; the second label remains blank with the set. Mika walks beside Jay into the public washhouse. Ren stays outside. The tray is still with Jay until it is set down."
 "Jay carried the tray into the public washhouse." :after #("ask-space") :reveal #(#(tray jay.id) #(jay.id wash.id) #(mika.id wash.id)) :pattern "carry the tray inside with ?thing")
 (Beat "set-tray" "set-tray" jay.id
 "Jay sets the tray on the table Mika offered inside the public washhouse. Both pots, the PEA label, the blank label set and the pencil are still on the tray. Mika checks that the entrance remains clear. The second pot remains unnamed."
 "Jay set the tray at the public washhouse table." :after #("carry-tray") :reveal #(#(work wash.id) #(tray work)) :pattern "set the tray inside with ?thing")
 (Beat "discuss" "discuss" mika.id
 "Mika offers two ways to remember the open question. Jay could write ASK on the second label and put it on the unnamed pot; that would say to ask, not name the plant. Or Jay could leave the pot without a label and give Mika a separate card to take when asking later. Jay says they want to choose what happens to their own label."
 "Jay and Mika compared an ASK label and a separate question card." :after #("set-tray") :pattern "discuss the unknown pot with ?thing")
 (Beat "choose-ask" "choose-ask" jay.id
 "Jay chooses to put ASK on the second label. Mika agrees that ASK is a reminder to ask, not a plant name. The second label is still blank until Jay writes it, and the second pot remains without a label for now."
 "Jay chose an ASK label and Mika agreed to its meaning." :after #("discuss") :group "choice" :pattern "choose an ask label with ?thing")
 (Beat "write-ask" "write-ask" jay.id
 "Jay takes the second blank label from the set and writes ASK on it. They put it on the tray for Mika to inspect. Mika reads the word and says it does not claim a plant name. The label is still on the tray; Jay has not yet put it on the pot."
 "Jay wrote ASK on the second label." :after #("choose-ask") :reveal #(#(second tray)) :pattern "write the ask label with ?thing")
 (Beat "place-ask" "place-ask" jay.id
 "Jay places the ASK label on the second pot. Mika reads it there and says they will ask about the plant rather than guess. The first pot keeps its PEA label. Jay's label set and the pencil remain on the tray."
 "Jay placed the ASK label on the unnamed pot." :after #("write-ask") :reveal #(#(second pot-two)) :pattern "place the ask label with ?thing")
 (Beat "ask-end" "ask-end" mika.id
 "Mika checks both pots with Jay: PEA names the first pot, and ASK marks a question at the second. No one has given the second plant a name. The two labels are on their separate pots, and Jay's set remains on the tray."
 "The pots show a known name and a separate question." :after #("place-ask") :reveal #(#(note work)) :pattern "finish with the ask label with ?thing")
 (Beat "choose-card" "choose-card" jay.id
 "Jay chooses to leave the second pot without a label and use a separate card for Mika's later question. Mika agrees not to treat a blank pot as a known name. The second label stays blank with Jay's set; the separate card has not yet been written."
 "Jay chose a separate question card and Mika agreed." :after #("discuss") :group "choice" :pattern "choose a separate ask card with ?thing")
 (Beat "write-card" "write-card" jay.id
 "Jay writes ASK ABOUT THE SECOND POT on a separate card and lays it on the tray. Mika reads it. The card does not name the plant, and the second label remains blank with the set. Mika has not yet taken the card."
 "Jay wrote a separate question card." :after #("choose-card") :reveal #(#(card tray)) :pattern "write the separate ask card with ?thing")
 (Beat "give-card" "give-card" jay.id
 "Jay gives the separate ask card to Mika. Mika accepts it as a reminder to ask later; no one has promised an answer or a time. The second pot remains without a label, and Jay keeps the blank second label with the set."
 "Mika accepted the question card; the second pot stays without a label." :after #("write-card") :reveal #(#(card mika.id)) :pattern "give mika the ask card with ?thing")
 (Beat "card-end" "card-end" mika.id
 "Mika checks the pots with Jay. The first has its PEA label; the second has no label and no guessed name. Mika holds the separate question card, and Jay's blank label remains with the set on the tray. They can ask later without pretending they know the answer now."
 "The second pot remains without a label and Mika keeps the question card." :after #("give-card") :reveal #(#(note work)) :pattern "finish with the separate card with ?thing")
 (Beat "detail-owner" "detail-owner" jay.id "Jay says the set of labels is theirs. They may write on and place their own labels; the visitor has not been offered the set to take. The labels do not make an unknown plant name true." "Jay explained control of the labels." :after #("set-out") :pattern "ask ?thing who uses the labels")
 (Beat "detail-known" "detail-known" jay.id "Jay says the first pot is pea because they planted it. They do not claim to know the second pot's name merely because the two pots are together." "Jay explained the known name." :after #("check-pots") :pattern "ask ?thing about the known pot")
 (Beat "detail-unknown" "detail-unknown" mika.id "Mika says they do not know the name of the second plant. A useful reminder should preserve that uncertainty rather than turn a guess into a label." "Mika explained the open question." :after #("check-pots") :pattern "ask ?thing about the unnamed pot")
 (Beat "detail-ren" "detail-ren" ren.id "Ren says he saw the two pots kept in separate places outside. He did not identify the plants himself. He stays with the outside table when Jay and Mika take the tray indoors." "Ren explained what he saw outside." :after #("check-pots") :pattern "ask ?thing what he saw")
 (Beat "detail-choice" "detail-choice" jay.id "Jay says ASK on a label and ASK ABOUT THE SECOND POT on a separate card both point to a question. Jay does not want either to be read as the name of the plant." "Jay compared the two ways to ask." :after #("discuss") :pattern "ask ?thing what the choice changes")
 (Beat "detail-space" "detail-space" mika.id "Mika says the washhouse table is public for the visit. The tray should leave the entrance and work places clear. A visit to the washhouse does not grant entry to the family home." "Mika explained the public table." :after #("set-tray") :pattern "ask ?thing about the table")
 ) :rooms [road.id wash.id home.id] :closed [home.id] :cast {jay.id road.id mika.id road.id ren.id road.id} :props {labels.id jay.id table None tray None work None pot-one None pot-two None first None second None card None pencil None note None}
 :local {table (Entity "feature" "the outside plant table" #("outside table") "A table clear of the public path.") tray (Entity "feature" "the plant tray" #("tray") "A tray for Jay's two pots and labels.") work (Entity "feature" "the washhouse table" #("table") "Mika's clear table for the public visit.") pot-one (Entity "feature" "the first pot" #("first pot") "Jay's first pot.") pot-two (Entity "feature" "the second pot" #("second pot") "Jay's second pot.") first (Entity "feature" "the first label" #("first label") "A separate label from Jay's set.") second (Entity "feature" "the second label" #("second label") "A separate label from Jay's set.") card (Entity "feature" "the question card" #("question card" "ask card") "A separate card for Mika's later question.") pencil (Entity "feature" "the label pencil" #("pencil") "A pencil for Jay to write a label or card.") note (Entity "feature" "the label plan" #("label plan") "A note of what Jay and Mika chose.")}
 :fixtures [labels.id table tray work pot-one pot-two first second card pencil note] :open-holders {table "on" tray "on" work "on" pot-one "on" pot-two "on" labels.id "on"} :aliases {jay.id #("jay") mika.id #("mika") ren.id #("ren") labels.id #("plant labels" "labels")}
 :answers {"where are jays labels" label-set-place "what do they know about the pots" observed "what does the first label say" known-label "what happened to the second label" unknown-label "what did jay and mika agree" choice "where is the first label" (fn [w] (at-item w first)) "where is the second label" (fn [w] (at-item w second)) "where is the question card" (fn [w] (at-item w card))} :village v))
(defclass JayLabelsUnknown [story-type]
 (defn play-beat [self beat]
  (cond
   (= beat.id "detail-owner") (.play-beat (super) (beat._replace :reply (+ "Jay says the label set is theirs and they have not lent it. " (label-set-place self))))
   (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ (choice self) " " (unknown-label self))))
   (= beat.id "detail-ren") (.play-beat (super) (beat._replace :reply (+ "Ren says he saw the two pots kept separate and did not identify the plants. " (if (in "carry-tray" self.story) "He stayed outside when Jay carried the tray in." "He will stay outside if Jay carries the tray in."))))
   True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item first) (if (in "write-first" self.story) "The first label says PEA." "The first label is blank.") (= item second) (if (in "write-ask" self.story) "The second label says ASK; it does not name the plant." "The second label is blank.") (= item pot-one) (+ "Jay's first pot. " (known-label self)) (= item pot-two) (+ "Jay's second pot. " (unknown-label self)) (= item note) (choice self) True (.description (super) item))))
(defn bea-reply-answer [w]
 (cond
  (in "check-jays-stem" w.story) "Jay checked the actual second pot at the light. Its stem bends near the top. Jay and Mika still need to ask who planted it."
  (in "read-beas-reply" w.story) "Bea asks which pot Jay means, what shape its stem is, and who planted it. The second pot still has no name."
  True "Jay has not heard Bea's reply."))

(defclass JayLabelsWithReply [JayLabelsUnknown]
 (setv entities (| JayLabelsUnknown.entities
         {card (Entity "item" "Jay's plant question card" #("question card" "ask card") "A separate card for Mika's later question.")
          stem-rest (Entity "feature" "the pot rest in the light" #("pot rest") "A rest by the light at the washhouse table.")})
       starting-positions (| JayLabelsUnknown.starting-positions {stem-rest None})
       fixtures (| (- JayLabelsUnknown.fixtures #{card}) #{stem-rest})
       open-holders (| JayLabelsUnknown.open-holders {stem-rest "on"})
       import-views {#("northmere-bea-two-labels" reply-key) (ItemView reply-here
                      (Entity "item" "Bea's stem check reply" #("stem check reply" "stem reply") reply-detail))}
       linked-epilogues #{"read-beas-reply" "check-jays-stem"}
       answers (| JayLabelsUnknown.answers {"what did bea ask jay to check" bea-reply-answer})
       beats (+ JayLabelsUnknown.beats #(
        (Beat "send-question-card" "send-question-card" mika.id
         "Mika shows you the actual question card. Jay says, 'Ask Bea what she would check. The pot should stay here.' Mika hands you the card for Northmere Lane. Jay keeps both pots and the label set at the washhouse table."
         "Mika sent Jay's question card to Bea while the pots stayed at the washhouse."
         :after #("give-card") :pattern "ask ?thing to send the plant question" :reveal #(#(card "pack")))
        (Beat "read-beas-reply" "read-beas-reply" mika.id
         "Mika reads Bea's reply to Jay. 'Which pot? What shape is the stem? Who planted it?' Jay points to their second pot. 'We can check a stem now,' they say, 'but we still need to ask who planted it.' Mika puts Bea's reply beside that pot, separate from the blank label."
         "Mika read Bea's question about which pot, the stem shape, and who planted it."
         :after #("card-end" "send-question-card") :carry #(reply-here)
         :pattern "give the stem check reply to ?thing" :reveal #(#(reply-here work)))
        (Beat "check-jays-stem" "check-jays-stem" jay.id
         "Jay moves the actual second pot onto the rest by the light. They turn it enough to see where the stem bends near the top. 'There is a bend,' Jay says. 'Now I can say what I saw.' Mika points to the question about who planted it. That still needs an answer. Jay leaves the second label blank in the set."
         "Jay checked the second pot's stem and kept its name open."
         :after #("read-beas-reply") :pattern "check the stem in the light with ?thing"
         :reveal #(#(stem-rest work) #(pot-two stem-rest))))))
 (defn take [self item]
  (when (and (= item card) (not (in "send-question-card" self.story)))
   (raise (RuleError "Mika has not offered you Jay's question card.")))
  (when (and (= item reply-here) (= (.get self.positions item) work))
   (raise (RuleError "Mika keeps Bea's reply beside the pot for Jay.")))
  (.take (super) item))
 (defn description [self item]
  (cond
   (and (= item card) (in "write-card" self.story)) question-detail
   (and (= item pot-two) (in "check-jays-stem" self.story)) (bea-reply-answer self)
   True (.description (super) item)))
 (defn play-beat [self beat]
  (if (and (= beat.id "card-end") (in "send-question-card" self.story))
   (.play-beat (super) (beat._replace
      :reply (+ "Jay checks both pots. The first has its PEA label. The second has no plant name, and its label is still blank. Mika has sent the separate question card to Bea. " (at-item self card))
      :reason "Jay kept the second pot unnamed and Mika sent the question card to Bea."))
   (.play-beat (super) beat))))
(setv story-type JayLabelsWithReply)
(setv walkthroughs {"ask-end" #("ask jay about the pots" "ask mika what they need" "ask ren about a place" "set out the pots and labels with jay" "check the two pots with mika" "write the known label with jay" "place the known label with jay" "ask mika about an inside table" "carry the tray inside with jay" "go to nettle washhouse" "set the tray inside with jay" "discuss the unknown pot with mika" "choose an ask label with jay" "write the ask label with jay" "place the ask label with jay" "finish with the ask label with mika") "card-end" #("ask jay about the pots" "ask mika what they need" "ask ren about a place" "set out the pots and labels with jay" "check the two pots with mika" "write the known label with jay" "place the known label with jay" "ask mika about an inside table" "carry the tray inside with jay" "go to nettle washhouse" "set the tray inside with jay" "discuss the unknown pot with mika" "choose a separate ask card with jay" "write the separate ask card with jay" "give mika the ask card with jay" "finish with the separate card with mika")})
(setv card-steps (get walkthroughs "card-end")
      optional-walkthroughs {"card-end" (+ (cut card-steps None -1)
        #("ask mika to send the plant question" (get card-steps -1)))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
