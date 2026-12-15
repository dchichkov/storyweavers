"The Third Cup at the Counter"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) counter (v.fact "dock-tea-stall-steam-counter") stall (v.one counter.id "building") road (v.one stall.id "street") vik (v.one stall.id "stewards") salma (v.fact "salma-saab") tara (v.fact "tara-crow") eli (v.fact "eli-fay") token (v.fact "dock-tea-stall-steam-counter-claim-token") tray "third-cup-tray" tara-cup "third-cup-tara" eli-cup "third-cup-eli" spare "third-cup-spare" rim "third-cup-rim" tara-part "third-cup-tara-part" eli-part "third-cup-eli-part" measure-a "third-cup-measure-a" measure-b "third-cup-measure-b" half-a "third-cup-half-a" half-b "third-cup-half-b" cover "third-cup-cover" note "third-cup-note")
(assert (= "public" (get counter.fields "access")))
(assert (= "public" (get stall.fields "access")))
(assert (stall.allowed? "manage" vik.id))
(assert (in salma.id (stall.targets "workers")))
(assert (= vik.id (tara.one "parent")))
(assert (token.allowed? "shift" vik.id))
(assert (= counter.id (get (v.initial-placement token.id) 0)))
(defn portions-answer [w]
 (cond (in "share-third" w.story) "Tara's and Eli's named cups each hold one whole portion and half of the third. The spare cup is empty."
       (in "save-third" w.story) "Tara's and Eli's named cups each hold one whole portion. The third remains in the covered spare cup for later."
       (in "serve-two" w.story) "Tara's and Eli's named cups each hold one whole portion; the third is still together in the spare cup."
       True "The two first portions have not yet been placed in Tara's and Eli's cups."))
