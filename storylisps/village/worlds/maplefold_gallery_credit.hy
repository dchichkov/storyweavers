"Sid chooses who will tell the gallery visitors who made the picture."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) gallery (village.fact "little-acorn-gallery") slate (village.fact "little-acorn-gallery-kit-booking-slate") street (village.one gallery.id "street") erin (village.fact "erin-muir") sid (village.fact "sid-clay") tao (village.fact "tao-park") book (village.fact "sid-clay-notebook") picture "gallery-sid-picture" caption "gallery-credit-card" cue "gallery-speaking-cue")
(assert (= (get gallery.fields "access") "public"))
(assert (in erin.id (gallery.targets "stewards")))
(assert (= (slate.one "owner") gallery.id))
(assert (slate.allowed? "shift" erin.id))
(assert (= (book.one "owner") sid.id))
(assert (book.allowed? "lend" sid.id))
(assert (not (book.allowed? "take" tao.id)))
(setv entry-room street.id anchor-facts #("little-acorn-gallery" "little-acorn-gallery-kit-booking-slate" "red-sill" "erin-muir" "sid-clay" "sid-clay-notebook" "tao-park"))
(defn outcome [w]
 (cond
  (in "sid-end" w.story) "Sid told the visitors he made the picture. Erin changed the caption, and Tao stayed beside Sid while he spoke."
  (in "erin-end" w.story) "At Sid's request, Erin told the visitors who made the picture. Sid checked the caption, and Tao stayed beside him."
  True "The visitors have yet to hear who made the picture."))
(defn evidence [w]
 (if (in "checked-draft" w.story)
  "Sid's notebook shows his earlier draft, and Tao confirms Sid made the displayed picture. The first caption named Tao by mistake."
  "The group has not yet compared Sid's draft and Tao's account."))
(setv story-type
 (connected-story "Who Speaks for the Picture" street.id
  "At the public Little Acorn Gallery, Erin has named a picture as Tao's. Sid made it; Tao helped carry it. Erin wants to correct the mistake before the visitors leave. Sid has his own notebook with an earlier draft. He wants the picture named correctly but is unsure whether he wants to speak to the room himself."
  "Check who made the picture, ask Sid who should speak, and make the correction."
  {"sid-end" #("sid-speaks" "Sid told the visitors he made the picture.") "erin-end" #("erin-speaks" "Erin named Sid as the maker at his request.")}
  #((Beat "heard" "ask-show" erin.id
      "Outside the public gallery, Erin says, ‘I said the picture was Tao's. Sid says he made it, and I need to put that right.’ Tao says he carried the picture but did not draw it. Erin invites you all inside to check Sid's earlier draft and decide how he wants the correction made."
      "Erin invited the group to check a mistake about the maker." :reveal #(#(erin.id gallery.id) #(sid.id gallery.id) #(tao.id gallery.id)) :pattern "ask ?thing about the show")
    (Beat "heard-sid" "ask-picture" sid.id
      "Sid points to the drawing on the display. He says he made it and brought his notebook with the earlier draft. Tao carried it to the gallery, which may be why the names were confused. Sid wants visitors to hear the right name but does not yet know whether he wants to address the room."
      "Sid made the drawing and wants the correct name heard." :after #("heard") :reveal #(#(picture gallery.id) #(caption picture)) :pattern "ask ?thing about the picture")
    (Beat "checked-draft" "check-draft" tao.id
      "Tao tells Erin, ‘Sid drew it. I carried it for him.’ Sid opens his own notebook to the earlier draft and lets Erin compare it with the displayed picture; he keeps the book in his hands. The draft and Tao's account support the same maker. Erin sees that the displayed caption names Tao and says she will change it."
      "Tao's account and Sid's draft identify Sid as the maker." :after #("heard-sid") :pattern "check the draft with ?thing")
    (Beat "ask-speaker" "ask-speaker" sid.id
      "Erin says, ‘I gave the visitors the wrong name. I can tell them who made it, or you can speak and I will change the caption. What would you prefer?’ Sid says speaking himself would let him name his work in his own words, but he is nervous. If Erin speaks, he can check the correction without speaking to everyone. Tao offers to stand beside him either way."
      "Sid may speak himself or ask Erin to correct the room." :after #("checked-draft") :pattern "ask ?thing who should speak")
    (Beat "detail-gallery" "detail-gallery" erin.id
      "Erin tends the public Little Acorn Gallery and wants visitors to know who made the displayed work. She made the first mistake and will not ask Sid to pretend otherwise. The gallery booking slate records the visit, while the caption names the maker of the picture."
      "The group discussed gallery." :after #("ask-speaker") :pattern "ask ?thing about the gallery")
    (Beat "detail-picture" "detail-picture" sid.id
      "Sid says he drew the picture before the visit and brought it to the gallery. He opens his own notebook to show the earlier draft. Tao carried the finished picture, but did not draw it. Sid closes the notebook again after showing Erin, keeping his own book."
      "The group discussed picture." :after #("ask-speaker") :pattern "ask ?thing how he made the picture")
    (Beat "detail-carry" "detail-carry" tao.id
      "Tao says Sid asked him to carry the picture to the gallery. He was glad to help, but does not want credit for making it. He tells Erin what he did and what Sid did. Sid thanks him for speaking clearly about the two different jobs."
      "The group discussed carry." :after #("ask-speaker") :pattern "ask ?thing about carrying")
    (Beat "detail-draft" "detail-draft" sid.id
      "Sid points to the earlier drawing in his notebook and the same main lines in the display. He lets Erin compare them without handing over his book. Tao also remembers Sid drawing it. Erin says the two accounts help her correct her own mistake."
      "The group discussed draft." :after #("ask-speaker") :pattern "ask ?thing about the earlier draft")
    (Beat "detail-caption" "detail-caption" erin.id
      "Erin can change the gallery caption so it names Sid. She will not move the booking slate from its hook or write the maker on the wrong object. Sid asks to read the changed caption before the visitors leave. Erin agrees to make the correction with him present."
      "The group discussed caption." :after #("ask-speaker") :pattern "ask ?thing about the caption")
    (Beat "detail-mistake" "detail-mistake" erin.id
      "Erin says she heard Tao had brought the picture and jumped to the wrong conclusion. She does not ask Tao to accept the wrong credit or Sid to fix her mistake without help. She will tell the visitors she made a mistake, whether Sid or Erin gives the main correction."
      "The group discussed mistake." :after #("ask-speaker") :pattern "ask ?thing about the mistake")
    (Beat "detail-speak" "detail-speak" sid.id
      "Sid wants visitors to hear his name with his work. Speaking himself would let him choose the words, but he feels nervous speaking to the room. Tao offers to stand beside him without taking over. Erin says she can wait while Sid practices and will still acknowledge her own mistake."
      "The group discussed speak." :after #("ask-speaker") :pattern "ask ?thing about speaking himself")
    (Beat "detail-other" "detail-other" sid.id
      "Sid could ask Erin to tell the room. That would spare him the public words, but he still wants to check what she will say. Erin offers a short sentence that names Sid as maker and Tao as the person who carried it. Sid can change the order or ask her to try again."
      "The group discussed other." :after #("ask-speaker") :pattern "ask ?thing about erin speaking")
    (Beat "detail-place" "detail-place" tao.id
      "Tao offers to stand beside Sid for either plan. If Sid speaks, Tao will wait instead of saying the words for him. If Erin speaks, Tao can still confirm what he did. Sid thanks him and says having someone nearby makes it easier to choose."
      "The group discussed place." :after #("ask-speaker") :pattern "ask ?thing where he will stand")
    (Beat "detail-room" "detail-room" erin.id
      "Erin says the visitors are still here and can hear a short correction. She will not wait until everyone leaves and quietly change only the caption. Sid asks whether the correction must become a long speech. Erin says no; naming the maker and the earlier mistake is enough."
      "The group discussed room." :after #("ask-speaker") :pattern "ask ?thing about the visitors")
    (Beat "detail-words" "detail-words" sid.id
      "Sid wants the picture named as his and Tao’s help carrying it named as it happened. He does not want people to blame Tao for Erin’s mistake. Tao agrees. Whether Sid or Erin speaks, the words can include both facts without giving the making credit to the wrong person."
      "The group discussed words." :after #("ask-speaker") :pattern "ask ?thing what the correction should say")
    (Beat "detail-book" "detail-book" sid.id
      "Sid owns the notebook with the draft and may lend it, but he prefers to hold it while showing the page. Erin does not need to take it. Tao asks before looking; Sid shows him the page. The notebook will go home with Sid, not stay at the gallery."
      "The group discussed book." :after #("ask-speaker") :pattern "ask ?thing about the notebook")
    (Beat "detail-slate" "detail-slate" erin.id
      "The slate belongs to the gallery and stays on its hook. Erin can shift it for gallery work, but it does not name the maker of this picture. The separate caption is the place for that information. Sid can inspect the caption without taking the slate."
      "The group discussed slate." :after #("ask-speaker") :pattern "ask ?thing about the booking slate")
    (Beat "detail-choice" "detail-choice" tao.id
      "Tao says Sid speaking gives him his own words and means facing the room while nervous. Erin speaking lets Sid avoid that moment but still check the sentence. Tao will stand beside him either way. Erin says the choice belongs to Sid, who made the picture."
      "The group discussed choice." :after #("ask-speaker") :pattern "ask ?thing what each speaker changes")
    (Beat "detail-later" "detail-later" sid.id
      "Sid says he might want to speak for his work another day even if Erin helps now. Erin agrees that asking for help today does not decide every future visit. If Sid speaks now, he may still ask for help another time. Tao is glad the choice is for this correction."
      "The group discussed later." :after #("ask-speaker") :pattern "ask ?thing about speaking another time")
    (Beat "detail-check" "detail-check" erin.id
      "Erin asks Sid to listen to the proposed sentence and look at the changed caption. If either still names Tao as maker, she will fix it before speaking. Tao confirms he carried the picture. They can check both the spoken words and the visible caption instead of assuming one fixes the other."
      "The group discussed check." :after #("ask-speaker") :pattern "ask ?thing how to check the correction")
    (Beat "sid-choice" "choose-sid" sid.id
      "Sid chooses to speak. Erin changes the caption to ‘Picture by Sid’ and gives him time to prepare a short sentence. Tao stands beside Sid as promised. Erin keeps the gallery's booking slate on its hook; it records the visit, not the maker of the picture."
      "Sid chose to speak and Erin corrected the caption." :after #("ask-speaker") :group "speaker" :reveal #(#(cue sid.id)) :pattern "choose for sid to speak with ?thing")
    (Beat "sid-practice" "practice-sid" tao.id
      "Sid tells Tao, ‘I made this picture. Tao helped me carry it.’ Tao says both parts are true. Sid tries again without rushing and points to the corrected caption. He asks Tao to stay beside him while he says it to the visitors; Tao agrees without speaking for him."
      "Sid practiced naming his work and Tao's help." :after #("sid-choice") :pattern "practice sid correction with ?thing")
    (Beat "sid-end" "finish-sid" sid.id
      "Sid tells the visitors, ‘I made this picture. Tao helped me carry it.’ Erin acknowledges that she named the wrong maker and points to the corrected caption. Sid was nervous but chose his own words; Tao stayed beside him. The picture and its caption remain at the gallery, and Sid keeps his notebook."
      "Sid told the visitors himself that he made the picture and Tao helped carry it." :after #("sid-practice") :reveal #(#(cue sid.id)) :pattern "finish sid correction with ?thing")
    (Beat "erin-choice" "choose-erin" sid.id
      "Sid asks Erin to correct the room for him. Erin agrees and changes the caption to ‘Picture by Sid.’ Tao stays beside Sid while Erin prepares a short sentence. Sid keeps his own notebook; asking Erin to speak does not give away his picture or book."
      "Sid asked Erin to speak and checked the caption." :after #("ask-speaker") :group "speaker" :reveal #(#(cue erin.id)) :pattern "choose erin to speak with ?thing")
    (Beat "erin-practice" "practice-erin" tao.id
      "Erin practices: ‘I named the wrong maker. Sid made this picture; Tao helped carry it.’ Tao confirms his part. Sid asks her to use his name first, and she does. He does not have to speak to the room, but he can still check the words Erin will say."
      "Erin practiced a correction that Sid and Tao checked." :after #("erin-choice") :pattern "practice erin correction with ?thing")
    (Beat "erin-end" "finish-erin" erin.id
      "Erin tells the visitors that Sid made the picture and Tao helped carry it. She names her own mistake and points to the corrected caption. Sid is glad he did not have to speak to the room and knows the words were checked with him. The picture stays at the gallery and his notebook stays with him."
      "At Sid's request Erin told the visitors that Sid made the picture." :after #("erin-practice") :reveal #(#(cue erin.id)) :pattern "finish erin correction with ?thing"))
  :rooms [street.id gallery.id] :cast {erin.id street.id sid.id street.id tao.id street.id}
  :props {slate.id gallery.id book.id sid.id picture None caption None cue None}
  :local {picture (Entity "feature" "Sid's displayed picture" #("picture") "A picture drawn by Sid, displayed at the gallery.") caption (Entity "item" "the picture caption" #("caption") "The caption names Tao by mistake as maker.") cue (Entity "item" "the speaking cue" #("speaking cue" "cue") "A short cue for the person Sid chose to speak.")}
  :fixtures [slate.id book.id picture caption cue] :open-holders {picture "on"}
  :aliases {erin.id #("erin") sid.id #("sid") tao.id #("tao")}
  :answers {"who made the picture" evidence "who corrected the first words" outcome "where is the picture caption" (fn [w] (at-item w caption)) "where is sid's notebook" (fn [w] (at-item w book.id)) "where is the speaking cue" (fn [w] (at-item w cue))} :village village))
(defclass GalleryCredit [story-type]
 (defn description [self item]
  (if (= item caption)
   (if (or (in "sid-choice" self.story) (in "erin-choice" self.story)) "The corrected caption reads: Picture by Sid." "The caption names Tao by mistake as maker.")
   (.description (super) item))))
(setv story-type GalleryCredit)
(setv walkthroughs {"sid-end" #("ask erin about the show" "go to little acorn gallery" "ask sid about the picture" "check the draft with tao" "ask sid who should speak" "choose for sid to speak with sid" "practice sid correction with tao" "finish sid correction with sid") "erin-end" #("ask erin about the show" "go to little acorn gallery" "ask sid about the picture" "check the draft with tao" "ask sid who should speak" "choose erin to speak with sid" "practice erin correction with tao" "finish erin correction with erin")})
(setv optional-walkthroughs {"erin-end" #("ask erin about the show" "go to little acorn gallery" "ask sid about the picture" "check the draft with tao" "ask sid who should speak" "ask erin about the gallery" "ask sid how he made the picture" "ask tao about carrying" "ask sid about the earlier draft" "ask erin about the caption" "ask erin about the mistake" "ask sid about speaking himself" "ask sid about erin speaking" "ask tao where he will stand" "ask erin about the visitors" "ask sid what the correction should say" "ask sid about the notebook" "ask erin about the booking slate" "ask tao what each speaker changes" "ask sid about speaking another time" "ask erin how to check the correction" "choose erin to speak with sid" "practice erin correction with tao" "finish erin correction with erin")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
