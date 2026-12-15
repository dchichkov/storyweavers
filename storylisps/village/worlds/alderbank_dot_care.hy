"Rafi learns how to record Dot's care."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) dot (village.fact "alderbank-dot") scoop (village.fact "alderbank-dot-feed-scoop") jules (village.fact "jules-penn") rafi (village.fact "rafi-penn") elin (village.fact "elin-venn") home (village.one dot.id "home") street (village.one home.id "street") record "dot-feed-record" practice "dot-practice-beads" picture "dot-picture-card")
(assert (= (get dot.fields "species") "hen"))
(assert (= (dot.one "owner") jules.id))
(assert (= (scoop.one "owner") jules.id))
(assert (in dot.id (scoop.targets "used-with")))
(assert (not (scoop.allowed? "take" rafi.id)))
(assert (in rafi.id (jules.targets "child")))
(assert (= (get home.fields "access") "family"))
(setv entry-room street.id anchor-facts #("alderbank-dot" "alderbank-dot-feed-scoop" "jules-penn" "rafi-penn" "elin-venn" "alderbank-23-brook-turn" "brook-turn"))
(defn result [w] (cond (in "practice-end" w.story) "Rafi practiced one mark with beads and will ask Jules before recording the next feed." (in "picture-end" w.story) "Rafi made a picture cue and will ask Jules before recording the next feed." True "Jules and Rafi have not yet chosen how to practice the care record."))
(defn feed [w] (if (in "checked-feed" w.story) "Jules and Rafi checked Elin's dated note and heard her confirm that Dot was fed this morning. They did not give another feed." "The morning feed has not yet been checked."))
(setv story-type
 (connected-story "One Mark for Dot" street.id
  "Rafi has seen Dot's empty feed scoop inside and thinks the hen may need food. Jules owns Dot and the scoop; this morning he asked Elin to help with Dot while he was away. Before anyone feeds Dot again, Jules wants to check what Elin did. Dot stays in the family home, and Jules will go inside himself if a check is needed. Rafi wants a way to remember a completed feed next time."
  "Check whether Dot was fed, then choose a way for Rafi to practice the care record."
  {"practice-end" #("bead-practice" "Rafi practiced a care mark with beads.") "picture-end" #("picture-cue" "Rafi made a picture cue for the care record.")}
  #((Beat "heard" "ask-dot" jules.id
      "Jules says, ‘Dot is our hen. I asked Elin to feed it this morning while I was away. The empty scoop alone cannot tell us whether she did.’ Rafi wants to give Dot more, but Jules asks him to wait until they check. The scoop belongs to Jules and is kept inside; no one takes it from the family home."
      "An empty scoop alone does not say whether Dot was fed." :pattern "ask ?thing about dot")
    (Beat "asked-elin" "ask-feed" elin.id
      "Elin says Jules asked her to help and she fed Dot this morning. She wrote the day and feed on a card inside the home. Rafi asks whether the card has a mark for today. Elin says yes; Jules can check it and bring the card outside. They will leave Dot in its familiar place and will not feed it again for a test."
      "Elin reported a morning feed and a marked card." :after #("heard") :pattern "ask ?thing about the feed")
    (Beat "checked-feed" "check-record" jules.id
      "Jules goes inside and returns with the separate care card. He reads today's mark and asks Elin to confirm that she made it after feeding Dot. She does. Rafi points to the mark: ‘The scoop is empty because it was used, not because Dot missed the feed.’ Jules thanks Elin and says there is no reason to give another feed now."
      "The marked card and Elin's report agree that Dot was fed." :after #("asked-elin") :reveal #(#(record street.id)) :pattern "check the feed record with ?thing")
    (Beat "heard-rafi" "ask-record" rafi.id
      "Rafi wants to help remember next time. Jules says a mark should be made after a feed, by a person who knows it happened. Rafi can practice the idea with beads, or make a picture cue that reminds him to ask Jules. Neither activity feeds Dot, and Jules keeps responsibility for the scoop."
      "Rafi can practice a mark or make a picture cue." :after #("checked-feed") :pattern "ask ?thing about the record")
    (Beat "detail-dot" "detail-dot" jules.id
      "Jules says Dot is a hen and lives at the family home on Brook Turn. He is responsible for its care. He does not need to bring Dot into the street to settle the question of a feed. Rafi says he can wait outside while Jules checks the record inside."
      "The group discussed dot." :after #("heard-rafi") :pattern "ask ?thing about dot at home")
    (Beat "detail-scoop" "detail-scoop" jules.id
      "The feed scoop belongs to Jules and is kept at home for Dot. He uses it for the hen’s feed and may lend it, but Rafi may not take it without permission. The group will leave it inside. Jules says its empty state alone does not say when the last feed happened."
      "The group discussed scoop." :after #("heard-rafi") :pattern "ask ?thing about the scoop")
    (Beat "detail-empty" "detail-empty" rafi.id
      "Rafi saw the empty scoop and thought no food had been given. Elin asks what else could make a scoop empty. He thinks for a moment and says it could have been used and put away. Jules says that is why they checked Elin’s note before giving any more food."
      "The group discussed empty." :after #("heard-rafi") :pattern "ask ?thing why he thought dot was hungry")
    (Beat "detail-help" "detail-help" elin.id
      "Elin says Jules asked her to feed Dot while he was away. She used the scoop with his permission, then put it back and marked the care card after feeding. She did not take over all of Dot’s care. Jules thanks her for recording what she actually did."
      "The group discussed help." :after #("heard-rafi") :pattern "ask ?thing about helping dot")
    (Beat "detail-mark" "detail-mark" elin.id
      "Elin points to the mark for this morning on the card Jules brought out. She made it after the feed, not before. Rafi asks whether a mark made as a plan would mean the same thing. Elin says no: this record says what happened, so a future task should stay unmarked until done."
      "The group discussed mark." :after #("heard-rafi") :pattern "ask ?thing about the mark")
    (Beat "detail-day" "detail-day" jules.id
      "Jules reads the day beside Elin’s mark. A mark for another day would not settle whether Dot had been fed this morning. Rafi points to the same day and asks Elin if she wrote it. She confirms it. The two checks support the report for this feed, not every future feed."
      "The group discussed day." :after #("heard-rafi") :pattern "ask ?thing about the day")
    (Beat "detail-unknown" "detail-unknown" rafi.id
      "Rafi says he might not always see who feeds Dot. Jules asks what he should do then. Rafi suggests asking Jules or Elin before making a mark. Jules agrees: a blank or uncertain record calls for a question, not a guess and not an extra feed without asking."
      "The group discussed unknown." :after #("heard-rafi") :pattern "ask ?thing what if he does not know")
    (Beat "detail-bead" "detail-bead" jules.id
      "Jules offers a bead and a separate practice card. One space can stand for a feed that has happened; the starting place means they have not recorded it in the game. The bead is not food and will not go near Dot. Rafi can move it only when the practice story says the feed is complete."
      "The group discussed bead." :after #("heard-rafi") :pattern "ask ?thing about the practice bead")
    (Beat "detail-picture" "detail-picture" rafi.id
      "Rafi wants to draw Dot and Jules beside a blank space. The picture can remind him to ask a question, but cannot tell him on its own whether a real feed happened. Elin suggests adding the words “ask first.” Rafi can keep the drawing apart from the real care card."
      "The group discussed picture." :after #("heard-rafi") :pattern "ask ?thing about the picture")
    (Beat "detail-record" "detail-record" jules.id
      "Jules brought the real care card outside to show the mark. He will return it to the family home after the check, where the people who care for Dot can find it. A practice card or picture must stay separate so no one mistakes a game mark for a real feed."
      "The group discussed record." :after #("heard-rafi") :pattern "ask ?thing where the real record belongs")
    (Beat "detail-permission" "detail-permission" elin.id
      "Elin says Jules is Dot’s owner and asked her to help this morning. That offer was for the care they agreed, not permission for every visitor to enter the home or feed Dot. Rafi can ask Jules how to help next time. The visitor stays with the group on the public street."
      "The group discussed permission." :after #("heard-rafi") :pattern "ask ?thing who can feed dot")
    (Beat "detail-next" "detail-next" rafi.id
      "Rafi wants to be useful at the next feed. Jules says he can ask to watch and help record it, and Jules will decide what care is needed. Rafi will not use the scoop on his own. Elin likes that he has a clear way to offer help without making up a feed time."
      "The group discussed next." :after #("heard-rafi") :pattern "ask ?thing about next time")
    (Beat "detail-witness" "detail-witness" elin.id
      "Elin says she fed Dot herself and wrote the mark afterward. She did not merely see the empty scoop and infer a feed. Jules asks her to confirm that the mark is for this morning; she does. Rafi repeats the difference between seeing an empty scoop and hearing from the person who fed Dot."
      "The group discussed witness." :after #("heard-rafi") :pattern "ask ?thing what she saw")
    (Beat "detail-practice" "detail-practice" jules.id
      "Jules says Rafi can try making a mark for a story before helping with the real care record. They can also make a picture that prompts the right question. Neither changes what Dot ate today. Rafi asks to choose the way he wants to learn, and Jules agrees."
      "The group discussed practice." :after #("heard-rafi") :pattern "ask ?thing why practice helps")
    (Beat "detail-choice" "detail-choice" rafi.id
      "Rafi likes moving the bead because he can practice both a known feed and an unknown one. He also likes drawing Dot and a question to ask. Jules says there is time for one today. Both leave the real card with Jules and neither gives Dot extra food."
      "The group discussed choice." :after #("heard-rafi") :pattern "ask ?thing which reminder he wants")
    (Beat "detail-return" "detail-return" jules.id
      "Jules plans to take the real record back inside after Rafi finishes. Elin asks that the morning mark stay visible to the family. Jules agrees. Rafi can keep his own practice item, but he will not write a second mark on the real card for a feed that already happened."
      "The group discussed return." :after #("heard-rafi") :pattern "ask ?thing about returning the card")
    (Beat "practice-choice" "choose-beads" rafi.id
      "Rafi chooses the bead practice. Jules lays out a separate practice card and one bead. ‘Pretend a feed has happened,’ he says. Rafi moves the bead to the marked space. Jules asks what he should do if he did not see or hear that a real feed happened. ‘Ask you first,’ Rafi says."
      "Rafi chose a bead to practice recording one completed feed." :after #("heard-rafi") :group "practice" :reveal #(#(practice street.id)) :pattern "choose the bead practice with ?thing")
    (Beat "practice-test" "test-beads" jules.id
      "Jules changes the story: ‘This time we don't know whether the feed happened.’ Rafi leaves the bead at the start and asks Jules instead of moving it to the completed space. Elin says the empty scoop cannot answer that question by itself. They return the bead to the start after the practice."
      "Rafi left the practice mark at the start when the feed was unknown." :after #("practice-choice") :pattern "test the practice with ?thing")
    (Beat "practice-end" "finish-beads" rafi.id
      "Rafi keeps the practice card and bead, separate from Dot's real care record. Jules takes the real card back inside and keeps the scoop where it belongs. Dot has already been fed, and no extra food was given. Rafi can practice asking before making a mark; he has not taken over feeding."
      "Rafi kept a practice card; Jules kept the real care record." :after #("practice-test") :reveal #(#(practice rafi.id) #(record home.id)) :pattern "finish the bead practice with ?thing")
    (Beat "picture-choice" "choose-picture" rafi.id
      "Rafi chooses to draw a picture cue. He draws Dot beside Jules and a blank space for a mark. Elin asks what the picture means. ‘Ask Jules, then mark only after the feed,’ Rafi says. The drawing can remind him what to ask, but it is not proof that Dot was fed."
      "Rafi chose a picture cue rather than bead practice." :after #("heard-rafi") :group "practice" :reveal #(#(picture street.id)) :pattern "choose the picture cue with ?thing")
    (Beat "picture-test" "test-picture" elin.id
      "Elin points to the blank space and asks whether the picture alone means a feed happened. Rafi says no; he would ask Jules and check the real care card. He adds ‘ask first’ beside his drawing. Jules says the picture is a reminder, while the real mark records something that actually happened."
      "Rafi labeled the picture as a reminder, not proof of a feed." :after #("picture-choice") :pattern "test the picture with ?thing")
    (Beat "picture-end" "finish-picture" rafi.id
      "Rafi keeps the picture cue. Jules returns the real care card to the family home, where the scoop also stays. Dot has already been fed and has been left in its familiar place for the check. Elin is glad the note was checked; Rafi is glad he has a question he can ask next time."
      "Rafi kept the cue; Jules kept the real care record." :after #("picture-test") :reveal #(#(picture rafi.id) #(record home.id)) :pattern "finish the picture cue with ?thing"))
  :rooms [street.id home.id] :cast {jules.id street.id rafi.id street.id elin.id street.id}
  :props {scoop.id home.id record None practice None picture None}
  :local {record (Entity "item" "Dot's care record" #("care record" "record") "The real care card with Elin's mark for this morning.") practice (Entity "item" "the bead practice card" #("bead card" "practice") "A separate card and bead for practicing when to mark a feed.") picture (Entity "item" "the Dot picture cue" #("picture cue" "picture") "A drawing of Dot and Jules with a blank place and the words ask first.")}
  :fixtures [scoop.id record practice picture] :closed [home.id] :aliases {jules.id #("jules") rafi.id #("rafi") elin.id #("elin")}
  :answers {"was dot fed" feed "how did rafi practice" result "where is the care record" (fn [w] (at-item w record)) "where is the bead card" (fn [w] (at-item w practice)) "where is the picture cue" (fn [w] (at-item w picture))} :village village))
(setv walkthroughs {"practice-end" #("ask jules about dot" "ask elin about the feed" "check the feed record with jules" "ask rafi about the record" "choose the bead practice with rafi" "test the practice with jules" "finish the bead practice with rafi") "picture-end" #("ask jules about dot" "ask elin about the feed" "check the feed record with jules" "ask rafi about the record" "choose the picture cue with rafi" "test the picture with elin" "finish the picture cue with rafi")})
(setv optional-walkthroughs {"practice-end" #("ask jules about dot" "ask elin about the feed" "check the feed record with jules" "ask rafi about the record" "ask jules about dot at home" "ask jules about the scoop" "ask rafi why he thought dot was hungry" "ask elin about helping dot" "ask elin about the mark" "ask jules about the day" "ask rafi what if he does not know" "ask jules about the practice bead" "ask rafi about the picture" "ask jules where the real record belongs" "ask elin who can feed dot" "ask rafi about next time" "ask elin what she saw" "ask jules why practice helps" "ask rafi which reminder he wants" "ask jules about returning the card" "choose the bead practice with rafi" "test the practice with jules" "finish the bead practice with rafi")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
