"An announcement nearly gives away Eli's surprise."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "kingfisher-27-dock-end-doormat")
      home (v.fact "kingfisher-27-dock-end")
      road (v.fact "dock-end")
      zora (v.fact "zora-fay")
      eli (v.fact "eli-fay")
      vik (v.fact "vik-crow")
      stall (v.fact "dock-tea-stall")
      sheet "dock-call-sheet"
      drawing "dock-call-drawing"
      crate "dock-call-crate"
      board "dock-call-board")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "owner") home.id)
             (not (mat.allowed? "shift" eli.id))))
(assert (and (= (get home.fields "access") "family")
             (= (road.attribute "access") "open")))
(assert (and (= (get zora.fields "pronouns") "she")
             (= (get eli.fields "pronouns") "he")
             (= (get vik.fields "pronouns") "he")))
(assert (and (in zora.id (eli.targets "parent"))
             (= (home.one "street") road.id)))
(assert (and (= (get stall.fields "access") "public")
             (stall.allowed? "manage" vik.id)))

(setv entry-room road.id
      anchor-facts #("kingfisher-27-dock-end-doormat"
                     "kingfisher-27-dock-end"
                     "dock-end"
                     "zora-fay"
                     "eli-fay"
                     "vik-crow"
                     "dock-tea-stall"))

(defn notice-place [w]
  (at-item w sheet))

(defn drawing-place [w]
  (if (in "hear-secret" w.story)
      (at-item w drawing)
      "Eli has not told you where he left his drawing."))

(defn call-result [w]
  (if (in "test-call" w.story)
      "Zora answered the test call from across the street. The test used no private words."
      "No one has tried the call yet."))

(defn eli-plan [w]
  (cond
    (in "private-end" w.story) "Eli has his folded drawing and his folded notice."
    (in "public-end" w.story) "Eli chose a short public request. His folded drawing is on the crate."
    (in "choose-private" w.story) "Eli chose to bring the drawing out himself."
    (in "choose-public" w.story) "Eli chose a public request without the private detail."
    (in "change-mind" w.story) "Eli no longer wants to call out the whole notice. He has not chosen how to get the drawing."
    True "Eli wants help and plans to call out his whole notice."))

(defn zora-heard [w]
  (cond
    (in "ask-zora-help" w.story)
      "Zora heard the test call and Eli's quiet request for a folded drawing from under the mat. He did not tell her what is in it."
    (in "test-call" w.story)
      "Zora heard the test call. It did not say what Eli drew or where he left it."
    True "Zora has not heard the test call."))

(defn vik-saw [w]
  (cond
    (in "post-request" w.story)
      "When the sheet fell, Vik saw the number 27. Now he can also see the short request on the outside of the folded sheet."
    (in "sheet-falls" w.story)
      "When the sheet fell, Vik saw the number 27, not the rest of the writing."
    True "Vik has not seen the writing on the sheet."))

