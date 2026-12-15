"A Message at the Joining Roads"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) street (village.fact "birch-walk") brook (village.fact "brook-turn") iona (village.fact "iona-bell") danny (village.fact "danny-bell") note "birch-walk-message" mark "birch-walk-route-mark")
(assert (in brook.id (street.targets "joins")))
(defn result-answer [w] (cond (in "finish-carry" w.story) "Danny carries Iona's message toward Brook Turn and Iona keeps the route mark." (in "finish-wait" w.story) "Danny waits on Birch Walk with the message while Iona goes toward Brook Turn." True "The group has not agreed how to deliver the message."))
(defn route-answer [w] (cond (in "used-route-card" w.story) "Jules's card records that Birch Walk joins Brook Turn; Iona marked that connection for the message." (in "ask-local-route" w.story) "Iona checked that Birch Walk joins Brook Turn and marked that connection for the message." True "The connection to Brook Turn has not been checked."))
(defn limit-answer [w] "The checked connection identifies one joining road; it does not describe every road or promise the person is there.")
(setv story-type
 (connected-story "A Message at the Joining Roads" street.id
 "On Birch Walk, Iona has a message for someone she expects near Brook Turn. Danny can carry it there or wait with it while Iona goes to look. Before choosing, they need to identify the right joining road and agree what to do if the person is not there."
 "Check the connection and agree how the message will reach the person."
 {"finish-carry" #("finish-carry" "Danny takes the message toward Brook Turn.") "finish-wait" #("finish-wait" "Danny waits with the message while Iona goes to look.")}
 #((Beat "ask-iona" "ask-iona" iona.id
    "Iona holds a folded message on Birch Walk. ‘I expect a friend near Brook Turn, but I have not seen them yet,’ she says. ‘Danny could take the message toward that road, or I could go and look while he waits with it here. First I want to be sure we mean the right joining road, and I don't want the note left for just anyone to read.’"
    "Iona wants to deliver a folded message without leaving it unattended." :pattern "ask ?thing about the message" :reveal #(#(note iona.id)))
   (Beat "ask-danny" "ask-danny" danny.id
    "Danny asks whether the friend has promised to wait at the joining road. Iona says no: the friend said they would be near Brook Turn, and may already be moving. Danny offers to carry the note if Iona describes who should receive it. He could also wait here while she checks. Neither plan should claim the friend has been found until someone actually meets them."
    "Danny offered to carry or wait, and Iona has not confirmed the location of the friend." :pattern "ask ?thing about the friend" :after #("ask-iona"))
   (Beat "ask-local-route" "ask-local-route" iona.id
    "Iona points along Birch Walk to its junction with Brook Turn. Danny repeats the two street names and marks their meeting on a small slip. ‘This tells us the road we mean,’ Iona says. ‘It does not tell us where the friend is on that road.’ The route mark is a reminder for the group, not a complete map."
    "Iona identified the direct Birch Walk to Brook Turn connection and Danny marked it." :pattern "ask ?thing where the roads join" :after #("ask-danny") :reveal #(#(mark street.id)))
   (Beat "check-name" "check-name" danny.id
    "Danny points to the route mark and names Birch Walk, then Brook Turn. Iona confirms that the message is meant for the friend near Brook Turn, not for anyone at the first road sign. Danny asks if the mark shows every turn after that. Iona says no. They have identified the connection they need, while the actual position of the friend remains to be checked."
    "Danny named the checked connection and distinguished the road from the person’s location." :pattern "check the road names with ?thing" :after #("ask-danny"))
   (Beat "ask-description" "ask-description" iona.id
    "Iona gives Danny the name of the person who should receive the folded note. She asks him to hand it to that person, not put it down beside the road. If he does not meet them, he can bring it back to her. Danny repeats the plan and keeps the fold closed. The route mark can be shown without showing the private message."
    "Iona named the person and asked Danny to return the note if he does not meet them." :pattern "ask ?thing who should receive it" :after #("check-name"))
   (Beat "compare" "compare" danny.id
    "Danny lays out the two possibilities. If he carries the note, Iona can remain on Birch Walk, but he must find the named person. If he waits, Iona can look for her friend herself, but Danny must hold the message until she returns with an answer. Iona agrees that neither plan proves a meeting has happened. They can choose after setting a place to return."
    "Danny compared carrying the note with waiting while Iona looks." :pattern "compare the two plans with ?thing" :after #("ask-description"))
   (Beat "agree-return" "agree-return" iona.id
    "Iona points to the place on Birch Walk where they are standing. ‘Come back here if you cannot find my friend,’ she tells Danny. If she goes instead, she will return to Danny here before either of them leaves with the message. Danny agrees. The return place is on the street they already share; the route mark does not say anything about the location of the friend."
    "Iona and Danny agreed to meet again at their Birch Walk starting place." :pattern "agree a return place with ?thing" :after #("compare"))
   (Beat "choose-carry" "choose-carry" danny.id
    "Iona gives Danny the folded message and keeps the route mark. Danny names Brook Turn and the person to whom the note should go. He promises to return with the note if he does not find them. Iona will remain on Birch Walk for his reply."
    "Danny took the message and Iona kept the route mark." :pattern "choose the carry with ?thing" :after #("agree-return") :group "plan" :reveal #(#(note danny.id) #(mark iona.id)))
   (Beat "finish-carry" "finish-carry" danny.id
    "Danny sets off toward Brook Turn with the folded note. Iona watches from the agreed place on Birch Walk and keeps the route mark. He has not yet found the friend; if he cannot, the note comes back with him. The group has made a carry plan without leaving the message on the street."
    "Danny carries the message toward Brook Turn; Iona waits with the route mark." :pattern "finish the carry with ?thing" :after #("choose-carry") :group "ending" :reveal #(#(danny.id brook.id)))
   (Beat "choose-wait" "choose-wait" iona.id
    "Iona gives Danny the folded note and asks him to wait at their Birch Walk place. She takes the route mark and sets off to look for her friend near Brook Turn. Danny agrees to keep the note closed and to hand it over only after Iona returns with the person or a new plan."
    "Danny holds the message on Birch Walk while Iona takes the route mark." :pattern "choose the wait with ?thing" :after #("agree-return") :group "plan" :reveal #(#(note danny.id) #(mark iona.id)))
   (Beat "finish-wait" "finish-wait" danny.id
    "Iona goes toward Brook Turn with the route mark. Danny stays at the agreed Birch Walk place with the folded message. He will wait for Iona to return rather than leaving the note on a wall. Iona has gone to look; the friend has not yet been found."
    "Danny waits with the message while Iona looks toward Brook Turn." :pattern "finish the wait with ?thing" :after #("choose-wait") :group "ending" :reveal #(#(iona.id brook.id)))
   (Beat "ask-other-road" "ask-other-road" danny.id
    "Danny names another road that joins Birch Walk and asks if it is the same as Brook Turn. Iona checks the names on the route mark. ‘No,’ she says. ‘Our mark names Brook Turn, not every road that meets this one.’ Danny points again to the name he needs. They have not added a second road to the mark or claimed that another route would reach the friend."
    "Danny used the names on the mark to distinguish the intended road from another joining road." :pattern "ask ?thing about another road" :after #("check-name"))
   (Beat "ask-distance" "ask-distance" iona.id
    "You ask how far along Brook Turn the friend will be. Iona does not know. The friend said near that road, not a numbered place, and the mark only shows the connection. Danny says he will ask rather than guess if he meets someone who may know. Iona agrees that the group should not add an invented distance to the mark."
    "Iona does not know the distance along Brook Turn or the exact meeting place." :pattern "ask ?thing about the distance" :after #("check-name"))
   (Beat "ask-name" "ask-name" danny.id
    "Danny repeats the name Iona gave him, then asks whether he may leave the note with another person who offers to pass it along. Iona says she would rather he bring it back to her unless they have agreed otherwise. Danny folds his hand over the note without opening it. Knowing the street is different from knowing the right person to receive a message."
    "Danny will return the note rather than hand it to an unagreed person." :pattern "ask ?thing about giving the note" :after #("ask-description"))
   (Beat "ask-wait" "ask-wait" danny.id
    "Danny tries standing at the chosen waiting place while Iona walks a little way along Birch Walk and returns. He can see her approach without standing in the middle of the path. Iona says she will come to him there if she chooses to look for her friend. The short trial checks their meeting place; it does not include the friend or deliver the note."
    "Danny and Iona tested a waiting place clear of the path." :pattern "ask ?thing about the waiting place" :after #("agree-return"))
   (Beat "ask-return" "ask-return" iona.id
    "Iona considers what happens if Danny cannot find the person. ‘Bring the note back still folded,’ she says. ‘We can decide together what to try next.’ Danny asks whether he should leave the route mark somewhere as a sign. Iona says no: the mark belongs with the group and is not an invitation for anyone else to take the message."
    "Iona asked Danny to bring the note back if the person cannot be found." :pattern "ask ?thing about coming back" :after #("agree-return"))
   (Beat "ask-private" "ask-private" iona.id
    "You ask whether the note can be read aloud to make sure Danny remembers it. Iona says the note is for her friend and Danny does not need to read it. He needs the name of the friend, the checked road, and the return place. Danny repeats those three things without opening the fold. Iona thanks him for keeping the message itself private."
    "Danny repeated the delivery plan without reading the folded note." :pattern "ask ?thing about reading the message" :after #("ask-description"))
   (Beat "ask-choice" "ask-choice" danny.id
    "Danny asks Iona which plan she prefers. She says she can look for the friend herself, but also agrees for Danny to carry the note if he wants. Danny is willing to do either. They ask you to choose one plan for this attempt. Both have a named keeper for the note and a place to meet again; neither promises the person will be found."
    "Iona and Danny accepted either plan and left the choice to the visitor." :pattern "ask ?thing who chooses" :after #("agree-return"))
   (Beat "ask-mark" "ask-mark" danny.id
    "Danny reads the two road names from the route mark and points to where the lines meet. Iona asks whether the mark shows where the friend is standing. ‘No,’ Danny says, ‘only the road connection we checked.’ They keep the mark as a reminder for this trip, rather than treating it as a full map or proof of a meeting."
    "Danny explained the limit of the route mark to Iona." :pattern "ask ?thing about the route mark" :after #("check-name"))
   (Beat "ask-delay" "ask-delay" iona.id
    "Iona asks Danny what he will do if looking takes longer than expected. He says he will return to the starting place with the note rather than leave it behind. If Iona is the one looking, she will return to Danny there. They have not agreed an exact time; either can ask for another plan before leaving if waiting becomes a problem."
    "Iona and Danny discussed returning without claiming an exact meeting time." :pattern "ask ?thing about a long wait" :after #("agree-return"))
   (Beat "ask-fold" "ask-fold" iona.id
    "You ask whether the route mark can go on the message itself. Iona keeps the message folded and prefers a separate slip: Danny can show the road names without opening the note. He agrees to keep the contents for the named person. The slip tells the group about the connection and need not contain the message."
    "Iona kept the message folded and the route mark separate." :pattern "ask ?thing about the fold" :after #("ask-description")))
 :rooms [street.id brook.id] :cast {iona.id street.id danny.id street.id}
 :props {note None mark None}
 :local {note (Entity "item" "the folded message" #("message" "note") "Iona's message for a named person near Brook Turn.") mark (Entity "feature" "the route mark" #("mark") "A reminder that Birch Walk joins Brook Turn.")}
 :fixtures [note mark] :aliases {iona.id #("iona") danny.id #("danny")}
 :answers {"what happened to the message" result-answer "how was the joining road checked" route-answer "what does the connection prove" limit-answer} :village village))
(defclass BirchMessage [story-type]
 (setv import-views {#("alderbank-turn-route" "brook-birch-route-card") (ItemView "borrowed-brook-birch-card" (Entity "item" "Jules's route card" #("route card") "A card recording the checked Birch Walk to Brook Turn connection."))}
       beats (+ story-type.beats #((Beat "used-route-card" "use-route-card" danny.id
         "You show Danny Jules's route card. It names Birch Walk and Brook Turn as roads that join, and Iona recognizes the same connection. Danny copies those two names onto the group's separate route mark and returns the card to you. The card tells them about this connection; it does not find Iona's friend or describe the rest of the village."
         "Danny used Jules's card to identify the one checked road connection." :after #("ask-danny") :carry #("borrowed-brook-birch-card") :reveal #(#(mark street.id)) :pattern "show the route card to ?thing")))
       answers (| story-type.answers {"how did jules's card help" (fn [w] (if (in "used-route-card" w.story) "Danny used Jules's card to identify the Birch Walk to Brook Turn connection." "The group has not used Jules's card."))}))
 (defn beat-blocker [self beat] (or (.beat-blocker (super) beat) (when (and (= beat.id "check-name") (not (or (in "ask-local-route" self.story) (in "used-route-card" self.story)))) "Check the joining road with Iona or show Danny the route card first.")))
 (defn toward-beat [self id] (if (and (= id "check-name") (in "ask-danny" self.story) (not (or (in "ask-local-route" self.story) (in "used-route-card" self.story)))) (self.toward-beat (if (self.carried? "borrowed-brook-birch-card") "used-route-card" "ask-local-route")) (.toward-beat (super) id))))
(setv story-type BirchMessage entry-room street.id anchor-facts #("birch-walk" "brook-turn" "iona-bell" "danny-bell")
 walkthroughs {"finish-carry" #("ask iona about the message" "ask danny about the friend" "ask iona where the roads join" "check the road names with danny" "ask iona who should receive it" "compare the two plans with danny" "agree a return place with iona" "choose the carry with danny" "finish the carry with danny") "finish-wait" #("ask iona about the message" "ask danny about the friend" "ask iona where the roads join" "check the road names with danny" "ask iona who should receive it" "compare the two plans with danny" "agree a return place with iona" "choose the wait with iona" "finish the wait with danny")})
(setv optional-walkthroughs {"finish-carry" #("ask iona about the message" "ask danny about the friend" "ask iona where the roads join" "check the road names with danny" "ask danny about another road" "ask iona about the distance" "ask danny about the route mark" "ask iona who should receive it" "ask iona about the fold" "ask danny about giving the note" "ask iona about reading the message" "compare the two plans with danny" "agree a return place with iona" "ask danny about the waiting place" "ask iona about coming back" "ask danny who chooses" "ask iona about a long wait" "choose the carry with danny" "finish the carry with danny")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
