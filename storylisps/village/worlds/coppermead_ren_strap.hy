"Ren and Mika choose how to carry two parcels."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) ren (village.fact "ren-tan") strap (village.fact "ren-tan-parcel-strap") mika (village.fact "mika-north") ula (village.fact "ula-dunn") home (village.one ren.id "home") street (village.one home.id "street") green (village.fact "bell-green") large "ren-large-parcel" small "ren-small-parcel" ledge "ren-parcel-ledge" note "ren-carry-note" mat "ren-small-wait-mat")
(assert (= (get ren.fields "role") "courier"))
(assert (= (strap.one "owner") ren.id))
(assert (strap.allowed? "lend" ren.id))
(assert (not (strap.allowed? "take" mika.id)))
(assert (in mika.id (ren.targets "neighbor")))
(assert (in ula.id (ren.targets "neighbor")))
(assert (in green.id (street.targets "joins")))
(setv entry-room street.id anchor-facts #("ren-tan-parcel-strap" "ren-tan" "mika-north" "ula-dunn" "coppermead-29-copper-way" "copper-way" "bell-green"))
(defn result [w] (cond (in "pair-end" w.story) "Ren and Mika carried the parcels together in one trip. Ula received both; Mika gave up time for the walk." (in "solo-end" w.story) "Ren made two trips and Ula received both parcels. Mika was free to continue their other work." True "The two parcels have not yet both reached Ula."))
(defn progress [w] (cond (in "pair-deliver" w.story) "Ula received the large and small parcels together." (in "solo-second" w.story) "Ula received both parcels after Ren's second trip." (in "solo-first" w.story) "Ula received the large parcel; the small parcel still waits on Copper Way." True "Neither parcel has yet been handed to Ula."))
(setv story-type
 (connected-story "Two Parcels, One Strap" street.id
  "Ren has two parcels for Ula on Bell Green and his own parcel strap. The larger parcel's lid needs to be held shut; Ren will use the strap for that, not as a handle for lifting. He can carry the parcels in two trips while Mika continues their work, or Mika can help carry the smaller parcel so both go together. Both parcels have Ula's name and must be handed to her."
  "Check the labels, secure the larger parcel, and choose how to carry both."
  {"pair-end" #("one-shared-trip" "Ren and Mika delivered together.") "solo-end" #("two-solo-trips" "Ren delivered in two trips.")}
  #((Beat "heard" "ask-parcels" ren.id
      "Ren says, ‘Ula is waiting on Bell Green for these two parcels. The lid on the larger one needs to stay shut.’ He owns the strap and will fit it himself. Mika says they can walk with the smaller parcel if Ren wants, though that means pausing their other work. Ren can also make two trips alone."
      "Ren offered a shared trip or two trips of his own." :pattern "ask ?thing about the parcels")
    (Beat "labels" "check-labels" mika.id
      "Mika reads the name on each parcel: Ula. Ren puts them on a small ledge on Copper Way while he checks the larger lid. ‘The strap holds the lid shut,’ he says. ‘I will support the parcel from below when carrying it.’ Mika agrees not to take the strap without asking."
      "Both parcels are labeled for Ula; the larger lid needs the strap." :after #("heard") :reveal #(#(ledge street.id) #(large ledge) #(small ledge)) :pattern "check both parcel labels with ?thing")
    (Beat "secured" "secure-lid" ren.id
      "Ren fits his strap around the larger parcel and checks that the lid stays closed. He lifts the parcel a little while supporting its base, then sets it back on the ledge. The strap has a job in this check, but it is not a handle for carrying the parcel. The small parcel remains separate."
      "Ren secured the larger lid with his own strap." :after #("labels") :reveal #(#(strap.id large)) :pattern "secure the larger lid with ?thing")
    (Beat "heard-choice" "ask-choice" mika.id
      "Mika says, ‘I can carry the small parcel beside you, but my other work will wait while we walk.’ Ren says he can instead take the large parcel, return for the small one, and let Mika continue. Ula is waiting for both. The people choose the work order rather than putting both parcels under a strap that was checked for only one."
      "Mika can help for one trip, or Ren can make two trips." :after #("secured") :pattern "ask ?thing about the two carries")
    (Beat "detail-strap" "detail-strap" ren.id
      "Ren owns the parcel strap and can lend it, but he will fit and remove it himself today. He places it around the larger lid to hold that lid shut. It is not a handle, and he supports the parcel from below. Mika does not take the strap."
      "Ren and Mika discussed strap." :after #("heard-choice") :pattern "ask ?thing about the strap")
    (Beat "detail-large" "detail-large" mika.id
      "Mika reads Ula’s name on the larger parcel. The lid needs to stay closed, and Ren has checked his strap around it. Mika asks whether the strap should be used to lift the parcel. Ren says no; he will carry it with support underneath."
      "Ren and Mika discussed large." :after #("heard-choice") :pattern "ask ?thing about the larger parcel")
    (Beat "detail-small" "detail-small" mika.id
      "Mika reads the same name on the separate smaller parcel. They can carry it beside Ren if they choose the shared trip, or leave it on the Copper Way ledge for Ren’s second trip. A small wait mat can keep it visible without moving it to Bell Green."
      "Ren and Mika discussed small." :after #("heard-choice") :pattern "ask ?thing about the smaller parcel")
    (Beat "detail-ula" "detail-ula" ren.id
      "Ula is waiting on Bell Green for both labeled parcels. Ren will hand each one to her and ask her to check the name. A parcel left on a ledge is not delivered. Mika says the note should record the actual handoffs rather than the moment a carrier sets out."
      "Ren and Mika discussed ula." :after #("heard-choice") :pattern "ask ?thing about ula")
    (Beat "detail-work" "detail-work" mika.id
      "Mika can pause their other work and help for the walk, or stay with that work while Ren makes two trips. They are willing to help but do not want someone to assume their time is free. Ren asks before choosing the shared plan."
      "Ren and Mika discussed work." :after #("heard-choice") :pattern "ask ?thing about their other work")
    (Beat "detail-route" "detail-route" ren.id
      "Ren points out that Copper Way joins Bell Green. In the two-trip plan he must walk there, return to the ledge, and go there again with the small parcel. In the shared plan both carriers go together once. Ula will check the labels at the destination."
      "Ren and Mika discussed route." :after #("heard-choice") :pattern "ask ?thing about the route")
    (Beat "detail-test" "detail-test" ren.id
      "Ren can lift the larger parcel a little while supporting it from below and then put it back. This checks the immediate handling before the walk. It does not mean Ula has received anything. Mika asks him to return it to the ledge before they choose the carry plan."
      "Ren and Mika discussed test." :after #("heard-choice") :pattern "ask ?thing about the supported lift")
    (Beat "detail-wait" "detail-wait" mika.id
      "Mika can put the smaller parcel on a separate mat on the ledge with Ula’s name visible. The mat is still on Copper Way. If Ren takes two trips, the small parcel stays there until he returns. If Mika helps, they pick it up for the shared trip."
      "Ren and Mika discussed wait." :after #("heard-choice") :pattern "ask ?thing about the waiting parcel")
    (Beat "detail-choice" "detail-choice" ren.id
      "Ren says two trips use more of his walking time but leave Mika free. One shared trip gives Ula both parcels together, but asks Mika to pause their work. Mika says they can accept either if asked. Both plans require two real handoffs to Ula."
      "Ren and Mika discussed choice." :after #("heard-choice") :pattern "ask ?thing what each carry costs")
    (Beat "detail-note" "detail-note" ren.id
      "Ren says a separate note can be prepared before leaving and completed when Ula receives each parcel. It should distinguish the first handoff from the second if he makes two trips. A blank note or a parcel still on the ledge must not be counted as delivery."
      "Ren and Mika discussed note." :after #("heard-choice") :pattern "ask ?thing about the handoff note")
    (Beat "prepare-wait" "prepare-wait" mika.id
      "Mika puts a separate wait mat on the Copper Way ledge, then places the small parcel on it. Ula's name stays visible. If Ren chooses two trips, this parcel will wait there while he takes the larger one; if they carry together, Mika can pick it up from the same place."
      "Mika placed the small parcel on a visible wait mat." :after #("heard-choice") :reveal #(#(mat ledge) #(small mat)) :pattern "prepare the small parcel place with ?thing")
    (Beat "try-lift" "try-lift" ren.id
      "Ren lifts the secured larger parcel from below for a short practice and holds it himself. Mika asks him to put it back before choosing the trip plan, so neither treats a test lift as a delivery. The strap stays around the lid and the small parcel remains on the ledge."
      "Ren lifted the larger parcel for a short practice." :after #("heard-choice") :reveal #(#(large ren.id)) :pattern "practice the supported lift with ?thing")
    (Beat "return-lift" "return-lift" ren.id
      "Ren sets the larger parcel back on the ledge. Mika checks that Ula's name and the closed lid remain visible. The group can now choose one shared trip or two trips by Ren; the practice lift has not delivered anything."
      "Ren returned the larger parcel to the ledge." :after #("try-lift") :reveal #(#(large ledge)) :pattern "return the practice parcel with ?thing")
    (Beat "make-note" "make-note" mika.id
      "Mika places a separate blank handoff note on the ledge. It has room to record each parcel when Ula actually receives it. Ren asks them not to mark either as delivered yet. Mika agrees; preparing the note does not move the parcels."
      "Mika prepared a blank note for the actual handoffs." :after #("heard-choice") :reveal #(#(note ledge)) :pattern "prepare the handoff note with ?thing")
    (Beat "pair-choice" "choose-pair" ren.id
      "Ren asks Mika for help and Mika agrees. Ren takes the larger parcel with its base supported; Mika takes the separate smaller parcel. Ren takes a separate handoff note. They set off together from Copper Way toward Bell Green. Mika's other work waits during the walk, while Ula can receive both parcels in one visit."
      "Ren and Mika chose one shared trip." :after #("heard-choice") :group "carry" :reveal #(#(large ren.id) #(small mika.id) #(note ren.id) #(ren.id green.id) #(mika.id green.id)) :pattern "choose the shared carry with ?thing")
    (Beat "pair-deliver" "deliver-pair" ula.id
      "On Bell Green, Ula checks her name on both parcels. Ren hands her the larger one and Mika hands her the smaller one. Ren removes and keeps his own strap after the larger parcel is safely down. Ula confirms she received both, not just the first. Mika can now return to their other work."
      "Ula received both parcels together and Ren kept the strap." :after #("pair-choice") :reveal #(#(large ula.id) #(small ula.id) #(strap.id ren.id) #(note ula.id)) :pattern "deliver both parcels to ?thing")
    (Beat "pair-end" "finish-pair" ula.id
      "Ula keeps the two delivered parcels. Ren has his strap back; Mika spent time helping with the walk but saved Ren a second trip. Ula thanks both carriers. The note says both were handed to her, not merely set down somewhere on Bell Green."
      "Ula received both parcels in one shared trip." :after #("pair-deliver") :pattern "finish the shared delivery with ?thing")
    (Beat "solo-choice" "choose-solo" ren.id
      "Ren chooses two trips so Mika can continue their other work. He takes the larger parcel first, with its base supported and the strap holding the lid shut. The labeled smaller parcel stays on the Copper Way ledge, and Ren takes a separate handoff note. Ren and Ula will not call the delivery complete after only the first handoff."
      "Ren chose to carry the parcels in two trips." :after #("heard-choice") :group "carry" :reveal #(#(large ren.id) #(note ren.id) #(ren.id green.id)) :pattern "choose the two trips with ?thing")
    (Beat "solo-first" "deliver-first" ula.id
      "On Bell Green, Ula checks her name and receives the larger parcel. Ren removes and keeps his strap after setting the parcel down. The smaller parcel is still on the Copper Way ledge. Ula agrees to wait while Ren goes back; Mika has not been asked to leave their other work."
      "Ula received the large parcel; the small one still waits." :after #("solo-choice") :reveal #(#(large ula.id) #(strap.id ren.id) #(ren.id street.id)) :pattern "deliver the first parcel to ?thing")
    (Beat "solo-return" "collect-small" ren.id
      "Back on Copper Way, Ren checks Ula's name on the remaining smaller parcel and takes it from the ledge. The larger parcel remains with Ula. He does not use the strap as a handle for the small parcel; he carries it in his hands and sets off again toward Bell Green."
      "Ren collected the remaining small parcel for the second trip." :after #("solo-first") :reveal #(#(small ren.id) #(ren.id green.id)) :pattern "collect the small parcel with ?thing")
    (Beat "solo-second" "deliver-second" ula.id
      "Ula checks the small parcel's label and receives it from Ren. She puts it beside the larger parcel already in her care. Ren still has his own strap. Ula says she now has both; the first handoff alone would not have completed the delivery."
      "Ula received the small parcel on Ren's second trip." :after #("solo-return") :reveal #(#(small ula.id) #(note ula.id)) :pattern "deliver the second parcel to ?thing")
    (Beat "solo-end" "finish-solo" ula.id
      "Ula keeps both delivered parcels. Ren made two trips, while Mika continued their other work. The separate note records the two actual handoffs. Ren has his strap back, and no one claims that both parcels arrived on the first trip."
      "Ula received both parcels after two trips." :after #("solo-second") :pattern "finish the two trip delivery with ?thing"))
  :rooms [street.id green.id] :cast {ren.id street.id mika.id street.id ula.id green.id}
  :props {strap.id ren.id large None small None ledge None note None mat None}
  :local {mat (Entity "feature" "the small parcel wait mat" #("wait mat" "mat") "A place on the ledge for the labeled small parcel.") large (Entity "item" "Ula's larger parcel" #("larger parcel" "large parcel") "A labeled parcel with a lid that needs holding shut.") small (Entity "item" "Ula's smaller parcel" #("smaller parcel" "small parcel") "A separate labeled parcel for Ula.") ledge (Entity "feature" "the parcel waiting ledge" #("ledge") "A clear ledge on Copper Way for the parcels before a handoff.") note (Entity "item" "the parcel handoff note" #("handoff note" "note") "A note recording when Ula received each parcel.")}
  :fixtures [strap.id large small ledge note mat] :open-holders {large "on" ledge "on" mat "on"} :aliases {ren.id #("ren") mika.id #("mika") ula.id #("ula")}
  :answers {"how were the parcels delivered" result "which parcels has ula received" progress "where is the larger parcel" (fn [w] (at-item w large)) "where is the smaller parcel" (fn [w] (at-item w small)) "where is ren's strap" (fn [w] (at-item w strap.id))} :village village))
(defclass ParcelStrap [story-type]
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
   (when (and (in beat.id ["pair-choice" "solo-choice"]) (in "try-lift" self.story) (not (in "return-lift" self.story)))
    "Return the practice parcel to the ledge before choosing a carry.")))
 (defn toward-beat [self id]
  (if (and (in id ["pair-choice" "solo-choice"]) (in "try-lift" self.story) (not (in "return-lift" self.story)))
   (self.toward-beat "return-lift")
   (.toward-beat (super) id)))
 (defn description [self item]
  (if (= item large)
   (cond (or (in "pair-deliver" self.story) (in "solo-first" self.story)) "Ula has the larger parcel; Ren removed his strap after putting it down." (in "secured" self.story) "The larger parcel has its lid held shut by Ren's strap." True (.description (super) item))
   (.description (super) item))))
(setv story-type ParcelStrap)
(setv walkthroughs {"pair-end" #("ask ren about the parcels" "check both parcel labels with mika" "secure the larger lid with ren" "ask mika about the two carries" "choose the shared carry with ren" "go to bell green" "deliver both parcels to ula" "finish the shared delivery with ula") "solo-end" #("ask ren about the parcels" "check both parcel labels with mika" "secure the larger lid with ren" "ask mika about the two carries" "choose the two trips with ren" "go to bell green" "deliver the first parcel to ula" "go to copper way" "collect the small parcel with ren" "go to bell green" "deliver the second parcel to ula" "finish the two trip delivery with ula")})
(setv optional-walkthroughs {"solo-end" #("ask ren about the parcels" "check both parcel labels with mika" "secure the larger lid with ren" "ask mika about the two carries" "ask ren about the strap" "ask mika about the larger parcel" "ask mika about the smaller parcel" "ask ren about ula" "ask mika about their other work" "ask ren about the route" "ask ren about the supported lift" "ask mika about the waiting parcel" "ask ren what each carry costs" "ask ren about the handoff note" "prepare the small parcel place with mika" "practice the supported lift with ren" "return the practice parcel with ren" "prepare the handoff note with mika" "choose the two trips with ren" "go to bell green" "deliver the first parcel to ula" "go to copper way" "collect the small parcel with ren" "go to bell green" "deliver the second parcel to ula" "finish the two trip delivery with ula")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
