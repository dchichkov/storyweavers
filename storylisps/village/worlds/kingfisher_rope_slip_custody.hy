"Eight on the Slip"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) slip (v.fact "leat-boat-workshop-rope-shelf-stock-slip") shelf (v.one slip.id "kept-at") workshop (v.one slip.id "owner") road (v.one shelf.id "street") beni (v.one workshop.id "stewards") fia (v.fact "fia-saab") rami (v.fact "rami-saab") table "rope-record-table" cord "rope-record-practice-cord" card "rope-record-paper-card" note "rope-record-action-note" mark "rope-record-paper-mark" loopplace "rope-record-loop-place")
(assert (= "staff" (get workshop.fields "access"))) (assert (= "staff" (get shelf.fields "access"))) (assert (= workshop.id (shelf.one "building"))) (assert (workshop.allowed? "manage" beni.id)) (assert (slip.allowed? "shift" beni.id)) (assert (= 8 (get slip.fields "count"))) (assert (= #(shelf.id "shelf") (v.initial-placement slip.id))) (assert (in fia.id (beni.targets "child"))) (assert (in rami.id (beni.targets "child")))
(defn slip-answer [w] (if (= (.get w.positions slip.id) table) "The workshop slip is on the public table and records an earlier count of eight items." "The workshop slip is at the staff Rope Shelf and records an earlier count of eight items."))
(defn cord-answer [w] (cond (= (.get w.positions cord) fia.id) (if (in "choose-extend" w.story) "Fia holds the workshop cord under a continued loan until four." "Fia holds the workshop cord under her earlier loan.") (= (.get w.positions cord) beni.id) "Beni holds the cord Fia returned; Rami has not received it yet." (= (.get w.positions cord) rami.id) "Rami holds the returned cord under his new loan until four." (= (.get w.positions cord) loopplace) "Rami's borrowed cord is laid in a practice loop on the table." True "The practice cord has not been set out."))
(defn record-answer [w] (cond (in "give-rami" w.story) "Fia returned the actual cord to Beni; Beni then lent it to Rami until four." (in "choose-extend" w.story) "Beni continued Fia's existing cord loan until four; Rami has not borrowed it." (in "return-cord" w.story) "Fia returned the cord to Beni; no new loan has happened." (in "read-slip" w.story) "The slip records an earlier eight-item count; Fia still holds this cord." True "The group has not yet read the stock slip."))
(defn note-answer [w] (cond (in "give-rami" w.story) "The action note says FIA RETURNED; RAMI HAS CORD UNTIL FOUR." (in "draw" w.story) "The action note says FIA KEEPS CORD UNTIL FOUR; RAMI USED PAPER." (in "bring" w.story) "The action note is blank." True "The action note has not been set out."))
(setv base (connected-story "Eight on the Slip" road.id
 "The Rope Shelf slip records an earlier eight-item count, but Fia still holds a workshop practice cord under an existing loan. Rami wants to use that same cord. Fia can return it for Beni to lend separately, or ask to extend her loan while Rami makes a paper drawing."
 "Check the actual holder before agreeing a return, a new loan or more time."
 {"finish-rami" #("finish-rami" "Fia returns the cord and Beni lends it to Rami until four.") "finish-fia" #("finish-fia" "Fia's loan is continued and Rami uses a paper drawing.")}
 #(
 (Beat "ask-beni" "ask-beni" beni.id
  "Beni manages the staff Leat Boat Workshop. The Rope Shelf stock slip belongs to the workshop and records eight items from an earlier count. Rami wants to use one workshop practice cord. Beni says he must check who holds that particular cord before deciding whether he can hand it over."
  "Beni manages the staff Leat Boat Workshop." :pattern "ask ?thing about the stock slip")
 (Beat "ask-fia" "ask-fia" fia.id
  "Fia says she borrowed the separate workshop practice cord earlier and still has it with her. Beni remains its owner for the workshop. Fia can return it now or ask to keep it until four; she has not made that choice yet. The old stock count does not itself end her loan."
  "Fia says she borrowed the separate workshop practice cord earlier and still has it with her." :pattern "ask ?thing about the practice cord" :after #("ask-beni"))
 (Beat "ask-rami" "ask-rami" rami.id
  "Rami wants to make a simple loop on the table. He first thought the eight on the stock slip meant Beni could hand him the practice cord immediately. Fia points to the cord in her own hand. Rami says he will wait for an actual return or try a separate paper drawing if she keeps it."
  "Rami wants to make a simple loop on the table." :pattern "ask ?thing about his practice" :after #("ask-fia"))
 (Beat "bring" "bring" beni.id
  "Beni brings the actual Rope Shelf stock slip to a public table on Kingfisher Way. Fia holds the actual workshop practice cord under the earlier loan. Rami sets out a separate blank practice card, and Beni sets a blank action note beside the slip. The visitor stays outside the staff workshop."
  "Beni brings the actual Rope Shelf stock slip to a public table on Kingfisher Way." :pattern "bring the stock slip outside with ?thing" :after #("ask-rami") :reveal #(#(table road.id) #(slip.id table) #(cord fia.id) #(card table) #(note table) #(loopplace table)))
 (Beat "read-slip" "read-slip" rami.id
  "Rami reads eight workshop items on the actual stock slip. Beni says the slip records the earlier count, including the practice cord, but does not say that this particular cord is back on the shelf now. Fia still holds it. Rami agrees not to treat the recorded total as a handoff."
  "Rami reads eight workshop items on the actual stock slip." :pattern "read the rope stock slip with ?thing" :after #("bring"))
 (Beat "check-holder" "check-holder" beni.id
  "Beni asks Fia where the practice cord is. Fia shows the actual cord in her hand and confirms that she has not returned it. Rami sees her holding it. Beni cannot give Rami that same cord until Fia returns it and Beni accepts; the stock slip remains on the table."
  "Beni asks Fia where the practice cord is." :pattern "check who holds the cord with ?thing" :after #("read-slip"))
 (Beat "ask-return" "ask-return" fia.id
  "Fia says she can return the cord now, or ask Beni to extend her loan until four. She would like a little more time, but she will not assume more time. Beni agrees to consider either request. Rami says he can use the separate paper card if the cord stays with Fia."
  "Fia says she can return the cord now, or ask Beni to extend her loan until four." :pattern "ask ?thing about returning the cord" :after #("check-holder"))
 (Beat "discuss" "discuss" beni.id
  "Beni compares the choices. If Fia returns the actual cord and he accepts it, he can make a separate loan to Rami until four. If Fia asks for more time and Beni agrees, she keeps the cord and Rami can make a paper loop drawing. The original stock slip continues to record the earlier eight-item count in either plan."
  "Beni compares the choices." :pattern "discuss the cord handoff with ?thing" :after #("ask-return"))
 (Beat "choose-return" "choose-return" fia.id
  "Fia chooses to return the practice cord now. Beni agrees to accept it, and Rami may then ask for a separate loan. The cord is still in Fia’s hand until she actually gives it back. The stock slip is still on the public table."
  "Fia chooses to return the practice cord now." :pattern "choose to return the cord with ?thing" :after #("discuss") :group "choice")
 (Beat "return-cord" "return-cord" fia.id
  "Fia gives the actual workshop practice cord to Beni and he accepts it. Her earlier loan has ended. Beni now holds the cord; Rami has not yet borrowed it. Beni says a new loan needs its own agreement and handoff."
  "Fia gives the actual workshop practice cord to Beni and he accepts it." :pattern "return the cord to beni with ?thing" :after #("choose-return") :reveal #(#(cord beni.id)))
 (Beat "ask-new" "ask-new" rami.id
  "Rami asks Beni to lend him that same practice cord until four. Beni agrees and Rami accepts the return time. The cord is still in Beni’s hand until he gives it to Rami. The earlier stock slip does not itself make the new loan."
  "Rami asks Beni to lend him that same practice cord until four." :pattern "ask for the cord until four with ?thing" :after #("return-cord"))
 (Beat "give-rami" "give-rami" beni.id
  "Beni hands the actual returned practice cord to Rami. Rami accepts it under their new loan and agrees to bring it back at four. Fia’s earlier loan is over. Beni writes a separate action note: FIA RETURNED; RAMI HAS CORD UNTIL FOUR."
  "Beni hands the actual returned practice cord to Rami." :pattern "lend the returned cord to rami with ?thing" :after #("ask-new") :reveal #(#(cord rami.id)))
 (Beat "loop" "loop" rami.id
  "Rami lays the actual borrowed cord in a simple loop on the outside table. He points to the same cord Beni handed him. This is a tabletop practice, not a claim about a knot under load or about a boat. Rami remains responsible for returning the cord at four."
  "Rami lays the actual borrowed cord in a simple loop on the outside table." :pattern "lay the practice loop with ?thing" :after #("give-rami") :reveal #(#(cord loopplace)))
 (Beat "retrieve" "retrieve" rami.id
  "Rami lifts the actual cord from the table and holds it again under his loan. The tabletop loop has ended; the return at four has not happened. The separate action note names Rami as the person holding it."
  "Rami lifts the actual cord from the table and holds it again under his loan." :pattern "collect the practice cord with ?thing" :after #("loop") :reveal #(#(cord rami.id)))
 (Beat "return-slip-loan" "return-slip-loan" beni.id
  "Beni returns the actual original eight-item stock slip to the staff Rope Shelf. Rami holds the borrowed practice cord outside. The separate action note stays on the public table and records the physical return followed by the new loan."
  "Beni returns the actual original eight-item stock slip to the staff Rope Shelf." :pattern "return the slip after the new loan with ?thing" :after #("retrieve") :reveal #(#(slip.id shelf.id)))
 (Beat "finish-rami" "finish-rami" rami.id
  "Rami holds the workshop practice cord under his separate loan until four. Fia returned it to Beni first; Beni then lent it to Rami. The original stock slip is back at the staff shelf, and the action note records those handoffs. No return by Rami has yet occurred."
  "Rami holds the workshop practice cord under his separate loan until four." :pattern "finish the new cord loan with ?thing" :after #("return-slip-loan") :group "ending")
 (Beat "choose-extend" "choose-extend" fia.id
  "Fia asks Beni to extend her existing loan until four. Beni agrees; the actual cord stays in her hand and the earlier loan continues under the new time. Rami has not borrowed it and agrees to use the separate paper card for this practice."
  "Fia asks Beni to extend her existing loan until four." :pattern "ask to keep the cord until four with ?thing" :after #("discuss") :group "choice")
 (Beat "draw" "draw" rami.id
  "Rami draws a simple loop on the actual practice card. Fia keeps holding the workshop cord. The paper mark is a drawing, not a knot or a test of rope under load. Beni writes a separate action note: FIA KEEPS CORD UNTIL FOUR; RAMI USED PAPER."
  "Rami draws a simple loop on the actual practice card." :pattern "draw a paper loop with ?thing" :after #("choose-extend") :reveal #(#(mark card)))
 (Beat "check-paper" "check-paper" fia.id
  "Fia points to Rami’s paper loop while continuing to hold the actual practice cord. Rami confirms he has not borrowed the cord. Beni reads the separate action note back to them: Fia’s loan was continued until four, and Rami used paper."
  "Fia points to Rami’s paper loop while continuing to hold the actual practice cord." :pattern "check ramis paper loop with ?thing" :after #("draw"))
 (Beat "return-slip-extend" "return-slip-extend" beni.id
  "Beni returns the actual original eight-item stock slip to the staff Rope Shelf. Fia still holds the cord under the continued loan. The paper drawing and separate action note stay on the public table; no new loan to Rami has happened."
  "Beni returns the actual original eight-item stock slip to the staff Rope Shelf." :pattern "return the slip after the loan change with ?thing" :after #("check-paper") :reveal #(#(slip.id shelf.id)))
 (Beat "finish-fia" "finish-fia" fia.id
  "Fia holds the workshop practice cord under her continued loan until four. Rami’s paper loop remains on the public table, and he has not borrowed the cord. The original stock slip is back at the staff Rope Shelf."
  "Fia holds the workshop practice cord under her continued loan until four." :pattern "finish the continued cord loan with ?thing" :after #("return-slip-extend") :group "ending")
 (Beat "ask-slip" "ask-slip" beni.id
  "Beni says the slip is on the table."
  "Beni says the slip is on the table.." :pattern "ask ?thing where the stock slip is" :after #("bring"))
 (Beat "ask-holder" "ask-holder" fia.id
  "Fia says she holds the cord."
  "Fia says she holds the cord.." :pattern "ask ?thing who holds the cord" :after #("bring"))
 (Beat "ask-record" "ask-record" rami.id
  "Rami says the slip records the earlier count."
  "Rami says the slip records the earlier count.." :pattern "ask ?thing what the stock count proves" :after #("read-slip"))
 (Beat "ask-plan" "ask-plan" beni.id
  "Beni says neither plan has yet been chosen."
  "Beni says neither plan has yet been chosen.." :pattern "ask ?thing what was agreed" :after #("discuss"))
 ) :rooms [road.id workshop.id shelf.id] :closed [workshop.id shelf.id] :cast {beni.id road.id fia.id road.id rami.id road.id} :props {slip.id shelf.id table None cord None card None note None mark None loopplace None}
 :local {table (Entity "feature" "the rope record table" #("record table" "table") "A public table for the stock and action notes.") cord (Entity "feature" "the workshop practice cord" #("practice cord" "cord") "A separate workshop cord on loan to Fia.") card (Entity "feature" "Rami's paper practice card" #("practice card" "card") "A separate blank paper for Rami's drawing.") note (Entity "feature" "the cord action note" #("action note") "A separate record of cord custody.") mark (Entity "feature" "the paper loop drawing" #("paper loop" "drawing") "A simple loop drawn on paper, not a rope test.") loopplace (Entity "feature" "the tabletop loop place" #("loop place") "A place for Rami's actual cord practice.")}
 :fixtures [slip.id table cord card note mark loopplace] :open-holders {table "on" card "on" loopplace "on"} :aliases {beni.id #("beni") fia.id #("fia") rami.id #("rami") slip.id #("stock slip" "slip")} :answers {"where is the rope stock slip" slip-answer "who holds the practice cord" cord-answer "what has been agreed about the cord" record-answer "what does the cord action note say" note-answer} :village v))
(defclass RopeRecord [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "give-rami") (not (in "ask-new" self.story))) "Fia has not returned the cord and Beni has not agreed a new loan to Rami.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond (= beat.id "ask-slip") (.play-beat (super) (beat._replace :reply (slip-answer self))) (= beat.id "ask-holder") (.play-beat (super) (beat._replace :reply (cord-answer self))) (= beat.id "ask-record") (.play-beat (super) (beat._replace :reply (+ "The slip records an earlier count of eight items; it does not prove who holds this cord. " (record-answer self)))) (= beat.id "ask-plan") (.play-beat (super) (beat._replace :reply (record-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item slip.id) (slip-answer self) (= item cord) (cord-answer self) (= item note) (note-answer self) True (.description (super) item))))
(setv story-type RopeRecord entry-room road.id anchor-facts #("leat-boat-workshop-rope-shelf-stock-slip" "leat-boat-workshop-rope-shelf" "leat-boat-workshop" "kingfisher-way" "beni-saab" "fia-saab" "rami-saab") walkthroughs {"finish-rami" #("ask beni about the stock slip" "ask fia about the practice cord" "ask rami about his practice" "bring the stock slip outside with beni" "read the rope stock slip with rami" "check who holds the cord with beni" "ask fia about returning the cord" "discuss the cord handoff with beni" "choose to return the cord with fia" "return the cord to beni with fia" "ask for the cord until four with rami" "lend the returned cord to rami with beni" "lay the practice loop with rami" "collect the practice cord with rami" "return the slip after the new loan with beni" "finish the new cord loan with rami") "finish-fia" #("ask beni about the stock slip" "ask fia about the practice cord" "ask rami about his practice" "bring the stock slip outside with beni" "read the rope stock slip with rami" "check who holds the cord with beni" "ask fia about returning the cord" "discuss the cord handoff with beni" "ask to keep the cord until four with fia" "draw a paper loop with rami" "check ramis paper loop with fia" "return the slip after the loan change with beni" "finish the continued cord loan with fia")})
(setv optional-walkthroughs {"finish-fia" #("ask beni about the stock slip" "ask fia about the practice cord" "ask rami about his practice" "bring the stock slip outside with beni" "ask beni where the stock slip is" "ask fia who holds the cord" "read the rope stock slip with rami" "ask rami what the stock count proves" "check who holds the cord with beni" "ask fia about returning the cord" "discuss the cord handoff with beni" "ask beni what was agreed" "ask to keep the cord until four with fia" "draw a paper loop with rami" "check ramis paper loop with fia" "return the slip after the loan change with beni" "finish the continued cord loan with fia")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