(setv story-type
 (connected-story
  "Eli's Call Across Dock End"
  road.id
  "Eli holds up a sheet of paper on Dock End. ‘I'll call it out so someone can help!’ he says. A breeze catches one corner, and Vik reaches for it too late. Across the paving, Zora turns at the sound of Eli's voice. Eli has something he wants to keep from her for a little longer."
  "Help Eli get his drawing without calling out what he wants to keep private."
  {"private-end" #("drawing-with-eli"
                   "Eli keeps the folded drawing close. Zora gives him a curious smile, and he smiles back.")
   "public-end" #("drawing-on-crate"
                  "The short request stays on the board. Eli has his folded drawing within reach, and Zora has not been told what is in it.")}
  #(
   (Beat "hear-call" "hear-call" eli.id
    "Eli holds the sheet with both hands. ‘I wrote where I left it and who it's for. If I call all of it out, somebody will know how to help.’ Vik looks up from the pavement. Zora is across the street, looking toward the stall. Eli takes a breath and asks you to listen while he gets ready."
    "Eli intends to call out everything on his sheet."
    :pattern "ask ?thing about the call")

   (Beat "sheet-falls" "sheet-falls" eli.id
    "Eli tries to flatten the moving sheet against a low crate. It slips from his hand and lands open. ‘Oh!’ He catches one corner before it can blow away. Vik sees the number 27 but cannot make out the rest from where he stands. Zora is looking toward the stall. Eli looks at you, suddenly less ready to shout."
    "Eli's open sheet fell onto the crate."
    :after #("hear-call")
    :reveal #(#(sheet crate))
    :pattern "catch the sheet with ?thing")

   (Beat "fold-sheet" "fold-sheet" eli.id
    "‘Please fold it, writing inside,’ Eli says. You lift the sheet from the crate and fold it in half, then again, with the written side hidden. Eli presses the last crease with a finger. ‘You can hold it while I think.’ The crate is bare again, and the folded sheet is in your hand."
    "You folded the sheet and hold it for Eli."
    :after #("sheet-falls")
    :reveal #(#(sheet "pack"))
    :pattern "fold the sheet with ?thing")

   (Beat "test-call" "test-call" vik.id
    "Vik cups a hand beside his mouth. ‘Try a small call first,’ he says. You call, ‘Can someone help us?’ Zora turns at once. ‘Yes? Do you need me?’ Her answer carries clearly across the paving. Eli's mouth opens, then shuts. Vik lowers his hand. ‘That was only a test,’ he tells her, and she gives them a little wave."
    "The safe test call reached Zora."
    :after #("fold-sheet")
    :pattern "test the call with ?thing")

   (Beat "hear-secret" "hear-secret" eli.id
    "Eli draws you close and speaks quietly. ‘I made a bird for Zora. It's a drawing, folded up. I left it under our mat so I could bring it out later, but now I want it.’ He points toward home, then glances across the street. ‘If she hears what it is, she won't get the surprise.’ Vik waits a few steps away."
    "Eli privately explained his drawing and where he left it."
    :after #("fold-sheet")
    :pattern "hear the secret from ?thing")

   (Beat "change-mind" "change-mind" eli.id
    "‘I thought she was too far away to hear,’ Eli says in a low voice. ‘But she heard the little call.’ He looks at the folded sheet in your hand. ‘I don't want to shout the bird part now.’ He is still eager to get the drawing, though. He asks you and Vik to help him find another way."
    "Eli changed his mind after hearing Zora answer."
    :after #("test-call" "hear-secret")
    :pattern "consider the answer with ?thing")

   (Beat "find-options" "find-options" vik.id
    "Vik points to the blank outside of the folded sheet. ‘A short request could go on our little board. It doesn't need to say everything.’ Eli considers that. He could ask Zora quietly to bring the folded drawing, or go inside and bring it himself. ‘I'd like to choose,’ he says. Vik offers his pencil but waits for Eli's answer."
    "Vik offered a short public request or a private trip."
    :after #("change-mind")
    :pattern "weigh the ways with ?thing")

   (Beat "choose-private" "choose-private" eli.id
    "‘I'll get it myself,’ Eli says. ‘Then Zora won't have to see even the outside yet.’ He asks for his folded notice back before he goes. Vik steps aside to give him room, and Zora waits across the street. Eli has chosen a way, but the notice remains in your hand and the drawing remains inside."
    "Eli chose to fetch the drawing himself."
    :after #("find-options")
    :group "drawing-choice"
    :pattern "choose the private way with ?thing")

   (Beat "return-notice" "return-notice" eli.id
    "You hand Eli the folded notice. He takes it carefully by the crease and holds it against his coat. ‘I'll keep this one folded too,’ he says. He looks toward the door, then back at you. The crate stays empty. Vik says he will wait outside with you while Eli goes in and comes back."
    "Eli has his folded notice again."
    :after #("choose-private")
    :carry #(sheet)
    :reveal #(#(sheet eli.id))
    :pattern "return the notice to ?thing")

   (Beat "eli-enters" "eli-enters" eli.id
    "Eli crosses to his home with the folded notice in his hand. ‘Don't call about the bird,’ he says over his shoulder, and grins when Vik puts a finger to his lips. Eli goes inside and closes the door behind him. You and Vik remain on Dock End. The drawing has not come out yet."
    "Eli went inside his home to fetch the drawing."
    :after #("return-notice")
    :reveal #(#(eli.id home.id))
    :pattern "see ?thing off")

   (Beat "eli-returns" "eli-returns" vik.id
    "After a little while Vik calls, ‘Eli, we're still here.’ The door opens. Eli comes back with his notice in one hand and a second folded piece of paper in the other. ‘It was under the mat,’ he says softly to you. He keeps the second fold closed as Zora looks over from across the street."
    "Eli returned with the folded drawing."
    :after #("eli-enters")
    :reveal #(#(eli.id road.id) #(drawing eli.id))
    :pattern "welcome eli back with ?thing")

   (Beat "private-end" "private-end" eli.id
    "Eli slips the notice against his coat and holds the drawing by its folded edge. ‘I'll show her when I'm ready,’ he says. Zora starts toward him, and he asks her to close her eyes for a moment. She laughs and does as he asks. Vik turns toward the stall, giving Eli room to decide what comes next."
    "Eli kept both papers and can choose when to show Zora."
    :after #("eli-returns")
    :pattern "leave the surprise with ?thing")

   (Beat "choose-public" "choose-public" eli.id
    "Eli looks at the board, then at Zora. ‘I'll ask her for help, but not tell her about the bird.’ He wants the short request outside where she can see it; afterward he can tell her quietly what to bring. The folded sheet is still in your hand. Vik holds out his pencil, waiting for you and Eli to agree on the words."
    "Eli chose a short public request and a quiet explanation."
    :after #("find-options")
    :group "drawing-choice"
    :pattern "choose the public request with ?thing")

   (Beat "write-request" "write-request" vik.id
    "You hold the folded sheet steady while Vik writes on its blank outside: ‘Zora, please ask Eli.’ Eli reads the words and nods. The first writing stays inside the fold. ‘That's enough to get her attention,’ Vik says. He gives Eli the pencil to make the last dot, then takes it back. You still have the sheet."
    "Vik wrote Eli's short request on the outside of the folded sheet."
    :after #("choose-public")
    :carry #(sheet)
    :pattern "write the short request with ?thing")

   (Beat "post-request" "post-request" vik.id
    "You set the folded sheet on the little board, with the short request facing out. Vik holds the board steady while you do it. The words inside the fold cannot be seen from the street. Zora notices the sheet and walks over to read it. Eli stands beside you, ready to tell her the rest in a low voice."
    "You placed the folded notice on the board."
    :after #("write-request")
    :carry #(sheet)
    :reveal #(#(sheet board))
    :pattern "post the request with ?thing")

   (Beat "ask-zora-help" "ask-zora-help" zora.id
    "Zora bends to hear Eli. He asks her quietly to bring him the folded drawing from under their mat, without opening it. He does not say what he drew. ‘I can do that,’ she says, and gives him a quick smile. Eli watches her face for a moment. ‘It's a surprise,’ he adds. ‘I won't look,’ she says."
    "Eli privately asked Zora to bring the folded drawing."
    :after #("post-request")
    :pattern "ask ?thing for a quiet favor")

   (Beat "zora-enters" "zora-enters" zora.id
    "Zora heads to the door while Eli stays beside you. He watches her go, then turns the little board so the request still faces the street. ‘She knows there's a drawing,’ he says, ‘but she doesn't know what it is.’ Zora goes inside and closes the door. Vik rests his hand on the board as the breeze rises again."
    "Zora went inside to fetch the folded drawing."
    :after #("ask-zora-help")
    :reveal #(#(zora.id home.id))
    :pattern "see ?thing home")

   (Beat "zora-returns" "zora-returns" vik.id
    "Vik calls toward the door, ‘We're by the board, Zora.’ She comes out holding a folded piece of paper by one corner. ‘I found it under the mat, and I didn't open it,’ she tells Eli. He lets out a breath and reaches toward her. She waits for him to say where he wants the drawing."
    "Zora returned with the folded drawing."
    :after #("zora-enters")
    :reveal #(#(zora.id road.id) #(drawing zora.id))
    :pattern "welcome zora back with ?thing")

   (Beat "public-end" "public-end" zora.id
    "‘On the crate, please,’ Eli says. Zora lays the folded drawing there, and Eli sets one hand beside it. The short request remains on the board. ‘Thank you for not looking,’ he tells her. ‘Now turn around for a moment.’ Zora turns with a smile. Eli has a little space to pick up his drawing and decide how to show it."
    "Zora placed the folded drawing on the crate."
    :after #("zora-returns")
    :reveal #(#(drawing crate))
    :pattern "settle the drawing with ?thing")

   (Beat "mat-detail" "mat-detail" zora.id
    "Zora says their mat is inside, on the floor. It is tan coir with a gray edge, plain on both sides. ‘Eli knows the one,’ she says. ‘It stays where it is, and we wipe our feet on it.’ She brushes a little dust from one boot and looks toward him, waiting to hear whether he wants anything else."
    "Zora described the mat kept inside her home."
    :pattern "ask ?thing about the mat")

   (Beat "vik-glimpse" "vik-glimpse" vik.id
    "‘When it fell, I saw the number 27,’ Vik says. ‘I didn't see the other words.’ He puts his hands behind his back and looks at Eli rather than trying to read the folded sheet. ‘A number can tell you where a thing belongs, but it didn't tell me what Eli wanted done with it.’"
    "Vik described his brief glimpse of the fallen sheet."
    :after #("sheet-falls")
    :pattern "ask ?thing about his glimpse")

   (Beat "eli-wish" "eli-wish" eli.id
    "Eli puts a finger to his lips, then speaks close to you. ‘I want her to see the bird when I give it to her. I made the wings big, like this.’ He spreads his arms and nearly bumps Vik, who steps aside with a laugh. Eli folds his arms again. ‘The paper wings fit better than mine.’"
    "Eli described the surprise he wants to give Zora."
    :after #("hear-secret")
    :pattern "ask ?thing about the wings")
  )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {zora.id road.id eli.id road.id vik.id road.id}
  :props {mat.id home.id
          sheet eli.id
          drawing home.id
          crate road.id
          board road.id}
  :local {sheet (Entity "item" "the notice" #("notice" "sheet" "paper")
                 "A sheet of paper with writing on one side.")
          drawing (Entity "feature" "the drawing" #("drawing")
                   "A folded piece of paper belonging to Eli.")
          crate (Entity "feature" "the low crate" #("crate")
                 "A low crate beside the public path.")
          board (Entity "feature" "the little board" #("board")
                 "A little board with room for a sheet of paper.")}
  :fixtures [mat.id sheet drawing crate board]
  :open-holders {crate "on" board "on"}
  :aliases {zora.id #("zora")
            eli.id #("eli")
            vik.id #("vik")
            mat.id #("mat" "doormat")}
  :answers {"where is the notice" notice-place
            "where is the drawing" drawing-place
            "what did the test show" call-result
            "what is eli planning" eli-plan
            "what did zora hear" zora-heard
            "what did vik see" vik-saw}
  :village v))

