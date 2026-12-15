"The Mark on the Return Slip"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) room (village.fact "birchfield-reading-room") stamp (village.fact "birchfield-reading-room-kit-return-stamp") iona (village.one room.id "stewards") oona (village.fact "oona-bell") desk (village.fact "birchfield-reading-room-returns-desk") street (village.one room.id "street") slip "return-practice-slip" book "return-practice-book" copy "return-clean-slip")
(assert (= "public" (get room.fields "access") (get desk.fields "access")))
(assert (= room.id (stamp.one "owner")))
(assert (= room.id (get (village.initial-placement stamp.id) 0)))
(assert (stamp.allowed? "shift" iona.id))
(defn result-answer [w] (cond (in "finish-note" w.story) "Iona kept the first slip and added a clear written return note; Oona has the practice book." (in "finish-copy" w.story) "Iona stamped a clean replacement slip and kept the unclear first slip; Oona has the practice book." True "Iona has not finished the practice return record."))
(defn test-answer [w] (if (in "check-mark" w.story) "The first practice mark was hard to read; the group checked the book and the written return information." "The practice mark has not been checked."))
(defn tool-answer [w] "The return stamp belongs to the reading room; Iona handles it and keeps it at the room.")
(setv story-type
 (connected-story "The Mark on the Return Slip" room.id
 "At Birchfield Reading Room, Iona is showing Oona how a return slip can help a reader remember a book has come back. A practice stamp mark is hard to read. They can add a clear note to the first slip or make a fresh slip, but the record must still match the book they actually checked."
 "Check the practice return and agree how to make its record clear."
 {"finish-note" #("finish-note" "Iona adds a clear note to the first practice slip.") "finish-copy" #("finish-copy" "Iona makes a clear replacement slip and keeps the first.")}
 #((Beat "ask-iona" "ask-iona" iona.id
    "Iona brings the reading room return stamp from its hook. ‘I use this when a return is checked,’ she says. ‘Today Oona and I are practicing with this book and a slip, so nobody should confuse it with a real loan.’ She makes a mark on the practice slip, but one side is hard to see. Iona asks you to help check it before deciding what to do."
    "Iona made an unclear practice mark with the reading room return stamp." :pattern "ask ?thing about the return stamp" :reveal #(#(stamp.id iona.id) #(slip room.id) #(book room.id)))
   (Beat "ask-oona" "ask-oona" oona.id
    "Oona points to the slip. ‘I can see part of the mark, but I cannot read the whole thing,’ she says. Iona asks her not to guess the missing part. They can compare the slip with the practice book and the words Iona wrote before the stamp was used. Oona agrees that an unclear mark alone should not be treated as proof of a different return."
    "Oona could not read the whole mark and agreed not to guess its missing part." :pattern "ask ?thing about the mark" :after #("ask-iona"))
   (Beat "check-book" "check-book" oona.id
    "Oona reads the name on the practice book and finds the same name in Iona's writing on the slip. Iona shows her the written practice return line. They have checked these two things against each other; the faint stamp does not add a second book or a new date. Oona sets the book beside the slip so they can compare them while deciding what to change."
    "Oona matched the practice book to the written line on the slip." :pattern "check the practice book with ?thing" :after #("ask-oona"))
   (Beat "check-mark" "check-mark" iona.id
    "Iona points to the missing part of the stamp mark. She compares it with a clear practice mark on a separate piece of paper. The first mark is incomplete, so Oona was right not to read a full word from it. The written line and actual book can support a correction, but the faint mark should remain visible if the first slip is kept."
    "Iona confirmed that the first mark was incomplete and compared it with a clear example." :pattern "check the stamp mark with ?thing" :after #("check-book"))
   (Beat "ask-options" "ask-options" iona.id
    "Iona offers two ways to make the practice record clear. She can write a note beside the faint mark on the same slip, preserving the first mark. Or she can prepare a clean replacement, stamp it clearly, and keep the first slip with it so the change can be followed. Oona asks that the book name be checked again in either plan. Iona agrees."
    "Iona offered a written note or a clean stamped replacement with the first slip retained." :pattern "ask ?thing about the two ways" :after #("check-mark"))
   (Beat "test-note" "test-note" oona.id
    "Oona points to the clear space beside the faint mark. Iona writes a short practice line there without covering the first mark. Oona can read the line, then find the same name on the book. They agree that writing beside a mark makes a different kind of record from making a new stamp mark. Iona leaves the practice line visible while they test the other method."
    "A written line beside the faint mark can be read and checked against the book." :pattern "test the written line with ?thing" :after #("ask-options"))
   (Beat "test-copy" "test-copy" iona.id
    "Iona places a separate blank slip beside the first and stamps it with a clear mark. Oona reads the mark and compares the two pieces of paper. The clean slip does not yet name the book; it needs the checked writing before it can stand as the practice record. Iona keeps the first slip nearby so that a replacement will not hide what happened."
    "A clear mark on a separate slip still needs the checked book information." :pattern "test the clean slip with ?thing" :after #("test-note") :reveal #(#(copy room.id)))
   (Beat "agree-check" "agree-check" oona.id
    "Oona names the book again and points to the written practice return line. Iona confirms it against the book. They agree that the final record must describe this same practice return, and that the stamp is not evidence of a real return made by someone else. The group can now choose how to leave a readable record."
    "Oona and Iona confirmed the practice book and return line before choosing." :pattern "agree the checked return with ?thing" :after #("test-copy"))
   (Beat "choose-note" "choose-note" iona.id
    "You ask Iona to keep the first slip with the written note. She checks that the writing names the practice book, leaves the faint mark visible, and sets the extra slip aside as a test. Oona can read the note without pretending the first stamp came out clearly. Iona returns the stamp to its hook."
    "Iona kept the first slip with a written note and returned the stamp." :pattern "choose the written note with ?thing" :after #("agree-check") :group "plan" :reveal #(#(slip iona.id) #(stamp.id room.id)))
   (Beat "finish-note" "finish-note" oona.id
    "Oona reads the note to Iona, then takes the practice book. Iona keeps the first slip with the faint mark and clear written line. The clean test slip is set aside; it is not a second return. They have made the one practice record clear while preserving the first mark."
    "Iona kept the original slip with a clear note and Oona took the practice book." :pattern "finish the written record with ?thing" :after #("choose-note") :group "ending" :reveal #(#(book oona.id)))
   (Beat "choose-copy" "choose-copy" iona.id
    "You ask Iona to use the clean slip. She copies the checked book name and return line beside its clear mark, then puts the first slip with it. Oona checks both against the book. Iona returns the stamp to its hook; the two slips record one practice return, not two."
    "Iona prepared the clean slip and retained the first slip beside it." :pattern "choose the clean slip with ?thing" :after #("agree-check") :group "plan" :reveal #(#(slip iona.id) #(copy iona.id) #(stamp.id room.id)))
   (Beat "finish-copy" "finish-copy" oona.id
    "Oona reads the clear replacement and takes the practice book. Iona keeps the replacement together with the first slip, so another reader can see why it was made. The faint mark is not erased and the two slips still refer to the same practice return."
    "Iona kept both slips as one practice record and Oona took the practice book." :pattern "finish the clean record with ?thing" :after #("choose-copy") :group "ending" :reveal #(#(book oona.id)))
   (Beat "ask-practice" "ask-practice" iona.id
    "You ask whether the mark means a real reader has returned a book today. Iona says no: this is a practice record made for the lesson. She shows Oona the word practice written beside the book name. Oona says they should leave that word visible in either final plan. A clear stamp must not turn an example into a claim about someone else's loan."
    "Iona identified the slip as a practice record, not a real reader's return." :pattern "ask ?thing about the practice" :after #("ask-oona"))
   (Beat "ask-name" "ask-name" oona.id
    "Oona reads the book name slowly, then looks at Iona's writing. One letter is close to another, so she asks Iona to point to it on the book. They match the whole name rather than selecting only the letters that look clear. Iona says this is why the book itself is useful evidence when they fix the slip."
    "Oona matched the whole written name to the practice book." :pattern "ask ?thing about the book name" :after #("check-book"))
   (Beat "ask-faint" "ask-faint" iona.id
    "Iona holds the faint mark next to the clear example. The edge of the first mark is missing; the clear example shows the shape the stamp can make, but it does not fill in the missing mark on the original paper. Oona says she can explain what went wrong without drawing over the faint mark. Iona agrees to preserve what is actually there."
    "The clear example helps explain the faint mark but does not change the original." :pattern "ask ?thing about the faint mark" :after #("check-mark"))
   (Beat "ask-hook" "ask-hook" iona.id
    "Iona points to the usual hook for the stamp in the reading room. She brought it out for the practice and will return it there afterward. Oona asks whether a clear test mark means the stamp belongs to the visitor. Iona says no: the room owns the stamp, and its keeper decides whether to lend it. The paper records can be checked without taking the tool."
    "Iona will return the room's stamp to its usual hook." :pattern "ask ?thing about the hook" :after #("check-mark"))
   (Beat "ask-space" "ask-space" oona.id
    "Oona puts a finger in the blank space beside the faint mark and asks whether the note will fit. Iona writes the practice line without covering the mark or the book name. Oona reads from left to right and can still see the first mark. If the group keeps this slip, both the original and the added explanation will remain visible."
    "Oona found room for a note without covering the first mark." :pattern "ask ?thing about space on the slip" :after #("test-note"))
   (Beat "ask-clean" "ask-clean" oona.id
    "Oona points to the clean stamp mark and asks whether it can stand alone. Iona puts it next to the book. The mark is legible, but it does not say which book was checked. Oona agrees the name and practice line must be copied and checked before the new slip can serve as the record. A clear mark and a complete record are different things."
    "Oona found that the clean mark alone did not identify the book." :pattern "ask ?thing about the clean mark" :after #("test-copy"))
   (Beat "ask-first-slip" "ask-first-slip" iona.id
    "You ask why Iona would keep the first slip if she makes a clean one. ‘So we can see why there are two pieces of paper,’ she says. Oona puts them side by side and reads the same practice book name. Iona says she would keep them together as one record, rather than filing both as separate returns or hiding the first mistake."
    "Iona would retain the first slip with a replacement as evidence of the change." :pattern "ask ?thing about the first slip" :after #("test-copy"))
   (Beat "ask-count" "ask-count" oona.id
    "Oona counts the papers: one first slip and one clean slip. Then she counts the books: one practice book. Iona asks how many returns that means. ‘One,’ Oona says. The extra paper is a way to explain or replace a record, not another book coming back. Iona agrees to keep the papers together if the group chooses the replacement."
    "Oona counted two slips but only one practice book and one return." :pattern "ask ?thing how many returns" :after #("test-copy"))
   (Beat "ask-reading" "ask-reading" iona.id
    "Iona invites Oona to read each possible record. On the first slip, the note explains the return beside the faint mark. On the clean slip, the clear mark needs the book name and practice line written next to it. Oona says either can be readable if the information matches the book. Iona asks her to check the final choice once more."
    "Oona compared what a reader needs on each possible record." :pattern "ask ?thing about reading both records" :after #("agree-check"))
   (Beat "ask-erase" "ask-erase" oona.id
    "You ask whether the faint mark should be covered. Oona shakes her head. ‘Then the next person could not see why we added a note or made another slip,’ she says. Iona agrees to leave the mark visible and to keep the two papers together if they use the clean one. The correction should make the record easier to follow."
    "Oona wants the first mark visible so the correction can be understood." :pattern "ask ?thing about covering the mark" :after #("agree-check"))
   (Beat "ask-real" "ask-real" iona.id
    "Iona explains that a real return would need the room's own check before any record is made. This lesson uses a practice book, a practice line, and marks made here today. It does not change another reader's account or say that an unseen book has been returned. Oona puts the practice book next to its slips to keep that boundary clear."
    "The lesson records only its checked practice book, not another reader's return." :pattern "ask ?thing about a real return" :after #("agree-check"))
   (Beat "ask-choice" "ask-choice" oona.id
    "Oona says she likes that the first slip shows the faint mark and the new note together. Iona likes that a clean replacement can be read without looking closely, provided the first slip stays with it. Neither wants to lose the checked book name or count two returns. They invite you to choose which record to keep for the practice."
    "Oona and Iona stated their preferences and agreed on the evidence to retain." :pattern "ask ?thing which record to keep" :after #("agree-check"))
   (Beat "ask-owner" "ask-owner" iona.id
    "You ask to take the return stamp home. Iona says it belongs to the reading room. She can shift it or lend it when she chooses, but today she is using it here for the practice. The practice slips can be handled separately; taking the stamp is not part of either plan. She will put it back on its hook after the work."
    "Iona retained the reading room stamp for the practice and will return it to its hook." :pattern "ask ?thing who keeps the stamp" :after #("ask-iona")))
 :rooms [room.id desk.id street.id] :cast {iona.id room.id oona.id room.id}
 :props {stamp.id None slip None book None copy None}
 :local {slip (Entity "feature" "the first practice slip" #("first slip") "A practice return line and a faint stamp mark.") book (Entity "feature" "the practice book" #("book") "A book for matching to the practice return line.") copy (Entity "feature" "the clean practice slip" #("clean slip") "A separate slip for a clear practice mark.")}
 :fixtures [stamp.id slip book copy] :aliases {iona.id #("iona") oona.id #("oona")}
 :answers {"how was the return record made clear" result-answer "what did the group check" test-answer "who keeps the return stamp" tool-answer} :village village))
(setv entry-room room.id anchor-facts #("birchfield-reading-room-kit-return-stamp" "birchfield-reading-room" "birchfield-reading-room-returns-desk" "iona-bell" "oona-bell" "birch-walk")
 walkthroughs {"finish-note" #("ask iona about the return stamp" "ask oona about the mark" "check the practice book with oona" "check the stamp mark with iona" "ask iona about the two ways" "test the written line with oona" "test the clean slip with iona" "agree the checked return with oona" "choose the written note with iona" "finish the written record with oona") "finish-copy" #("ask iona about the return stamp" "ask oona about the mark" "check the practice book with oona" "check the stamp mark with iona" "ask iona about the two ways" "test the written line with oona" "test the clean slip with iona" "agree the checked return with oona" "choose the clean slip with iona" "finish the clean record with oona")})
(setv optional-walkthroughs {"finish-note" #("ask iona about the return stamp" "ask iona who keeps the stamp" "ask oona about the mark" "ask iona about the practice" "check the practice book with oona" "ask oona about the book name" "check the stamp mark with iona" "ask iona about the faint mark" "ask iona about the hook" "ask iona about the two ways" "test the written line with oona" "ask oona about space on the slip" "test the clean slip with iona" "ask oona about the clean mark" "ask iona about the first slip" "ask oona how many returns" "agree the checked return with oona" "ask iona about reading both records" "ask oona about covering the mark" "ask iona about a real return" "ask oona which record to keep" "choose the written note with iona" "finish the written record with oona")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
