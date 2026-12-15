"Selma reads a story opening and her grandchildren choose what happens next."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) selma (v.fact "selma-kaur") mira (v.fact "mira-kaur") nila (v.fact "nila-kaur") home (v.one selma.id "home") road (v.one home.id "street"))
(assert (in mira.id (selma.targets "grandchild")))
(assert (in nila.id (selma.targets "grandchild")))
(assert (= (mira.one "sibling") nila.id))
(assert (= (mira.one "home") home.id))
(assert (= (nila.one "home") home.id))
(assert (= (get home.fields "access") "family"))
(assert (= (selma.attribute "activity" "spring-morning") "read"))
(setv entry-room road.id anchor-facts #("selma-kaur" "mira-kaur" "nila-kaur" "coppermead-21-copper-way" "copper-way"))
(setv table "selma-story-table" book "selma-story-page" boat "selma-story-paper-boat" start "selma-story-start" dock "selma-story-dock" far "selma-story-far-place" left "selma-story-left-support" right "selma-story-right-support" bridge "selma-story-bridge-strip" span "selma-story-bridge-span" under "selma-story-under-bridge" tray "selma-story-tray" card "selma-story-welcome-card" cue "selma-story-welcome-word" note "selma-story-note")
(defn story-answer [w] (cond (in "clear-bridge" w.story) "Mira guided the paper boat under Nila's bridge and left it at the far place." (in "pass-boat" w.story) "The paper boat is beneath Nila's bridge; it has not yet reached the far place." (in "welcome-boat" w.story) "Mira brought the paper boat to the dock, where Nila's welcome card is waiting." (in "build-bridge" w.story) "Nila made the bridge, but Mira has not yet guided the boat under it." (in "write-welcome" w.story) "Nila wrote the welcome card, but the boat has not reached the dock yet." (in "read-start" w.story) "Selma read a story opening about a small boat approaching a fork; its next move has not happened." True "Selma has not yet read the story opening."))
(defn plan-answer [w] (cond (in "clear-bridge" w.story) "The children chose the bridge: it is made and the boat reached the far place." (in "pass-boat" w.story) "The children chose the bridge; the boat is underneath it, before reaching the far place." (in "welcome-boat" w.story) "The children chose the dock: the welcome card and boat are there." (in "build-bridge" w.story) "The children chose the bridge; Nila made it and Mira has yet to move the boat." (in "write-welcome" w.story) "The children chose the dock; Nila wrote the card and Mira has yet to move the boat." (in "choose-bridge" w.story) "The children chose a bridge; its strip and the boat have not moved yet." (in "choose-dock" w.story) "The children chose the dock; the welcome card is blank and the boat has not moved yet." True "The children have not yet chosen the boat's next part."))
(defn roles-answer [w] (cond (in "ask-nila" w.story) "Mira is willing to guide the boat in either plan; Nila is willing to write a welcome or build a bridge." (in "ask-mira" w.story) "Mira offered to guide the boat; Nila has not yet said what she wants to do." True "The children have not yet both offered their parts."))
(setv story-type (connected-story "The Boat After the Fork" road.id
 "Selma likes to read in the morning. Outside her family home, she reads a short story opening to her grandchildren Mira and Nila: a little boat reaches a fork. They can continue the story by bringing a paper boat to a dock with a welcome, or by building a low bridge and guiding the boat underneath. Selma asks both children what they want to do before choosing."
 "Hear both children's ideas, choose a story plan together, and play it with the actual objects."
 {"finish-dock" #("boat-welcomed" "The paper boat reaches the dock and Nila's welcome card waits there.") "finish-bridge" #("boat-under-bridge" "Mira guides the paper boat under Nila's bridge to the far place.")}
 #((Beat "ask" "ask-story" selma.id
 "On Copper Way, Selma sits outside her family home with her grandchildren Mira and Nila. ‘I was reading this morning,’ she says, showing them a short page. ‘The little boat has reached a fork, but the page stops there. Would you like to make the next part?’ The visitor may join them on the public street; the family home stays closed."
 "Selma offered the children a story to continue outside." :pattern "ask ?thing about the boat story")
 (Beat "prepare" "prepare-story" selma.id
 "Selma sets a small practice table on Copper Way and puts her story page there. Mira sets a separate paper boat at the starting place. Nila sets out a blank card, two small supports and a flat paper strip in a tray. A marked dock and a far place are on the table. The family home remains private; these are local play objects outside."
 "The story page and separate play objects are on the public table." :after #("ask") :pattern "prepare the boat story with ?thing" :reveal #(#(table road.id) #(book table) #(start table) #(dock table) #(far table) #(tray table) #(boat start) #(card tray) #(left tray) #(right tray) #(bridge tray)))
 (Beat "read-start" "read-start" selma.id
 "Selma reads from her page: ‘A little boat came to a fork. One way led to a place to stop; the other went on beneath a low bank.’ She lowers the page. ‘I haven't written the next part,’ she says. Mira and Nila look at the paper boat at its start; it has not yet gone either way."
 "Selma read the opening and left the boat at its start." :after #("prepare") :pattern "read the boat opening with ?thing")
 (Beat "ask-mira" "ask-mira" mira.id
 "Mira says she would like to move the paper boat herself. ‘It could come to the dock and meet someone,’ she says. She would also enjoy guiding it beneath a bridge if there is room. Selma thanks her for offering both possibilities. Nila has not yet said which part she wants to make."
 "Mira offered to guide the boat in either story plan." :after #("read-start") :pattern "ask ?thing about guiding the boat")
 (Beat "ask-nila" "ask-nila" nila.id
 "Nila says she can write a welcome for the dock, or build a little bridge from the two supports and paper strip. ‘But let's check the boat really fits if we use the bridge,’ she says. Mira agrees. Nila says she would enjoy either job; she does not require Mira to choose the bridge."
 "Nila offered a welcome card or a bridge." :after #("ask-mira") :pattern "ask ?thing what she wants to make")
 (Beat "check-pieces" "check-pieces" selma.id
 "Selma points out the actual paper boat, the empty dock, the two loose supports and the flat strip. Nothing has been made or written yet. Mira checks that the boat can be lifted by its edge without crushing it. Nila keeps the card blank while they decide. Selma says this is a story they are making together, not a test with one hidden answer."
 "The group checked the separate pieces before choosing." :after #("ask-nila") :pattern "check the story pieces with ?thing")
 (Beat "offer" "offer-plans" selma.id
 "Selma repeats both ideas: the boat can stop at the dock and find Nila's welcome, or pass under a bridge Nila builds. Mira agrees to guide the boat for either plan, and Nila agrees to make the matching prop. ‘A story can have another ending tomorrow,’ Selma says. Today they will choose one and carry it out."
 "Both children agreed to their parts in either story plan." :after #("check-pieces") :pattern "ask ?thing about the story plans")
 (Beat "choose-dock" "choose-dock" mira.id
 "Mira chooses the dock. ‘Let's give the boat a place to stop today,’ she says. Nila agrees to write the welcome and Selma says she will read it when the boat arrives. The boat is still at its start and the card is still blank; the choice has not moved or written either one."
 "The children chose the dock; the boat and blank card have not moved." :after #("offer") :group "plan" :pattern "choose the dock story with ?thing")
 (Beat "write-welcome" "write-welcome" nila.id
 "Nila writes WELCOME on the separate card and puts it at the dock. Mira keeps the paper boat at its start while Nila finishes. Selma checks the card is at the dock and says she can read it when the boat reaches that place. The bridge strip and its supports remain loose in the tray."
 "Nila wrote the welcome and placed it at the dock." :after #("choose-dock") :pattern "write the dock welcome with ?thing" :reveal #(#(card dock) #(cue card)))
 (Beat "welcome-boat" "welcome-boat" mira.id
 "Mira moves the actual paper boat from its starting place to the dock beside Nila's card. Selma reads ‘WELCOME’ aloud. Nila says the boat has found someone expecting it. The bridge pieces remain unused in their tray, and the group leaves the boat and card together for inspection."
 "The boat reached the dock and Selma read Nila's welcome." :after #("write-welcome") :pattern "bring the boat to the dock with ?thing" :reveal #(#(boat dock)))
 (Beat "finish-dock" "finish-dock" selma.id
 "Selma reads the opening once more and lets Mira point to the boat at the dock. Nila points to the welcome she wrote. ‘That is where our story stopped today,’ Selma says. The boat and card remain together; the loose bridge pieces have not been called a bridge."
 "The boat rests at the dock beside the welcome." :after #("welcome-boat") :pattern "finish the dock story with ?thing")
 (Beat "choose-bridge" "choose-bridge" mira.id
 "Mira chooses the bridge. ‘I want to see whether the boat can go under,’ she says. Nila agrees to build it, and Selma asks them to try the actual boat rather than claim it will fit in advance. The strip and supports are still in the tray; the boat remains at its start."
 "The children chose the bridge; the pieces and boat have not moved." :after #("offer") :group "plan" :pattern "choose the bridge story with ?thing")
 (Beat "build-bridge" "build-bridge" nila.id
 "Nila sets the two small supports apart and lays the paper strip across them to make a bridge. Mira watches the opening beneath it. The actual paper boat is still at the starting place; no one has said yet that it passed underneath. The separate welcome card remains blank in the tray."
 "Nila made the bridge; the boat is still at its start." :after #("choose-bridge") :pattern "build the story bridge with ?thing" :reveal #(#(span table) #(under span) #(left span) #(right span) #(bridge span)))
 (Beat "pass-boat" "pass-boat" mira.id
 "Mira guides the actual paper boat beneath the strip between Nila's two supports. It fits beneath the strip in this small check and stays there for inspection. Nila watches the actual boat rather than assuming it fit from a drawing. The boat has not reached the far place yet. The blank welcome card remains in the tray."
 "The actual paper boat fits beneath the bridge." :after #("build-bridge") :pattern "guide the boat under the bridge with ?thing" :reveal #(#(boat under)))
 (Beat "clear-bridge" "clear-bridge" mira.id
 "Mira guides the paper boat out from beneath the bridge to the marked far place. Nila checks that the boat has cleared both supports. Selma says their next story moment is a boat that went on under a bridge. The bridge remains in place, and the separate welcome card stays blank."
 "The paper boat has cleared the bridge and reached the far place." :after #("pass-boat") :pattern "leave the story bridge with ?thing" :reveal #(#(boat far)))
 (Beat "finish-bridge" "finish-bridge" selma.id
 "Selma reads the opening again and Mira points to the boat at the far place. Nila shows her bridge and says they checked the actual paper boat beneath it. ‘Our story went on this way today,’ Selma says. The boat stays at the far place and the bridge stays made for another look."
 "The boat waits beyond the checked bridge." :after #("clear-bridge") :pattern "finish the bridge story with ?thing")
 (Beat "detail-family" "detail-family" selma.id
 "Selma says Mira and Nila are her grandchildren and they live with the family at 21 Copper Way. She likes to read in the morning and brought this short page outside for the story. The family home is private; the visitor can join the play on the public street without entering it. The paper boat and other pieces are separate local practice objects."
 "Selma described the family and the public story." :after #("prepare") :pattern "ask ?thing about reading together")
 (Beat "detail-opening" "detail-opening" selma.id
 "Selma says the opening tells them a little boat reached a fork. It gives a place to stop and a way to go on, but does not say which one the boat chose. She left that part for Mira and Nila to make. The group can describe an ending they actually play rather than calling either idea the one correct answer."
 "Selma described the unfinished opening." :after #("read-start") :pattern "ask ?thing about the opening")
 (Beat "detail-mira" "detail-mira" mira.id
 "Mira says she wanted a job moving the actual paper boat. At the dock she could bring it to Nila's welcome. At the bridge she could guide it beneath the strip after Nila builds it. Mira says she will check the real space rather than pushing the boat through if it catches. She offered either idea before the group chose."
 "Mira described her part in the story." :after #("ask-mira") :pattern "ask ?thing about moving the boat")
 (Beat "detail-nila" "detail-nila" nila.id
 "Nila says she offered to make either a welcome card or a bridge. A written welcome gives the boat something to find at the dock. Two supports and a strip make a separate bridge the boat can try to pass under. She wanted to take part without choosing for Mira. Both children agreed on their jobs before the story continued."
 "Nila described the two props." :after #("ask-nila") :pattern "ask ?thing about making a prop")
 (Beat "detail-choice" "detail-choice" mira.id
 "Mira compares the plans. At the dock the boat stops beside Nila's written welcome, which Selma can read. At the bridge Nila builds a passage and Mira tests the actual boat beneath it. Neither plan happens merely because it is chosen. Mira can move the boat only after the matching card or bridge is ready."
 "Mira compared the two story plans." :after #("offer") :pattern "ask ?thing about choosing the story")
 (Beat "detail-card" "detail-card" nila.id
 "Nila says the separate card can hold a short welcome if they choose the dock. It begins blank, and choosing the dock does not itself write anything. Nila can put the written card at the dock before Mira brings the boat. If they choose the bridge instead, the card can remain blank in the tray."
 "Nila described the welcome card." :after #("check-pieces") :pattern "ask ?thing about the welcome card")
 (Beat "detail-bridge" "detail-bridge" nila.id
 "Nila points to the two separate supports and the flat strip. She can put the strip across the supports if they choose the bridge. Mira can then try the actual paper boat beneath it. Nila does not call the loose pieces a made bridge, or promise that the boat fits, before the group makes and checks it."
 "Nila described the loose bridge pieces." :after #("check-pieces") :pattern "ask ?thing about the bridge pieces")
 (Beat "detail-boat" "detail-boat" mira.id
 "Mira says the small paper boat is a separate play object. It begins at the marked start. She can move it to the dock or guide it under a made bridge after the group chooses. The boat will not move merely because Selma reads the opening. Mira holds its edge gently so the paper keeps its shape."
 "Mira described the paper boat." :after #("read-start") :pattern "ask ?thing about the paper boat")
 (Beat "detail-table" "detail-table" selma.id
 "Selma shows the starting place, the dock and the far place on the public table. The two story endings use those places differently. The blank card and loose bridge pieces have their own tray until someone uses them. The table is outside the family's private home, and the visitor does not need to go indoors to watch."
 "Selma described the public story table." :after #("prepare") :pattern "ask ?thing about the story table")
 (Beat "detail-reading" "detail-reading" selma.id
 "Selma says she likes reading with the children, but she does not need them to guess the ending she would have written. She asked Mira what she wanted to move and Nila what she wanted to make. The chosen ending becomes clear when the children actually use their pieces. They can remember the other idea without saying it happened today."
 "Selma described how the children contribute." :after #("offer") :pattern "ask ?thing about making the ending")
 ) :rooms [road.id home.id] :closed [home.id] :cast {selma.id road.id mira.id road.id nila.id road.id}
 :props {table None book None boat None start None dock None far None left None right None bridge None span None under None tray None card None cue None note None}
 :local {table (Entity "feature" "the public story table" #("story table" "table") "A small table on Copper Way for the story.") book (Entity "feature" "Selma's story page" #("story page" "page") "A short story opening about a boat at a fork.") boat (Entity "feature" "the paper story boat" #("paper boat" "boat") "A small paper boat for the family story.") start (Entity "feature" "the boat start" #("boat start" "start") "The marked starting place for the paper boat.") dock (Entity "feature" "the story dock" #("story dock" "dock") "A place where the paper boat can stop.") far (Entity "feature" "the far story place" #("far place") "A marked place beyond the bridge route.") left (Entity "feature" "the first bridge support" #("first support") "One small support for the practice bridge.") right (Entity "feature" "the second bridge support" #("second support") "The other small support for the practice bridge.") bridge (Entity "feature" "the bridge strip" #("bridge strip" "strip") "A flat paper strip for the practice bridge.") span (Entity "feature" "the bridge frame" #("bridge frame") "The shared place for both supports and the strip.") under (Entity "feature" "the place under the bridge" #("under bridge") "The open place beneath the bridge strip.") tray (Entity "feature" "the story pieces tray" #("pieces tray" "tray") "A tray for the unused story pieces.") card (Entity "feature" "the story card" #("story card" "card") "A separate card for the story.") cue (Entity "feature" "the card words" #("card words" "words") "WELCOME.") note (Entity "feature" "the story note" #("story note") "A separate note about the story.")}
 :fixtures [table book boat start dock far left right bridge span under tray card cue note] :open-holders {table "on" start "on" dock "on" far "on" left "on" right "on" bridge "on" span "on" under "on" tray "in" card "on"} :aliases {selma.id #("selma") mira.id #("mira") nila.id #("nila")}
 :answers {"what happened to the boat" story-answer "what did the children choose" plan-answer "what did the children offer" roles-answer "where is the paper boat" (fn [w] (at-item w boat)) "where is the story card" (fn [w] (at-item w card))} :village v))
(defclass SelmaBoat [story-type]
 (defn description [self id] (cond (and (= id card) (in "write-welcome" self.story)) "Nila's story card says WELCOME." (and (= id card) (in "prepare" self.story)) "The separate story card is blank." True (.description (super) id))))
(setv story-type SelmaBoat)
(setv common #("ask selma about the boat story" "prepare the boat story with selma" "read the boat opening with selma" "ask mira about guiding the boat" "ask nila what she wants to make" "check the story pieces with selma" "ask selma about the story plans"))
(setv walkthroughs {"finish-dock" (+ common #("choose the dock story with mira" "write the dock welcome with nila" "bring the boat to the dock with mira" "finish the dock story with selma")) "finish-bridge" (+ common #("choose the bridge story with mira" "build the story bridge with nila" "guide the boat under the bridge with mira" "leave the story bridge with mira" "finish the bridge story with selma"))})
(setv optional-walkthroughs {"finish-dock" (+ common #("ask selma about reading together" "ask selma about the opening" "ask mira about moving the boat" "ask nila about making a prop" "ask mira about choosing the story" "ask nila about the welcome card" "ask nila about the bridge pieces" "ask mira about the paper boat" "ask selma about the story table" "ask selma about making the ending" "choose the dock story with mira" "write the dock welcome with nila" "bring the boat to the dock with mira" "finish the dock story with selma"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