(defn result-answer [w] (cond (in "share-third" w.story) "Salma shared the third portion equally between Tara's and Eli's cups." (in "save-third" w.story) "Salma covered the third portion in the spare cup for later." True "The group has not yet chosen what to do with the third portion."))
(defn token-answer [w] "The claim token belongs to the tea stall and remains at the Steam Counter. These three separate cups and the portion check do not require moving it.")
(setv story-type (connected-story "The Third Cup at the Counter" road.id
 "At the public Steam Counter, Salma has three equal small portions of a cool drink for Tara and Eli to share. Each would like one portion; they have not decided what to do with the third. They can split it equally between their cups, or keep it together in a covered spare cup for later. Vik keeps the stall counter and its claim token under staff care."
 "Check the three portions, give each person one, and let them agree what happens to the third."
 {"finish-share" #("finish-share" "The third portion is split equally between Tara and Eli.") "finish-save" #("finish-save" "The third portion stays together in a covered spare cup.")}
 #((Beat "ask-vik" "ask-vik" vik.id
  "Vik welcomes the visitor to the public Dock Tea Stall. ‘Salma has a separate tray for a small sharing exercise at the Steam Counter,’ he says. ‘The counter claim token belongs to the stall and stays in its place. We can keep the customer way open while Tara and Eli decide what they want.’"
  "Vik offered a separate tray at the public counter while keeping its token in place." :pattern "ask ?thing about the counter")
 (Beat "ask-salma" "ask-salma" salma.id
  "Salma says she has measured three equal small portions of a cool drink. She will give one to Tara and one to Eli. For the remaining portion, they can ask her to divide it into two equal halves or leave it together in a separate covered cup. The children will choose together; Salma will do the pouring."
  "Salma offered three equal portions and two choices for the last one." :pattern "ask ?thing about the portions" :after #("ask-vik"))
 (Beat "ask-tara" "ask-tara" tara.id
  "Tara wants the first two portions to be equal. She would enjoy sharing the third as well, but says she is willing to save it if Eli prefers. She asks Salma to check the amounts before calling either plan fair. Vik agrees that Tara's place as his child does not decide how much Eli receives."
  "Tara wants equal first portions and is willing to discuss the third." :pattern "ask ?thing about sharing" :after #("ask-salma"))
 (Beat "ask-eli" "ask-eli" eli.id
  "Eli says one portion is enough for now, though sharing a little more would be welcome. Eli also likes the idea of a covered spare for later. ‘Please tell me what we choose before you pour it,’ Eli says. Salma agrees; no one will add to a cup without its person knowing."
  "Eli can accept an equal share or save the remaining portion." :pattern "ask ?thing about the third portion" :after #("ask-tara"))
 (Beat "visit-counter" "visit-counter" vik.id
  "Vik brings the group to the public Steam Counter. Salma sets a separate tray with Tara's empty cup, Eli's empty cup and a spare cup. She leaves the stall's claim token at its own place. The visitor can see the tray without blocking the way to the counter; the three portions are ready for the check."
  "The group reached the public counter and prepared three separate cups." :pattern "visit the steam counter with ?thing" :after #("ask-eli") :reveal #(#(vik.id counter.id) #(salma.id counter.id) #(tara.id counter.id) #(eli.id counter.id) #(token.id counter.id) #(tray counter.id) #(tara-cup tray) #(eli-cup tray) #(spare tray) #(rim spare) #(tara-part tray) #(eli-part tray) #(half-a spare) #(half-b spare) #(measure-a tray) #(measure-b tray) #(cover tray) #(note counter.id)))
 (Beat "check-measures" "check-measures" salma.id
  "Salma shows the three equal measured portions: one for Tara, one for Eli, and one in the spare cup. She divides the third portion into two identical small measures so Tara and Eli can compare the equal halves. The first two portions remain separate. No one has received a cup yet."
  "Salma checked three equal portions and two equal halves of the third." :pattern "check the three portions with ?thing" :after #("visit-counter") :reveal #(#(half-a measure-a) #(half-b measure-b)))
 (Beat "return-third" "return-third" salma.id
  "After Tara and Eli compare the two equal halves in the matching measures, Salma returns both halves to the spare cup. Together they make the third whole portion again. The two measures are empty, and no extra drink has been added to either named cup."
  "Salma returned both checked halves to the spare cup." :pattern "return the checked halves with ?thing" :after #("check-measures") :reveal #(#(half-a spare) #(half-b spare)))
 (Beat "check-cups" "check-cups" eli.id
  "Eli points to the two named cups and the spare. The name places tell Salma whose cup is whose; the claim token is a separate stall object and does not belong to either child. Tara checks that the spare cup can be covered if they choose to save its portion."
  "Eli identified the two named cups and the separate spare." :pattern "check the three cups with ?thing" :after #("return-third"))
 (Beat "agree-first" "agree-first" tara.id
  "Tara and Eli both say yes to receiving one whole portion each. Salma repeats the agreement and asks them to wait while she puts each portion into its named cup. They have not yet chosen what to do with the third, and it remains together in the spare cup."
  "Tara and Eli agreed to one whole portion each first." :pattern "agree the first portions with ?thing" :after #("check-cups"))
 (Beat "serve-two" "serve-two" salma.id
  "Salma pours one measured portion into Tara's cup and one into Eli's cup. Tara and Eli check their own cups. The third portion remains together in the spare cup as two equal measured halves; no one has been given it yet. Salma waits for their joint decision before doing anything else with it."
  "Each named cup now holds one whole portion; the third remains in the spare." :pattern "pour the first two with ?thing" :after #("agree-first") :reveal #(#(tara-part tara-cup) #(eli-part eli-cup)))
 (Beat "compare" "compare" eli.id
  "Eli compares the two remaining choices with Tara. Salma can put one equal half of the third into each named cup, so each receives one and a half portions. Or the third can stay together under the cover, leaving each with one now. Tara says both plans keep the two current amounts equal."
  "Eli compared equal halves now with keeping the third together." :pattern "compare the third portion with ?thing" :after #("serve-two"))
 (Beat "choose-share" "choose-share" tara.id
  "Tara proposes sharing the third equally now. Eli agrees after hearing that each cup will receive one half. Salma repeats the plan, and Vik checks the tray stays clear of the customer route. The third remains in the spare cup until Salma actually moves the two halves."
  "Tara and Eli agreed to share the third portion equally." :pattern "choose to share the third with ?thing" :after #("compare") :group "choice")
 (Beat "share-third" "share-third" salma.id
  "Salma pours one half of the third portion into Tara's cup and the other half into Eli's cup. The spare cup is empty. Tara and Eli each check their cup now contains one whole portion plus one half. Vik writes the actual sharing on the note; no extra drink is claimed."
  "Salma moved one half into each named cup, leaving the spare empty." :pattern "share the third portion with ?thing" :after #("choose-share") :reveal #(#(half-a tara-cup) #(half-b eli-cup)))
 (Beat "finish-share" "finish-share" eli.id
  "Eli's and Tara's named cups each contain one and a half of the original portions. The spare cup is empty and the separate cover remains on the tray. Vik's note records the equal split. The stall token remains at the Steam Counter; Salma will give each named cup to its person."
  "The third portion has been shared equally between the two cups." :pattern "finish the shared portion with ?thing" :after #("share-third") :group "ending")
 (Beat "choose-save" "choose-save" eli.id
  "Eli proposes leaving the third portion together for later. Tara agrees after Salma confirms their own cups will remain equal. Vik says the spare can stay covered in its own place on the tray. The choice does not mean that either person has already been given the extra drink."
  "Eli and Tara agreed to keep the third portion together for later." :pattern "choose to save the third with ?thing" :after #("compare") :group "choice")
 (Beat "save-third" "save-third" salma.id
  "Salma places the separate cover over the spare cup, leaving both halves of the third portion together inside. Tara's and Eli's cups each retain their one whole portion. Vik writes the actual arrangement on the note. No later serving has happened yet."
  "Salma covered the spare cup with the third portion still inside." :pattern "cover the spare cup with ?thing" :after #("choose-save") :reveal #(#(cover rim)))
 (Beat "finish-save" "finish-save" tara.id
  "Tara's and Eli's named cups each contain one original portion. The covered spare cup still holds the complete third portion for later. Vik's note records that it was saved, not served. The stall token remains at the Steam Counter and the public way stays clear."
  "The third portion remains together in the covered spare cup." :pattern "finish the saved portion with ?thing" :after #("save-third") :group "ending")
 (Beat "ask-token" "ask-token" vik.id
  "Vik points to the stall's claim token at its own counter place. He may move or lend it as steward, but neither child may take it for this exercise. The token identifies a stall use; the separate named cups and equal portions can be checked without using it."
  "Vik kept the stall claim token at the counter." :pattern "ask ?thing about the token" :after #("visit-counter"))
 (Beat "ask-equal" "ask-equal" salma.id
  "Salma says the three portions were measured equally for this exercise. The spare two halves of the portion together make one whole; a single half is not another whole portion. She can move the halves separately if both children choose to share."
  "Salma explained how the two equal halves make the spare whole." :pattern "ask ?thing about equal halves" :after #("check-measures"))
 (Beat "ask-cover" "ask-cover" eli.id
  "Eli points to the separate cover for the spare cup. It can cover the remaining portion without being put on either named cup. If the third is shared now, the spare becomes empty and the cover is not needed for this choice."
  "Eli distinguished the spare cover from the two named cups." :pattern "ask ?thing about the cover" :after #("check-cups"))
 (Beat "ask-first" "ask-first" tara.id
  "Tara says each person agreed to one measured portion first. Salma will put those portions in the named cups before anyone decides about the spare. An agreement to discuss the third is not yet permission to add it to either cup."
  "Tara distinguished the first portions from a later choice about the spare." :pattern "ask ?thing about the first portions" :after #("agree-first"))
 (Beat "ask-note" "ask-note" vik.id
  "Vik says the note will say either that the third was split equally or that it remains in the covered spare. It should not say ‘saved’ after Salma has shared it, or say a saved portion has already been served. The amounts and their actual cup positions will decide the words."
  "Vik will record what actually happens to the third portion." :pattern "ask ?thing about the note" :after #("compare")))
 :rooms [road.id stall.id counter.id] :cast {vik.id road.id salma.id road.id tara.id road.id eli.id road.id}
 :props {token.id None tray None tara-cup None eli-cup None spare None rim None tara-part None eli-part None half-a None half-b None measure-a None measure-b None cover None note None}
 :local {tray (Entity "feature" "the separate drink tray" #("tray") "A separate tray for the three cups.") tara-cup (Entity "feature" "Tara's named cup" #("tara cup") "Tara's cup for her measured portion.") eli-cup (Entity "feature" "Eli's named cup" #("eli cup") "Eli's cup for the measured portion.") spare (Entity "feature" "the spare cup" #("spare cup") "A clear cup holding the third portion until the group chooses.") rim (Entity "feature" "the spare cup rim" #("spare rim") "The rim where the separate cover can rest.") tara-part (Entity "feature" "Tara's whole portion" #("tara portion") "The first measured whole portion.") eli-part (Entity "feature" "Eli's whole portion" #("eli portion") "The second measured whole portion.") measure-a (Entity "feature" "the first small measure" #("first measure") "One of two identical small measures for the third portion.") measure-b (Entity "feature" "the second small measure" #("second measure") "The other identical small measure for the third portion.") half-a (Entity "feature" "the first half of the third" #("first half") "One of two equal halves of the third portion.") half-b (Entity "feature" "the second half of the third" #("second half") "The other equal half of the third portion.") cover (Entity "feature" "the spare cup cover" #("cover") "A separate cover for the spare cup.") note (Entity "feature" "Vik's portion note" #("note") "A note for the actual sharing of the third portion.")}
 :fixtures [token.id tray tara-cup eli-cup spare rim tara-part eli-part half-a half-b measure-a measure-b cover note] :open-holders {tray "on" tara-cup "in" eli-cup "in" spare "in" rim "on" measure-a "in" measure-b "in"} :aliases {vik.id #("vik") salma.id #("salma") tara.id #("tara") eli.id #("eli")}
 :answers {"how much is in the cups" portions-answer "what happened to the third portion" result-answer "where is the claim token" token-answer} :village v))
(defclass ThirdCup [story-type]
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "share-third") (not (in "choose-share" self.story))) "First let Tara and Eli agree to share the third portion.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-equal") (in "share-third" self.story)) (.play-beat (super) (beat._replace :reply "Salma says the two equal halves of the third portion are now in the two named cups, one half in each. The spare cup is empty." :reason "Salma described the completed equal split."))
        (and (= beat.id "ask-equal") (in "save-third" self.story)) (.play-beat (super) (beat._replace :reply "Salma says both equal halves remain together in the covered spare cup. Together they make the third whole portion." :reason "Salma described both halves still saved together."))
        (and (= beat.id "ask-cover") (in "save-third" self.story)) (.play-beat (super) (beat._replace :reply "Eli points to the cover now on the spare cup. Both halves of the third portion remain inside for later." :reason "Eli described the cover after the spare was saved."))
        (and (= beat.id "ask-cover") (in "share-third" self.story)) (.play-beat (super) (beat._replace :reply "Eli points to the unused cover on the tray. The spare cup is empty because Salma shared its two halves between the named cups." :reason "Eli described the unused cover after the split."))
        (and (= beat.id "ask-first") (in "serve-two" self.story)) (.play-beat (super) (beat._replace :reply "Tara says Salma has now put one whole measured portion in each named cup. The separate third needed its own later decision." :reason "Tara described the two first portions after they were poured."))
        (and (= beat.id "ask-note") (in "share-third" self.story)) (.play-beat (super) (beat._replace :reply "Vik says the note now records one equal half of the third in each named cup and an empty spare." :reason "Vik described the completed split note."))
        (and (= beat.id "ask-note") (in "save-third" self.story)) (.play-beat (super) (beat._replace :reply "Vik says the note now records the whole third portion saved in the covered spare cup." :reason "Vik described the completed saving note."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item half-a) (cond (in "share-third" self.story) "The first equal half of the third portion is in Tara's named cup." (in "save-third" self.story) "The first equal half of the third portion remains visible in the clear covered spare cup." (and (in "check-measures" self.story) (not (in "return-third" self.story))) "The first equal half is in the first small measure." True "The first equal half is in the spare cup.")
        (= item tara-cup) (cond (in "share-third" self.story) "Tara's cup holds one whole portion and one equal half." (in "serve-two" self.story) "Tara's cup holds one whole portion." True "Tara's named cup is empty.")
        (= item eli-cup) (cond (in "share-third" self.story) "Eli's cup holds one whole portion and one equal half." (in "serve-two" self.story) "Eli's cup holds one whole portion." True "Eli's named cup is empty.")
        (= item spare) (cond (in "share-third" self.story) "The spare cup is empty after its two halves were shared." (in "save-third" self.story) "The covered spare cup holds both halves of the third portion." (and (in "check-measures" self.story) (not (in "return-third" self.story))) "The spare cup is empty while its two equal halves are in the small measures." True "The spare cup holds both equal halves of the third portion.")
        (= item note) (cond (in "share-third" self.story) "Vik's note says Tara and Eli each received one whole portion and half the third." (in "save-third" self.story) "Vik's note says each received one whole portion and the third was covered for later." True "Vik's note is ready for the actual sharing.")
        True (.description (super) item))))
(setv story-type ThirdCup entry-room road.id anchor-facts #("dock-tea-stall-steam-counter" "dock-tea-stall-steam-counter-claim-token" "dock-tea-stall" "dock-end" "vik-crow" "salma-saab" "tara-crow" "eli-fay")
 walkthroughs {"finish-share" #("ask vik about the counter" "ask salma about the portions" "ask tara about sharing" "ask eli about the third portion" "visit the steam counter with vik" "go to dock tea stall" "go to steam counter" "check the three portions with salma" "return the checked halves with salma" "check the three cups with eli" "agree the first portions with tara" "pour the first two with salma" "compare the third portion with eli" "choose to share the third with tara" "share the third portion with salma" "finish the shared portion with eli")
 "finish-save" #("ask vik about the counter" "ask salma about the portions" "ask tara about sharing" "ask eli about the third portion" "visit the steam counter with vik" "go to dock tea stall" "go to steam counter" "check the three portions with salma" "return the checked halves with salma" "check the three cups with eli" "agree the first portions with tara" "pour the first two with salma" "compare the third portion with eli" "choose to save the third with eli" "cover the spare cup with salma" "finish the saved portion with tara")})
(setv optional-walkthroughs {"finish-save" #("ask vik about the counter" "ask salma about the portions" "ask tara about sharing" "ask eli about the third portion" "visit the steam counter with vik" "go to dock tea stall" "go to steam counter" "ask vik about the token" "check the three portions with salma" "ask salma about equal halves" "return the checked halves with salma" "check the three cups with eli" "ask eli about the cover" "agree the first portions with tara" "ask tara about the first portions" "pour the first two with salma" "compare the third portion with eli" "ask vik about the note" "choose to save the third with eli" "cover the spare cup with salma" "finish the saved portion with tara")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
