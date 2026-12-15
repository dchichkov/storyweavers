"What Zaki Did Not See"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) marker (v.fact "bell-green-cafe-receipt-spike-location-marker") spike (v.one marker.id "kept-at") cafe (v.one marker.id "owner") road (v.one spike.id "street") ravi (v.one cafe.id "stewards") zaki (v.fact "zaki-ames") june (v.fact "june-cope") mika (v.fact "mika-north") table "cafe-witness-table" receipt "cafe-witness-receipt" note "cafe-witness-note")
(assert (= "public" (get cafe.fields "access"))) (assert (= "public" (get spike.fields "access"))) (assert (= cafe.id (spike.one "building"))) (assert (cafe.allowed? "manage" ravi.id)) (assert (marker.allowed? "shift" ravi.id)) (assert (not (marker.allowed? "take" zaki.id))) (assert (= #(spike.id "shelf") (v.initial-placement marker.id)))
(defn receipt-answer [w] (cond (= (.get w.positions receipt) table) "The cafe order receipt is on the witness table." (= (.get w.positions receipt) spike.id) "The cafe order receipt is at the marked Receipt Spike." (= (.get w.positions receipt) june.id) "June holds the cafe receipt under the short agreed loan." (= (.get w.positions receipt) ravi.id) "Ravi holds the returned cafe receipt before replacing it." True "Ravi has not set out the cafe receipt."))
(defn report-answer [w] (cond (in "return-receipt" w.story) "June reported that Mika recognized the order and said they collected the parcel. Zaki did not see that collection." (in "record-open" w.story) "The order is recorded on the receipt; collection was not checked." (in "read-receipt" w.story) "The receipt records the order; Zaki did not see collection, and no later report has reached Ravi." True "The group has not yet checked the receipt."))
(defn note-answer [w] (cond (in "record-report" w.story) "The witness note says ORDER ON RECEIPT; MIKA REPORTS COLLECTION." (in "record-open" w.story) "The witness note says ORDER ON RECEIPT; COLLECTION NOT CHECKED." (in "visit" w.story) "The witness note is blank." True "The witness note has not been set out."))
(defn marker-answer [w] "The cafe location marker remains on its keeper shelf at the Receipt Spike; it marks the place, not a collection.")
(setv base (connected-story "What Zaki Did Not See" road.id
 "A cafe receipt records an order for Mika, but Zaki did not see whether the parcel was collected. June can leave that question open or borrow the receipt briefly to ask Mika, then return it. Ravi records only the evidence the group actually has."
 "Check what the receipt and witness establish, then record an open question or Mika's own report."
 {"finish-open" #("finish-open" "The receipt returns to the spike and collection remains unchecked.") "finish-report" #("finish-report" "June asks Mika, returns the receipt and Ravi records Mika's report.")}
 #(
 (Beat "ask-ravi" "ask-ravi" ravi.id
  "Ravi manages Bell Green Cafe. One cafe receipt records an order for a paper parcel for Mika. June thinks Mika may already have collected it, but Ravi does not want to write that as fact without a witness. The cafe’s blue Receipt Spike location marker identifies the public place where its receipt is kept; the marker is not a receipt or proof of collection."
  "Ravi manages Bell Green Cafe." :pattern "ask ?thing about the receipt place")
 (Beat "ask-zaki" "ask-zaki" zaki.id
  "Zaki says he saw Ravi write the order and place a receipt at the spike. He did not see what happened when Mika left. “I can say the order was written,” he says. “I cannot say whether the parcel was collected.” Ravi thanks him for keeping those two events separate."
  "Zaki says he saw Ravi write the order and place a receipt at the spike." :pattern "ask ?thing what he remembers" :after #("ask-ravi"))
 (Beat "ask-june" "ask-june" june.id
  "June says Mika is on Copper Way and might be able to answer directly. June is willing to ask if Ravi lets her carry the cafe receipt for the check and agrees to take it straight back afterward. She can also leave the collection question open without saying it was answered."
  "June says Mika is on Copper Way and might be able to answer directly." :pattern "ask ?thing about mika" :after #("ask-zaki"))
 (Beat "visit" "visit" ravi.id
  "Ravi brings June and Zaki to the public Receipt Spike inside Bell Green Cafe. Mika remains on Copper Way. Ravi points to the cafe’s actual location marker at its keeper shelf and a separate receipt at the spike. He sets out a work table and a blank witness note. Neither the marker nor the receipt has been offered to the visitor."
  "Ravi brings June and Zaki to the public Receipt Spike inside Bell Green Cafe." :pattern "visit the receipt spike with ?thing" :after #("ask-june") :reveal #(#(ravi.id spike.id) #(zaki.id spike.id) #(june.id spike.id) #(table spike.id) #(receipt spike.id) #(note table)))
 (Beat "check-marker" "check-marker" ravi.id
  "Ravi points to the blue wooden marker at the Receipt Spike. It belongs to the cafe and marks this place, not a customer or a completed collection. He may shift it, but leaves it at its keeper shelf. June agrees that the marker itself does not answer what Mika did."
  "Ravi points to the blue wooden marker at the Receipt Spike." :pattern "check the receipt marker with ?thing" :after #("visit"))
 (Beat "set-receipt" "set-receipt" ravi.id
  "Ravi takes the actual cafe receipt from the spike and sets it on the work table where all three can read it. The cafe marker remains at the spike. The receipt names one paper parcel for Mika; it is an order record. June has not yet taken it to Mika."
  "Ravi takes the actual cafe receipt from the spike and sets it on the work table where all three can read it." :pattern "set the receipt beside the marker with ?thing" :after #("check-marker") :reveal #(#(receipt table)))
 (Beat "read-receipt" "read-receipt" june.id
  "June reads the receipt: ONE PAPER PARCEL FOR MIKA. Ravi confirms it is the cafe order record. It does not say whether Mika later collected the parcel. Zaki repeats that he saw the order written but did not see the later departure. The witness note is still blank."
  "June reads the receipt: ONE PAPER PARCEL FOR MIKA." :pattern "read the order receipt with ?thing" :after #("set-receipt"))
 (Beat "ask-limit" "ask-limit" zaki.id
  "Zaki says he remembers seeing Mika near the counter but did not see Mika leave with a parcel. Being near a counter is not proof of collecting one. June says she cannot fill that gap from his memory; Mika could speak directly if asked."
  "Zaki says he remembers seeing Mika near the counter but did not see Mika leave with a parcel." :pattern "ask ?thing about the later departure" :after #("read-receipt"))
 (Beat "discuss" "discuss" ravi.id
  "Ravi offers two plans. He can record ORDER ON RECEIPT; COLLECTION NOT CHECKED and return the receipt to the marked spike. Or he can lend June the receipt for a short check with Mika on Copper Way, then take it back and record only what Mika reports. June may choose whether to make the trip."
  "Ravi offers two plans." :pattern "discuss the collection question with ?thing" :after #("ask-limit"))
 (Beat "choose-wait" "choose-wait" june.id
  "June chooses not to ask Mika now. Ravi agrees to record the limited evidence and keep the receipt at its marked place. The witness note is still blank, and the receipt remains on the table until Ravi moves it. No one has confirmed collection."
  "June chooses not to ask Mika now." :pattern "leave the collection question open with ?thing" :after #("discuss") :group "choice")
 (Beat "record-open" "record-open" ravi.id
  "Ravi writes ORDER ON RECEIPT; COLLECTION NOT CHECKED on the separate witness note. Zaki confirms that it describes the limit of his memory. The actual receipt is still on the work table; Ravi will put it back at the Receipt Spike."
  "Ravi writes ORDER ON RECEIPT; COLLECTION NOT CHECKED on the separate witness note." :pattern "record the open collection question with ?thing" :after #("choose-wait"))
 (Beat "return-open" "return-open" ravi.id
  "Ravi returns the actual order receipt to the Receipt Spike beside its cafe location marker. The witness note remains on the work table. Mika has not been asked, and the receipt itself still records only the order."
  "Ravi returns the actual order receipt to the Receipt Spike beside its cafe location marker." :pattern "return the unchecked receipt with ?thing" :after #("record-open") :reveal #(#(receipt spike.id)))
 (Beat "finish-open" "finish-open" june.id
  "The order receipt is back at the marked Receipt Spike. The witness note records that collection was not checked, and Mika has not been asked in this visit. Zaki’s limited memory is not turned into a claim that the parcel was or was not collected."
  "The order receipt is back at the marked Receipt Spike." :pattern "finish the open collection question with ?thing" :after #("return-open") :group "ending")
 (Beat "choose-ask" "choose-ask" june.id
  "June chooses to ask Mika on Copper Way. Ravi agrees to lend her the cafe receipt for this one check and asks her to return it directly afterward. June agrees. The receipt remains on the table until Ravi actually gives it to her; no report has yet been heard."
  "June chooses to ask Mika on Copper Way." :pattern "choose to ask mika with ?thing" :after #("discuss") :group "choice")
 (Beat "lend" "lend" ravi.id
  "Ravi hands the actual cafe receipt to June and she accepts the short loan. The marker remains at the Receipt Spike. June will show the receipt to Mika and bring it back; Ravi and Zaki stay inside. Mika has not yet been asked."
  "Ravi hands the actual cafe receipt to June and she accepts the short loan." :pattern "lend the receipt to june with ?thing" :after #("choose-ask") :reveal #(#(receipt june.id)))
 (Beat "walk-out" "walk-out" june.id
  "June carries the actual borrowed receipt from the Receipt Spike through the public cafe to Copper Way. Mika is there. Ravi and Zaki remain at the spike and have not heard any later answer. The visitor can follow the same public ways out."
  "June carries the actual borrowed receipt from the Receipt Spike through the public cafe to Copper Way." :pattern "carry the receipt to copper way with ?thing" :after #("lend") :reveal #(#(june.id road.id)))
 (Beat "show-mika" "show-mika" june.id
  "June shows Mika the actual receipt naming one paper parcel for Mika. Mika recognizes this as the order they collected and says, “I collected that parcel.” June still holds the cafe receipt. This is Mika’s own report about that order; the receipt by itself did not establish collection."
  "June shows Mika the actual receipt naming one paper parcel for Mika." :pattern "show the receipt to mika with ?thing" :after #("walk-out"))
 (Beat "return-inside" "return-inside" june.id
  "June carries the cafe receipt back through Bell Green Cafe to the Receipt Spike. Ravi and Zaki are there. June still holds the receipt until she hands it back. Ravi has not yet heard Mika’s report."
  "June carries the cafe receipt back through Bell Green Cafe to the Receipt Spike." :pattern "carry the receipt back inside with ?thing" :after #("show-mika") :reveal #(#(june.id spike.id)))
 (Beat "return-receipt" "return-receipt" june.id
  "June gives the actual receipt back to Ravi and he accepts it, ending the short loan. She reports that Mika recognized the order and said they collected the parcel. Zaki hears the report but does not claim to have seen the collection himself. Ravi holds the receipt until he replaces it."
  "June gives the actual receipt back to Ravi and he accepts it, ending the short loan." :pattern "return the receipt to ravi with ?thing" :after #("return-inside") :reveal #(#(receipt ravi.id)))
 (Beat "record-report" "record-report" ravi.id
  "Ravi writes ORDER ON RECEIPT; MIKA REPORTS COLLECTION on the separate witness note. June confirms those are Mika’s words as she reported them. Ravi does not write that the receipt itself proves collection, and Zaki does not become a witness to the departure."
  "Ravi writes ORDER ON RECEIPT; MIKA REPORTS COLLECTION on the separate witness note." :pattern "record mikas report with ?thing" :after #("return-receipt"))
 (Beat "replace" "replace" ravi.id
  "Ravi puts the actual returned receipt back at the Receipt Spike beside the cafe marker. The separate witness note stays on the work table and records Mika’s report. The receipt loan has ended; Mika remains on Copper Way."
  "Ravi puts the actual returned receipt back at the Receipt Spike beside the cafe marker." :pattern "put the returned receipt at the spike with ?thing" :after #("record-report") :reveal #(#(receipt spike.id)))
 (Beat "finish-report" "finish-report" june.id
  "The original cafe receipt is back at the marked Receipt Spike. The separate note records Mika’s own report that they collected the parcel. Zaki saw the order but not the later departure; the receipt is not itself evidence of collection."
  "The original cafe receipt is back at the marked Receipt Spike." :pattern "finish the reported collection with ?thing" :after #("replace") :group "ending")
 (Beat "ask-marker" "ask-marker" ravi.id
  "Ravi says the marker is at the Receipt Spike."
  "Ravi says the marker is at the Receipt Spike." :pattern "ask ?thing where the cafe marker is" :after #("visit"))
 (Beat "ask-memory" "ask-memory" zaki.id
  "Zaki says he saw the order written, not the collection."
  "Zaki says he saw the order written, not the collection." :pattern "ask ?thing what he saw" :after #("visit"))
 (Beat "ask-receipt" "ask-receipt" june.id
  "June says the receipt is on the table."
  "June says the receipt is on the table." :pattern "ask ?thing where the receipt is" :after #("set-receipt"))
 (Beat "ask-report" "ask-report" ravi.id
  "Ravi says the receipt records the order; collection is not checked."
  "Ravi says the receipt records the order; collection is not checked." :pattern "ask ?thing what has been learned" :after #("read-receipt"))
 ) :rooms [road.id cafe.id spike.id] :cast {ravi.id road.id zaki.id road.id june.id road.id mika.id road.id} :props {marker.id spike.id table None receipt None note None}
 :local {table (Entity "feature" "the receipt witness table" #("witness table" "table") "A work table beside the Receipt Spike.") receipt (Entity "feature" "the cafe order receipt" #("order receipt" "receipt") "The cafe's receipt for one paper parcel for Mika.") note (Entity "feature" "the collection witness note" #("witness note") "A separate note about the collection question.")}
 :fixtures [marker.id table receipt note] :open-holders {table "on"} :aliases {ravi.id #("ravi") zaki.id #("zaki") june.id #("june") mika.id #("mika") marker.id #("cafe marker" "location marker" "marker")} :answers {"where is the cafe receipt" receipt-answer "what has ravi learned" report-answer "what does the witness note say" note-answer "where is the cafe marker" marker-answer} :village v))
(defclass CafeWitness [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "lend") (not (in "choose-ask" self.story))) "Ravi and June have not agreed to the short receipt loan.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond (= beat.id "ask-marker") (.play-beat (super) (beat._replace :reply (marker-answer self))) (= beat.id "ask-memory") (.play-beat (super) (beat._replace :reply "Zaki saw Ravi write the order; he did not see the later collection.")) (= beat.id "ask-receipt") (.play-beat (super) (beat._replace :reply (receipt-answer self))) (= beat.id "ask-report") (.play-beat (super) (beat._replace :reply (report-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item marker.id) (marker-answer self) (= item receipt) (+ (receipt-answer self) " It says ONE PAPER PARCEL FOR MIKA.") (= item note) (note-answer self) True (.description (super) item))))
(setv story-type CafeWitness entry-room road.id anchor-facts #("bell-green-cafe-receipt-spike-location-marker" "bell-green-cafe-receipt-spike" "bell-green-cafe" "copper-way" "ravi-kaur" "zaki-ames" "june-cope" "mika-north") walkthroughs {"finish-open" #("ask ravi about the receipt place" "ask zaki what he remembers" "ask june about mika" "visit the receipt spike with ravi" "go to bell green cafe" "go to receipt spike" "check the receipt marker with ravi" "set the receipt beside the marker with ravi" "read the order receipt with june" "ask zaki about the later departure" "discuss the collection question with ravi" "leave the collection question open with june" "record the open collection question with ravi" "return the unchecked receipt with ravi" "finish the open collection question with june") "finish-report" #("ask ravi about the receipt place" "ask zaki what he remembers" "ask june about mika" "visit the receipt spike with ravi" "go to bell green cafe" "go to receipt spike" "check the receipt marker with ravi" "set the receipt beside the marker with ravi" "read the order receipt with june" "ask zaki about the later departure" "discuss the collection question with ravi" "choose to ask mika with june" "lend the receipt to june with ravi" "carry the receipt to copper way with june" "go to bell green cafe" "go to copper way" "show the receipt to mika with june" "carry the receipt back inside with june" "go to bell green cafe" "go to receipt spike" "return the receipt to ravi with june" "record mikas report with ravi" "put the returned receipt at the spike with ravi" "finish the reported collection with june")})
(setv optional-walkthroughs {"finish-open" #("ask ravi about the receipt place" "ask zaki what he remembers" "ask june about mika" "visit the receipt spike with ravi" "go to bell green cafe" "go to receipt spike" "ask ravi where the cafe marker is" "ask zaki what he saw" "check the receipt marker with ravi" "set the receipt beside the marker with ravi" "ask june where the receipt is" "read the order receipt with june" "ask zaki about the later departure" "discuss the collection question with ravi" "ask ravi what has been learned" "leave the collection question open with june" "record the open collection question with ravi" "return the unchecked receipt with ravi" "finish the open collection question with june")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
