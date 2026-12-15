"The Shorter Show at the Shutter"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "market-walk") office (village.fact "market-box-office") shutter (village.fact "market-box-office-closed-shutter") marker (village.fact "market-box-office-closed-shutter-location-marker") jem (village.fact "jem-nash") bina (village.fact "bina-gray") ned (village.fact "ned-lloyd") lia (village.fact "lia-kent") board "shutter-show-board" original "shutter-original-notice" short "shutter-short-notice" single "shutter-single-notice" script "shutter-show-script" short-card "shutter-short-cue" single-card "shutter-single-cue" side "shutter-show-side")
(assert (= road.id (office.one "street")))
(assert (= office.id (shutter.one "building")))
(assert (= "staff" (get office.fields "access") (get shutter.fields "access")))
(assert (office.allowed? "manage" jem.id))
(assert (= shutter.id (marker.one "kept-at")))
(assert (marker.allowed? "shift" jem.id))
(assert (in bina.id (jem.targets "neighbor")))
(assert (in ned.id (jem.targets "neighbor")))
(defn show-answer [w] (cond (in "finish-short" w.story) "Bina and Ned gave the shorter two-person show; the public notice says it was shortened." (in "finish-single" w.story) "Bina gave the full story alone after Ned left; the public notice says Bina gave it alone." True "The changed show has not yet been given."))
(defn notice-answer [w] (cond (= (.get w.positions short) board) "The public board says the shorter two-person show." (= (.get w.positions single) board) "The public board says the full story with Bina alone." True "The board still shows the original two-person show."))
(defn access-answer [w] "The box office and closed shutter are staff spaces. Jem keeps the location marker inside and uses a separate public board outside.")
(setv story-type (connected-story "The Shorter Show at the Shutter" road.id
 "Outside the closed Market Box Office, Bina and Ned are ready to give a two-person story. Ned has just learned he must leave sooner than planned. Jem can change the public notice while Lia waits to hear what will happen."
 "Ask what the players can do, agree a change, tell Lia, and perform it."
 {"finish-short" #("finish-short" "Bina and Ned perform a shorter show together.") "finish-single" #("finish-single" "Bina gives the full story alone after Ned leaves.")}
 #(
 (Beat "ask-jem" "ask-jem" jem.id
 "Jem stands outside the staff box office beside a public notice board. ‘The shutter is closed and the original notice says a two-person story,’ they say. ‘Ned has just learned he needs to leave earlier. Before anyone starts, we should ask what the players can actually do and tell Lia what changed.’ Jem keeps the shutter and its location marker inside; the separate board can be changed outside."
 "Jem will change the public notice after the players agree on a plan." :pattern "ask ?thing about the show")
 (Beat "ask-ned" "ask-ned" ned.id
 "Ned says he can stay long enough for a short two-person version, but not the full one. He offers Bina a choice: perform the shorter version together now, or let him leave and perform the full story herself. ‘I do not want the audience to expect me in a later scene if I cannot stay,’ he says. Bina asks to try the two changes before deciding."
 "Ned can stay for a shorter shared show or leave Bina to perform the full story alone." :pattern "ask ?thing about the change" :after #("ask-jem"))
 (Beat "ask-bina" "ask-bina" bina.id
 "Bina says she is willing to perform either version. In the shorter one, she and Ned will keep the opening and ending and leave out the middle scene. In the one-person version, she can speak both parts of the full story, but the audience must know Ned has left. Lia says she would rather hear an honest change than wait for a scene that will not happen. Jem asks them to practice the first lines of each version."
 "Bina offers a shorter shared version or a full one-person version." :pattern "ask ?thing about the versions" :after #("ask-ned"))
 (Beat "try-short" "try-short" ned.id
 "Ned and Bina practice the shorter version. Bina speaks the opening, Ned gives his answer, and they move directly to the ending. Lia can follow the change, but asks them to say the middle scene has been left out rather than imply it happened. Ned agrees; the short version fits the time he has. Jem leaves the original notice on the board until a version is chosen."
 "The shorter practice keeps both voices and moves from opening to ending." :pattern "try the shorter version with ?thing" :after #("ask-bina"))
 (Beat "try-single" "try-single" bina.id
 "Bina practices the opening alone, changing her voice for Ned's part. Lia can tell which person is speaking after Bina names each part. Ned says Bina may use his lines if she chooses to speak alone. Jem asks her to tell the audience he has left before the full story begins, so the change is not a surprise halfway through. Bina agrees and keeps both versions open."
 "Bina can perform both parts alone if she names the change first." :pattern "try the one-person version with ?thing" :after #("try-short"))
 (Beat "ask-choice" "ask-choice" jem.id
 "Jem compares the options. The shorter shared show lets Ned take part before leaving but leaves out the middle scene. The one-person version keeps the full story but Bina speaks both parts. Lia says either is acceptable if she hears the change before the show. Bina and Ned agree that the chosen notice must replace the original on the public board, not be hidden behind the closed shutter."
 "The two options trade the middle scene for Ned's taking part." :pattern "ask ?thing about the two plans" :after #("try-single"))
 (Beat "choose-short" "choose-short" bina.id
 "Bina chooses the shorter shared show, and Ned confirms he can stay for it. Jem removes the original notice from the public board and puts up a card saying ‘shorter two-person story; middle scene left out.’ Lia reads it and says she understands the change. Bina and Ned take the short cue card to their places outside, keeping the path clear. The staff shutter remains closed."
 "Bina and Ned choose the shorter show; Jem replaces the public notice." :pattern "choose the shorter show with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(original side) #(short board) #(short-card bina.id)))
 (Beat "choose-single" "choose-single" bina.id
 "Bina chooses the full story alone, and Ned agrees she may speak his part before he leaves. Jem removes the original notice from the public board and puts up a card saying ‘full story, Bina alone.’ Lia reads it and says she understands that Ned will not appear. Ned says he must go and moves away; Bina takes the one-person cue card. The staff shutter remains closed."
 "Bina chooses the full story alone; Jem changes the public notice and Ned leaves." :pattern "choose the one-person show with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(original side) #(single board) #(single-card bina.id) #(ned.id side)))
 (Beat "finish-short" "finish-short" lia.id
 "Bina begins: ‘The boat waits by the bank.’ Ned answers: ‘I will help you bring it in.’ They tell Lia that the middle scene, where the pair find a rope, is left out. Together they give the ending: ‘The boat is safe at the bank.’ Lia says she could follow the shorter story because the change was announced before it began. Ned thanks Bina and leaves after his part. Jem keeps the shorter notice visible on the public board and the original notice to one side."
 "Bina and Ned gave the shorter story and announced the missing middle scene." :pattern "finish the shorter show with ?thing" :after #("choose-short") :group "ending" :reveal #(#(ned.id side)))
 (Beat "finish-single" "finish-single" lia.id
 "Bina tells Lia that Ned has left and she will speak both parts. She begins, ‘The boat waits by the bank,’ names Ned's part and says, ‘I will help you bring it in.’ In the middle she tells how the pair find a rope; she ends, ‘The boat is safe at the bank.’ Lia says she could follow the change because the notice and Bina's opening agreed. Jem keeps the one-person notice visible on the public board and the original to one side. Ned's absence is not presented as a surprise part of the show."
 "Bina gave the full story alone after announcing Ned's departure." :pattern "finish the one-person show with ?thing" :after #("choose-single") :group "ending")
 (Beat "ask-access" "ask-access" jem.id
 "You ask to change the notice from inside the box office. Jem says the office and closed shutter are for staff. They manage the space and may shift its marker, but the marker stays with the shutter. The separate public board outside is where the audience can read the change. Bina and Ned do not need to enter the office to rehearse or perform their story."
 "Jem keeps the staff shutter closed and uses the separate public board." :pattern "ask ?thing about the shutter" :after #("ask-jem"))
 (Beat "ask-lia" "ask-lia" lia.id
 "Lia says she came for the two-person story and can stay for either version. She does not want to infer from the closed shutter that the show has been called off. Jem agrees to tell her directly and put the agreed change on the public board. Lia asks to hear which parts or people speaking will change before the story begins, so she can follow the version the players actually choose."
 "Lia can stay for either version if the change is announced first." :pattern "ask ?thing about waiting" :after #("ask-ned"))
 (Beat "ask-middle" "ask-middle" bina.id
 "Bina points to the middle scene in the script. It is a separate part between the opening and ending. For the short version she and Ned can leave it out and tell Lia that it is omitted; for the version alone Bina will keep it and speak both roles. Ned asks her not to hurry through the missing part as though it occurred. Bina agrees to name the change plainly."
 "The short version leaves out the middle scene; the full story alone keeps it." :pattern "ask ?thing about the middle scene" :after #("try-short"))
 (Beat "ask-time" "ask-time" ned.id
 "Ned explains that the change came after the original notice was written. He has enough time for the short version now, but he cannot promise to stay for the full story. Bina asks whether he feels able to play his part in the shorter version. He says yes. Jem agrees not to tell Lia that the original show is merely late; the players are choosing a different plan."
 "Ned can stay for the shorter version but not the full shared story." :pattern "ask ?thing about the time" :after #("ask-ned"))
 (Beat "ask-board" "ask-board" jem.id
 "Jem shows the original notice on the public board. It names a two-person story, so leaving it there unchanged would give Lia the wrong idea if Bina speaks alone. A new card can replace it once the choice is agreed. Ned asks Jem to keep the old notice to one side rather than put two different versions together. Jem agrees and leaves the closed shutter and its marker alone."
 "Jem will replace the original public notice with the agreed version." :pattern "ask ?thing about the board" :after #("ask-jem"))
 (Beat "ask-opening" "ask-opening" lia.id
 "Lia says she can follow a change if the players tell her before the story starts. For the short version, she wants to know the middle part is left out. If Bina speaks alone, she wants to know Ned has left and Bina will give both parts. Jem asks if the written notice should say the same. Lia agrees; the spoken opening and public card should not give different accounts."
 "Lia wants the public card and spoken opening to describe the same change." :pattern "ask ?thing about the opening" :after #("ask-bina"))
 (Beat "ask-short-result" "ask-short-result" ned.id
 "Ned reads the short cue card: opening, answer, then ending. The middle part is marked as left out. Bina asks whether they can both finish before he leaves. Ned says yes for this version and will say if that changes before they begin. Lia asks to hear that the middle is left out. Ned agrees so she does not have to infer a missing part from a sudden jump."
 "The short cue card preserves two voices and names the missing middle part." :pattern "ask ?thing about the short cue" :after #("try-short"))
 (Beat "ask-alone" "ask-alone" bina.id
 "Bina reads the one-person cue card and points to the parts where Ned would have spoken. She can say the name before each line, then continue through the middle and ending. Ned confirms she may use his words. Lia says a different voice alone might not be enough, so the name helps her follow. Jem will write that Bina is alone if the group chooses this plan."
 "Bina can name each part while giving the full story alone." :pattern "ask ?thing about the one person cue" :after #("try-single"))
 (Beat "ask-order" "ask-order" jem.id
 "Jem sets out the order for either choice: agree with both players, change the public card, tell Lia, and only then begin. Bina asks whether the original card should remain visible alongside the new one. Jem says it should move to the side, because two active notices would disagree. Ned agrees to check the replacement before leaving or beginning the short version."
 "The group will agree, replace the notice, tell Lia, and then perform." :pattern "ask ?thing about the order" :after #("ask-choice"))
 (Beat "ask-voices" "ask-voices" ned.id
 "Ned listens while Bina speaks his line in the practice alone. He says the words are clear and gives permission for her to use the part if she chooses that version. Lia asks Bina to name the person speaking before changing voices. Bina practices the name and line once. Jem says the public notice can say Bina is alone without claiming that the story has become shorter."
 "Ned permits Bina to speak his part while Bina speaks alone; she will name each person speaking." :pattern "ask ?thing about the voices alone" :after #("try-single")))
 :rooms [road.id] :cast {jem.id road.id bina.id road.id ned.id road.id lia.id road.id} :props {board road.id original board short None single None script bina.id short-card None single-card None side road.id}
 :local {board (Entity "feature" "public show board" #("board") "The outside board where Jem can announce the agreed change.") original (Entity "item" "original show notice" #("original notice") "The original notice says a two-person story without a change.") short (Entity "item" "short show notice" #("notice") "Shorter two-person story; the middle scene is left out.") single (Entity "item" "single show notice" #("notice") "Full story given by Bina alone.") script (Entity "feature" "story script" #("script") "A story with an opening, middle scene, and ending.") short-card (Entity "item" "short cue card" #("cue card") "Opening and ending with both players; say the middle is left out.") single-card (Entity "item" "one-person cue card" #("cue card") "Full story; Bina names each person speaking and gives both parts.") side (Entity "feature" "side place" #("side place") "A place away from the board and public path.")}
 :fixtures [board original short single script short-card single-card side] :open-holders {board "on" side "on"} :aliases {jem.id #("jem") bina.id #("bina") ned.id #("ned") lia.id #("lia")}
 :answers {"show" show-answer "notice" notice-answer "access" access-answer} :village village))
(setv entry-room road.id anchor-facts #("market-walk" "market-box-office" "market-box-office-closed-shutter" "market-box-office-closed-shutter-location-marker" "jem-nash" "bina-gray" "ned-lloyd" "lia-kent") walkthroughs {"finish-short" #("ask jem about the show" "ask ned about the change" "ask bina about the versions" "try the shorter version with ned" "try the one-person version with bina" "ask jem about the two plans" "choose the shorter show with bina" "finish the shorter show with lia") "finish-single" #("ask jem about the show" "ask ned about the change" "ask bina about the versions" "try the shorter version with ned" "try the one-person version with bina" "ask jem about the two plans" "choose the one-person show with bina" "finish the one-person show with lia")})
(setv optional-walkthroughs {"finish-single" #("ask jem about the show" "ask jem about the shutter" "ask jem about the board" "ask ned about the change" "ask ned about the time" "ask lia about waiting" "ask bina about the versions" "ask lia about the opening" "try the shorter version with ned" "ask bina about the middle scene" "ask ned about the short cue" "try the one-person version with bina" "ask ned about the voices alone" "ask bina about the one person cue" "ask jem about the two plans" "ask jem about the order" "choose the one-person show with bina" "finish the one-person show with lia")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
