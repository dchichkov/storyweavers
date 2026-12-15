"Two Faces at Reed Rail"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) rail (v.fact "kingfisher-bird-hide-reed-rail") hide (v.one rail.id "building") road (v.one hide.id "street") salma (v.one hide.id "stewards") fia (v.fact "fia-saab") rami (v.fact "rami-saab") clip (v.fact "kingfisher-bird-hide-reed-rail-spring-clip") table "rail-face-table" short "rail-face-short-stand" wide "rail-face-wide-stand" blue-place "rail-face-blue-place" yellow-place "rail-face-yellow-place" card "rail-face-folded-card" note "rail-face-note")
(assert (= "public" (get rail.fields "access")))
(assert (= "public" (get hide.fields "access")))
(assert (hide.allowed? "manage" salma.id))
(assert (clip.allowed? "shift" salma.id))
(assert (= rail.id (get (v.initial-placement clip.id) 0)))
(assert (in fia.id (salma.targets "child")))
(assert (in rami.id (salma.targets "child")))
(defn views-answer [w] (cond (in "check-exchange" w.story) "At first Fia saw blue and Rami saw yellow. After they exchanged places Fia saw yellow and Rami saw blue, while the card stayed still." (in "check-second" w.story) "Fia saw blue from her place and Rami saw yellow from his; they have not checked after changing places." (in "check-first" w.story) "Fia saw blue from her place; Rami has not yet checked from his." True "Neither checked view has yet been recorded for this game."))
(defn card-answer [w] (cond (in "open-card" w.story) "The open card is on the wide stand, showing blue and yellow together. The hide clip is back at Reed Rail." (in "clip-card" w.story) "The folded card is held in the hide clip on the short stand, with blue and yellow facing opposite sides." (in "prepare" w.story) "The folded card is on the table, not yet clipped." True "The group has not yet set out the card at the rail."))
(defn player-answer [w] (cond (in "check-exchange" w.story) "Fia is at the yellow viewing place and Rami is at the blue viewing place." (in "change-places" w.story) "Fia and Rami exchanged places, but have not checked their new views yet." (in "clip-card" w.story) "Fia is at the blue viewing place and Rami is at the yellow viewing place." True "The group has not yet checked both viewing places."))
(setv story-type (connected-story "Two Faces at Reed Rail" road.id
 "Fia sees blue and Rami sees yellow on the same folded card. At the public Reed Rail, Salma holds the card still with the hide's spring clip while the children check opposite faces and exchange viewing places. Fia can leave the folded game for another player or open the card to show both colors together."
 "Check two actual viewing places and exchange them, then decide whether the next player sees a question or its answer."
 {"finish-folded" #("finish-folded" "The folded card stays clipped for a two-side game.") "finish-open" #("finish-open" "The open card shows both colors together on the stand.")}
 #(
 (Beat "ask-salma" "ask-salma" salma.id
  "Salma welcomes you on Leat Road. At the public bird hide, Fia and Rami have brought a folded card for a small guessing game. Each says the card shows a different color. Salma suggests that they look at how they are holding it before either calls the other wrong."
  "Salma welcomes you on Leat Road." :pattern "ask ?thing about the rail")
 (Beat "ask-fia" "ask-fia" fia.id
  "Fia says she saw blue on the side of the card that faced her when it was folded. She does not say what was on the side Rami saw. She would like the next player to be able to try the same question without being told the answer too soon."
  "Fia says she saw blue on the side of the card that faced her when it was folded." :pattern "ask ?thing about the blue side" :after #("ask-salma"))
 (Beat "ask-rami" "ask-rami" rami.id
  "Rami says he saw yellow while sitting on the other side of the same folded card. He thought Fia must be mistaken until she explained where she was sitting. He is willing to check whether both accounts can be true at once, and does not need an answer about any bird outside."
  "Rami says he saw yellow while sitting on the other side of the same folded card." :pattern "ask ?thing about the yellow side" :after #("ask-fia"))
 (Beat "visit" "visit" salma.id
  "Salma brings the group to the public Reed Rail inside the bird hide. The small spring clip belongs to the hide and is kept at this rail. She can shift it for the game and will return it. Fia and Rami bring their separate folded card and two empty places for showing it."
  "Salma brings the group to the public Reed Rail inside the bird hide." :pattern "visit the reed rail with ?thing" :after #("ask-rami") :reveal #(#(salma.id rail.id) #(fia.id rail.id) #(rami.id rail.id)))
 (Beat "prepare" "prepare" salma.id
  "At the rail Salma puts the hide's spring clip on a short stand. Fia places the folded card on a separate table with its blue face toward her and its yellow face toward Rami. The two faces are on opposite sides of one folded card. A second stand and a small tray are empty; the clip has not yet fastened the card."
  "At the rail Salma puts the hide's spring clip on a short stand." :pattern "prepare the rail game with ?thing" :after #("visit") :reveal #(#(table rail.id) #(short rail.id) #(wide rail.id) #(blue-place rail.id) #(yellow-place rail.id) #(card table) #(note table) #(clip.id short) #(fia.id blue-place) #(rami.id yellow-place)))
 (Beat "check-card" "check-card" fia.id
  "Fia points to the fold and the blue face turned toward her. Rami can see the yellow face from his side. The card has not been opened or turned around. Salma asks the visitor to keep the separate claims in mind: blue from Fia's place, yellow from Rami's place."
  "Fia points to the fold and the blue face turned toward her." :pattern "check the folded card with ?thing" :after #("prepare"))
 (Beat "check-clip" "check-clip" salma.id
  "Salma shows the hide's spring clip. She may shift it, but it is not offered for the visitor to take away. She can use it to hold the top edge of the folded card on the short stand, leaving both faces visible from opposite sides. The clip is a holder for the game, not a mark on the card."
  "Salma shows the hide's spring clip." :pattern "check the rail clip with ?thing" :after #("check-card"))
 (Beat "clip-card" "clip-card" salma.id
  "Salma takes the spring clip from the stand, closes it over the top edge of the folded card, and holds the card on the short stand. The card is now in the clip; its blue face still points to Fia and yellow to Rami. Salma leaves space for each person to stay at the place from which they first looked."
  "Salma takes the spring clip from the stand, closes it over the top edge of the folded card, and holds the card on the short stand." :pattern "clip the folded card with ?thing" :after #("check-clip") :reveal #(#(card clip.id)))
 (Beat "check-first" "check-first" fia.id
  "Fia checks from her original place and sees blue. Rami remains on his own side. Fia says ‘blue from here’ rather than ‘blue from every place.’ Salma asks Rami to check his actual side next, without turning or opening the card in between."
  "Fia checks from her original place and sees blue." :pattern "check the card from fias place with ?thing" :after #("clip-card"))
 (Beat "check-second" "check-second" rami.id
  "Rami checks from his original place and sees yellow. The clipped card has not moved between their looks. He tells Fia that her blue and his yellow can both be right because the two faces point in opposite directions. They have not yet tested what either person would see after changing places."
  "Rami checks from his original place and sees yellow." :pattern "check the card from ramis place with ?thing" :after #("check-first"))
 (Beat "change-places" "change-places" salma.id
  "Salma asks Fia and Rami to walk around the stand and exchange places. The clipped card and its two faces do not turn. Fia reaches Rami's old place; Rami reaches Fia's old place. They can now check whether the color follows the person or the side of the card."
  "Salma asks Fia and Rami to walk around the stand and exchange places." :pattern "exchange the viewing places with ?thing" :after #("check-second") :reveal #(#(fia.id yellow-place) #(rami.id blue-place)))
 (Beat "check-exchange" "check-exchange" fia.id
  "Fia now sees yellow from Rami's old place, and Rami sees blue from Fia's old place. The two faces stayed where they were while the people moved. Fia says the answer follows the side being viewed here, not which person is looking. That does not make a claim about any other object in the hide."
  "Fia now sees yellow from Rami's old place, and Rami sees blue from Fia's old place." :pattern "check both exchanged views with ?thing" :after #("change-places"))
 (Beat "compare" "compare" rami.id
  "Rami repeats the evidence: at first Fia saw blue and he saw yellow; after they exchanged places, Fia saw yellow and he saw blue. Neither initial account had to be wrong. Salma says their test used the actual two-faced card and the places they tried, not on guessing how a different card might be made."
  "Rami repeats the evidence: at first Fia saw blue and he saw yellow; after they exchanged places, Fia saw yellow and he saw blue." :pattern "compare the two accounts with ?thing" :after #("check-exchange"))
 (Beat "discuss" "discuss" fia.id
  "Fia offers two ways to leave their own card. The group can keep it folded in the clip on the short stand, so the next player can try the two opposite views. Or Salma can open the card and place it on the second stand so both colors are visible together. The first preserves a question; the second reveals the arrangement."
  "Fia offers two ways to leave their own card." :pattern "discuss the next game with ?thing" :after #("compare"))
 (Beat "choose-folded" "choose-folded" fia.id
  "Fia chooses to leave the card folded for another player. Rami agrees to let the next player look from both sides before hearing their explanation. Salma agrees that the hide clip can remain at the rail holding this card for the game. The card is already in that clip, but a final check is still needed."
  "Fia chooses to leave the card folded for another player." :pattern "choose the folded game with ?thing" :after #("discuss") :group "choice")
 (Beat "leave-folded" "leave-folded" salma.id
  "Salma checks the actual card in the spring clip on the short stand. Blue faces Fia's original side and yellow faces Rami's original side. The second stand is empty. The card can be viewed from each side without treating either view as the whole card. Salma keeps the hide clip at the rail."
  "Salma checks the actual card in the spring clip on the short stand." :pattern "check the folded game with ?thing" :after #("choose-folded"))
 (Beat "finish-folded" "finish-folded" rami.id
  "Rami checks the clipped folded card and both viewing places. He can invite a next player to compare the sides, while Salma remains responsible for the hide's clip. The card is not a bird sighting or a claim about the view through the reeds."
  "Rami checks the clipped folded card and both viewing places." :pattern "finish the folded rail game with ?thing" :after #("leave-folded") :group "ending")
 (Beat "choose-open" "choose-open" fia.id
  "Fia chooses to reveal both colors together. Rami agrees that this will give away the surprise but make their explanation immediately visible. Salma will release the hide clip and open the card onto the second stand, then return the clip to its place at the rail."
  "Fia chooses to reveal both colors together." :pattern "choose the open card with ?thing" :after #("discuss") :group "choice")
 (Beat "open-card" "open-card" salma.id
  "Salma releases the spring clip, opens the actual folded card, and lays it on the second stand. Its blue and yellow faces are now side by side for the group to see at once. She puts the hide's spring clip back at the rail. The short stand is empty and the card has not been taken away."
  "Salma releases the spring clip, opens the actual folded card, and lays it on the second stand." :pattern "open the card on the stand with ?thing" :after #("choose-open") :reveal #(#(card wide) #(clip.id rail.id)))
 (Beat "finish-open" "finish-open" rami.id
  "Rami checks the open card on the second stand and the hide clip back at the rail. Both colors are visible together, so he can explain why two earlier views were different. The folded guessing question is no longer hidden from the next player."
  "Rami checks the open card on the second stand and the hide clip back at the rail." :pattern "finish the open rail card with ?thing" :after #("open-card") :group "ending")
 (Beat "ask-clip" "ask-clip" salma.id
  "Salma says the spring clip belongs to the hide. She can shift it at Reed Rail for the agreed game, but has not offered it to the visitor. It holds the card's edge without changing which paper face is blue or yellow."
  "Salma says the spring clip belongs to the hide." :pattern "ask ?thing about the clip" :after #("prepare"))
 (Beat "ask-sides" "ask-sides" rami.id
  "Rami says Fia saw blue from one place and he saw yellow from the other. He wants to exchange places next while the card stays still. Matching a report to a viewing place matters more than deciding which person to believe first."
  "Rami says Fia saw blue from one place and he saw yellow from the other." :pattern "ask ?thing about the sides" :after #("check-second"))
 (Beat "ask-choice" "ask-choice" fia.id
  "Fia says the folded card gives the next player the same two-place question. The open card shows both colors at once and makes the answer plain. She has not yet chosen where the card should remain."
  "Fia says the folded card gives the next player the same two-place question." :pattern "ask ?thing about the next player" :after #("discuss"))
 ) :rooms [road.id hide.id rail.id] :cast {salma.id road.id fia.id road.id rami.id road.id}
 :props {clip.id None table None short None wide None blue-place None yellow-place None card None note None}
 :local {table (Entity "feature" "the rail game table" #("game table" "table") "A table for the folded card.") short (Entity "feature" "the short stand" #("short stand") "A stand for the clipped folded card.") wide (Entity "feature" "the wide stand" #("wide stand") "A stand for the open card.") blue-place (Entity "feature" "the blue viewing place" #("blue place") "The place facing the blue side of the folded card.") yellow-place (Entity "feature" "the yellow viewing place" #("yellow place") "The place facing the yellow side of the folded card.") card (Entity "feature" "the two-face card" #("two face card" "card") "One folded card with differently colored faces.") note (Entity "feature" "the game note" #("game note" "note") "A note beside the game table.")}
 :fixtures [clip.id table short wide blue-place yellow-place card note] :open-holders {table "on" short "on" wide "on" blue-place "on" yellow-place "on" clip.id "in"} :aliases {salma.id #("salma") fia.id #("fia") rami.id #("rami") clip.id #("spring clip" "clip")}
 :answers {"what did they see from each place" views-answer "where is the game card" card-answer "where are the people" player-answer} :village v))
(defclass RailFaces [story-type]
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "check-exchange") (not (in "change-places" self.story))) "First exchange places while Salma keeps the card still.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-sides") (in "check-exchange" self.story)) (.play-beat (super) (beat._replace :reply "Rami says each saw the other color after they exchanged places. The card stayed still; each color was visible from its own side."))
        (and (= beat.id "ask-choice") (in "leave-folded" self.story)) (.play-beat (super) (beat._replace :reply "Fia says the card remains folded in the clip so the next player can try both views."))
        (and (= beat.id "ask-choice") (in "open-card" self.story)) (.play-beat (super) (beat._replace :reply "Fia says the card is open on the wide stand, with both colors visible together."))
        (and (= beat.id "ask-clip") (in "open-card" self.story)) (.play-beat (super) (beat._replace :reply "Salma says she returned the hide clip to Reed Rail after opening the card. It was not offered to the visitor."))
        (and (= beat.id "ask-clip") (in "clip-card" self.story)) (.play-beat (super) (beat._replace :reply "Salma says the hide clip holds the folded card on the short stand. The clip stays with the hide."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item card) (card-answer self)
        (= item clip.id) (cond (in "open-card" self.story) "The hide's spring clip is back at Reed Rail." (in "clip-card" self.story) "The hide's spring clip holds the folded card at the short stand." True "Salma set the spring clip at the short stand; it is not yet holding the card.")
        (= item short) (if (= (.get self.positions card) clip.id) "The short stand supports the hide clip holding the folded card." "The short stand does not hold the game card.")
        (= item wide) (if (= (.get self.positions card) wide) "The wide stand holds the open card, with both colors visible together." "The wide stand does not hold the game card.")
        (= item blue-place) (if (= (.get self.positions rami.id) blue-place) "Rami stands at the blue viewing place." "Fia stands at the blue viewing place.")
        (= item yellow-place) (if (= (.get self.positions fia.id) yellow-place) "Fia stands at the yellow viewing place." "Rami stands at the yellow viewing place.")
        True (.description (super) item))))
(setv story-type RailFaces entry-room road.id anchor-facts #("kingfisher-bird-hide-reed-rail" "kingfisher-bird-hide-reed-rail-spring-clip" "kingfisher-bird-hide" "leat-road" "salma-saab" "fia-saab" "rami-saab")
 walkthroughs {"finish-folded" #("ask salma about the rail" "ask fia about the blue side" "ask rami about the yellow side" "visit the reed rail with salma" "go to kingfisher bird hide" "go to reed rail" "prepare the rail game with salma" "check the folded card with fia" "check the rail clip with salma" "clip the folded card with salma" "check the card from fias place with fia" "check the card from ramis place with rami" "exchange the viewing places with salma" "check both exchanged views with fia" "compare the two accounts with rami" "discuss the next game with fia" "choose the folded game with fia" "check the folded game with salma" "finish the folded rail game with rami")
 "finish-open" #("ask salma about the rail" "ask fia about the blue side" "ask rami about the yellow side" "visit the reed rail with salma" "go to kingfisher bird hide" "go to reed rail" "prepare the rail game with salma" "check the folded card with fia" "check the rail clip with salma" "clip the folded card with salma" "check the card from fias place with fia" "check the card from ramis place with rami" "exchange the viewing places with salma" "check both exchanged views with fia" "compare the two accounts with rami" "discuss the next game with fia" "choose the open card with fia" "open the card on the stand with salma" "finish the open rail card with rami")})
(setv optional-walkthroughs {"finish-folded" #("ask salma about the rail" "ask fia about the blue side" "ask rami about the yellow side" "visit the reed rail with salma" "go to kingfisher bird hide" "go to reed rail" "prepare the rail game with salma" "ask salma about the clip" "check the folded card with fia" "check the rail clip with salma" "clip the folded card with salma" "check the card from fias place with fia" "check the card from ramis place with rami" "ask rami about the sides" "exchange the viewing places with salma" "check both exchanged views with fia" "compare the two accounts with rami" "discuss the next game with fia" "ask fia about the next player" "choose the folded game with fia" "check the folded game with salma" "finish the folded rail game with rami")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
