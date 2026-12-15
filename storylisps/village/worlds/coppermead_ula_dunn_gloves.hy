"A paper bird, a pair of red gloves, and a surprise for Selma."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "ula-dunn-gloves")
      ula (v.fact "ula-dunn")
      ren (v.fact "ren-tan")
      selma (v.fact "selma-kaur")
      home (v.fact "coppermead-31-bell-green")
      green (v.fact "bell-green")
      way (v.fact "copper-way")
      tray "bird-wool-tray"
      patch "bird-wool-patch"
      box "bird-wool-box"
      ledge "bird-wool-ledge"
      bird "bird-wool-paper-bird")

(assert (= (gloves.attribute "base") "wool"))
(assert (and (= (gloves.one "owner") ula.id)
             (gloves.allowed? "shift" ula.id)
             (gloves.allowed? "lend" ula.id)))
(assert (and (= (get ula.fields "pronouns") "she")
             (= (get ren.fields "pronouns") "he")
             (= (get selma.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") green.id)))
(assert (and (= (green.attribute "access") "open")
             (in way.id (green.targets "joins"))
             (in selma.id (ula.targets "neighbor"))))

(setv entry-room green.id
      anchor-facts #("ula-dunn-gloves" "ula-dunn" "ren-tan" "selma-kaur"
                     "coppermead-31-bell-green" "bell-green" "copper-way"))

(defn gloves-place [w] (at-item w gloves.id))
(defn bird-place [w] (at-item w bird))
(defn ula-place [w] (at-item w ula.id))

(defn ren-knowledge [w]
  (cond
    (in "share-secret" w.story)
      "Ren knows that the paper bird is for Selma and that Ula wants the wings to stand. He knows she hoped to surprise Selma."
    (in "ask-need" w.story)
      "Ren knows the paper has a bent fold, but he has not been told who it is for."
    (in "notice-fold" w.story)
      "Ren saw the bent fold. He has not been told who the bird is for."
    True
      "Ren has not yet been shown what is wrong with the paper bird."))

(defn fold-state [w]
  (cond
    (in "test-fold" w.story)
      "Ren and the visitor gently adjusted the bent fold. One wing can stand again, but it still needs a little support."
    (in "notice-fold" w.story)
      "Ren saw that the weight of the gloves had pressed one wing flat."
    (in "weight-paper" w.story)
      "Ula put her gloves over the paper, but no one has checked the fold underneath yet."
    True
      "No one has pressed the bird with the gloves."))

(defn selma-knowledge [w]
  (cond
    (in "show-bird" w.story)
      "Selma has seen the paper bird and knows Ula made it for her."
    (in "choose-show" w.story)
      "Ula has decided to show Selma the bird, but Selma has not seen it yet."
    True
      "Selma has not been told about the paper bird."))

(setv story-type
  (connected-story
    "Red Wool and the Paper Bird"
    green.id
    "A paper bird lifts one wing and slides across a tray on Bell Green. Ula reaches for it, but a little wind gets there first. Her red wool gloves lie beside the bird. Ren is near the curb, watching the paper lift. ‘Catch that corner,’ Ula says. ‘Please don't call Selma over yet.’"
    "Help Ula save the bird and decide who should hold her gloves."

    {"ren-end" #("gloves-with-ren"
                 "Ren holds Ula's gloves while the bird rests in the box. Selma has not seen her surprise.")
     "selma-end" #("gloves-with-selma"
                   "Selma holds Ula's gloves beside the bird she has just been given.")}

    #((Beat "catch-corner" "catch-corner" ula.id
       "You catch the lifting corner before the paper can reach the curb. The bird slips off the tray onto a clear patch of paving, where you keep one finger on its tail. Its two wings are meant to stand up. Ula bends beside you, her glasses low on her nose. ‘That's it,’ she says. ‘I made it for someone, but not a word yet.’"
       "The visitor caught the bird on the paving."
       :reveal #(#(bird patch))
       :pattern "catch the corner with ?thing")

      (Beat "weight-paper" "weight-paper" ula.id
       "Ula takes her gloves from the tray and lays them across the paper bird. ‘There. They'll keep it still while I move the tray closer.’ The red wool settles over both wings. Ren starts to say something, then stops as Ula reaches for the tray. The paper is quiet under the gloves now, though a narrow point sticks out at one side."
       "Ula used her gloves to hold the bird down."
       :after #("catch-corner")
       :reveal #(#(gloves.id patch))
       :pattern "steady the paper with ?thing")

      (Beat "notice-fold" "notice-fold" ren.id
       "Ren crouches and looks at the point of paper beside the wool. ‘Ula, I think that wing has gone flat.’ She lifts one edge of a glove just enough to see the crease, then lets it rest again. ‘Oh, I was in too much of a hurry,’ she says. Ren offers a finger for the tail, but waits for her to decide what to move."
       "Ren noticed a wing pressed flat beneath the gloves."
       :after #("weight-paper")
       :pattern "spot the fold with ?thing")

      (Beat "free-bird" "free-bird" ula.id
       "Ula lifts her gloves back onto the tray. You slide your hands under the bird and set it beside them. One wing lies low; the other still stands, with a sharp edge against the light. ‘I thought wool would be gentle,’ Ula says. Ren answers softly, ‘It is, but the whole pair was too much weight for that fold.’"
       "Ula removed the gloves and the visitor lifted the bird."
       :after #("notice-fold")
       :reveal #(#(gloves.id tray) #(bird tray))
       :pattern "free the bird with ?thing")

      (Beat "ask-need" "ask-need" ren.id
       "Ren holds his hands above the tray without touching the bird. ‘I can help with the fold, but I need to know what it should look like. Is it meant to sit flat, or stand? And who is it for?’ Ula looks along the street. ‘I wanted that part to be a surprise,’ she says. Ren lowers his hands and waits."
       "Ren asked for enough information to help."
       :after #("free-bird")
       :pattern "ask ?thing what he needs")

      (Beat "share-secret" "share-secret" ula.id
       "Ula draws Ren a little closer to the tray. ‘It's for Selma. I wanted her to find a red bird waiting for her, with both wings up.’ Ren smiles. ‘Then I won't call her over.’ He points to the wing that wasn't bent. ‘We can use that one to see how the other should sit.’ Ula nods, still watching the corner of the street."
       "Ula told Ren about Selma's surprise."
       :after #("ask-need")
       :pattern "share the secret with ?thing")

      (Beat "test-fold" "test-fold" ren.id
       "You hold the bird's body while Ren eases the low wing upward. The paper makes a faint crackle. He stops before the fold is as sharp as the other one, and the wing stays up for a moment before leaning again. ‘Better,’ Ula says. ‘It needs a little support, not another pair of gloves on top.’ Ren looks at the small box by the tray."
       "The wing can stand again but needs support."
       :after #("share-secret")
       :pattern "ease the wing with ?thing")

      (Beat "choose-keep" "choose-keep" ula.id
       "‘Let's keep the surprise,’ you suggest. Ula looks toward Copper Way, then back at the bird. ‘All right. Ren can hold my gloves while I make the wing ready. He'll have to give them back when I ask.’ Ren nods; he hasn't picked anything up. The bird and the red gloves are still together on the tray."
       "Ula chose to keep the surprise and lend the gloves to Ren."
       :after #("test-fold")
       :group "bird-choice"
       :pattern "keep the surprise with ?thing")

      (Beat "lift-gloves" "lift-gloves" ula.id
       "Ula picks up her gloves from the tray and holds them in one hand. The bird is left clear, its wing leaning toward the space the wool occupied. ‘I nearly flattened it again just looking at it,’ she says, and gives a low laugh. Ren turns the small box so its open side faces the tray. He keeps his hands away from the gloves."
       "Ula lifted her gloves from the tray."
       :after #("choose-keep")
       :reveal #(#(gloves.id ula.id))
       :pattern "lift the gloves with ?thing")

      (Beat "nest-bird" "nest-bird" ren.id
       "You lift the bird by its body and settle it in the small box. Ren folds a loose edge of the box inward, just enough to support the leaning wing without pressing it flat. The other wing stands clear. Ula bends for a closer look. ‘Now I can bring the box to Selma when she's ready to see it,’ she says."
       "The bird rests in the box with one wing supported."
       :after #("lift-gloves")
       :reveal #(#(bird box))
       :pattern "settle the bird with ?thing")

      (Beat "ren-end" "ren-end" ren.id
       "Ula offers her gloves to Ren, and he takes the red pair in both hands. ‘I'll hold them until you ask for them,’ he says. The box stays open on the paving, with the bird's wings visible above its edge. Ula gives Ren a quick smile. ‘Now I can work on this without putting the wool on it again.’"
       "Ula lent her gloves to Ren."
       :after #("nest-bird")
       :reveal #(#(gloves.id ren.id))
       :pattern "lend the gloves to ?thing")

      (Beat "choose-show" "choose-show" ula.id
       "‘We could show Selma now,’ you say. Ula looks down at the bird, then toward Copper Way. ‘She'll see the bent wing, but she might like to help it stand. Yes. I'll tell her it was meant to be a surprise.’ Ren steps aside. Ula has decided, but the bird and gloves remain on the tray."
       "Ula chose to show Selma the unfinished bird."
       :after #("test-fold")
       :group "bird-choice"
       :pattern "show the surprise with ?thing")

      (Beat "gather-things" "gather-things" ula.id
       "Ula picks up her gloves and the paper bird. She holds the bird by its body, away from the soft red wool. Ren watches the leaning wing. ‘Don't try to make it perfect on the way,’ he says. ‘Selma can see where it needs help.’ Ula nods and keeps both things in her own hands."
       "Ula picked up the bird and her gloves."
       :after #("choose-show")
       :reveal #(#(gloves.id ula.id) #(bird ula.id))
       :pattern "gather the things with ?thing")

      (Beat "follow-ula" "follow-ula" ula.id
       "Ula heads around the corner toward Copper Way, carrying the bird and her gloves separately. ‘Come along,’ she says. Ren stays beside the tray on Bell Green. You can follow her along the street; the two roads join at the corner. Ula walks slowly enough to keep the paper wing from catching the air."
       "Ula carried the bird and gloves to Copper Way."
       :after #("gather-things")
       :reveal #(#(ula.id way.id))
       :pattern "follow the corner with ?thing")

      (Beat "show-bird" "show-bird" selma.id
       "Selma turns as Ula comes up. ‘I was going to surprise you,’ Ula says, ‘but I pressed a wing flat.’ She sets the paper bird on a low ledge and shows Selma the leaning fold. Selma's face lights up. ‘A red bird! Let me see. The other wing tells us where this one wants to go.’ She doesn't touch it yet."
       "Ula showed Selma the bird on the ledge."
       :after #("follow-ula")
       :reveal #(#(bird ledge))
       :pattern "show the bird to ?thing")

      (Beat "selma-end" "selma-end" selma.id
       "Ula offers Selma her red gloves. ‘Will you hold these for me while we work on your bird?’ Selma takes the pair and holds them clear of the paper. ‘I'll be glad to. You can have them back when you need them.’ Ula puts one finger beside the leaning wing, and Selma points to the fold on the other side."
       "Ula lent her gloves to Selma."
       :after #("show-bird")
       :reveal #(#(gloves.id selma.id))
       :pattern "offer the gloves to ?thing")

      (Beat "wool-detail" "wool-detail" ula.id
       "Ula rubs a thumb against her cuff as she talks. ‘The gloves are mine. They're wool, with gray trim, and I brought them out with me. I can lend them, but I want to know who has them.’ She looks at the paper rather than reaching for the pair. ‘I didn't think their weight would change that little fold.’"
       "Ula explained why she wants to keep track of her gloves."
       :after #("free-bird")
       :pattern "ask ?thing about the wool")

      (Beat "fold-detail" "fold-detail" ren.id
       "‘I saw the point of the wing beside the gloves,’ Ren says. ‘When Ula lifted an edge, we could see the fold had gone flat.’ He traces a small angle in the air, not on the bird. ‘I didn't know then what shape she wanted. The other wing gave us something to compare it with once she told me.’"
       "Ren described what he saw under the gloves."
       :after #("share-secret")
       :pattern "ask ?thing about the crease")

      (Beat "neighbor-detail" "neighbor-detail" ula.id
       "‘Selma is my neighbor,’ Ula says. ‘I made the bird for her because I wanted to give her something bright.’ She smiles at the thought. ‘I had hoped she would first see it with both wings standing. I hadn't planned on a gust, or on my gloves being so good at holding it down.’ Her voice drops on the last word."
       "Ula explained why she made the bird."
       :after #("share-secret")
       :pattern "ask ?thing about her neighbor")

      (Beat "help-detail" "help-detail" ren.id
       "Ren holds his hands apart to show the shape of two wings. ‘I needed to know whether this was a flat piece of paper or something meant to stand. I also needed to know who might see it, so I wouldn't call the wrong person over.’ He smiles. ‘Ula told me enough to help without asking me to guess.’"
       "Ren explained the information he needed."
       :after #("share-secret")
       :pattern "ask ?thing about helping")

      (Beat "box-detail" "box-detail" ren.id
       "Ren points to the small box on the paving. Its sides are low, and one loose edge can be folded inward. ‘That edge could hold a wing up,’ he says. ‘It wouldn't need to sit on top of the paper.’ He leaves the box where it is. The tray is nearby, with enough room to work at the edge of the path."
       "Ren described the box as a possible support."
       :after #("share-secret")
       :pattern "discuss the box with ?thing"))

    :rooms [green.id way.id home.id]
    :closed [home.id]
    :cast {ula.id green.id ren.id green.id selma.id way.id}
    :props {gloves.id tray
            bird tray
            tray green.id
            patch green.id
            box green.id
            ledge way.id}
    :local {bird (Entity "feature" "the paper bird" #("bird" "paper bird")
                   "A red paper bird with two folded wings.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray beside the path.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the path.")
            box (Entity "feature" "the small box" #("box")
                  "A small open box with a loose edge.")
            ledge (Entity "feature" "the low ledge" #("ledge")
                    "A low ledge beside the public street.")}
    :details {gloves.id "Ula's small red wool gloves have gray trim."
              green.id "Paving runs along Bell Green. Copper Way joins it at the corner."
              way.id "Copper Way meets Bell Green at the corner."}
    :aliases {ula.id #("ula") ren.id #("ren") selma.id #("selma")
              gloves.id #("gloves")}
    :fixtures [gloves.id bird tray patch box ledge]
    :open-holders {tray "on" patch "on" box "in" ledge "on"}
    :answers {"where are ulas gloves" gloves-place
              "where is the paper bird" bird-place
              "where is ula" ula-place
              "what does ren know" ren-knowledge
              "what happened to the wing" fold-state
              "what does selma know" selma-knowledge}
    :village v))

