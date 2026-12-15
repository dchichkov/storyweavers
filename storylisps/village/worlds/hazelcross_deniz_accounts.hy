"The Bag Seen Twice"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) deniz (village.fact "deniz-lowe") cafe (village.fact "cross-piece-cafe") chair (village.fact "cross-piece-cafe-window-chair") street (village.one cafe.id "street") oded (village.fact "oded-lowe") rosa (village.fact "rosa-dale") bag "cafe-found-bag" tag "cafe-bag-tag" note "cafe-bag-note" table "cafe-side-table")
(assert (= deniz.id (. (village.one cafe.id "stewards") id)))
(assert (in deniz.id (oded.targets "parent")))
(assert (= "public" (get cafe.fields "access") (get chair.fields "access")))
(defn result-answer [w] (cond (in "finish-wait" w.story) "Deniz keeps the found bag at the cafe and waits for someone claiming it; a note asks them to speak with Deniz." (in "finish-message" w.story) "Deniz keeps the found bag at the cafe while Rosa carries a message asking a possible owner to contact Deniz." True "The group has not chosen how to find the bag's owner."))
(defn accounts-answer [w] (if (in "compare-accounts" w.story) "Rosa saw a marked bag at the table before Oded saw a marked bag by the chair; their accounts describe different times and do not prove ownership." "The two accounts have not yet been compared."))
(defn clue-answer [w] (if (in "check-tag" w.story) "The found bag has a blue tag like the one described; the tag does not identify an owner by itself." "The found bag's tag has not been checked."))
(setv story-type
 (connected-story "The Bag Seen Twice" cafe.id
 "At Cross Piece Cafe, Deniz has found a bag with a blue tag. Rosa remembers seeing a marked bag at a table; Oded remembers seeing one beside the window chair. The accounts may describe the same bag at different times. Deniz wants to compare them before deciding how to find its owner."
 "Compare the accounts and the bag, then choose how to find the owner."
 {"finish-wait" #("finish-wait" "Deniz keeps the bag at the cafe for someone claiming it.") "finish-message" #("finish-message" "Rosa carries a message while Deniz keeps the bag.")}
 #((Beat "ask-deniz" "ask-deniz" deniz.id
    "Deniz sets the found bag on a side table at Cross Piece Cafe. ‘There was nobody beside it when I found it,’ they say. ‘It has a blue tag, but I do not know whose bag it is. Rosa and Oded each saw a bag earlier. Let's hear when and where before deciding whether they saw the same one.’ Deniz keeps the bag closed."
    "Deniz found a closed bag with a blue tag and wants to compare two accounts." :pattern "ask ?thing about the found bag" :reveal #(#(bag table) #(tag bag)))
   (Beat "ask-rosa" "ask-rosa" rosa.id
    "Rosa says she saw a bag with a blue tag on the side table before she went to the counter. ‘I did not see who put it there,’ she adds. She came back after ordering and the table was clear. Deniz asks whether she saw the bag being moved. Rosa says no: her account fixes an earlier place, not a person or an owner."
    "Rosa saw a blue-tagged bag at the table before she ordered but did not see who moved it." :pattern "ask ?thing what she saw" :after #("ask-deniz"))
   (Beat "ask-oded" "ask-oded" oded.id
    "Oded says that after Rosa went to the counter he saw a bag with a blue tag beside the window chair. ‘I noticed it when I sat down,’ he says. Deniz asks whether he saw it move from the table. Oded shakes his head. He can describe the later place and tag, but cannot say who moved it."
    "Oded saw a blue-tagged bag by the chair after Rosa went to the counter." :pattern "ask ?thing what he saw" :after #("ask-rosa"))
   (Beat "check-tag" "check-tag" deniz.id
    "Deniz turns the found bag just enough to show its blue tag without opening it. Rosa and Oded each say the tag looks like the one they noticed. Deniz asks whether a blue tag proves who owns the bag. Both say no: another bag could have a similar tag, and neither saw an owner. The tag supports a possible match, not a claim of ownership."
    "The found bag's blue tag looks like the tag in both accounts but does not establish an owner." :pattern "check the tag with ?thing" :after #("ask-oded"))
   (Beat "check-places" "check-places" rosa.id
    "Rosa points to the side table and Oded points to the window chair. The two places are separate, but both are in the cafe. Deniz says the bag was beside the chair when they found it. Rosa notes that her observation was before she went to order; Oded's was afterward. Nobody saw the move between those times."
    "The table sighting was earlier than the chair sighting; nobody saw the move." :pattern "check the two places with ?thing" :after #("check-tag"))
   (Beat "compare-accounts" "compare-accounts" oded.id
    "Oded first says Rosa must be wrong because the bag was by the chair. Rosa reminds him she saw a blue tag before she ordered. Deniz lays two blank cards in time order: Rosa's table sighting first, Oded's chair sighting second. Oded agrees both can be true if a bag moved, though they do not know who moved it or whether there was only one blue-tagged bag."
    "The two accounts can fit different times without proving a move or ownership." :pattern "compare the accounts with ?thing" :after #("check-places"))
   (Beat "ask-claim" "ask-claim" deniz.id
    "Deniz says a person who claims the bag should speak with them and describe it. Deniz will not open it or give it to someone simply because that person saw a blue tag. Rosa offers either to leave a brief note at the cafe or carry a message to a person who may know whose bag it is. The bag stays with Deniz until a claim can be checked."
    "Deniz will keep the closed bag and check any claim rather than infer ownership from the tag." :pattern "ask ?thing about a claim" :after #("compare-accounts"))
   (Beat "agree-note" "agree-note" rosa.id
    "Rosa writes a short note saying a bag was found at the cafe and asking the owner to speak with Deniz. She leaves off the tag color so someone claiming it can describe it. Oded reads it with her. The note does not say the bag is Rosa's, or claim to identify the person who moved it."
    "Rosa wrote a note inviting someone claiming it to speak with Deniz without revealing the tag." :pattern "agree the note with ?thing" :after #("ask-claim") :reveal #(#(note rosa.id)))
   (Beat "choose-wait" "choose-wait" deniz.id
    "You choose to keep the note at the cafe. Rosa leaves it where a visitor can ask Deniz about the found bag. Deniz takes the closed bag into their care and keeps the tag visible for checking a claim. Rosa will remain nearby for a short wait; no one has yet identified the owner."
    "Deniz kept the bag at the cafe and Rosa left the note for someone claiming it." :pattern "choose the cafe note with ?thing" :after #("agree-note") :group "plan" :reveal #(#(bag deniz.id) #(note cafe.id)))
   (Beat "finish-wait" "finish-wait" oded.id
    "Oded reads the note once more and points to Deniz as the person to ask. Rosa waits nearby, and Deniz keeps the closed bag. The note invites someone claiming it; it does not certify that either earlier sighting proved ownership."
    "Deniz retains the bag while the cafe note invites someone claiming it." :pattern "finish the cafe note with ?thing" :after #("choose-wait") :group "ending")
   (Beat "choose-message" "choose-message" rosa.id
    "You choose a message. Rosa takes the note to ask a person who may know whose bag it is to contact Deniz at the cafe. Deniz keeps the closed bag and does not send it with her. Oded repeats that the note does not reveal the tag or say the possible person owns the bag."
    "Rosa took the note while Deniz kept the closed bag at the cafe." :pattern "choose the message with ?thing" :after #("agree-note") :group "plan" :reveal #(#(bag deniz.id) #(note rosa.id)))
   (Beat "finish-message" "finish-message" rosa.id
    "Rosa sets off with the note. Deniz keeps the bag at the cafe, and Oded knows to direct anyone claiming it to them. Rosa will ask the person to contact Deniz rather than handing over the bag herself. The person has not yet claimed it, and the earlier accounts remain observations rather than proof of ownership."
    "Rosa carries the message while Deniz retains the bag pending a checked claim." :pattern "finish the message with ?thing" :after #("choose-message") :group "ending" :reveal #(#(rosa.id street.id)))
   (Beat "ask-owner" "ask-owner" deniz.id
    "Deniz says the bag was unattended when they found it, so they will keep it at the cafe while asking whose it is. Oded asks whether finding a bag means the person who finds it owns it. Deniz says no: they are looking after it until its owner can be identified. The cafe note and message are both ways to invite a conversation, not a gift of the bag."
    "Deniz is looking after the bag without claiming to own it." :pattern "ask ?thing about keeping the bag" :after #("ask-deniz"))
   (Beat "ask-order" "ask-order" rosa.id
    "Rosa repeats the order of her own actions: she saw the blue tag at the table, went to order, and later saw the table was clear. She did not watch the table while at the counter. Oded says his chair sighting came after she left the table. They can place the two observations in order without filling the unseen gap with a made-up move."
    "Rosa placed her sighting before ordering and did not see what happened in between." :pattern "ask ?thing about the order" :after #("ask-rosa"))
   (Beat "ask-chair" "ask-chair" oded.id
    "Oded points to the window chair where he noticed the bag. He remembers the blue tag because it was visible from his seat. Deniz asks if he touched the bag. He says no, and he did not see who left it there. His later sighting tells the group a place and a visible detail, not who owns the bag."
    "Oded described the later chair sighting without claiming to have handled the bag." :pattern "ask ?thing about the chair" :after #("ask-oded"))
   (Beat "ask-tag" "ask-tag" rosa.id
    "Rosa compares the visible blue tag with her memory. It looks like the one she saw, but she cannot remember a special mark on it. Deniz asks if the color alone proves there was only one bag like it. Rosa says no. They can say the observations may fit one bag without pretending to have checked every bag in the cafe."
    "Rosa recognized the tag color but could not establish a certain match." :pattern "ask ?thing about the tag color" :after #("check-tag"))
   (Beat "ask-time" "ask-time" oded.id
    "Oded puts one card for Rosa's observation before one for his own. He says this does not mean he watched the bag move from the first place to the second. Deniz asks what could be missing. Oded names the time while Rosa was ordering and he had not yet sat down. The gap is unknown; it is not a reason to set either account aside."
    "Oded identified an unseen gap between the two observations." :pattern "ask ?thing about the unseen time" :after #("check-places"))
   (Beat "ask-possibility" "ask-possibility" rosa.id
    "Rosa offers two possibilities: one blue-tagged bag moved between the table and chair, or the people saw different bags with similar tags. Deniz says the current observations cannot choose between them. Oded agrees to say ‘may be the same’ instead of ‘must be the same.’ The found bag still needs an owner to come forward."
    "Rosa named two possibilities that the available observations cannot distinguish." :pattern "ask ?thing about another possibility" :after #("compare-accounts"))
   (Beat "ask-mover" "ask-mover" oded.id
    "Oded asks if he should write that Rosa moved the bag because she saw it first. Rosa says she did not see the move or handle the bag. Deniz agrees that order alone does not identify who moved it. Oded removes that idea from his note and keeps only the table sighting, the later chair sighting, and the unknown gap."
    "Oded separated the order of observations from a claim about who moved the bag." :pattern "ask ?thing about who moved it" :after #("compare-accounts"))
   (Beat "ask-description" "ask-description" deniz.id
    "Deniz asks what a person claiming the bag could describe without opening it for everyone. The outside shape and tag are possible details, but a match should be discussed with Deniz rather than accepted from a single public clue. Rosa agrees not to put the tag color on the note. They have not identified any owner yet."
    "Deniz will discuss a description with someone claiming the bag." :pattern "ask ?thing about checking a claim" :after #("ask-claim"))
   (Beat "ask-wait" "ask-wait" rosa.id
    "Rosa says she can wait at the cafe for a short while if the group leaves the note there. She can tell a visitor where to find Deniz but cannot decide whose bag it is. Deniz agrees to keep the bag and handle any claim. The note will not block the cafe entrance or reveal the tag color."
    "Rosa can direct a person to Deniz while waiting at the cafe." :pattern "ask ?thing about waiting here" :after #("agree-note"))
   (Beat "ask-message" "ask-message" rosa.id
    "Rosa says she knows someone who may know about the bag, but she has not asked them yet. She can carry the note and ask that person to contact Deniz. Deniz keeps the bag, so the possible owner must still describe it and arrange the handoff. Rosa's message is a question, not proof that the person owns it."
    "Rosa can carry a question without taking or giving away the bag." :pattern "ask ?thing about the message" :after #("agree-note"))
   (Beat "ask-choice" "ask-choice" oded.id
    "Oded repeats the two plans: leave the note at the cafe while Rosa waits, or have Rosa carry it to ask someone who may know. Deniz keeps the bag in both. Oded says the visitor can choose which question to begin; either way, nobody has identified the owner yet."
    "Oded distinguished a cafe notice from a question carried by Rosa." :pattern "ask ?thing which question to begin" :after #("agree-note"))
   (Beat "ask-open" "ask-open" deniz.id
    "You ask to open the bag to look for its owner. Deniz says they will keep it closed while they look for the owner. The visible tag is enough for the first comparison, but not enough to establish ownership. A person making a claim can speak with Deniz, who remains responsible for the found bag at the cafe."
    "Deniz kept the bag closed while looking for the owner." :pattern "ask ?thing about opening the bag" :after #("ask-deniz")))
 :rooms [cafe.id chair.id street.id] :cast {deniz.id cafe.id oded.id cafe.id rosa.id cafe.id}
 :props {table cafe.id bag None tag None note None}
 :local {table (Entity "feature" "the side table" #("table") "A table where Deniz set the closed bag for comparison.") bag (Entity "feature" "the found bag" #("bag") "A closed bag with a visible blue tag.") tag (Entity "feature" "the blue tag" #("tag") "A blue tag that looks like the tag in both accounts but does not name an owner.") note (Entity "feature" "the found-bag note" #("note") "A note asking someone claiming it to speak with Deniz without naming the tag color.")}
 :fixtures [table bag tag note] :open-holders {table "on" bag "on"} :aliases {deniz.id #("deniz") oded.id #("oded") rosa.id #("rosa")}
 :answers {"what happened to the found bag" result-answer "how do the two accounts fit" accounts-answer "what does the blue tag show" clue-answer} :village village))
(setv entry-room cafe.id anchor-facts #("deniz-lowe" "oded-lowe" "rosa-dale" "cross-piece-cafe" "cross-piece-cafe-window-chair" "cross-piece")
 walkthroughs {"finish-wait" #("ask deniz about the found bag" "ask rosa what she saw" "ask oded what he saw" "check the tag with deniz" "check the two places with rosa" "compare the accounts with oded" "ask deniz about a claim" "agree the note with rosa" "choose the cafe note with deniz" "finish the cafe note with oded") "finish-message" #("ask deniz about the found bag" "ask rosa what she saw" "ask oded what he saw" "check the tag with deniz" "check the two places with rosa" "compare the accounts with oded" "ask deniz about a claim" "agree the note with rosa" "choose the message with rosa" "finish the message with rosa")})
(setv optional-walkthroughs {"finish-wait" #("ask deniz about the found bag" "ask deniz about opening the bag" "ask deniz about keeping the bag" "ask rosa what she saw" "ask rosa about the order" "ask oded what he saw" "ask oded about the chair" "check the tag with deniz" "ask rosa about the tag color" "check the two places with rosa" "ask oded about the unseen time" "compare the accounts with oded" "ask rosa about another possibility" "ask oded about who moved it" "ask deniz about a claim" "ask deniz about checking a claim" "agree the note with rosa" "ask rosa about waiting here" "ask rosa about the message" "ask oded which question to begin" "choose the cafe note with deniz" "finish the cafe note with oded")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
