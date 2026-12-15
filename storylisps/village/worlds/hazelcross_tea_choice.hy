"A customer chooses a tea from actual packets."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) cafe (v.fact "cross-piece-cafe") road (v.one cafe.id "street") tray (v.fact "cross-piece-cafe-tea-tray") scoop (v.fact "cross-piece-cafe-tea-tray-sorting-scoop") deniz (v.fact "deniz-lowe") oded (v.fact "oded-lowe") rosa (v.fact "rosa-dale")
 board "tea-choice-board" first "tea-choice-first" second "tea-choice-second" cup "tea-choice-cup" first-place "tea-choice-first-place" second-place "tea-choice-second-place" first-note "tea-choice-first-note" second-note "tea-choice-second-note" compare-note "tea-choice-compare-note" mint-tea "tea-choice-mint" apple-tea "tea-choice-apple" empty-first "tea-choice-empty-first" empty-second "tea-choice-empty-second")
(assert (= "public" (get cafe.fields "access")))
(assert (= "public" (get tray.fields "access")))
(assert (cafe.allowed? "manage" deniz.id))
(assert (= cafe.id (scoop.one "owner")))
(assert (= tray.id (scoop.one "kept-at")))
(assert (scoop.allowed? "shift" deniz.id))
(assert (not (scoop.allowed? "take" oded.id)))
(assert (= deniz.id (oded.one "parent")))
(defn packet-answer [w] (cond (in "finish-first" w.story) "The mint packet was opened for Rosa; the apple packet stays sealed." (in "finish-second" w.story) "The apple packet was opened for Rosa; the mint packet stays sealed." (in "read-second" w.story) "The first sealed packet says mint and the second says apple; both labels were read on the actual packets." (in "read-first" w.story) "The first sealed packet says mint; the second label has not yet been read." True "Neither packet label has yet been read."))
(defn choice-answer [w] (cond (in "finish-first" w.story) "Rosa chose mint; Deniz prepared it and Rosa accepted her cup." (in "finish-second" w.story) "Rosa chose apple; Deniz prepared it and Rosa accepted her cup." (in "choose-first" w.story) "Rosa chose mint; her cup has not yet been prepared and accepted." (in "choose-second" w.story) "Rosa chose apple; her cup has not yet been prepared and accepted." True "Rosa has not yet chosen a packet."))
(defn preference-answer [w] (if (in "ask-rosa" w.story) "Rosa would like to choose after reading both labels; she does not want someone to choose for her." "Rosa has not yet described how she wants to choose."))
(setv story-type (connected-story "Rosa Chooses the Tea" road.id
 "At the Cross Piece Cafe, Rosa asks to choose between two sealed tea packets for her cup. Deniz will show the labels and keep the packets separate while Oded helps point to each one. Rosa wants to decide after seeing the actual packets, not have her preference guessed."
 "Read both packets with Rosa, keep their places clear, and prepare the one she chooses."
 {"finish-first" #("finish-first" "Rosa chooses and accepts the mint cup.") "finish-second" #("finish-second" "Rosa chooses and accepts the apple cup.")}
 #(
 (Beat "ask-deniz" "ask-deniz" deniz.id
 (+ "Deniz manages " cafe.name " at " (get cafe.fields "address") ". They have two separate sealed tea packets and a clean cup ready for Rosa. ‘The labels are different,’ Deniz says. ‘We can read both and let Rosa choose before opening either.’ Oded offers to point at the packet being read, and Deniz asks him to wait until Rosa says she can see it.")
 "Deniz offers two sealed packets and will ask Rosa before opening one." :pattern "ask ?thing about the tea")
 (Beat "ask-rosa" "ask-rosa" rosa.id
 "Rosa says she wants to see the two labels before choosing. She can read them if the packets are held still, and she would rather decide for herself than be given the one someone thinks she usually likes. Deniz agrees not to open or prepare either packet until she chooses. Oded says he can point without covering the words."
 "Rosa wants to read both actual labels and make her own choice." :after #("ask-deniz") :pattern "ask ?thing about choosing")
 (Beat "visit-tray" "visit-tray" deniz.id
 "Deniz leads Rosa and Oded to the public Tea Tray place and brings a separate clean board. The cafe's sorting scoop belongs to the cafe and stays on its shelf; Deniz may move it for cafe work, but Oded may not take it. Deniz places the two sealed packets at separate marked places on the board and leaves a clear customer route beside them."
 "The sealed packets are separate; the cafe scoop stays on its shelf." :after #("ask-rosa") :pattern "visit the tea tray with ?thing" :reveal #(#(deniz.id tray.id) #(rosa.id tray.id) #(oded.id tray.id) #(board tray.id) #(first-place board) #(second-place board) #(first first-place) #(second second-place)))
 (Beat "check-path" "check-path" oded.id
 "Oded walks to the counter while Deniz keeps the two packets on their board. He can reach the counter without moving the board or touching a packet. Rosa asks him to show which packet he will point to first. He points beside the first packet, leaving its label uncovered. Deniz says the group can pause if another customer needs the space."
 "The board leaves the customer route clear and Oded can point without covering a label." :after #("visit-tray") :pattern "check the counter path with ?thing")
 (Beat "read-first" "read-first" rosa.id
 "Oded points beside the first sealed packet while Rosa reads the label: MINT. Deniz repeats the word and leaves the packet closed at its marked place. Rosa says she has read the name, but has not yet chosen it. Oded moves his hand away so she can look again. The second packet remains untouched at its own place."
 "The first actual packet says MINT and remains sealed." :after #("check-path") :pattern "read the first packet with ?thing")
 (Beat "read-second" "read-second" rosa.id
 "Oded points beside the second sealed packet. Rosa reads APPLE, and Deniz repeats it so both names have been said aloud. The packet stays closed at its marked place. Rosa asks whether the names have been mixed up; Oded points to MINT on the first and APPLE on the second without moving either. They can now compare the actual choices."
 "The second actual packet says APPLE; both remain sealed and separate." :after #("read-first") :pattern "read the second packet with ?thing")
 (Beat "compare-packets" "compare-packets" rosa.id
 "Rosa compares the two names on the board. She says she can choose mint or apple today; reading both does not mean she has accepted either one. Deniz asks whether Rosa wants to smell the sealed packets. Rosa says the names are enough for her choice, and Deniz leaves them closed. Oded points again to each marked place as Rosa names it."
 "Rosa has read both labels and can choose without opening either packet first." :after #("read-second") :pattern "compare the packets with ?thing")
 (Beat "check-cup" "check-cup" deniz.id
 "Deniz brings a clean cup to a separate clear place on the board and checks with Rosa that it is hers. The two sealed packets remain apart. Deniz says they will use only the packet Rosa names and leave the other sealed for the cafe. Rosa asks to see the selected packet before it is opened; Deniz agrees to show it and wait for her confirmation."
 "A clean cup is ready; only Rosa's confirmed packet will be opened." :after #("compare-packets") :pattern "check the cup with ?thing" :reveal #(#(cup board)))
 (Beat "discuss-choice" "discuss-choice" rosa.id
 "Rosa points to the two labeled places and repeats her options: mint from the first packet or apple from the second. Deniz will show her the selected packet again before preparing the cup. Oded asks if they should open both to make the choice easier. Rosa says no; she has enough information from the labels. The unused packet can stay sealed."
 "Rosa can choose either actual packet, and the other stays sealed." :after #("check-cup") :pattern "discuss the tea with ?thing")
 (Beat "choose-first" "choose-first" rosa.id
 "Rosa chooses MINT. Deniz picks up the first sealed packet and shows its label to her; Rosa confirms it. Deniz places the confirmed packet beside her cup, while the APPLE packet remains sealed at the second marked place. Oded writes MINT on a separate note so the group can see which choice was made. The packet has not yet been opened."
 "Rosa confirmed the mint packet; the apple packet remains sealed." :after #("discuss-choice") :group "choice" :pattern "choose mint with ?thing" :reveal #(#(first board) #(first-note board)))
 (Beat "finish-first" "finish-first" deniz.id
 "Deniz opens the confirmed MINT packet and prepares Rosa's cup. They show Rosa the cup and ask if she is ready to take it. Rosa says yes and takes her own cup; Oded checks the unused APPLE packet is still closed at its marked place. Deniz keeps the empty mint packet and the choice note at the board. Rosa's preference was asked and confirmed, not guessed."
 "Rosa accepts her mint cup; the apple packet remains sealed." :after #("choose-first") :group "ending" :pattern "finish the mint cup with ?thing" :reveal #(#(cup rosa.id) #(mint-tea cup) #(empty-first first)))
 (Beat "choose-second" "choose-second" rosa.id
 "Rosa chooses APPLE. Deniz picks up the second sealed packet and shows its label to her; Rosa confirms it. Deniz places the confirmed packet beside her cup, while the MINT packet remains sealed at the first marked place. Oded writes APPLE on a separate note so the group can see which choice was made. The packet has not yet been opened."
 "Rosa confirmed the apple packet; the mint packet remains sealed." :after #("discuss-choice") :group "choice" :pattern "choose apple with ?thing" :reveal #(#(second board) #(second-note board)))
 (Beat "finish-second" "finish-second" deniz.id
 "Deniz opens the confirmed APPLE packet and prepares Rosa's cup. They show Rosa the cup and ask if she is ready to take it. Rosa says yes and takes her own cup; Oded checks the unused MINT packet is still closed at its marked place. Deniz keeps the empty apple packet and the choice note at the board. Rosa's preference was asked and confirmed, not guessed."
 "Rosa accepts her apple cup; the mint packet remains sealed." :after #("choose-second") :group "ending" :pattern "finish the apple cup with ?thing" :reveal #(#(cup rosa.id) #(apple-tea cup) #(empty-second second)))
 (Beat "ask-scoop" "ask-scoop" deniz.id
 "Oded notices the cafe's sorting scoop on the Tea Tray shelf. Deniz says it belongs to the cafe and they may move it for cafe work, but Oded cannot take it. The packets for Rosa are sealed, so nobody needs the scoop to read the labels or prepare her choice. It stays at its shelf, and the separate board holds the actual packets."
 "The cafe scoop stays at its shelf and is not needed for sealed packets." :after #("visit-tray") :pattern "ask ?thing about the scoop")
 (Beat "ask-route" "ask-route" oded.id
 "Oded walks the customer route again and points to the clear place beside the board. Rosa can see the packets from her place without standing in the route. Deniz says the board can be moved if a customer needs the counter, but they will keep the packet places distinct and check the route again afterward. Oded does not touch the shop scoop or open either packet."
 "The packet board is beside a clear route and can be checked again if moved." :after #("check-path") :pattern "ask ?thing about the route")
 (Beat "ask-first" "ask-first" rosa.id
 "Rosa points to MINT on the first packet. She says reading its label tells her which packet it is; it does not decide whether she wants that tea. Deniz says the two names can be read before opening a packet. Oded agrees to point beside the words rather than cover them with his hand. The first and second places are marked separately."
 "The first label identifies mint without deciding Rosa's preference." :after #("read-first") :pattern "ask ?thing about mint")
 (Beat "ask-second" "ask-second" rosa.id
 "Rosa points to APPLE on the second packet and then to MINT on the first. She can see both names without needing the packets opened. Deniz says the choice belongs to her, even if someone else likes one better. Oded points to the second marked place. The actual packets, rather than remembered colors, tell the group which is which."
 "Rosa can distinguish the two names on the actual packets." :after #("read-second") :pattern "ask ?thing about apple")
 (Beat "ask-cup" "ask-cup" deniz.id
 "Deniz explains how they prepare Rosa's cup. First they show her the selected label for a final check. Once Rosa confirms it, they open only that packet. Rosa says she will say when she is ready to take the cup. The other packet stays sealed."
 "Rosa will confirm the selected label and later decide when to take her cup." :after #("check-cup") :pattern "ask ?thing about the cup")
 (Beat "ask-choice" "ask-choice" oded.id
 "Oded points beside each label. ‘When Rosa names her tea, I write what she says on the note. Deniz shows her the same label before opening the packet.’ Rosa says she can see both labels and can check the name on the note."
 "Oded explained how he records Rosa's selection." :after #("discuss-choice") :pattern "ask ?thing about the choice")
 ) :rooms [road.id cafe.id tray.id] :cast {deniz.id road.id rosa.id road.id oded.id road.id} :props {scoop.id tray.id board None first None second None cup None first-place None second-place None first-note None second-note None compare-note None mint-tea None apple-tea None empty-first None empty-second None}
 :local {board (Entity "feature" "separate packet board" #("board") "A clean board with separate places for two sealed packets and a cup.") first (Entity "feature" "mint tea packet" #("mint packet" "first packet") "A packet labeled MINT; it begins sealed.") second (Entity "feature" "apple tea packet" #("apple packet" "second packet") "A packet labeled APPLE; it begins sealed.") cup (Entity "feature" "Rosa's tea cup" #("cup") "A clean cup to be prepared with Rosa's confirmed choice.") first-place (Entity "feature" "mint packet place" #("mint place") "The marked place for the first packet.") second-place (Entity "feature" "apple packet place" #("apple place") "The marked place for the second packet.") first-note (Entity "item" "mint choice note" #("mint note") "Rosa confirmed MINT before Deniz prepared her cup.") second-note (Entity "item" "apple choice note" #("apple note") "Rosa confirmed APPLE before Deniz prepared her cup.") mint-tea (Entity "item" "mint tea" #("mint tea") "Rosa's prepared mint tea.") apple-tea (Entity "item" "apple tea" #("apple tea") "Rosa's prepared apple tea.") empty-first (Entity "item" "opened mint packet note" #("opened mint note") "The mint packet was opened for Rosa's cup.") empty-second (Entity "item" "opened apple packet note" #("opened apple note") "The apple packet was opened for Rosa's cup.") compare-note (Entity "item" "packet comparison note" #("comparison note") "The two labels were read while the packets remained separate.")}
 :fixtures [scoop.id board first second cup first-place second-place first-note second-note compare-note mint-tea apple-tea empty-first empty-second] :open-holders {board "on" first-place "on" second-place "on" cup "in" first "in" second "in"} :aliases {deniz.id #("deniz") rosa.id #("rosa") oded.id #("oded") scoop.id #("scoop")} :answers {"packets" packet-answer "choice" choice-answer "preference" preference-answer "where is the cup" (fn [w] (at-item w cup)) "where is the mint packet" (fn [w] (at-item w first)) "where is the apple packet" (fn [w] (at-item w second))} :village v))
(defclass TeaChoice [story-type]
 (defn description [self item]
  (cond
   (= item first) (if (in "finish-first" self.story) "The MINT packet is open and empty. Deniz used it for Rosa's cup." "The packet labeled MINT is sealed.")
   (= item second) (if (in "finish-second" self.story) "The APPLE packet is open and empty. Deniz used it for Rosa's cup." "The packet labeled APPLE is sealed.")
   True (.description (super) item))))
(setv story-type TeaChoice)
(setv entry-room road.id anchor-facts #("cross-piece-cafe" "cross-piece-cafe-tea-tray" "cross-piece-cafe-tea-tray-sorting-scoop" "deniz-lowe" "oded-lowe" "rosa-dale" "cross-piece"))
(setv walkthroughs {"finish-first" #("ask deniz about the tea" "ask rosa about choosing" "visit the tea tray with deniz" "go to cross piece cafe" "go to tea tray" "check the counter path with oded" "read the first packet with rosa" "read the second packet with rosa" "compare the packets with rosa" "check the cup with deniz" "discuss the tea with rosa" "choose mint with rosa" "finish the mint cup with deniz") "finish-second" #("ask deniz about the tea" "ask rosa about choosing" "visit the tea tray with deniz" "go to cross piece cafe" "go to tea tray" "check the counter path with oded" "read the first packet with rosa" "read the second packet with rosa" "compare the packets with rosa" "check the cup with deniz" "discuss the tea with rosa" "choose apple with rosa" "finish the apple cup with deniz")})
(setv optional-walkthroughs {"finish-first" #("ask deniz about the tea" "ask rosa about choosing" "visit the tea tray with deniz" "go to cross piece cafe" "go to tea tray" "ask deniz about the scoop" "check the counter path with oded" "ask oded about the route" "read the first packet with rosa" "ask rosa about mint" "read the second packet with rosa" "ask rosa about apple" "compare the packets with rosa" "check the cup with deniz" "ask deniz about the cup" "discuss the tea with rosa" "ask oded about the choice" "choose mint with rosa" "finish the mint cup with deniz")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