(setv common #("catch the corner with ula"
               "steady the paper with ula"
               "spot the fold with ren"
               "free the bird with ula"
               "ask ren what he needs"
               "share the secret with ula"
               "ease the wing with ren"))

(setv walkthroughs
  {"ren-end" (+ common #("keep the surprise with ula"
                         "lift the gloves with ula"
                         "settle the bird with ren"
                         "lend the gloves to ren"))
   "selma-end" (+ common #("show the surprise with ula"
                           "gather the things with ula"
                           "follow the corner with ula"
                           "go to copper way"
                           "show the bird to selma"
                           "offer the gloves to selma"))})

(setv optional-walkthroughs
  {"ren-end" (+ common #("ask ula about the wool"
                         "ask ren about the crease"
                         "ask ula about her neighbor"
                         "ask ren about helping"
                         "discuss the box with ren"
                         "keep the surprise with ula"
                         "lift the gloves with ula"
                         "settle the bird with ren"
                         "lend the gloves to ren"))
   "selma-end" (+ common #("ask ula about the wool"
                           "ask ren about the crease"
                           "ask ula about her neighbor"
                           "ask ren about helping"
                           "discuss the box with ren"
                           "show the surprise with ula"
                           "gather the things with ula"
                           "follow the corner with ula"
                           "go to copper way"
                           "show the bird to selma"
                           "offer the gloves to selma"))})
