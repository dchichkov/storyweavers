"Tao chooses whom to accompany when two walks separate at Elm Turn."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) elm (v.fact "elm-turn") acorn (v.fact "acorn-row") maple (v.fact "maple-drive") north (v.fact "northmere-lane") home (v.fact "maplefold-27-elm-turn") lise-home (v.fact "maplefold-25-acorn-row") room (v.fact "maple-first-aid-room") sami (v.fact "sami-park") tao (v.fact "tao-park") lise (v.fact "lise-clay") table "elm-walk-table" drawing "elm-walk-drawing" cover "elm-walk-cover" cloth "elm-walk-cloth" bag "elm-walk-bag" acorn-card "elm-walk-acorn-card" maple-card "elm-walk-maple-card" plan-acorn "elm-walk-acorn-note" plan-maple "elm-walk-maple-note" drawing-mark "elm-walk-drawing-mark" cloth-mark "elm-walk-cloth-mark" clear "elm-walk-clear-place" acorn-stop "elm-walk-acorn-stop" maple-stop "elm-walk-maple-stop")
(assert (in acorn.id (elm.targets "joins")))
(assert (in maple.id (elm.targets "joins")))
(assert (in north.id (elm.targets "joins")))
(assert (= elm.id (home.one "street")))
(assert (= acorn.id (lise-home.one "street")))
(assert (= maple.id (room.one "street")))
(assert (= "family" (get home.fields "access")))
(assert (= "family" (get lise-home.fields "access")))
(assert (= "public" (get room.fields "access")))
(assert (in sami.id (room.targets "stewards")))
(assert (in sami.id (tao.targets "parent")))
(defn joins-answer [w] (if (in "check-joins" w.story) "Elm Turn joins Acorn Row, Maple Drive and Northmere Lane; this check does not describe roads beyond those joins." "The group has not yet checked the three named joins at Elm Turn."))
(defn plans-answer [w] (cond (in "finish-acorn" w.story) "Tao accompanied Lise onto Acorn Row and helped her cover the drawing; Sami went onto Maple Drive with his cloth." (in "finish-maple" w.story) "Tao accompanied Sami onto Maple Drive and helped him fold the cloth; Lise went onto Acorn Row with her drawing." (in "choose-acorn" w.story) "Tao and Lise are on Acorn Row; Sami is on Maple Drive. The drawing cover check remains." (in "choose-maple" w.story) "Tao and Sami are on Maple Drive; Lise is on Acorn Row. The cloth fold check remains." (in "hear-sami" w.story) "Lise is going toward Acorn Row with her drawing; Sami is going toward Maple Drive with a clean cloth. Tao has not chosen whom to accompany." True "The group has not yet heard both walking plans."))
(defn drawing-answer [w] (cond (in "finish-acorn" w.story) "Lise has set her covered drawing beside her; Tao helped check the opening." (in "hear-lise" w.story) "Lise has her drawing and a separate cover; no one has yet checked that cover on this walk." True "Lise has not yet explained her drawing."))
(setv join-copy "taos-maple-join-copy")
(setv story-type (connected-story "The Walk at the Turn" elm.id
 "Tao expects a short walk from Elm Turn with both Sami and Lise. At the turn, he learns that Lise is going onto Acorn Row with her drawing while Sami is going onto Maple Drive with a clean cloth for the first aid room. Both can make their own walk; Tao chooses whom to accompany and helps with that person's actual item after arriving on the adjoining road."
 "Hear both plans, check the local joins, and accompany either Lise or Sami for a short practical task."
 {"finish-acorn" #("finish-acorn" "Tao accompanies Lise onto Acorn Row and checks her drawing cover.") "finish-maple" #("finish-maple" "Tao accompanies Sami onto Maple Drive and checks his folded cloth.")}
 #(
 (Beat "ask-tao" "ask-tao" tao.id
 "Tao is at the public turn outside his family home at 27 Elm Turn. He expected to walk a little way with both Sami and their neighbor Lise. ‘I thought we were all going the same way,’ he says when Lise points toward one join and Sami looks toward another. Sami asks Tao to hear both plans before choosing whom he wants to accompany. The family home stays private."
 "Tao expected one shared walk and will hear the two plans." :pattern "ask ?thing about the walk")
 (Beat "hear-lise" "hear-lise" lise.id
 "Lise lives on Acorn Row and has her own drawing rolled in one hand. She is going onto Acorn Row, where she wants to put a separate paper cover around the drawing before carrying it farther. ‘I can do it myself,’ she says, ‘but a second pair of hands could check which edge opens.’ She keeps the drawing and cover; Tao can decide after hearing Sami."
 "Lise is going to Acorn Row with her own drawing and cover." :after #("ask-tao") :pattern "ask ?thing about her walk" :reveal #(#(drawing lise.id) #(cover lise.id)))
 (Beat "hear-sami" "hear-sami" sami.id
 "Sami says he is going onto Maple Drive with a clean cloth for the public Maple First Aid Room, which he manages. The cloth is his to carry and is not needed for urgent use. He wants to fold it into his own bag before going farther. ‘I can do that alone too,’ he says. ‘Tao can come with either of us; nobody is waiting for him to make the other walk possible.’"
 "Sami is going to Maple Drive with a clean cloth for a later task." :after #("hear-lise") :pattern "ask ?thing about his walk" :reveal #(#(cloth sami.id) #(bag sami.id)))
 (Beat "check-home" "check-home" sami.id
 "Sami points back to the family home on Elm Turn and explains that it remains closed to visitors. Lise also keeps her Acorn Row home private. The group is deciding between walks on public streets, not asking to enter either home. Sami's public first aid room is on Maple Drive, but the group does not need to enter it for this short cloth check."
 "Both family houses remain closed; the walking choice concerns public streets." :after #("hear-sami") :pattern "check the houses with ?thing")
 (Beat "check-joins" "check-joins" lise.id
 "Lise points out the named street joins from Elm Turn: Acorn Row, Maple Drive and Northmere Lane. Sami confirms that his first aid room is on Maple Drive, while Lise's home street is Acorn Row. The group is not using the third join for either walk today. Tao says the names show why the two people can leave the same turn in different directions; they do not by themselves say what lies beyond either road."
 "Elm Turn joins Acorn Row, Maple Drive and Northmere Lane." :after #("check-home") :pattern "check the street joins with ?thing" :reveal #(#(table elm.id) #(acorn-card table) #(maple-card table) #(clear elm.id)))
 (Beat "give-join" "give-join" tao.id
 "Tao makes a separate copy of the join he has just checked. He writes ELM TURN TO MAPLE DRIVE and points to the place where the paths meet. ‘This tells you where I would come out,’ he says. ‘You'll still have to look from there.’ He puts the copy in your pack and leaves the two walk cards on the table."
 "Tao gave the visitor a copy of the checked join." :after #("check-joins") :pattern "ask ?thing for the maple join copy" :reveal #(#(join-copy "pack")))
 (Beat "check-acorn" "check-acorn" lise.id
 "Lise points from the Elm Turn meeting place toward the Acorn Row join. She says she will keep her drawing in hand and can stop just along Acorn Row to put on its cover. Tao checks that the cover is a separate piece, not something stuck to the drawing. Lise may walk and cover it without help; she offers Tao the chance to hold an edge only if he chooses to come."
 "The Acorn plan is a short walk and an optional cover check for Lise's drawing." :after #("check-joins") :pattern "check the acorn plan with ?thing")
 (Beat "check-maple" "check-maple" sami.id
 "Sami points toward the Maple Drive join and shows the clean cloth and his own bag. He says he can stop just along Maple Drive to fold the cloth inside the bag before continuing later to the first aid room. Tao may help hold one edge during the fold if he accompanies him. The cloth has not yet been delivered, and the group need not enter the room."
 "The Maple plan is a short walk and an optional fold check for Sami's cloth." :after #("check-acorn") :pattern "check the maple plan with ?thing")
 (Beat "ask-needs" "ask-needs" tao.id
 "Tao asks if either adult needs him to come. Lise says she can cover her drawing herself; Sami says he can fold his cloth himself. Both would enjoy a short walk together, and both are happy with Tao choosing the other person. Tao is glad: he does not have to invent an urgent need to make the choice fair. Sami keeps the cloth; Lise keeps the drawing."
 "Both adults can complete their own task and agree Tao may choose either walk." :after #("check-maple") :pattern "ask about both walks with ?thing")
 (Beat "check-space" "check-space" sami.id
 "Sami asks the group to stand at a clear place on Elm Turn while deciding, leaving the path open for others. Lise keeps her drawing and cover together; Sami keeps the clean cloth separate from his bag until it is folded. Tao points out that following one person does not make the other person wait at the turn. Both adults agree to continue on their own road."
 "The group leaves the public path clear and keeps each person's items separate." :after #("ask-needs") :pattern "check the waiting place with ?thing")
 (Beat "discuss" "discuss" tao.id
 "Tao compares his options. On Acorn Row he can help Lise check that the cover opens without pulling on her drawing. On Maple Drive he can help Sami fold the cloth so it fits inside the bag without hanging out. Both tasks are small, real and still to be done. The other adult will walk independently. Sami asks Tao to choose a person to walk with rather than promise to be in both places at once."
 "Tao can choose one person and the matching task." :after #("check-space") :pattern "discuss the two walks with ?thing")
 (Beat "choose-acorn" "choose-acorn" tao.id
 "Tao chooses to accompany Lise onto Acorn Row. Lise takes the drawing and cover with her, and Tao walks beside her to a clear place on that adjoining road. Sami waves and walks independently onto Maple Drive with his cloth and bag. The visitor may follow Tao to Acorn Row. Neither person has entered a destination building, and the drawing cover remains to be checked."
 "Tao and Lise are on Acorn Row; Sami is on Maple Drive." :after #("discuss") :group "choice" :pattern "choose the acorn walk with ?thing" :reveal #(#(tao.id acorn.id) #(lise.id acorn.id) #(sami.id maple.id) #(plan-acorn elm.id)))
 (Beat "finish-acorn" "finish-acorn" lise.id
 "On Acorn Row, Lise opens the separate cover and lets Tao hold one edge while she slides her own drawing inside. Tao points to the opening, then releases the cover. Lise checks that the drawing can be taken out without pulling its surface and sets it beside her at a clear place. Sami is on Maple Drive with his cloth; neither his later task nor Lise's arrival home is claimed complete."
 "Tao checked the opening and Lise placed her covered drawing beside her." :after #("choose-acorn") :group "ending" :pattern "check the drawing cover with ?thing" :reveal #(#(acorn-stop acorn.id) #(cover acorn-stop) #(drawing cover) #(drawing-mark cover)))
 (Beat "choose-maple" "choose-maple" tao.id
 "Tao chooses to accompany Sami onto Maple Drive. Sami takes the clean cloth and bag with him, and Tao walks beside him to a clear place on that adjoining road. Lise waves and walks independently onto Acorn Row with her drawing and cover. The visitor may follow Tao to Maple Drive. Neither person has entered a destination building, and the cloth fold remains to be checked."
 "Tao and Sami are on Maple Drive; Lise is on Acorn Row." :after #("discuss") :group "choice" :pattern "choose the maple walk with ?thing" :reveal #(#(tao.id maple.id) #(sami.id maple.id) #(lise.id acorn.id) #(plan-maple elm.id)))
 (Beat "finish-maple" "finish-maple" sami.id
 "On Maple Drive, Sami opens his bag and asks Tao to hold one edge of the clean cloth. Together they fold it to fit inside without leaving an edge hanging out. Tao lets go, and Sami sets his bag with the cloth inside beside him at a clear place. Lise is on Acorn Row with her drawing; neither her arrival home nor delivery of the cloth to the first aid room is claimed complete."
 "Tao helped fold the cloth into Sami's bag; Sami placed it beside him." :after #("choose-maple") :group "ending" :pattern "check the cloth fold with ?thing" :reveal #(#(maple-stop maple.id) #(bag maple-stop) #(cloth bag) #(cloth-mark bag)))
 (Beat "ask-acorn" "ask-acorn" lise.id
 "Lise says the Acorn Row walk is hers to make whether or not Tao joins her. Her drawing and its separate cover belong to her. She would welcome help finding an opening edge, but she will not leave the drawing with Tao as a condition of the walk. The check is a short stop on the public road, not permission to enter her home."
 "Lise keeps the drawing and can make the Acorn walk alone." :after #("check-acorn") :pattern "ask ?thing about the drawing")
 (Beat "ask-maple" "ask-maple" sami.id
 "Sami explains that he manages the public first aid room on Maple Drive. The cloth is clean and his to carry; it is not equipment needed for urgent use. He can fold it and carry it himself. If Tao comes, the two can check the fold on the street before Sami continues later. A short walk does not mean the cloth has already reached the room."
 "Sami can carry and fold his cloth without Tao's help." :after #("check-maple") :pattern "ask ?thing about the cloth")
 (Beat "ask-joins" "ask-joins" tao.id
 "Tao repeats the three local joins: Acorn Row, Maple Drive and Northmere Lane meet Elm Turn. He understands that this does not give the group a complete map of any of those roads. Today's two walks stop on their respective adjoining roads; neither route depends on a claim about what comes after that."
 "The checked joins describe only the local turn." :after #("check-joins") :pattern "ask ?thing about the joins")
 ) :rooms [elm.id acorn.id maple.id north.id home.id lise-home.id room.id] :closed [home.id lise-home.id] :cast {sami.id elm.id tao.id elm.id lise.id elm.id} :props {table None drawing None cover None cloth None bag None acorn-card None maple-card None plan-acorn None plan-maple None drawing-mark None cloth-mark None clear None acorn-stop None maple-stop None join-copy None}
 :local {table (Entity "feature" "turn plan table" #("plan table") "A small table at the clear place on Elm Turn.") drawing (Entity "feature" "Lise's rolled drawing" #("rolled drawing" "drawing") "Lise's own drawing for the Acorn Row walk.") cover (Entity "feature" "Lise's paper cover" #("paper cover") "A separate cover for Lise's drawing, with an opening edge.") cloth (Entity "feature" "Sami's clean cloth" #("clean cloth") "Sami's clean cloth for a later task on Maple Drive.") bag (Entity "feature" "Sami's paper bag" #("paper bag") "A separate paper bag Sami brought for the folded cloth.") acorn-card (Entity "item" "Acorn walk card" #("acorn card") "Lise goes onto Acorn Row with her drawing and separate cover.") maple-card (Entity "item" "Maple walk card" #("maple card") "Sami goes onto Maple Drive with his cloth and bag.") plan-acorn (Entity "item" "chosen Acorn note" #("acorn note") "Tao chose to accompany Lise; Sami walked onto Maple Drive.") plan-maple (Entity "item" "chosen Maple note" #("maple note") "Tao chose to accompany Sami; Lise walked onto Acorn Row.") drawing-mark (Entity "item" "cover opening note" #("cover note") "Tao checked the opening and Lise keeps her drawing.") cloth-mark (Entity "item" "fold check note" #("fold note") "Tao helped Sami fit the cloth inside the bag.") acorn-stop (Entity "feature" "Lise's Acorn place" #("acorn place") "A clear place beside Lise on Acorn Row for her drawing.") maple-stop (Entity "feature" "Sami's Maple place" #("maple place") "A clear place beside Sami on Maple Drive for his bag.") clear (Entity "feature" "clear turn place" #("clear place") "A place beside the path where the group can decide without blocking it.")
         join-copy (Entity "item" "Tao's Maple join copy" #("join copy" "maple join copy") "The checked join from Elm Turn to Maple Drive.")}
 :fixtures [table drawing cover cloth bag acorn-card maple-card plan-acorn plan-maple drawing-mark cloth-mark clear acorn-stop maple-stop] :open-holders {table "on" cover "in" bag "in" acorn-stop "on" maple-stop "on"} :aliases {tao.id #("tao") sami.id #("sami") lise.id #("lise")} :answers {"joins" joins-answer "plans" plans-answer "drawing" drawing-answer "where is the drawing" (fn [w] (at-item w drawing)) "where is the cloth" (fn [w] (at-item w cloth))} :village v))
(setv entry-room elm.id anchor-facts #("elm-turn" "acorn-row" "maple-drive" "northmere-lane" "maplefold-27-elm-turn" "maplefold-25-acorn-row" "maple-first-aid-room" "tao-park" "sami-park" "lise-clay"))
(setv common #("ask tao about the walk" "ask lise about her walk" "ask sami about his walk" "check the houses with sami" "check the street joins with lise" "check the acorn plan with lise" "check the maple plan with sami" "ask about both walks with tao" "check the waiting place with sami" "discuss the two walks with tao"))
(setv walkthroughs {"finish-acorn" (+ common #("choose the acorn walk with tao" "go to acorn row" "check the drawing cover with lise")) "finish-maple" (+ common #("choose the maple walk with tao" "go to maple drive" "check the cloth fold with sami"))})
(setv optional-walkthroughs {"finish-acorn" (+ common #("ask lise about the drawing" "ask sami about the cloth" "ask tao about the joins" "choose the acorn walk with tao" "go to acorn row" "check the drawing cover with lise"))
 "finish-maple" (+ common #("ask tao for the maple join copy" "choose the maple walk with tao" "go to maple drive" "check the cloth fold with sami"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
