"Orla makes a plan for a small gift outside the food store."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) store (village.fact "dock-leaf-food-store") orla (village.fact "orla-finn")
      aled (village.fact "aled-pond") celia (village.fact "celia-cruz") street (village.one store.id "street")
      tray "food-gift-tray" small "food-small-bag" large "food-large-bag" card "food-gift-card" share "food-table-rolls" table "food-outside-table")
(assert (= (get store.fields "access") "staff"))
(assert (store.allowed? "manage" orla.id))
(assert (in orla.id (aled.targets "neighbor")))
(assert (= (get celia.fields "role") "driver"))
(setv entry-room street.id anchor-facts #("dock-leaf-food-store" "orla-finn" "aled-pond" "celia-cruz" "basin-edge"))
(defn outcome [w]
 (cond (in "share-finished" w.story) "Orla set out four rolls for the shared table and gave Celia two for Aled's neighbor."
       (in "deliver-finished" w.story) "Orla gave all six rolls to Celia for Aled's neighbor. The shared table will wait for another gift."
       True "Orla has not yet chosen how to share the six rolls."))
(defn count-answer [w] (if (in "counted" w.story) "Orla counted six rolls in the gift. They are separate from the food inside the staff store." "The gift has not yet been counted."))
(setv story-type
 (connected-story "Six Rolls to Share" street.id
  "Outside Dock Leaf Food Store, Orla has six rolls offered for neighbors. Aled knows someone who could use a visit; Celia can carry a bag there. Orla also hopes to put food on a shared table later. The store itself is for staff, so the group makes its plan outside on Basin Edge."
  "Count the gift, ask what each offer needs, and let Orla choose where the rolls go."
  {"share-finished" #("rolls-shared" "Four rolls are set aside and two travel with Celia.") "deliver-finished" #("rolls-delivered" "All six rolls travel with Celia.")}
  #((Beat "heard" "ask-gift" orla.id
      "Orla brings a separate tray outside the staff food store. ‘A neighbor offered these rolls to share. They are not taken from the food in the store.’ Aled says someone near his home would welcome a visit. Celia can carry a bag, but asks Orla to decide how many rolls go before she leaves."
      "Orla brought a gift outside, separate from the staff store stock." :pattern "ask ?thing about the gift")
    (Beat "counted" "count-rolls" tray
      "Aled counts the rolls in pairs: two, four, six. Orla checks the same count and leaves them on the tray. Celia writes six on a card. ‘We can give some to the shared table and some to the neighbor, or take the whole gift to the neighbor,’ Orla says. No roll has been promised yet."
      "The separate gift contains six rolls." :after #("heard") :pattern "count the rolls on ?thing")
    (Beat "ask-aled" "ask-visit" aled.id
      "Aled says his neighbor would like company as well as food. He can tell Celia where to knock and will not promise more than Orla chooses. Celia asks whether two rolls would still make the visit useful. ‘Yes,’ Aled says. ‘The visit matters too.’ Orla asks about the shared table before deciding."
      "Aled's neighbor would welcome a visit even if only two rolls go." :after #("counted") :pattern "ask ?thing about the visit")
    (Beat "ask-celia" "ask-carry" celia.id
      "Celia can carry a small bag or a larger bag on her next round. She checks that each can close without crushing the rolls. The small bag holds a pair; the larger bag has room for all six. ‘Tell me what is in the bag and I will hand over exactly that,’ she says."
      "Celia can carry a pair or all six, with the count written down." :after #("ask-aled") :pattern "ask ?thing about carrying the rolls")
    (Beat "ask-store-detail" "ask-store-detail" orla.id
      "Orla manages the food store. It is staff space, so she brought this separate gift outside for the discussion. Aled asks whether they should add food from a shelf. Orla says no: the six offered rolls are the gift they can decide about today. The store stock stays where it is."
      "The six rolls are a separate gift, not staff store stock." :after #("ask-celia") :pattern "ask ?thing about the store")
    (Beat "ask-count-detail" "ask-count-detail" aled.id
      "Aled counts in pairs again and points to each pair without moving it. Celia checks the total on the card. Orla asks if three pairs means three people must receive them. “No,” Aled says. “It only makes the six easy to count.” They leave the rolls on the tray until Orla chooses."
      "Three pairs are a way to count six, not a rule for sharing." :after #("ask-celia") :pattern "ask ?thing about counting")
    (Beat "ask-neighbor-detail" "ask-neighbor-detail" aled.id
      "Aled says his neighbor asked for company and would welcome food too. He does not know whether the neighbor would keep every roll or share some later. Celia agrees to hand over what Orla gives without telling the neighbor what to do with it. Aled will tell her where to knock."
      "Aled’s neighbor can decide what to do with the gift." :after #("ask-celia") :pattern "ask ?thing about the neighbor")
    (Beat "ask-table-detail" "ask-table-detail" orla.id
      "Orla hopes to set food on a shared table for people who come later. Four rolls from this gift would make a start; if all six travel, the table waits for another offer. She will not take from the staff store simply to make both plans look full. Aled understands the table matters too."
      "The shared table can receive four rolls or wait for another offer." :after #("ask-celia") :pattern "ask ?thing about the shared table")
    (Beat "ask-small-detail" "ask-small-detail" celia.id
      "Celia opens the small bag and shows that a pair fits without being pressed. She can carry it on her next round. Aled asks if a small bag means a small visit. “No,” Celia says. “I can still knock and spend a moment.” She leaves the bag empty until Orla chooses."
      "The small bag fits a pair and Celia can still make the visit." :after #("ask-celia") :pattern "ask ?thing about the small bag")
    (Beat "ask-large-detail" "ask-large-detail" celia.id
      "Celia shows the larger bag has room for all six. It will take more space in her carry than the small bag, but she is willing to take it. Orla asks her to count before leaving so nothing is assumed. Celia agrees to say the count back to Aled."
      "Celia can carry the larger bag after checking its count." :after #("ask-celia") :pattern "ask ?thing about the larger bag")
    (Beat "ask-choice-detail" "ask-choice-detail" orla.id
      "Orla says a split reaches the shared table and the neighbor, but the neighbor receives only two rolls. Sending all six gives the neighbor more and leaves the table empty for now. Aled says both are offered freely. Celia waits for Orla to choose rather than filling a bag early."
      "Orla named the cost of each way to share." :after #("ask-celia") :pattern "ask ?thing what she gives up")
    (Beat "ask-origin-detail" "ask-origin-detail" orla.id
      "Orla says a neighbor offered the six rolls for people to share and did not name one person to receive them. She can choose between the two offers discussed here. Aled asks if the group may give away the tray itself. Orla says no; the gift is the rolls, and the tray stays for her work."
      "The gift is six rolls, not the tray or store stock." :after #("ask-celia") :pattern "ask ?thing who offered the rolls")
    (Beat "ask-route-detail" "ask-route-detail" celia.id
      "Celia has a round that passes near Aled’s neighbor. She can take one bag without changing the rest of the round. Aled offers the place to knock once Orla has chosen. Celia does not need to enter the staff store to collect the bag; Orla will hand it over outside."
      "Celia can take a bag on her round from the public street." :after #("ask-celia") :pattern "ask ?thing about her round")
    (Beat "ask-card-detail" "ask-card-detail" aled.id
      "Aled suggests writing both the count and where it goes. “Six” alone would not say whether all six travel or four stay. Orla agrees to fill the card after packing. Celia will check the bag against it before leaving; a blank card is not proof a handoff has happened."
      "The card will name the count and destination after packing." :after #("ask-celia") :pattern "ask ?thing what the card should say")
    (Beat "ask-space-detail" "ask-space-detail" orla.id
      "Orla shifts the outside table closer to the wall so a person can pass on Basin Edge. Celia puts both empty bags on the clear side. Aled can count without standing in the doorway. The staff store door stays available for Orla’s work, and the gift remains on its own tray."
      "The outside table leaves the public path and staff door clear." :after #("ask-celia") :pattern "ask ?thing about the public path")
    (Beat "ask-wait-detail" "ask-wait-detail" orla.id
      "Orla cannot promise when another gift will arrive for the shared table. She can leave it ready and tell people what is available when she knows. Aled says that makes the cost of sending all six clear today. Celia will not tell the neighbor that the table already has food."
      "Another gift may come later, but its time is not known." :after #("ask-celia") :pattern "ask ?thing about another offer")
    (Beat "ask-hand-detail" "ask-hand-detail" celia.id
      "Celia asks Orla to say when the bag is ready before letting go. She will take the handles, repeat the count, and then leave. Aled offers to check the rolls while the bag is open. This gives each person a job without making anyone carry a load they have not agreed to."
      "Celia will receive a checked bag only after agreeing to carry it." :after #("ask-celia") :pattern "ask ?thing about the handoff")
    (Beat "ask-visit-time-detail" "ask-visit-time-detail" aled.id
      "Aled says the neighbor would value a short knock even if Celia cannot stay long. Celia agrees she can pause on the round, then continue. Orla asks her not to promise a long visit on someone else’s behalf. Celia will say what time she has when the door opens."
      "Celia can make a short visit without promising a long one." :after #("ask-celia") :pattern "ask ?thing about time for a visit")
    (Beat "choice" "ask-choice" orla.id
      "Orla can set four rolls aside for the shared table and give Celia two, or send all six with Celia. The first plan reaches both places with a smaller gift to the neighbor. The second gives the neighbor the whole gift, leaving no rolls for the table from this tray. Orla asks you to help her choose."
      "Orla can split the gift or send all six to the neighbor." :after #("ask-celia") :pattern "ask ?thing how to share the gift")
    (Beat "share-choice" "choose-share" orla.id
      "Orla chooses to divide the gift. She puts two rolls in the small bag and four on a clean tray for the shared table. Aled counts the pair with Celia; Orla checks the four that remain. No one opens the staff store or changes its stock."
      "Orla set aside four rolls and packed two for the visit." :after #("choice") :group "gift" :reveal #(#(small celia.id) #(share table)) :pattern "choose to share with ?thing")
    (Beat "share-check" "check-pair" celia.id
      "Celia reads ‘two for the visit’ on the card. Aled checks the bag before it closes and confirms two. Orla counts four for the shared table. Celia asks if the neighbor expects six. Aled says he will say two are coming with a visit, not promise the whole tray."
      "Celia and Aled confirmed two for the visit and four for the table." :after #("share-choice") :pattern "check the pair with ?thing")
    (Beat "share-finished" "finish-share" orla.id
      "Celia takes the pair for the visit. Orla keeps four rolls for the shared table and writes both counts on the card. Aled thanks Celia for carrying a smaller gift as well as a message. The neighbor receives fewer rolls than the full tray, but both offers have something."
      "Two rolls travel with Celia; four remain for the shared table." :after #("share-check") :reveal #(#(small celia.id) #(share orla.id) #(card orla.id)) :pattern "finish sharing with ?thing")
    (Beat "deliver-choice" "choose-delivery" orla.id
      "Orla chooses to send all six to Aled's neighbor. She packs them in the larger bag, while Celia holds it open. Aled counts three pairs. Orla acknowledges that the shared table will have no rolls from this gift and says she will wait for another offer rather than take food from the staff store."
      "Orla packed all six for the neighbor and left the shared table for another gift." :after #("choice") :group "gift" :reveal #(#(large celia.id)) :pattern "choose the full delivery with ?thing")
    (Beat "deliver-check" "check-six" celia.id
      "Celia checks the bag with Aled: three pairs, six rolls. Orla writes ‘six for the visit’ on the card. Aled gives Celia the place to knock and says the neighbor can choose whether to share any later. The decision today concerns this gift; the group does not claim to decide for the neighbor."
      "Celia and Aled confirmed six rolls for the visit." :after #("deliver-choice") :pattern "check the six with ?thing")
    (Beat "deliver-finished" "finish-delivery" orla.id
      "Celia leaves with the six rolls. Orla keeps the count card and leaves the shared table empty for now. Aled is glad his neighbor will receive the whole gift; Orla says she will welcome another offer for the table later. The staff store's own food remains untouched."
      "All six rolls travel with Celia; the shared table waits." :after #("deliver-check") :reveal #(#(large celia.id) #(card orla.id)) :pattern "finish the full delivery with ?thing"))
  :rooms [street.id] :cast {orla.id street.id aled.id street.id celia.id street.id}
  :props {tray street.id table street.id small None large None share None card street.id}
  :local {tray (Entity "feature" "the gift tray" #("tray") "A separate tray with six rolls.") table (Entity "feature" "the outside table" #("table") "A clear place outside the staff store.") small (Entity "item" "the small roll bag" #("small bag") "A bag for two rolls.") large (Entity "item" "the larger roll bag" #("large bag") "A bag with room for six rolls.") share (Entity "item" "the four table rolls" #("table rolls") "Four rolls set aside for the shared table.") card (Entity "item" "the gift count card" #("card") "A card for the chosen counts.")}
  :fixtures [tray table small large share card] :open-holders {table "on"} :aliases {orla.id #("orla") aled.id #("aled") celia.id #("celia")}
  :answers {"where did the rolls go" outcome "how many rolls were offered" count-answer "where is the small bag" (fn [w] (at-item w small)) "where is the larger bag" (fn [w] (at-item w large))} :village village))
(defclass FoodGift [story-type]
 (defn description [self item]
  (if (and (= item tray) (or (in "share-choice" self.story) (in "deliver-choice" self.story)))
    "The gift tray is empty; Orla has counted out the rolls."
    (.description (super) item))))
(setv story-type FoodGift)
(setv walkthroughs {"share-finished" #("ask orla about the gift" "count the rolls on tray" "ask aled about the visit" "ask celia about carrying the rolls" "ask orla how to share the gift" "choose to share with orla" "check the pair with celia" "finish sharing with orla")
 "deliver-finished" #("ask orla about the gift" "count the rolls on tray" "ask aled about the visit" "ask celia about carrying the rolls" "ask orla how to share the gift" "choose the full delivery with orla" "check the six with celia" "finish the full delivery with orla")})
(setv optional-walkthroughs {"share-finished" #("ask orla about the gift" "count the rolls on tray" "ask aled about the visit" "ask celia about carrying the rolls" "ask orla about the store" "ask aled about counting" "ask aled about the neighbor" "ask orla about the shared table" "ask celia about the small bag" "ask celia about the larger bag" "ask orla what she gives up" "ask orla who offered the rolls" "ask celia about her round" "ask aled what the card should say" "ask orla about the public path" "ask orla about another offer" "ask celia about the handoff" "ask aled about time for a visit" "ask orla how to share the gift" "choose to share with orla" "check the pair with celia" "finish sharing with orla")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
