"Rana Finds the Two Pots"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) labels (village.fact "rana-moss-plant-labels") rana (village.one labels.id "owner") home (village.one labels.id "kept-at") street (village.one home.id "street") reem (village.fact "reem-moss") pot-a "rana-round-leaf-pot" pot-b "rana-long-leaf-pot" picture-a "rana-round-picture" picture-b "rana-long-picture" sample-a "rana-round-paper" sample-b "rana-long-paper")
(assert (= 3 (get rana.fields "age")))
(assert (= reem.id (rana.one "parent")))
(assert (= home.id (get (village.initial-placement labels.id) 0)))
(assert (= "name" (get labels.fields "use")))
(assert (labels.allowed? "shift" rana.id))
(defn result-answer [w] (cond (in "finish-pots" w.story) "Rana put the round picture at the round-leaf pot and the long picture at the long-leaf pot; Reem kept the remaining labels." (in "finish-page" w.story) "Rana matched the two paper leaf shapes beside their pictures; Reem kept the pots and plant labels together." True "Rana has not chosen where to play the matching game."))
(defn match-answer [w] (if (in "compare-leaves" w.story) "Rana matched one round leaf and one long leaf to separate pictures, without pulling leaves off either plant." "The two leaf shapes have not both been compared."))
(defn owner-answer [w] "The plant labels belong to Rana; Reem handles the pots and asks before moving Rana's labels.")
(setv story-type
 (connected-story "Rana Finds the Two Pots" street.id
 "On East Avenue, Rana has brought her plant labels outside with Reem. Two pots have leaves of different shapes. Rana wants to play a finding game; Reem offers a way to point at the plants or match separate paper leaves, without pulling leaves from the pots."
 "Compare the leaf shapes and let Rana choose a matching game."
 {"finish-pots" #("finish-pots" "Rana matches the pictures beside the two pots.") "finish-page" #("finish-page" "Rana matches separate paper leaves beside the pictures.")}
 #((Beat "ask-reem" "ask-reem" reem.id
    "Reem sets two pots beside East Avenue, leaving the path clear. One has a round leaf and the other a long leaf. ‘Rana wants a finding game,’ she says. ‘We can look at the leaves without pulling them off. I will hold the pots, and she can choose whether to point at them or use paper shapes.’ Rana holds her own plant labels."
    "Reem offered a leaf matching game while retaining the pots and keeping the path clear." :pattern "ask ?thing about the pots" :reveal #(#(labels.id rana.id) #(pot-a street.id) #(pot-b street.id)))
   (Beat "ask-rana" "ask-rana" rana.id
    "Rana points to one leaf. ‘Round,’ she says, making a circle with her hand. Reem points to the other leaf and asks if it is the same. Rana stretches her hands apart. ‘Long.’ Reem says the labels belong to Rana and asks before setting them beside the pots. Rana agrees to use them in the game, then takes them back while they look more closely."
    "Rana named a round shape and a long shape and agreed to use her labels." :pattern "ask ?thing about the leaves" :after #("ask-reem"))
   (Beat "compare-leaves" "compare-leaves" rana.id
    "Reem holds the pots still while Rana points to the round leaf and then the long one. No leaf is pulled off. With Rana’s permission, Reem draws one round picture and one long picture on two of Rana’s plant labels. Rana puts her finger beside each picture and then beside the matching leaf. ‘Same,’ she says. The pictures show shape for this game; they do not establish the names of the plants."
    "Rana compared round and long leaves with separate pictures without picking the plants." :pattern "compare the leaves with ?thing" :after #("ask-rana") :reveal #(#(picture-a street.id) #(picture-b street.id)))
   (Beat "try-pots" "try-pots" rana.id
    "Rana holds the round picture beside the round-leaf pot. Reem steadies the pot; Rana does not touch the leaf. Then Rana points the long picture toward the other pot. Reem asks whether she wants to keep playing this way. Rana says ‘Again,’ and Reem puts both pictures back on the low table for the next try."
    "Rana matched each picture beside a pot while Reem steadied the plants." :pattern "try the pots with ?thing" :after #("compare-leaves"))
   (Beat "try-paper" "try-paper" reem.id
    "Reem puts a round paper leaf and a long paper leaf on the table, separate from the real plants. Rana places the round shape beside the round picture and the long shape beside the long picture. She can move the paper pieces herself. Reem says the paper is a stand-in for a shape, not a leaf taken from either pot."
    "Rana matched two loose paper leaf shapes to the pictures." :pattern "try the paper shapes with ?thing" :after #("try-pots") :reveal #(#(sample-a street.id) #(sample-b street.id)))
   (Beat "compare-games" "compare-games" reem.id
    "Reem asks Rana which game she wants to play first. Beside the pots, Rana can point at the real leaves while Reem holds each pot steady. At the table, Rana can move the paper leaves herself while the pots stay with Reem. Both games use the same round and long pictures, and neither needs a leaf picked."
    "Reem compared pointing at real leaves with moving paper shapes." :pattern "compare the games with ?thing" :after #("try-paper"))
   (Beat "agree-help" "agree-help" rana.id
    "Reem asks Rana to point to the picture she wants before anyone moves it. Rana points and says ‘mine’ about her labels. Reem agrees to ask before moving them and to steady the pots herself. If Rana says ‘done,’ the game stops; the group can keep the pictures and plants without finishing another round."
    "Rana chooses the picture, Reem handles the pots, and either game can stop when Rana says done." :pattern "agree how to help with ?thing" :after #("compare-games"))
   (Beat "choose-pots" "choose-pots" rana.id
    "Rana points to the pots, choosing the real leaves. Reem brings the round-leaf pot close enough to see and holds it steady. Rana keeps her plant labels beside Reem while she picks up the round picture. The paper leaf pieces remain on the table for another day."
    "Rana chose the pot game and Reem held the plants steady." :pattern "choose the pots with ?thing" :after #("agree-help") :group "plan" :reveal #(#(labels.id reem.id)))
   (Beat "finish-pots" "finish-pots" rana.id
    "Rana sets the round picture beside the round-leaf pot, then the long picture beside the long-leaf pot. Reem confirms each shape while holding the pots. Rana says ‘done.’ Reem keeps the pots and Rana's remaining labels for her, while the two picture labels stay beside the pots and the paper shapes stay on the table. Both plants keep their leaves."
    "Rana matched both pictures at the pots and stopped when she was done." :pattern "finish the pot game with ?thing" :after #("choose-pots") :group "ending" :reveal #(#(picture-a pot-a) #(picture-b pot-b)))
   (Beat "choose-paper" "choose-paper" rana.id
    "Rana points to the paper leaves, choosing the table game. Reem puts the two pots together on her side and keeps Rana's labels beside them with permission. Rana can move the separate paper shapes without reaching into either plant. The round and long pictures stay in front of her."
    "Rana chose to move the paper shapes while Reem kept the pots and remaining labels." :pattern "choose the paper shapes with ?thing" :after #("agree-help") :group "plan" :reveal #(#(labels.id reem.id)))
   (Beat "finish-page" "finish-page" rana.id
    "Rana puts the round paper leaf beside the round picture and the long paper leaf beside the long picture. She says ‘done’ and moves her hands away. Reem keeps the real pots and Rana's labels together for her. The separate paper shapes and pictures remain on the table, and both plants keep their leaves."
    "Rana matched the loose paper shapes and stopped when she was done." :pattern "finish the paper game with ?thing" :after #("choose-paper") :group "ending" :reveal #(#(sample-a picture-a) #(sample-b picture-b)))
   (Beat "ask-path" "ask-path" reem.id
    "Reem points to the walking path on East Avenue and sets the pots to one side. Rana can reach the low table without sitting in the path. When someone passes, Reem holds the pots still and waits until there is room to play again. The game does not need the group to fill the street."
    "Reem set the pots beside a clear walking path." :pattern "ask ?thing about the path" :after #("ask-reem"))
   (Beat "ask-round" "ask-round" rana.id
    "Rana traces a circle in the air beside the round leaf. Reem asks her to find the round picture without touching the plant. Rana points to the picture on her label. Reem says ‘round’ with her and leaves the leaf on the plant. The word and picture describe the shape they can see, not the full plant name."
    "Rana found the round picture without touching the plant." :pattern "ask ?thing about round" :after #("compare-leaves"))
   (Beat "ask-long" "ask-long" rana.id
    "Rana holds her hands apart for the long leaf, then points to the long picture. Reem puts her own hands close together and asks if that is the same. Rana shakes her head and stretches hers again. Reem follows her lead. They have compared the shapes for this game without measuring a length."
    "Rana showed the long shape with her hands and found its picture." :pattern "ask ?thing about long" :after #("compare-leaves"))
   (Beat "ask-name" "ask-name" reem.id
    "You ask whether a round leaf tells the plant name. Reem says no: different plants can have leaves that look alike. Today the two shapes help Rana distinguish these two pots, but the picture alone is not a general plant name. Rana says ‘round’ again and points to the shape she has been watching."
    "Reem limited the pictures to the shapes of these two leaves." :pattern "ask ?thing about the plant names" :after #("compare-leaves"))
   (Beat "ask-permission" "ask-permission" reem.id
    "Reem asks Rana whether she may draw the two shapes on Rana's labels. Rana points to them and says ‘yes.’ Reem draws the pictures and returns the labels within Rana's reach. She explains that the labels belong to Rana, even while they are using them to make the pots easier to tell apart. Rana may decide when the game is finished."
    "Reem asked before drawing pictures on Rana's labels." :pattern "ask ?thing about drawing on the labels" :after #("compare-leaves"))
   (Beat "ask-pot" "ask-pot" rana.id
    "Rana reaches toward the round pot. Reem steadies it and asks her to point rather than pull the leaf. Rana points; Reem moves the pot a little closer so she can see without stretching. Rana looks at the label and back at the leaf. The pot game gives her a real leaf to compare while Reem controls the heavy pot."
    "Rana pointed to the real leaf while Reem steadied its pot." :pattern "ask ?thing about pointing at the pot" :after #("try-pots"))
   (Beat "ask-paper" "ask-paper" rana.id
    "Rana picks up a round paper leaf and puts it on the table. ‘Again,’ she says. Reem lets her move it beside the round label, then asks which paper shape is long. Rana points to the other piece. The paper can be lifted and moved without touching the plants; it stands for the shape, not a plant to be cared for."
    "Rana moved a paper leaf herself and found the other shape." :pattern "ask ?thing about moving the paper" :after #("try-paper"))
   (Beat "ask-swap" "ask-swap" reem.id
    "Reem swaps the positions of the two loose paper shapes and asks Rana to find the round one again. Rana looks at the shapes rather than reaching for the same place, then picks up the round piece. Reem praises the match and puts the pieces back to the table. The finding game depends on shape, not on a fixed left or right position."
    "Rana found the round paper shape after Reem changed the pieces' positions." :pattern "ask ?thing about changing places" :after #("try-paper"))
   (Beat "ask-break" "ask-break" rana.id
    "Rana sets a picture down and says ‘done.’ Reem stops moving the pieces and asks whether she wants a rest. Rana sits beside her and then points to the pictures again. Reem waits for that invitation before continuing. They practice stopping and restarting without making Rana finish a set number of turns."
    "Rana practiced stopping and choosing when to start again." :pattern "ask ?thing about a rest" :after #("agree-help"))
   (Beat "ask-carry" "ask-carry" reem.id
    "You ask who will put the pots away. Reem says she will carry them and ask Rana where to keep the labels. Rana can help by pointing to a picture, but the pots are for Reem to lift. They will keep the plants upright and leave the path clear. The separate paper shapes can stay on the table until the game is done."
    "Reem will carry the pots and ask Rana where to keep her labels." :pattern "ask ?thing about putting the pots away" :after #("agree-help"))
   (Beat "ask-choice" "ask-choice" rana.id
    "Reem points first to the pots and then to the paper leaves. Rana repeats ‘pot’ and ‘paper.’ Reem says she can choose either game, and can say done whenever she likes. Rana points to both in turn while she thinks. The visitor can suggest the first game; Reem will still watch for Rana's response."
    "Rana considered both games and can stop or change her choice." :pattern "ask ?thing which game to play" :after #("agree-help"))
   (Beat "ask-labels" "ask-labels" rana.id
    "You ask to take Rana's plant labels. Rana holds them close and says ‘mine.’ Reem agrees that the labels belong to Rana and asks before moving them for the game. Rana may lend them, but she has not offered them to the visitor. She can point to the pictures without giving away her labels."
    "Rana kept her plant labels and Reem respected her choice." :pattern "ask ?thing about the labels" :after #("ask-rana")))
 :rooms [street.id home.id] :cast {rana.id street.id reem.id street.id}
 :props {labels.id None pot-a None pot-b None picture-a None picture-b None sample-a None sample-b None}
 :local {pot-a (Entity "feature" "the round-leaf pot" #("round pot") "A pot with a round leaf, held by Reem.") pot-b (Entity "feature" "the long-leaf pot" #("long pot") "A pot with a long leaf, held by Reem.") picture-a (Entity "feature" "the round picture label" #("round picture") "One of Rana’s labels, with a round leaf picture added by Reem.") picture-b (Entity "feature" "the long picture label" #("long picture") "One of Rana’s labels, with a long leaf picture added by Reem.") sample-a (Entity "feature" "the round paper leaf" #("round paper") "A loose paper shape, not a leaf from the plant.") sample-b (Entity "feature" "the long paper leaf" #("long paper") "A loose paper shape, not a leaf from the plant.")}
 :fixtures [labels.id pot-a pot-b picture-a picture-b sample-a sample-b] :closed [home.id] :open-holders {pot-a "on" pot-b "on" picture-a "on" picture-b "on"} :aliases {rana.id #("rana") reem.id #("reem")}
 :answers {"which matching game did rana play" result-answer "what shapes did rana compare" match-answer "who owns the plant labels" owner-answer} :village village))
(setv entry-room street.id anchor-facts #("rana-moss-plant-labels" "rana-moss" "reem-moss" "eastgate-21-east-avenue" "east-avenue")
 walkthroughs {"finish-pots" #("ask reem about the pots" "ask rana about the leaves" "compare the leaves with rana" "try the pots with rana" "try the paper shapes with reem" "compare the games with reem" "agree how to help with rana" "choose the pots with rana" "finish the pot game with rana") "finish-page" #("ask reem about the pots" "ask rana about the leaves" "compare the leaves with rana" "try the pots with rana" "try the paper shapes with reem" "compare the games with reem" "agree how to help with rana" "choose the paper shapes with rana" "finish the paper game with rana")})
(setv optional-walkthroughs {"finish-pots" #("ask reem about the pots" "ask reem about the path" "ask rana about the leaves" "ask rana about the labels" "compare the leaves with rana" "ask rana about round" "ask rana about long" "ask reem about the plant names" "ask reem about drawing on the labels" "try the pots with rana" "ask rana about pointing at the pot" "try the paper shapes with reem" "ask rana about moving the paper" "ask reem about changing places" "compare the games with reem" "agree how to help with rana" "ask rana about a rest" "ask reem about putting the pots away" "ask rana which game to play" "choose the pots with rana" "finish the pot game with rana")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
