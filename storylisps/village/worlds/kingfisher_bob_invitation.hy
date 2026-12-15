"Who Tells Bob's Story?"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) bob (v.fact "kingfisher-bob") liv (v.one bob.id "owner") home (v.one bob.id "home") road (v.one home.id "street") scoop (v.fact "kingfisher-bob-feed-scoop") mo (v.fact "mo-aster") vik (v.fact "vik-crow") table "bob-invite-table" board "bob-invite-board" tray "bob-invite-tray" old "bob-invite-first-card" new "bob-invite-correct-card" bag "bob-invite-liv-bag" display "bob-invite-picture-stand" picture "bob-invite-picture")
(assert (= "hen" (get bob.fields "species")))
(assert (= liv.id (scoop.one "owner")))
(assert (= bob.id (scoop.one "used-with")))
(assert (= home.id (get (v.initial-placement scoop.id) 0)))
(assert (= liv.id (mo.one "parent")))
(assert (in vik.id (liv.targets "neighbor")))
(defn card-answer [w] (cond (in "read-back" w.story) "Vik read the corrected card: Liv and Mo can share something about Bob, Liv's hen at home." (in "place-new" w.story) "The corrected card is on the board, but Vik has not yet read it back." (in "remove-old" w.story) "The first card is in the tray; the correction has not yet been placed on the board." (in "prepare" w.story) "The first card on the board says Bob will tell a story." True "The group has not yet set out the invitation board."))
(defn result-answer [w] (cond (in "tell-story" w.story) "Liv and Mo told Vik a short story about Bob. Liv kept her picture in her bag." (in "put-picture" w.story) "Liv showed Vik her picture of Bob, and put it back in her own bag." (in "show-picture" w.story) "Liv placed her picture on the stand for Vik to see; she has not yet put it away." True "The group has not yet told the story or shown the picture."))
(defn bob-answer [w] "Bob is Liv's hen at the family home. Liv's feed scoop is kept at the same home; the visitor has not been offered either.")
(setv story-type (connected-story "Who Tells Bob's Story?" road.id
 "Mo's invitation says Bob will tell a story, and Vik expects another person. Liv explains that Bob is her hen at home. Mo can replace the misleading card and ask Vik to read the new words, then Liv and Mo can tell a short story about Bob or Liv can show her own picture."
 "Correct the actual invitation and choose what Liv and Mo really share."
 {"finish-story" #("finish-story" "Liv and Mo tell a short story about Bob.") "finish-picture" #("finish-picture" "Liv shows her picture of Bob and puts it away.")}
 #(
 (Beat "ask-mo" "ask-mo" mo.id
  "Mo is making a small invitation for a neighborhood story moment on public Leat Road. The first card says ‘Bob will tell a story.’ Mo meant that the story would be about Bob, but wrote that Bob would speak. Mo wants Vik to read the actual card before deciding whether its words are clear."
  "Mo is making a small invitation for a neighborhood story moment on public Leat Road." :pattern "ask ?thing about the invitation")
 (Beat "ask-vik" "ask-vik" vik.id
  "Vik reads the card and says he thought Bob was a neighbor who would come and speak. He planned a place for Bob to stand. He does not know Bob and asks whether Mo meant to invite another person. Mo says they had better ask Liv before leaving the card as it is."
  "Vik reads the card and says he thought Bob was a neighbor who would come and speak." :pattern "ask ?thing about the card" :after #("ask-mo"))
 (Beat "ask-liv" "ask-liv" liv.id
  "Liv explains that Bob is her hen, not a person who agreed to speak. Bob is at their family home, and Liv's feed scoop is kept there for Bob. Liv is responsible for Bob and has not offered the hen or scoop to the visitor. Mo says the card should say who is actually offering to tell a story."
  "Liv explains that Bob is her hen, not a person who agreed to speak." :pattern "ask ?thing about bob" :after #("ask-vik"))
 (Beat "check-words" "check-words" mo.id
  "Mo reads ‘Bob will tell a story’ once more. It says Bob will speak, which is not what Mo intended. Liv says a story can be about Bob without being asked to come to the road. Vik agrees to help Mo change the words and to check the new card before placing it on the board."
  "Mo reads ‘Bob will tell a story’ once more." :pattern "check the card words with ?thing" :after #("ask-liv"))
 (Beat "prepare" "prepare" vik.id
  "Vik puts a small practice board on a table beside the public way, clear of the path. Mo places the first invitation on the board. A separate waiting tray and blank card are beside it. Liv keeps a small picture of Bob in her own bag; Bob and the feed scoop remain at the family home."
  "Vik puts a small practice board on a table beside the public way, clear of the path." :pattern "prepare the invitation board with ?thing" :after #("check-words") :reveal #(#(table road.id) #(board table) #(tray table) #(old board) #(new tray) #(bag table) #(display table) #(picture bag) #(bob.id home.id) #(scoop.id home.id)))
 (Beat "compare-names" "compare-names" mo.id
  "Mo points to three names: Bob is the hen being described, while Liv and Mo are the people who may choose whether to speak. Vik says a reader cannot infer that from the first card. Liv offers to tell a short story with Mo if Mo wants; neither person has yet chosen the final activity."
  "Mo points to three names: Bob is the hen being described, while Liv and Mo are the people who may choose whether to speak." :pattern "compare the names and roles with ?thing" :after #("prepare"))
 (Beat "remove-old" "remove-old" mo.id
  "Mo lifts the actual first invitation off the public board and places it in the separate waiting tray. Vik checks that the board no longer displays the claim that Bob will speak. Mo keeps the first card as a record of the words that caused the confusion, rather than quietly treating them as already corrected."
  "Mo lifts the actual first invitation off the public board and places it in the separate waiting tray." :pattern "set the first card aside with ?thing" :after #("compare-names") :reveal #(#(old tray)))
 (Beat "write-new" "write-new" mo.id
  "Mo writes on the separate blank card: ‘Liv and Mo can share something about Bob, Liv's hen. Bob stays at home.’ Liv agrees to that description. Vik has not yet read the new card from his place, and the group has not chosen between telling the story and showing Liv's picture."
  "Mo writes on the separate blank card: ‘Liv and Mo can share something about Bob, Liv's hen." :pattern "write the corrected card with ?thing" :after #("remove-old"))
 (Beat "place-new" "place-new" mo.id
  "Mo puts the corrected card on the invitation board. The first card stays in the waiting tray. Liv points out that the new card names the people who can speak, identifies Bob as her hen, and leaves Bob at home. Vik can now read the card without being told what Mo meant."
  "Mo puts the corrected card on the invitation board." :pattern "place the corrected card with ?thing" :after #("write-new") :reveal #(#(new board)))
 (Beat "read-back" "read-back" vik.id
  "Vik reads the actual new card from his place. He says Liv and Mo may share something about Bob, and Bob is Liv's hen at home. He no longer expects Bob to come or speak. Mo thanks him for reading the words rather than guessing; the group can now decide what they want to share."
  "Vik reads the actual new card from his place." :pattern "read the corrected card with ?thing" :after #("place-new"))
 (Beat "check-picture" "check-picture" liv.id
  "Liv describes a separate small picture of Bob in her bag. She can hold it and show it to Vik herself; she is not offering the picture for the visitor to take. The image is a picture, not Bob, and showing it does not imply Bob will leave the family home."
  "Liv describes a separate small picture of Bob in her bag." :pattern "ask ?thing about the picture" :after #("read-back"))
 (Beat "hear-story" "hear-story" mo.id
  "Mo wants to tell Vik about one quiet time watching Bob take a few steps near the home. Liv says she remembers that moment too and is willing to help tell it. They can tell that story now, or Liv can show her picture instead. No one needs to promise both activities."
  "Mo wants to tell Vik about one quiet time watching Bob take a few steps near the home." :pattern "ask ?thing about the short story" :after #("read-back"))
 (Beat "discuss" "discuss" liv.id
  "Liv and Mo consider the two actual choices. They can speak a short account together, with Liv's picture staying in her bag, or Liv can show the separate picture on her stand while Mo points out that it is an image of Bob. Vik is happy with either. The corrected card does not promise the hen will appear in either plan."
  "Liv and Mo consider the two actual choices." :pattern "discuss what to share with ?thing" :after #("hear-story"))
 (Beat "choose-story" "choose-story" mo.id
  "Mo chooses the short story and Liv agrees to tell it together. The picture remains in Liv's bag. The group has chosen a plan, but has not yet told the story; Vik waits beside the corrected invitation board."
  "Mo chooses the short story and Liv agrees to tell it together." :pattern "choose to tell the story with ?thing" :after #("discuss") :group "choice")
 (Beat "tell-story" "tell-story" liv.id
  "Liv says Bob took a few slow steps near home; Mo adds that they waited quietly and let the hen choose where to go. Vik hears a story told by Liv and Mo, not a speech by Bob. The corrected card remains on the board and the separate picture stays with Liv."
  "Liv says Bob took a few slow steps near home; Mo adds that they waited quietly and let the hen choose where to go." :pattern "tell the story about bob with ?thing" :after #("choose-story"))
 (Beat "finish-story" "finish-story" vik.id
  "Vik repeats that Liv and Mo told the story about Bob, their hen at home. The corrected card remains on the board and the first card is in the waiting tray. Liv keeps her picture and the feed scoop stays at home. The story has actually been told."
  "Vik repeats that Liv and Mo told the story about Bob, their hen at home." :pattern "finish the spoken story with ?thing" :after #("tell-story") :group "ending")
 (Beat "choose-picture" "choose-picture" liv.id
  "Liv chooses to show her own picture on the stand while Mo explains what it shows. Mo agrees. Vik will be able to look without handling the picture or visiting the family home. The picture stays in Liv's bag until she actually takes it out for the showing."
  "Liv chooses to show her own picture on the stand while Mo explains what it shows." :pattern "choose to show the picture with ?thing" :after #("discuss") :group "choice")
 (Beat "show-picture" "show-picture" liv.id
  "Liv takes her separate picture from her bag and places it on the stand for Vik. Mo says it shows Bob, Liv's hen, who is at home. Vik sees the image and does not mistake it for the live hen. Liv remains beside her picture; the corrected invitation stays on the board."
  "Liv takes her separate picture from her bag and places it on the stand for Vik." :pattern "show the picture of bob with ?thing" :after #("choose-picture") :reveal #(#(picture display)))
 (Beat "put-picture" "put-picture" liv.id
  "Liv puts her picture back into her own bag after Vik has seen it. She has not given it away or asked the visitor to carry it. The card on the board still names Liv and Mo as people who can share something about Bob, and the first card remains in the waiting tray."
  "Liv puts her picture back into her own bag after Vik has seen it." :pattern "put the picture back with ?thing" :after #("show-picture") :reveal #(#(picture bag)))
 (Beat "finish-picture" "finish-picture" vik.id
  "Vik says Liv showed her picture and Mo explained that Bob is her hen at home. Liv's picture is back in her bag; Bob and the feed scoop remain at the family home. The corrected card stays on the board and the old card is kept separately."
  "Vik says Liv showed her picture and Mo explained that Bob is her hen at home." :pattern "finish the picture showing with ?thing" :after #("put-picture") :group "ending")
 (Beat "ask-first" "ask-first" vik.id
  "Vik says the first card said Bob would speak, which led him to expect a person. Mo has moved it to the separate waiting tray. The group can keep the old words visible there without showing them as the final invitation."
  "Vik says the first card said Bob would speak, which led him to expect a person." :pattern "ask ?thing about the first card" :after #("remove-old"))
 (Beat "ask-bob" "ask-bob" liv.id
  "Liv says Bob is her hen at the family home on Leat Road. The public-road invitation does not require moving Bob or opening the family home. Liv owns Bob's feed scoop and keeps it there; no one has offered the scoop to the visitor."
  "Liv says Bob is her hen at the family home on Leat Road." :pattern "ask ?thing about bobs place" :after #("ask-liv"))
 (Beat "ask-card" "ask-card" mo.id
  "Mo says the new card names Liv and Mo as people who can share something about Bob, and says Bob is Liv's hen at home. Vik should read those actual words before the group treats the correction as understood."
  "Mo says the new card names Liv and Mo as people who can share something about Bob, and says Bob is Liv's hen at home." :pattern "ask ?thing about the new card" :after #("place-new"))
 ) :rooms [road.id home.id] :closed [home.id] :cast {liv.id road.id mo.id road.id vik.id road.id bob.id home.id}
 :props {scoop.id home.id table None board None tray None old None new None bag None display None picture None}
 :local {table (Entity "feature" "the invitation table" #("invitation table" "table") "A small table at the side of the public way.") board (Entity "feature" "the invitation board" #("invitation board" "board") "The board for the current invitation.") tray (Entity "feature" "the old card tray" #("old card tray" "tray") "The separate place for the first card.") old (Entity "feature" "the first invitation" #("first invitation" "first card") "Mo's first invitation.") new (Entity "feature" "the corrected invitation" #("corrected invitation" "corrected card") "Mo's separate corrected card.") bag (Entity "feature" "Liv's picture bag" #("picture bag" "bag") "Liv's own bag for her picture, placed on the table.") display (Entity "feature" "the picture stand" #("picture stand" "stand") "The stand where Liv may show her picture.") picture (Entity "feature" "Liv's picture of Bob" #("picture of bob" "picture") "Liv's separate small picture, kept in her bag.")}
 :fixtures [scoop.id table board tray old new bag display picture] :open-holders {table "on" board "on" tray "in" bag "in" display "on"} :aliases {liv.id #("liv") mo.id #("mo") vik.id #("vik") bob.id #("bob") scoop.id #("feed scoop")}
 :answers {"what does the invitation say" card-answer "what did they share about bob" result-answer "where is bob" bob-answer} :village v))
(defclass BobInvitation [story-type]
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "read-back") (not (in "place-new" self.story))) "First place the corrected card on the board with Mo.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "check-picture") (in "put-picture" self.story)) (.play-beat (super) (beat._replace :reply "Liv says she showed Vik her picture and then put it back in her own bag."))
        (and (= beat.id "check-picture") (in "show-picture" self.story)) (.play-beat (super) (beat._replace :reply "Liv says her picture is on the stand for Vik to see; she will put it back in her bag."))
        (and (= beat.id "ask-card") (in "read-back" self.story)) (.play-beat (super) (beat._replace :reply "Mo says Vik read the corrected card: Liv and Mo may share something about Bob, Liv's hen at home."))
        (and (= beat.id "ask-first") (in "read-back" self.story)) (.play-beat (super) (beat._replace :reply "Vik says the first card is in the tray; he read the corrected card on the board and knows who may speak."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item old) (if (= (.get self.positions old) board) "The first card on the board says Bob will tell a story." "The first card is in the waiting tray; it says Bob will tell a story.")
        (= item new) (if (= (.get self.positions new) board) "The corrected card on the board says Liv and Mo can share something about Bob, Liv's hen at home." "The separate corrected card is not yet on the board.")
        (= item board) (cond (= (.get self.positions old) board) "The board holds the first card saying Bob will speak." (= (.get self.positions new) board) "The board holds the corrected card naming Liv and Mo as the people who may speak." True "The board is clear while Mo prepares a correction.")
        (= item tray) (cond (and (= (.get self.positions old) tray) (= (.get self.positions new) tray)) "The tray holds the first card and the separate card for correction." (= (.get self.positions old) tray) "The tray holds the first card; the corrected card is on the board." True "The tray holds the separate card for correction.")
        (= item picture) (if (= (.get self.positions picture) display) "Liv placed her picture of Bob on the stand for Vik to see." "Liv's separate picture is in her bag.")
        (= item bag) (if (= (.get self.positions picture) bag) "Liv's bag holds her picture of Bob." "Liv's bag is empty while her picture is on the stand.")
        True (.description (super) item))))
(setv story-type BobInvitation entry-room road.id anchor-facts #("kingfisher-bob" "kingfisher-bob-feed-scoop" "kingfisher-23-leat-road" "leat-road" "liv-aster" "mo-aster" "vik-crow")
 walkthroughs {"finish-story" #("ask mo about the invitation" "ask vik about the card" "ask liv about bob" "check the card words with mo" "prepare the invitation board with vik" "compare the names and roles with mo" "set the first card aside with mo" "write the corrected card with mo" "place the corrected card with mo" "read the corrected card with vik" "ask liv about the picture" "ask mo about the short story" "discuss what to share with liv" "choose to tell the story with mo" "tell the story about bob with liv" "finish the spoken story with vik")
 "finish-picture" #("ask mo about the invitation" "ask vik about the card" "ask liv about bob" "check the card words with mo" "prepare the invitation board with vik" "compare the names and roles with mo" "set the first card aside with mo" "write the corrected card with mo" "place the corrected card with mo" "read the corrected card with vik" "ask liv about the picture" "ask mo about the short story" "discuss what to share with liv" "choose to show the picture with liv" "show the picture of bob with liv" "put the picture back with liv" "finish the picture showing with vik")})
(setv optional-walkthroughs {"finish-story" #("ask mo about the invitation" "ask vik about the card" "ask liv about bob" "ask liv about bobs place" "check the card words with mo" "prepare the invitation board with vik" "compare the names and roles with mo" "set the first card aside with mo" "ask vik about the first card" "write the corrected card with mo" "place the corrected card with mo" "ask mo about the new card" "read the corrected card with vik" "ask liv about the picture" "ask mo about the short story" "discuss what to share with liv" "choose to tell the story with mo" "tell the story about bob with liv" "finish the spoken story with vik")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
