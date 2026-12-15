"Two Meetings at Gravel Cross"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) road (v.fact "gravel-cross") avenue (v.fact "east-avenue") bina (v.fact "bina-gray") ned (v.fact "ned-lloyd") reem (v.fact "reem-moss") lia (v.fact "lia-kent") post "gravel-meet-post" seat "gravel-meet-seat" corner "gravel-meet-corner" middle "gravel-meet-middle" note "gravel-meet-bina-note")
(assert (in avenue.id (road.targets "joins")))
(assert (in lia.id (bina.targets "neighbor")))
(assert (in reem.id (ned.targets "neighbor")))
(defn note-answer [w] (cond (= (.get w.positions note) lia.id) "Lia holds Bina's folded note after Reem delivered it directly." (= (.get w.positions note) reem.id) "Reem holds Bina's folded note for direct delivery to Lia; Lia has not received it yet." (= (.get w.positions note) bina.id) "Bina holds her own folded note; it has not been given or delivered." True "Bina has not yet set out the note for this visit."))
(defn meeting-answer [w] (cond (in "talk-lia" w.story) "Lia came to Ned's seat and they spoke about the book. Bina kept her note." (in "talk-reem" w.story) "Reem delivered Bina's note to Lia at the corner, then returned to speak with Ned. Ned did not meet Lia." (in "deliver" w.story) "Lia accepted Bina's folded note at the corner; Reem has not yet returned to Ned." (in "bring-lia" w.story) "Lia reached Ned's seat with Reem, but the book conversation has not yet happened." True "Neither chosen meeting has happened."))
(defn wait-answer [w] (if (in "prepare" w.story) "Bina waits at the post with a view of East Avenue for Nia; Ned remains at his separate seat. Nia has not been reported as arrived." "The group has not yet checked the waiting places."))
(setv story-type (connected-story "Two Meetings at Gravel Cross" road.id
 "Bina must remain where she can watch the East Avenue approach for Nia, while Ned wants to wait seated. Lia has time for one meeting. Reem can bring Lia to Ned for a book conversation or, with Bina's explicit permission, deliver Bina's folded note to Lia and then talk with Ned herself."
 "Check both waiting needs, hear everyone agree, and carry out one actual meeting plan."
 {"finish-lia" #("finish-lia" "Lia comes to Ned's seat; Bina keeps her note.") "finish-note" #("finish-note" "Reem takes Bina's note to Lia and returns to speak with Ned.")}
 #(
 (Beat "ask-bina" "ask-bina" bina.id
  "Bina is waiting on public Gravel Cross for Nia to come back from East Avenue. She wants to remain where she can see the joined street. She also has a folded note she would like to give her neighbor Lia, who is at a different corner and has only a short time. Bina has not offered the note to anyone else yet."
  "Bina is waiting on public Gravel Cross for Nia to come back from East Avenue." :pattern "ask ?thing about waiting for nia" :reveal #(#(note bina.id)))
 (Beat "ask-ned" "ask-ned" ned.id
  "Ned says he would like to sit while he waits; standing at the corner for the whole wait would be uncomfortable. He hoped to ask Lia about a book. If Lia cannot come to the seat, he would enjoy a short conversation with his neighbor Reem instead. He does not want anyone to report that he met Lia if he did not."
  "Ned says he would like to sit while he waits; standing at the corner for the whole wait would be uncomfortable." :pattern "ask ?thing about the seat" :after #("ask-bina"))
 (Beat "ask-reem" "ask-reem" reem.id
  "Reem says she can walk between the waiting places. She can ask Lia to come to Ned, or carry Bina's folded note if Bina explicitly gives it to her for Lia. She will not open the note. She cannot promise to complete both errands within Lia's short available time."
  "Reem says she can walk between the waiting places." :pattern "ask ?thing about helping" :after #("ask-ned"))
 (Beat "ask-lia" "ask-lia" lia.id
  "Lia says she can either walk to Ned's seat for a short book conversation or stay at her corner to receive Bina's note from Reem. She agrees to either plan but cannot do both before she leaves. She does not claim to know the contents of Bina's folded note."
  "Lia says she can either walk to Ned's seat for a short book conversation or stay at her corner to receive Bina's note from Reem." :pattern "ask ?thing about her time" :after #("ask-reem"))
 (Beat "prepare" "prepare" bina.id
  "Bina identifies a public waiting post from which she can see the East Avenue approach, Ned's separate seat, and Lia's corner on Gravel Cross. Ned sits, Lia waits at the corner, and Bina stays at the post with her own folded note. Reem stands between them. The group keeps the public path clear."
  "Bina identifies a public waiting post from which she can see the East Avenue approach, Ned's separate seat, and Lia's corner on Gravel Cross." :pattern "prepare the waiting places with ?thing" :after #("ask-lia") :reveal #(#(post road.id) #(seat road.id) #(corner road.id) #(middle road.id) #(bina.id post) #(ned.id seat) #(lia.id corner) #(reem.id middle) #(note bina.id)))
 (Beat "check-view" "check-view" bina.id
  "Bina checks that the East Avenue approach is visible from her waiting post. She can remain there for Nia without assuming that Nia has already arrived. The seat and Lia's corner are different places on Gravel Cross; the check does not prove when anyone will reach the street."
  "Bina checks that the East Avenue approach is visible from her waiting post." :pattern "check the east avenue view with ?thing" :after #("prepare"))
 (Beat "check-seat" "check-seat" ned.id
  "Ned checks his actual seat and remains seated. Reem can come to him there; Lia could come if she agrees and has time. Bina's post remains her place for watching the East Avenue approach. Ned has not yet spoken with Lia or Reem at the seat."
  "Ned checks his actual seat and remains seated." :pattern "check the seated wait with ?thing" :after #("check-view"))
 (Beat "check-note" "check-note" bina.id
  "Bina shows the outside of her own folded note without opening it. It is intended for Lia, but Bina still holds it. If Reem carries it, Bina wants it handed directly to Lia without being read or left at the corner. Reem says she can accept those limits if that plan is chosen."
  "Bina shows the outside of her own folded note without opening it." :pattern "check binas folded note with ?thing" :after #("check-seat"))
 (Beat "hear-ned-plans" "hear-ned-plans" ned.id
  "Ned says his first wish is a short book conversation with Lia at his seat. If Bina's note goes first, he agrees to talk with Reem when she returns instead, and will ask Lia another time. He will keep his seat in either plan. Agreeing to an alternative is not the same as either conversation having happened."
  "Ned says his first wish is a short book conversation with Lia at his seat." :pattern "ask ned about both meetings with ?thing" :after #("check-note"))
 (Beat "hear-bina-plans" "hear-bina-plans" bina.id
  "Bina says she can keep waiting with her note if Lia comes to Ned today. Or she will give the folded note to Reem only to carry directly to Lia, while Bina remains at the post for Nia. She does not authorize Reem to open it or give it to a different person."
  "Bina says she can keep waiting with her note if Lia comes to Ned today." :pattern "ask bina about both plans with ?thing" :after #("hear-ned-plans"))
 (Beat "discuss" "discuss" reem.id
  "Reem compares the two choices with everyone. Lia can come to Ned's seat and Bina keeps her note, or Reem can carry Bina's note to Lia and then return to talk with Ned. Lia and Ned have agreed to those choices. Bina remains at her actual watching post either way, and neither meeting has happened yet."
  "Reem compares the two choices with everyone." :pattern "discuss the two meetings with ?thing" :after #("hear-bina-plans"))
 (Beat "choose-lia" "choose-lia" ned.id
  "Ned chooses to ask Lia to come to the seat. Lia agrees to that short conversation, and Bina agrees to keep her own note for another time. Reem will walk to Lia and bring her to Ned. Lia is still at the corner until that movement actually happens."
  "Ned chooses to ask Lia to come to the seat." :pattern "choose lias visit to the seat with ?thing" :after #("discuss") :group "choice")
 (Beat "bring-lia" "bring-lia" reem.id
  "Reem walks to Lia's corner and accompanies Lia to Ned's actual seat. Ned remains seated and Bina remains at the watching post with her folded note. Lia has reached Ned, but they have not yet had the book conversation."
  "Reem walks to Lia's corner and accompanies Lia to Ned's actual seat." :pattern "bring lia to neds seat with ?thing" :after #("choose-lia") :reveal #(#(reem.id seat) #(lia.id seat)))
 (Beat "talk-lia" "talk-lia" lia.id
  "Lia asks Ned what he liked in the book. Ned says he liked the quiet ending, and Lia says she will remember that when she reads it. The conversation happens at Ned's seat; Bina has not given her note to Reem or Lia."
  "Lia asks Ned what he liked in the book." :pattern "talk about the book with ned and ?thing" :after #("bring-lia"))
 (Beat "finish-lia" "finish-lia" ned.id
  "Ned checks that Lia came to his seat and that they actually spoke about the book. Reem is beside them. Bina remains at the post watching for Nia and still holds her own folded note; the note has not been delivered."
  "Ned checks that Lia came to his seat and that they actually spoke about the book." :pattern "finish lias visit with ?thing" :after #("talk-lia") :group "ending")
 (Beat "choose-note" "choose-note" bina.id
  "Bina chooses to give her folded note to Reem only for direct delivery to Lia. Lia agrees to receive it at the corner. Ned agrees that Reem may return to talk with him instead of Lia coming today. Bina still holds the note until she actually hands it over."
  "Bina chooses to give her folded note to Reem only for direct delivery to Lia." :pattern "choose the note delivery with ?thing" :after #("discuss") :group "choice")
 (Beat "give-reem" "give-reem" bina.id
  "Bina hands her actual folded note to Reem and repeats the limit: carry it directly to Lia without opening it. Reem accepts and keeps it folded. Bina remains at the post watching the East Avenue approach. Lia has not received the note yet."
  "Bina hands her actual folded note to Reem and repeats the limit: carry it directly to Lia without opening it." :pattern "give the folded note to reem with ?thing" :after #("choose-note") :reveal #(#(note reem.id)))
 (Beat "deliver" "deliver" reem.id
  "Reem walks to the corner and gives Bina's actual folded note directly to Lia. Lia accepts it, still folded. Reem did not open it or leave it at the corner. Ned remains seated; Reem has not yet returned to talk with him."
  "Reem walks to the corner and gives Bina's actual folded note directly to Lia." :pattern "deliver binas note to lia with ?thing" :after #("give-reem") :reveal #(#(reem.id corner) #(note lia.id)))
 (Beat "talk-reem" "talk-reem" reem.id
  "Reem returns from Lia's corner to Ned's seat. Ned tells her he liked a quiet ending in his book, and Reem says she would like to hear more another time. Lia remains at the corner holding Bina's note. Ned has spoken with Reem, not Lia, in this plan."
  "Reem returns from Lia's corner to Ned's seat." :pattern "return to talk with ned with ?thing" :after #("deliver") :reveal #(#(reem.id seat)))
 (Beat "finish-note" "finish-note" ned.id
  "Ned checks that Reem returned to his seat and actually spoke with him. Lia remains at the corner with Bina's folded note, and Bina remains at the watching post for Nia. Ned did not meet Lia during this plan."
  "Ned checks that Reem returned to his seat and actually spoke with him." :pattern "finish reems visit with ?thing" :after #("talk-reem") :group "ending")
 (Beat "ask-note" "ask-note" bina.id
  "Bina says the folded note is hers and she still holds it. Reem may carry it only if Bina gives it to her for direct delivery to Lia. The note is not a general permission to read or share its contents."
  "Bina says the folded note is hers and she still holds it." :pattern "ask ?thing about the note" :after #("check-note"))
 (Beat "ask-view" "ask-view" bina.id
  "Bina says the East Avenue approach is visible from the post and she wants to remain there for Nia. That view does not tell the group when Nia will arrive or make Lia's corner the same place."
  "Bina says the East Avenue approach is visible from the post and she wants to remain there for Nia." :pattern "ask ?thing about the approach" :after #("check-view"))
 (Beat "ask-plan" "ask-plan" reem.id
  "Reem says Lia can visit Ned at the seat while Bina keeps the note, or Reem can deliver the note and return to talk with Ned herself. Everyone has accepted those choices, but no plan has been chosen or carried out yet."
  "Reem says Lia can visit Ned at the seat while Bina keeps the note, or Reem can deliver the note and return to talk with Ned herself." :pattern "ask ?thing about the meeting choices" :after #("discuss"))
 ) :rooms [road.id] :cast {bina.id road.id ned.id road.id reem.id road.id lia.id road.id}
 :props {post None seat None corner None middle None note None}
 :local {post (Entity "feature" "the East Avenue watching post" #("watching post" "post") "Bina's place for seeing the joined street approach.") seat (Entity "feature" "Ned's waiting seat" #("neds seat" "waiting seat" "seat") "Ned's separate seated waiting place.") corner (Entity "feature" "Lia's meeting corner" #("lias corner" "meeting corner" "corner") "The separate place where Lia waits.") middle (Entity "feature" "the clear middle place" #("middle place") "A clear place between the two waiting areas.") note (Entity "feature" "Bina's folded note" #("binas note" "folded note" "note") "Bina's own folded note intended only for Lia.")}
 :fixtures [post seat corner middle note] :open-holders {post "on" seat "on" corner "on" middle "on"} :aliases {bina.id #("bina") ned.id #("ned") reem.id #("reem") lia.id #("lia")}
 :answers {"where is binas folded note" note-answer "who met ned" meeting-answer "where are bina and ned waiting" wait-answer} :village v))
(defclass GravelMeet [story-type]
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "deliver") (not (in "give-reem" self.story))) "First let Bina give Reem the folded note for Lia.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-note") (or (in "give-reem" self.story) (in "deliver" self.story))) (.play-beat (super) (beat._replace :reply (note-answer self)))
        (and (= beat.id "ask-plan") (or (in "talk-lia" self.story) (in "talk-reem" self.story) (in "bring-lia" self.story) (in "deliver" self.story))) (.play-beat (super) (beat._replace :reply (meeting-answer self)))
        (and (= beat.id "ask-plan") (in "choose-lia" self.story)) (.play-beat (super) (beat._replace :reply "Ned chose Lia's visit; the group will check when she actually reaches his seat."))
        (and (= beat.id "ask-plan") (in "choose-note" self.story)) (.play-beat (super) (beat._replace :reply "Bina chose direct delivery by Reem; the note and Reem's later conversation have not both happened yet."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item post) "Bina remains at the post for the East Avenue approach; Nia has not been reported as arrived."
        (= item seat) (cond (in "bring-lia" self.story) "Ned is seated here with Lia and Reem beside him." (in "talk-reem" self.story) "Ned is seated here with Reem beside him; Lia remains at the corner." True "Ned remains at his waiting seat.")
        (= item corner) (if (= (.get self.positions lia.id) corner) "Lia remains at her meeting corner." "Lia left the corner to visit Ned's seat.")
        (= item note) (note-answer self)
        True (.description (super) item))))
(setv story-type GravelMeet entry-room road.id anchor-facts #("gravel-cross" "east-avenue" "bina-gray" "ned-lloyd" "reem-moss" "lia-kent")
 walkthroughs {"finish-lia" #("ask bina about waiting for nia" "ask ned about the seat" "ask reem about helping" "ask lia about her time" "prepare the waiting places with bina" "check the east avenue view with bina" "check the seated wait with ned" "check binas folded note with bina" "ask ned about both meetings with ned" "ask bina about both plans with bina" "discuss the two meetings with reem" "choose lias visit to the seat with ned" "bring lia to neds seat with reem" "talk about the book with ned and lia" "finish lias visit with ned")
 "finish-note" #("ask bina about waiting for nia" "ask ned about the seat" "ask reem about helping" "ask lia about her time" "prepare the waiting places with bina" "check the east avenue view with bina" "check the seated wait with ned" "check binas folded note with bina" "ask ned about both meetings with ned" "ask bina about both plans with bina" "discuss the two meetings with reem" "choose the note delivery with bina" "give the folded note to reem with bina" "deliver binas note to lia with reem" "return to talk with ned with reem" "finish reems visit with ned")})
(setv optional-walkthroughs {"finish-note" #("ask bina about waiting for nia" "ask ned about the seat" "ask reem about helping" "ask lia about her time" "prepare the waiting places with bina" "check the east avenue view with bina" "ask bina about the approach" "check the seated wait with ned" "check binas folded note with bina" "ask bina about the note" "ask ned about both meetings with ned" "ask bina about both plans with bina" "discuss the two meetings with reem" "ask reem about the meeting choices" "choose the note delivery with bina" "give the folded note to reem with bina" "deliver binas note to lia with reem" "return to talk with ned with reem" "finish reems visit with ned")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