(setv questions #("where is the notice"
                  "where is the drawing"
                  "what did the test show"
                  "what is eli planning"
                  "what did zora hear"
                  "what did vik see")
      common (+ #("ask eli about the call")
                questions
                #("catch the sheet with eli")
                questions
                #("fold the sheet with eli")
                questions
                #("test the call with vik"
                  "hear the secret from eli"
                  "consider the answer with eli"
                  "weigh the ways with vik")
                questions)
      private-route (+ common
                       #("choose the private way with eli")
                       questions
                       #("return the notice to eli")
                       questions
                       #("see eli off")
                       questions
                       #("welcome eli back with vik")
                       questions
                       #("leave the surprise with eli"))
      public-route (+ common
                      #("choose the public request with eli")
                      questions
                      #("write the short request with vik"
                        "post the request with vik")
                      questions
                      #("ask zora for a quiet favor"
                        "see zora home")
                      questions
                      #("welcome zora back with vik")
                      questions
                      #("settle the drawing with zora")))

(setv walkthroughs {"private-end" private-route
                   "public-end" public-route}
      optional-walkthroughs
      {"private-end"
       (+ common
          #("ask zora fay about the mat"
            "ask vik crow about his glimpse"
            "ask eli fay about the wings"
            "choose the private way with eli"
            "return the notice to eli"
            "see eli off"
            "welcome eli back with vik"
            "leave the surprise with eli"))
       "public-end"
       (+ common
          #("ask vik about his glimpse"
            "choose the public request with eli"
            "write the short request with vik"
            "post the request with vik"
            "ask zora for a quiet favor"
            "see zora home"
            "welcome zora back with vik"
            "ask zora about the mat"
            "ask eli about the wings"
            "settle the drawing with zora"))})
