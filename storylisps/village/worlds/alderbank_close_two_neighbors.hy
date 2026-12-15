"Two Neighbors, One Walk"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) close (v.fact "alder-close") wren (v.fact "wren-lane") row (v.fact "miller-row") mina (v.fact "mina-dari") salim (v.fact "salim-dari") ada (v.fact "ada-firth") kit (v.fact "kit-vale") mara (v.fact "mara-venn") bench "close-walk-bench" card "close-walk-route-card" note "close-walk-note")
(assert (in wren.id (close.targets "joins")))
(assert (in row.id (close.targets "joins")))
(assert (= salim.id (mina.one "parent")))
(assert (in salim.id (mara.targets "neighbor")))
(defn route-answer [w] (cond (in "finish-row" w.story) "Mina, Ada and Salim visited Kit first, returned through Alder Close, and finished with Mara on Miller Row." (in "finish-wren" w.story) "Mina, Ada and Salim visited Mara first, returned through Alder Close, and finished with Kit on Wren Lane." (in "ask-mara-second" w.story) "The group heard Kit first and Mara second after returning through Alder Close; they are on Miller Row." (in "ask-kit-second" w.story) "The group heard Mara first and Kit second after returning through Alder Close; they are on Wren Lane." (in "return-after-kit" w.story) "The group visited Kit and returned through Alder Close; Mara remains to be visited." (in "return-after-mara" w.story) "The group visited Mara and returned through Alder Close; Kit remains to be visited." (in "choose-wren" w.story) "Mina chose Wren Lane first, then a return through Alder Close and Miller Row." (in "choose-row" w.story) "Mina chose Miller Row first, then a return through Alder Close and Wren Lane." True "Mina has not yet chosen an order for the walk."))
(defn note-answer [w] (cond (in "ask-mara-second" w.story) "Mina's note records Kit's leaf shape first and Mara's bread smell second." (in "ask-kit-second" w.story) "Mina's note records Mara's bread smell first and Kit's leaf shape second." (in "ask-kit-first" w.story) "Mina's note records Kit's leaf shape; Mara has not yet answered." (in "ask-mara-first" w.story) "Mina's note records Mara's bread smell; Kit has not yet answered." True "Neither answer has yet been written on Mina's note."))
(defn joins-answer [w] "Alder Close joins Wren Lane and Miller Row. The group uses the close between the two outer stops; these joins alone do not establish another route.")
(setv story-type (connected-story "Two Neighbors, One Walk" close.id
 "Mina wants to ask Kit and Mara what they noticed near Alder Close. Ada and Salim agree to walk with her to both neighbors, one on Wren Lane and one on Miller Row. The group can choose either order, but must actually return through Alder Close between the two joined streets. Mina carries a note and records each answer when it is heard."
 "Choose an order, visit both people with the same group, and carry the note through the checked joins."
 {"finish-row" #("finish-row" "The group asks Kit first and finishes with Mara on Miller Row.") "finish-wren" #("finish-wren" "The group asks Mara first and finishes with Kit on Wren Lane.")}
 #(
 (Beat "ask-mina" "ask-mina" mina.id
  "Mina wants to ask two people what they notice on a walk near Alder Close. Kit is waiting on Wren Lane; Mara is waiting on Miller Row. Mina wants to hear both answers herself, with Ada and Salim beside her, rather than send one person to each place and guess what the others heard."
  "Mina wants to ask two people what they notice on a walk near Alder Close." :pattern "ask ?thing about the walk")
 (Beat "ask-ada" "ask-ada" ada.id
  "Ada says Wren Lane joins Alder Close. Kit has agreed to meet them at a public spot there. She is happy to go there first, or to visit Mara first if the group comes back through Alder Close afterward. She does not claim that Kit can see them from Miller Row."
  "Ada says Wren Lane joins Alder Close." :pattern "ask ?thing about wren lane" :after #("ask-mina"))
 (Beat "ask-salim" "ask-salim" salim.id
  "Salim says Miller Row also joins Alder Close. Mara, his neighbor, has agreed to meet them at a public spot there. He can walk the whole way with Mina and Ada. If they begin at Wren Lane, he expects to return through Alder Close before setting out for Miller Row."
  "Salim says Miller Row also joins Alder Close." :pattern "ask ?thing about miller row" :after #("ask-ada"))
 (Beat "check-joins" "check-joins" mina.id
  "Mina checks the two real joins on a small route card: Wren Lane touches Alder Close, and Miller Row touches Alder Close. Neither join makes the two outer stops the same place. To visit both in this exercise, they will come back through the close between stops. The group has not visited either person yet."
  "Mina checks the two real joins on a small route card: Wren Lane touches Alder Close, and Miller Row touches Alder Close." :pattern "check the two joins with ?thing" :after #("ask-salim"))
 (Beat "prepare" "prepare" mina.id
  "Mina opens a separate note on a small public bench on Alder Close. She makes one space for Kit's answer and another for Mara's. She carries the note herself, so neither answer has to be passed as a message by someone who was not there. Salim and Ada agree to stay with her for both visits."
  "Mina opens a separate note on a small public bench on Alder Close." :pattern "prepare the shared walk with ?thing" :after #("check-joins") :reveal #(#(bench close.id) #(card bench) #(note bench)))
 (Beat "discuss" "discuss" ada.id
  "Ada traces the two possible orders with Mina. They can visit Kit on Wren Lane, return through Alder Close and visit Mara on Miller Row; or visit Mara first, return through the close and visit Kit. Both plans include both talks. The order changes where they finish and which answer Mina hears first."
  "Ada traces the two possible orders with Mina." :pattern "discuss the two orders with ?thing" :after #("prepare"))
 (Beat "choose-wren" "choose-wren" mina.id
  "Mina chooses Kit first. Ada and Salim agree to walk with her to Wren Lane, come back through Alder Close, and then go to Mara on Miller Row. Mina takes her own note from the bench. Choosing an order does not yet mean the group has reached Kit or heard either answer."
  "Mina chooses Kit first." :pattern "choose wren lane first with ?thing" :after #("discuss") :group "choice" :reveal #(#(note mina.id)))
 (Beat "walk-wren-first" "walk-wren-first" salim.id
  "Salim walks with Mina and Ada from Alder Close onto the joined Wren Lane. Mina carries her note and the visitor can follow. Kit is at their agreed public spot. Mara is still waiting on Miller Row; the group has not crossed directly between the two outer streets or heard either answer."
  "Salim walks with Mina and Ada from Alder Close onto the joined Wren Lane." :pattern "walk to wren lane first with ?thing" :after #("choose-wren") :reveal #(#(mina.id wren.id) #(ada.id wren.id) #(salim.id wren.id)))
 (Beat "ask-kit-first" "ask-kit-first" kit.id
  "Kit tells Mina that he noticed the shape of a leaf on the walk near Alder Close. Mina writes ‘Kit: leaf shape’ in his space and marks it first on her note. Ada and Salim hear the same answer beside her. Kit is describing one thing he noticed, not giving the group a leaf or promising to make a picture."
  "Kit tells Mina that he noticed the shape of a leaf on the walk near Alder Close." :pattern "ask kit what he noticed first with ?thing" :after #("walk-wren-first"))
 (Beat "return-after-kit" "return-after-kit" mina.id
  "Mina walks with Ada and Salim from Wren Lane back to Alder Close, carrying her note with Kit's answer. They have not yet visited Mara. Kit stays at the Wren Lane meeting place. Mina points out that this return uses the same checked join instead of inventing a direct road to Miller Row."
  "Mina walks with Ada and Salim from Wren Lane back to Alder Close, carrying her note with Kit's answer." :pattern "return through alder after kit with ?thing" :after #("ask-kit-first") :reveal #(#(mina.id close.id) #(ada.id close.id) #(salim.id close.id)))
 (Beat "walk-row-second" "walk-row-second" salim.id
  "Salim walks with Mina and Ada from Alder Close to the joined Miller Row. Mina still carries the note with Kit's answer; the space for Mara remains empty. Mara is at the agreed public place. The visitor can follow the group before asking her what she noticed."
  "Salim walks with Mina and Ada from Alder Close to the joined Miller Row." :pattern "continue to miller row with ?thing" :after #("return-after-kit") :reveal #(#(mina.id row.id) #(ada.id row.id) #(salim.id row.id)))
 (Beat "ask-mara-second" "ask-mara-second" mara.id
  "Mara tells Mina that she noticed the smell of warm bread near her bakehouse. Mina writes ‘Mara: bread smell’ in her space and marks it second. Salim and Ada hear it with her. Both answers now belong on the note in the order they were heard; Mara has not handed anyone bread or promised a meal."
  "Mara tells Mina that she noticed the smell of warm bread near her bakehouse." :pattern "ask mara what she noticed second with ?thing" :after #("walk-row-second"))
 (Beat "finish-row" "finish-row" mina.id
  "Mina reads her note on Miller Row: Kit noticed a leaf shape, then Mara noticed the smell of warm bread. Ada and Salim are with her at the second stop. The group visited both people and returned through Alder Close between them; Kit remains on Wren Lane."
  "Mina reads her note on Miller Row: Kit noticed a leaf shape, then Mara noticed the smell of warm bread." :pattern "finish the walk on miller row with ?thing" :after #("ask-mara-second") :group "ending")
 (Beat "choose-row" "choose-row" mina.id
  "Mina chooses Mara first. Salim and Ada agree to walk with her to Miller Row, come back through Alder Close, and then go to Kit on Wren Lane. Mina takes her own note from the bench. Choosing this order has not yet moved the group or supplied either neighbor's answer."
  "Mina chooses Mara first." :pattern "choose miller row first with ?thing" :after #("discuss") :group "choice" :reveal #(#(note mina.id)))
 (Beat "walk-row-first" "walk-row-first" salim.id
  "Salim walks with Mina and Ada from Alder Close onto the joined Miller Row. Mina carries her note and the visitor can follow. Mara is at the agreed public spot. Kit is still waiting on Wren Lane; the group has not crossed directly between the outer streets or heard either answer."
  "Salim walks with Mina and Ada from Alder Close onto the joined Miller Row." :pattern "walk to miller row first with ?thing" :after #("choose-row") :reveal #(#(mina.id row.id) #(ada.id row.id) #(salim.id row.id)))
 (Beat "ask-mara-first" "ask-mara-first" mara.id
  "Mara tells Mina that she noticed the smell of warm bread near her bakehouse. Mina writes ‘Mara: bread smell’ in her space and marks it first on the note. Ada and Salim hear the answer beside her. Mara describes something she noticed; she has not handed anyone bread or promised a meal."
  "Mara tells Mina that she noticed the smell of warm bread near her bakehouse." :pattern "ask mara what she noticed first with ?thing" :after #("walk-row-first"))
 (Beat "return-after-mara" "return-after-mara" mina.id
  "Mina walks with Ada and Salim from Miller Row back to Alder Close, carrying her note with Mara's answer. They have not yet visited Kit. Mara stays at the Miller Row meeting place. Mina points out that the return uses the checked join, not an invented direct road to Wren Lane."
  "Mina walks with Ada and Salim from Miller Row back to Alder Close, carrying her note with Mara's answer." :pattern "return through alder after mara with ?thing" :after #("ask-mara-first") :reveal #(#(mina.id close.id) #(ada.id close.id) #(salim.id close.id)))
 (Beat "walk-wren-second" "walk-wren-second" salim.id
  "Salim walks with Mina and Ada from Alder Close to the joined Wren Lane. Mina still carries the note with Mara's answer; the space for Kit remains empty. Kit is at the agreed public spot. The visitor can follow the group before asking him what he noticed."
  "Salim walks with Mina and Ada from Alder Close to the joined Wren Lane." :pattern "continue to wren lane with ?thing" :after #("return-after-mara") :reveal #(#(mina.id wren.id) #(ada.id wren.id) #(salim.id wren.id)))
 (Beat "ask-kit-second" "ask-kit-second" kit.id
  "Kit tells Mina that he noticed the shape of a leaf on the walk near Alder Close. Mina writes ‘Kit: leaf shape’ in his space and marks it second. Ada and Salim hear it with her. Both answers now belong on the note in the order they were heard; Kit has not given anyone a leaf or promised to make a picture."
  "Kit tells Mina that he noticed the shape of a leaf on the walk near Alder Close." :pattern "ask kit what he noticed second with ?thing" :after #("walk-wren-second"))
 (Beat "finish-wren" "finish-wren" mina.id
  "Mina reads her note on Wren Lane: Mara noticed the smell of warm bread, then Kit noticed a leaf shape. Ada and Salim are with her at the second stop. The group visited both people and returned through Alder Close between them; Mara remains on Miller Row."
  "Mina reads her note on Wren Lane: Mara noticed the smell of warm bread, then Kit noticed a leaf shape." :pattern "finish the walk on wren lane with ?thing" :after #("ask-kit-second") :group "ending")
 (Beat "ask-card" "ask-card" mina.id
  "Mina says the route card shows the two checked joins: each outer street touches Alder Close. The route for this walk returns through the close between visits. The card does not show whether Wren Lane and Miller Row meet somewhere else, and the group has not checked that question."
  "Mina says the route card shows the two checked joins: each outer street touches Alder Close." :pattern "ask ?thing about the route card" :after #("prepare"))
 (Beat "ask-note" "ask-note" mina.id
  "Mina says she will carry her own note and write an answer only after that person tells the group. Kit and Mara each have a separate space. The blank spaces do not say either person has already answered, and the group will not claim a gift or promise from a remembered detail."
  "Mina says she will carry her own note and write an answer only after that person tells the group." :pattern "ask ?thing about the note" :after #("prepare"))
 (Beat "ask-order" "ask-order" ada.id
  "Ada says the group can visit either person first, but will make both visits together. The choice changes the final street, not whether the second neighbor matters. At present neither answer has been heard and both spaces on Mina's note are blank."
  "Ada says the group can visit either person first, but will make both visits together." :pattern "ask ?thing about the order" :after #("discuss"))
 ) :rooms [close.id wren.id row.id] :cast {mina.id close.id salim.id close.id ada.id close.id kit.id wren.id mara.id row.id}
 :props {bench None card None note None}
 :local {bench (Entity "feature" "the Alder Close bench" #("bench") "A public place to prepare the walk.") card (Entity "feature" "Mina's route card" #("route card" "card") "A small card showing the two checked joins.") note (Entity "feature" "Mina's walk note" #("walk note" "note") "Mina's note has one space for each neighbor's answer.")}
 :fixtures [bench card note] :open-holders {bench "on"} :aliases {mina.id #("mina") salim.id #("salim") ada.id #("ada") kit.id #("kit") mara.id #("mara")}
 :answers {"which way did the group walk" route-answer "what does minas note say" note-answer "which streets join alder close" joins-answer} :village v))
(defclass CloseWalk [story-type]
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "walk-row-second") (not (in "return-after-kit" self.story))) "First return through Alder Close with Mina after visiting Kit.")
      (when (and (= beat.id "walk-wren-second") (not (in "return-after-mara" self.story))) "First return through Alder Close with Mina after visiting Mara.")
      (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-note") (or (in "ask-kit-first" self.story) (in "ask-mara-first" self.story))) (.play-beat (super) (beat._replace :reply (note-answer self)))
        (and (= beat.id "ask-order") (or (in "choose-row" self.story) (in "choose-wren" self.story))) (.play-beat (super) (beat._replace :reply (route-answer self)))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item note) (note-answer self)
        (= item bench) (if (= (.get self.positions note) bench) "The Alder Close bench holds Mina's note and her route card." "The route card remains on the bench; Mina carries her note.")
        (= item card) (joins-answer self)
        True (.description (super) item))))
(setv story-type CloseWalk entry-room close.id anchor-facts #("alder-close" "wren-lane" "miller-row" "mina-dari" "salim-dari" "ada-firth" "kit-vale" "mara-venn")
 walkthroughs {"finish-row" #("ask mina about the walk" "ask ada about wren lane" "ask salim about miller row" "check the two joins with mina" "prepare the shared walk with mina" "discuss the two orders with ada" "choose wren lane first with mina" "walk to wren lane first with salim" "go to wren lane" "ask kit what he noticed first with kit" "return through alder after kit with mina" "go to alder close" "continue to miller row with salim" "go to miller row" "ask mara what she noticed second with mara" "finish the walk on miller row with mina")
 "finish-wren" #("ask mina about the walk" "ask ada about wren lane" "ask salim about miller row" "check the two joins with mina" "prepare the shared walk with mina" "discuss the two orders with ada" "choose miller row first with mina" "walk to miller row first with salim" "go to miller row" "ask mara what she noticed first with mara" "return through alder after mara with mina" "go to alder close" "continue to wren lane with salim" "go to wren lane" "ask kit what he noticed second with kit" "finish the walk on wren lane with mina")})
(setv optional-walkthroughs {"finish-row" #("ask mina about the walk" "ask ada about wren lane" "ask salim about miller row" "check the two joins with mina" "prepare the shared walk with mina" "ask mina about the route card" "ask mina about the note" "discuss the two orders with ada" "ask ada about the order" "choose wren lane first with mina" "walk to wren lane first with salim" "go to wren lane" "ask kit what he noticed first with kit" "return through alder after kit with mina" "go to alder close" "continue to miller row with salim" "go to miller row" "ask mara what she noticed second with mara" "finish the walk on miller row with mina")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
