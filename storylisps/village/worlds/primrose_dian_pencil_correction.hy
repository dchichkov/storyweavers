"Zo chooses how to correct a note after a check."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) pencil (v.fact "dian-webb-pencil") dian (v.one pencil.id "owner") home (v.one pencil.id "kept-at") road (v.one home.id "street") zo (v.fact "zo-webb") ella (v.fact "ella-webb") table "dian-correction-table" tray "dian-correction-tray" cover "dian-correction-cover" a "dian-correction-one" b "dian-correction-two" c "dian-correction-three" d "dian-correction-four" original "dian-correction-original" addendum "dian-correction-addendum" rest "dian-correction-note-rest")
(assert (= home.id (dian.one "home"))) (assert (in zo.id (dian.targets "child")))
(assert (in ella.id (dian.targets "parent"))) (assert (pencil.allowed? "lend" dian.id))
(assert (not (pencil.allowed? "take" zo.id))) (assert (= #(home.id "desk") (v.initial-placement pencil.id)))
(defn pencil-answer [w] (cond (= (.get w.positions pencil.id) zo.id) "Zo holds Dian's pencil under the agreed short loan." (= (.get w.positions pencil.id) dian.id) (if (or (in "return-change" w.story) (in "return-addendum" w.story)) "Dian holds her own returned pencil." "Dian holds her own pencil; Zo has not yet borrowed it.") (= (.get w.positions pencil.id) home.id) "Dian's pencil remains on the desk at home." True "The pencil has not been set out."))
(defn observation-answer [w] (cond (in "cover-pieces" w.story) "Zo and Dian saw four separate pieces in the tray; the pieces are now under the closed cover and not visible." (in "check-pieces" w.story) "Zo and Dian can see four separate pieces in the tray now." (in "prepare" w.story) "Four pieces are in the tray, but Zo and Dian have not yet checked them together." True "The pieces have not been set out."))
(defn correction-answer [w] (cond (in "change-original" w.story) "Zo changed their original note to FOUR PIECES; the extra card remains blank." (in "write-addendum" w.story) "Zo kept THREE PIECES on their original note and wrote a separate correction: CHECKED FOUR PIECES." (in "choose-change" w.story) "Zo chose to change their original note, but it still says THREE until they write." (in "choose-addendum" w.story) "Zo chose a separate correction, but the extra card is still blank until they write." True "Zo has not chosen how to correct the note."))
(defn original-answer [w] (cond (in "change-original" w.story) "Zo's original note now says FOUR PIECES." (in "prepare" w.story) "Zo's original note still says THREE PIECES." True "Zo has not set out their original note."))
(defn extra-answer [w] (cond (in "write-addendum" w.story) "The separate card says CHECKED FOUR PIECES." (in "prepare" w.story) "The separate card is blank." True "The separate card has not been set out."))
(defn ella-answer [w] (if (in "tell-ella" w.story) "Zo told Ella that they and Dian checked four pieces; Ella did not see them before they were covered." "Ella has not yet heard Zo's report of the check."))
(setv base (connected-story "Zo Corrects the Piece Note" road.id
 "Zo has written THREE PIECES on a note for a small paper game. Dian sees a tray waiting to be checked and offers her own pencil if Zo wants to correct the note. Ella is away for the check. Zo can change their original note or keep it and add a separate correction, but first they need to look at the actual pieces."
 "Check the pieces, let Zo choose the correction, and return Dian's pencil after its short loan."
 {"finish-change" #("original-note-corrected" "Zo changes their original note to four and returns Dian's pencil.") "finish-addendum" #("separate-correction-kept" "Zo keeps the old note with a separate correction and returns Dian's pencil.")}
 #(
 (Beat "ask-zo" "ask-zo" zo.id
 "Zo says the note is theirs and reads THREE PIECES. They wrote it before setting out the pieces. ‘I want to find out if my note is right before I change it,’ Zo says. Dian agrees that the note belongs to Zo and asks whether they want help checking. Zo says yes, but wants to decide how any correction is written."
 "Zo owns the note and wants to check it before deciding how to correct it." :pattern "ask ?thing about the note")
 (Beat "ask-dian" "ask-dian" dian.id
 "Dian says her green pencil is on the desk inside the family home. She can bring it outside and lend it to Zo for a short correction if they ask. The pencil is hers; neither Zo nor the visitor has been given it yet. Ella is away for the moment and will need an actual report before she can know what was checked."
 "Dian offers a possible short pencil loan and says Ella is away." :after #("ask-zo") :pattern "ask ?thing about the pencil")
 (Beat "bring-pencil" "bring-pencil" dian.id
 "Dian goes into her own family home and brings her actual green pencil from the desk to Violet Row. She holds it herself. She does not invite the visitor inside, and she has not yet handed the pencil to Zo. Zo has a folded note and a small group of paper game pieces."
 "Dian brings her own pencil outside and holds it herself." :after #("ask-dian") :pattern "bring the pencil with ?thing" :reveal #(#(pencil.id dian.id)))
 (Beat "prepare" "prepare" zo.id
 "Zo sets a small table at the side of Violet Row, leaving the public way clear. They put the original THREE PIECES note and a separate blank card on a note rest. Four individual paper pieces go into a tray; an empty closed cover sits beside it. Dian keeps her own pencil in hand. Ella is still away and has not seen the tray."
 "Zo places the original note, a blank card, and four separate pieces on the public table." :after #("bring-pencil") :pattern "prepare the pieces with ?thing" :reveal #(#(table road.id) #(tray table) #(cover table) #(rest table) #(original rest) #(addendum rest) #(a tray) #(b tray) #(c tray) #(d tray)))
 (Beat "read-note" "read-note" dian.id
 "Dian reads Zo's actual note: THREE PIECES. Zo confirms that is what they wrote, not necessarily what is in the tray. ‘The note is a claim we can check,’ Dian says. Zo asks her not to rub it out merely because the tray looks crowded. Dian agrees to look at the separate pieces together first."
 "Dian and Zo read the original note before checking the pieces." :after #("prepare") :pattern "read the original note with ?thing")
 (Beat "check-pieces" "check-pieces" zo.id
 "Zo points to the four individual paper pieces in the tray, moving a finger from one to the next without shifting any piece. Dian follows: one, two, three, four. Both see four pieces at the same time. Zo points back to THREE on the note. ‘That is my mistake,’ they say. Dian agrees that this check concerns these pieces, not every piece in the game."
 "Zo and Dian see four separate pieces and compare them with Zo's note saying three." :after #("read-note") :pattern "check the pieces with ?thing")
 (Beat "cover-pieces" "cover-pieces" dian.id
 "Dian puts the actual four pieces inside the separate closed cover so they will not blow away while Zo decides what to write. She does not remove any from the group. The pieces cannot be seen through the cover. Zo says they remember counting four, but cannot currently see them; Dian agrees to keep the distinction clear when Ella returns."
 "Dian covers the four pieces; their earlier count remains a result they saw, not a current view." :after #("check-pieces") :pattern "cover the pieces with ?thing" :reveal #(#(a cover) #(b cover) #(c cover) #(d cover)))
 (Beat "call-ella" "call-ella" dian.id
 "Dian calls Ella over from along Violet Row. Ella joins them at the public table. The cover is closed, and Ella has not seen the four pieces. She sees the note saying THREE and asks why they checked. Zo says they can tell her what happened without pretending she watched it."
 "Ella returns after the pieces were covered and has not seen the check." :after #("cover-pieces") :pattern "call ella to the table with ?thing" :reveal #(#(ella.id road.id)))
 (Beat "tell-ella" "tell-ella" zo.id
 "Zo tells Ella that they and Dian pointed to four separate pieces in the tray before Dian put them under the cover. Ella says, ‘I know that because you told me; I didn't see the count.’ She can still read the note saying THREE. Dian confirms Zo's report and leaves the cover closed."
 "Zo reports the four-piece check to Ella, who knows it from their report rather than her own view." :after #("call-ella") :pattern "tell ella the count with ?thing")
 (Beat "discuss" "discuss" zo.id
 "Zo considers two honest corrections. They could change the original note from THREE to FOUR, leaving the separate card blank. Or they could leave the original as a record of the mistake and write CHECKED FOUR PIECES on the separate card beside it. Ella says the second plan needs both cards kept together. Dian says either is Zo's choice and offers her pencil for the one writing job."
 "Zo considers changing the original note or adding a separate correction." :after #("tell-ella") :pattern "discuss the correction with ?thing")
 (Beat "ask-loan" "ask-loan" zo.id
 "Zo asks to borrow Dian's pencil for whichever correction they choose. Dian agrees to a short loan and asks Zo to return it directly afterward. The actual pencil remains in Dian's hand until she gives it to Zo. The visitor has not been offered it. Ella waits while Zo chooses."
 "Dian agrees to lend the pencil, but has not yet handed it to Zo." :after #("discuss") :pattern "ask dian for the pencil with ?thing")
 (Beat "lend-pencil" "lend-pencil" dian.id
 "Dian hands Zo her actual green pencil for the agreed correction. Zo accepts it and keeps it in hand. The original still says THREE, the separate card is still blank, and the four pieces remain inside the closed cover. A loan of the pencil does not choose which note Zo will write."
 "Dian gives Zo the actual pencil for the short correction loan." :after #("ask-loan") :pattern "lend the pencil to zo with ?thing" :reveal #(#(pencil.id zo.id)))
 (Beat "choose-change" "choose-change" zo.id
 "Zo chooses to change their original note to FOUR PIECES and leave the separate card blank. Dian and Ella understand the choice. The original still reads THREE right now: choosing to correct it has not yet changed the writing. Zo still holds Dian's borrowed pencil and the covered pieces stay out of view."
 "Zo chooses to change the original, but it still says THREE until they write." :after #("lend-pencil") :group "choice" :pattern "choose to change the original with ?thing")
 (Beat "change-original" "change-original" zo.id
 "Zo uses Dian's borrowed pencil to change their actual original note from THREE PIECES to FOUR PIECES. The separate card remains blank. Ella reads the changed note and says it matches the count Zo and Dian reported; she does not say she saw the covered pieces herself. Zo still holds the pencil until the agreed return."
 "Zo changes the original note to FOUR PIECES with the borrowed pencil." :after #("choose-change") :pattern "change the original note with ?thing")
 (Beat "check-change" "check-change" ella.id
 "Ella reads FOUR PIECES on Zo's actual original note and sees the separate card is blank. Zo says the new writing records the count they and Dian saw. Ella says she learned the count from Zo's report and the corrected note, not by seeing through the cover. Dian asks Zo to return the pencil when ready."
 "Ella checks the corrected original and does not claim a view of the covered pieces." :after #("change-original") :pattern "check the changed note with ?thing")
 (Beat "choose-addendum" "choose-addendum" zo.id
 "Zo chooses to keep the original THREE PIECES note as it was and add a separate correction beside it. Ella agrees that the cards should stay together so the old note cannot be mistaken for the current result. The separate card is still blank until Zo writes. Zo holds Dian's borrowed pencil."
 "Zo chooses a separate correction, but the new card is still blank." :after #("lend-pencil") :group "choice" :pattern "choose a separate correction with ?thing")
 (Beat "write-addendum" "write-addendum" zo.id
 "Zo writes CHECKED FOUR PIECES on the actual separate card with Dian's pencil. The original note still says THREE PIECES. Zo sets the correction beside it on the same rest so both can be read together. Ella points out that the correction describes the count they saw, while the covered pieces are not visible now."
 "Zo writes a separate correction and leaves the original three-piece note unchanged." :after #("choose-addendum") :pattern "write the separate correction with ?thing")
 (Beat "check-addendum" "check-addendum" ella.id
 "Ella reads the original THREE PIECES note and the adjacent CHECKED FOUR PIECES card. She says the second card makes the old mistake clear rather than claiming the first note was never there. Zo confirms that the pieces remain under the cover and that Ella knows the count from their report. Dian asks for her pencil back after the check."
 "Ella checks both adjacent cards and identifies the second as a correction." :after #("write-addendum") :pattern "check the separate correction with ?thing")
 (Beat "return-change" "return-change" zo.id
 "Zo hands the actual green pencil directly back to Dian, and Dian accepts it. The short loan is over. Zo's chosen note arrangement remains on the rest, and the four pieces remain under the closed cover. Ella has heard Zo's report but still has not seen through the cover."
 "Zo returns Dian's actual pencil and Dian accepts it." :after #("check-change") :reveal #(#(pencil.id dian.id)) :pattern "return the pencil after changing with ?thing")
 (Beat "return-addendum" "return-addendum" zo.id
 "Zo hands the actual green pencil directly back to Dian, and Dian accepts it. The short loan is over. Zo's chosen note arrangement remains on the rest, and the four pieces remain under the closed cover. Ella has heard Zo's report but still has not seen through the cover."
 "Zo returns Dian's actual pencil and Dian accepts it." :after #("check-addendum") :reveal #(#(pencil.id dian.id)) :pattern "return the pencil after adding with ?thing")
 (Beat "finish-change" "finish-change" dian.id
 "Zo's original note now says FOUR PIECES, the separate card remains blank, and Dian holds her returned pencil. Zo and Dian remember seeing four before the cover; Ella knows their reported result and does not claim a current view."
 "The original note is corrected and Dian has her pencil back." :after #("return-change") :pattern "finish the changed note with ?thing" :group "ending")
 (Beat "finish-addendum" "finish-addendum" dian.id
 "Zo's original THREE PIECES note and separate CHECKED FOUR PIECES card remain together on the rest. Dian holds her returned pencil. The four actual pieces remain under the cover, and Ella knows the result from Zo's report rather than from seeing them."
 "The original and separate correction remain together and Dian has her pencil back." :after #("return-addendum") :pattern "finish the separate correction with ?thing" :group "ending")
 (Beat "ask-pencil-place" "ask-pencil-place" dian.id "Dian answers about her pencil." "Dian answers about her pencil." :after #("bring-pencil") :pattern "ask ?thing where the pencil is")
 (Beat "ask-count-view" "ask-count-view" zo.id "Zo answers about the pieces." "Zo answers about the pieces." :after #("prepare") :pattern "ask ?thing what can be seen")
 (Beat "ask-correction" "ask-correction" zo.id "Zo answers about the correction." "Zo answers about the correction." :after #("discuss") :pattern "ask ?thing what correction was chosen")
 ) :rooms [road.id home.id] :closed [home.id] :cast {dian.id road.id zo.id road.id ella.id home.id} :props {pencil.id home.id table None tray None cover None a None b None c None d None original None addendum None rest None}
 :local {table (Entity "feature" "the piece check table" #("check table" "table") "A table at the side of Violet Row.") tray (Entity "feature" "the piece tray" #("piece tray" "tray") "A tray for separate game pieces.") cover (Entity "feature" "the closed piece cover" #("piece cover" "cover") "A closed cover for the checked pieces.") a (Entity "feature" "the first game piece" #("first piece") "One paper game piece.") b (Entity "feature" "the second game piece" #("second piece") "One paper game piece.") c (Entity "feature" "the third game piece" #("third piece") "One paper game piece.") d (Entity "feature" "the fourth game piece" #("fourth piece") "One paper game piece.") rest (Entity "feature" "the note reading rest" #("note rest" "rest") "A rest for Zo's note and a separate card.") original (Entity "feature" "Zo's original note" #("original note") "Zo's own note about the game pieces.") addendum (Entity "feature" "the separate correction card" #("correction card" "card") "A separate card Zo may use for a correction.")}
 :fixtures [pencil.id table tray cover a b c d original addendum rest] :open-holders {table "on" tray "on" rest "on"} :aliases {dian.id #("dian") zo.id #("zo") ella.id #("ella") pencil.id #("green pencil" "pencil")} :answers {"where is the pencil" pencil-answer "what can be seen" observation-answer "what correction was chosen" correction-answer "what does the original note say" original-answer "what does the separate card say" extra-answer "what does ella know" ella-answer} :village v))
(defclass DianCorrection [base]

 (defn play-beat [self beat] (cond (= beat.id "ask-pencil-place") (.play-beat (super) (beat._replace :reply (pencil-answer self))) (= beat.id "ask-count-view") (.play-beat (super) (beat._replace :reply (observation-answer self))) (= beat.id "ask-correction") (.play-beat (super) (beat._replace :reply (correction-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item pencil.id) (pencil-answer self) (= item original) (original-answer self) (= item addendum) (extra-answer self) True (.description (super) item))))
(setv travel-case "piece-note-travel-case")
(defn travel-answer [w]
 (cond
  (in "receive-piece-correction" w.story) "Zo has both cards together at the note rest again."
  (in "send-piece-correction" w.story) "Zo sent the correction to the Board Room. The old note is in its closed case until the correction comes back."
  True (correction-answer w)))
(defclass DianWithCorrection [DianCorrection]
 (setv entities (| DianCorrection.entities
        {addendum (._replace (get DianCorrection.entities addendum) :kind "item")
         travel-case (Entity "feature" "the closed case for the old count" #("old count case") "Zo's old note can wait in this closed case.")})
       starting-positions (| DianCorrection.starting-positions {travel-case None})
       fixtures (| (- DianCorrection.fixtures #{addendum}) #{travel-case})
       answers (| DianCorrection.answers {"where are zo's notes now" travel-answer})
       linked-epilogues #{"receive-piece-correction"}
       beats (+ DianCorrection.beats #(
         (Beat "send-piece-correction" "send-piece-correction" zo.id
          "Zo lifts their separate correction. 'Blythe asked how I kept the first count without leaving it for someone to read on its own,' they say. Zo slides the old note into a closed case and gives you the actual correction to show Blythe at the Board Room. Dian keeps her pencil. 'Bring this back when she's had a look.'"
          "Zo sent the separate correction to Blythe and put the old note in a closed case."
          :after #("return-addendum") :pattern "ask ?thing to send the correction to blythe"
          :reveal #(#(travel-case rest) #(original travel-case) #(addendum "pack")))
         (Beat "receive-piece-correction" "receive-piece-correction" zo.id
          "Zo takes back the correction. They open the case, lay the old note at the rest, and put the correction right beside it again. 'Good,' they say. 'Someone can see exactly where I changed my mind.'"
          "Zo put the two original cards back together after the visit."
          :after #("finish-addendum" "send-piece-correction") :carry #(addendum)
          :pattern "return the piece correction to ?thing"
          :reveal #(#(original rest) #(addendum rest) #(travel-case None))))))
 (defn take [self item]
  (when (and (= item addendum) (or (not (in "send-piece-correction" self.story))
                                   (in "receive-piece-correction" self.story)))
    (raise (RuleError "Ask Zo before taking their correction.")))
  (.take (super) item))
 (defn play-beat [self beat]
  (if (and (= beat.id "finish-addendum") (in "send-piece-correction" self.story))
    (.play-beat (super) (beat._replace
      :reply "Dian has her pencil back. Zo taps the closed case where the old note will wait. Ella remembers the count Zo reported, and you have the actual correction for Blythe."
      :reason "Zo kept their first note and made a separate correction, then sent the correction for Blythe to see."))
    (.play-beat (super) beat))))
(setv story-type DianWithCorrection entry-room road.id anchor-facts #("dian-webb-pencil" "dian-webb" "zo-webb" "ella-webb" "primrose-25-violet-row" "violet-row")
 walkthroughs {"finish-change" #("ask zo about the note" "ask dian about the pencil" "bring the pencil with dian" "prepare the pieces with zo" "read the original note with dian" "check the pieces with zo" "cover the pieces with dian" "call ella to the table with dian" "tell ella the count with zo" "discuss the correction with zo" "ask dian for the pencil with zo" "lend the pencil to zo with dian" "choose to change the original with zo" "change the original note with zo" "check the changed note with ella" "return the pencil after changing with zo" "finish the changed note with dian")
 "finish-addendum" #("ask zo about the note" "ask dian about the pencil" "bring the pencil with dian" "prepare the pieces with zo" "read the original note with dian" "check the pieces with zo" "cover the pieces with dian" "call ella to the table with dian" "tell ella the count with zo" "discuss the correction with zo" "ask dian for the pencil with zo" "lend the pencil to zo with dian" "choose a separate correction with zo" "write the separate correction with zo" "check the separate correction with ella" "return the pencil after adding with zo" "finish the separate correction with dian")})
(setv addendum-steps (get walkthroughs "finish-addendum")
      optional-walkthroughs {"finish-addendum" (+ (cut addendum-steps None -1)
        #("ask zo to send the correction to blythe" (get addendum-steps -1)))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
