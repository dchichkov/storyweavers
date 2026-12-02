"The Route in Chalk, a walk you can explain two ways."

(import random sys)
(import collections [Counter])
(import storylisps.adventures.runtime [AdventureSession Beat Entity])
(import storylisps.adventures.sampling [sample-one])
(import storylisps.village.catalog [Village])
(import storylisps.village.checks.replay [run-story-check])
(import storylisps.village.connected [at-item connected-story instance])

(setv village (Village)
      period "autumn-afternoon"
      naji (village.fact "naji-hess")
      anwar (village.one naji.id "parent")
      home (village.one naji.id "home")
      lime (village.one home.id "street")
      noel (village.fact "noel-kim")
      kim (village.one noel.id "home")
      orchard (village.one kim.id "street")
      edna (village.fact "edna-marsh")
      tin (village.fact "anwar-hess-pocket-tin")
      chalk (village.fact "naji-hess-chalk-box")
      bottle (village.fact "naji-hess-water-bottle")
      notebook (village.fact "naji-hess-notebook")
      bag (village.fact "naji-hess-cloth-bag")
      peep (village.fact "birchfield-peep")
      scoop (village.fact "birchfield-peep-seed-scoop")
      mat (village.fact "birchfield-27-orchard-bank-doormat")
      pad (village.fact "noel-kim-route-pad")
      cloth (village.fact "noel-kim-cloth-bag")
      sign "route-slate"
      slip "walking-slip"
      sill "kim-window-sill")

(assert (in orchard.id (lime.targets "joins")))
(assert (in lime.id (orchard.targets "joins")))
(assert (in noel.id (anwar.targets "neighbor")))
(assert (= (get peep.fields "species") "finch"))
(assert (= (peep.one "home") kim.id))
(assert (= (peep.one "owner") noel.id))
(assert (= (scoop.one "used-with") peep.id))
(assert (= (mat.one "owner") kim.id))
(assert (not (get mat.fields "portable")))
(for [[item owner use site slot]
      [[tin anwar "keep" home "shelf"] [chalk naji "draw" home "shelf"]
       [bottle naji "drink" home "shelf"] [notebook naji "record" home "desk"]
       [bag naji "shop" home "hook"] [scoop noel "feed" kim "shelf"]
       [pad noel "record" kim "desk"] [cloth noel "shop" kim "hook"]]]
  (assert (= (village.initial-placement item.id) #(site.id slot)))
  (assert (= (item.one "owner") owner.id))
  (assert (= (get item.fields "use") use))
  (assert (item.allowed? "shift" owner.id)))
(assert (= (village.initial-placement mat.id) #(kim.id "floor")))
(assert (tin.allowed? "lend" anwar.id))

(defn directions-answer [world]
  (cond
    (= (.get world.positions slip) sign)
      (+ "The directions are on the slate at " lime.name ", held down by " tin.name ".")
    (= (.get world.positions slip) edna.id)
      (+ edna.name " has the directions folded with her sketchbook.")
    True (at-item world slip)))

(defn arrival-answer [world]
  (setv location (.get world.positions edna.id))
  (cond
    (and (= location kim.id) (= world.ending "chalk-route"))
      (+ "Edna followed the chalk from " lime.name " and found " kim.name " on her own.")
    (and (= location kim.id) (= world.ending "walked-together"))
      (+ "You walked with Edna from " lime.name " to " kim.name " and showed her the mat.")
    (= location orchard.id) (+ "Edna has reached " orchard.name ".")
    True "Edna is waiting to decide how she'll get there."))

(setv RouteInChalk
  (connected-story
    "The Route in Chalk" home.id
    (+ "You are Naji Hess. There's a clean page in your notebook, and you're a little nervous about making the first mark with other people there. "
       "Noel said you could all meet on his front path at " kim.name " before the light goes. Edna asked how to get there from "
       lime.name ". You said, ‘It's obvious once you've done it.’ The look she gave you made you want to try that sentence again. "
       "You could make a sign she can follow without you, or walk with her and show what you mean.")
    "Help Edna get to the sketching meet and decide how to give the directions."
    {"shared-chalk" #("chalk-route"
       "Edna leaves her sketchbook open on her knee. The first mark she makes is a crooked little arrow. ‘For the person who comes after me,’ she says.")
     "shared-walk" #("walked-together"
       "Noel leaves the front door ajar so the three of you can hear the street but keep the drawing paper out of the wind. Edna holds your folded map and draws the gutter stone beside it.")}

    #((Beat "heard-anwar" "ask-about-sign" anwar.id
        (+ "‘How would you tell somebody to find Noel's if they hadn't been before?’ you ask. Anwar stops brushing flour off his sleeve. "
           "‘Start at a place they can see. Don't call it the usual corner.’ He nods toward the little slate he lent you for the corner. "
           "‘Put the chalk on that. The people on the bend asked us to keep their gate clear. If you need a weight for the loose page, come ask me for my "
           (tin.attribute "hue" period) " tin.’")
        "Anwar explained where the chalk may go and offered his tin as a weight."
        :pattern "ask ?thing about leaving directions")
      (Beat "heard-noel" "ask-about-arrival" noel.id
        (+ "Noel runs a finger down a blank edge of his route pad. ‘On my rounds, I describe what you see at the turn. At this one, you see the drain and a "
           (orchard.attribute "sign" period) " sign. "
           "Then " kim.name " is the first door with the " (mat.attribute "base" period) " mat set lengthwise.’ Peep hops along the sill. The loose seed scoop ticks against the wood. "
           "Noel lays his " (cloth.attribute "hue" period) " cloth bag flat and rests the scoop on it. ‘It'll stay quiet there. A soft knock will keep it like that. Will you tell people?’")
        "Noel gave a visible landmark and cushioned Peep's scoop so it wouldn't rattle on the sill."
        :after #("heard-anwar") :reveal #(#(cloth.id sill) #(scoop.id cloth.id))
        :pattern "ask ?thing how to recognize the door")
      (Beat "worked-out-route" "read-route" edna.id
        (+ "You lay the " (notebook.attribute "hue" period) " notebook flat on your cloth bag. Edna leans over as you draw the drain, the bend and the long mat. "
           "‘Which side of the drain do I start on?’ she asks. You add the low wall you hadn't thought to mention. She tries your directions out loud, "
           "stopping just where an arrow crosses one of the lines. You redo the arrow beside the line and copy that version on a slip. "
           "‘There,’ she says. ‘Now it reads in the order my feet would go.’ You slide the notebook inside the bag.")
        "Edna read the directions back and Naji added a landmark for the correct start."
        :after #("heard-noel") :carry #(notebook.id bag.id)
        :reveal #(#(slip "pack") #(notebook.id bag.id)) :pattern "read the draft to ?thing")
      (Beat "chose-chalk" "choose-chalk" edna.id
        "‘Would you like to try it from a sign?’ you ask. Edna closes her sketchbook around one finger. ‘Yes, if I can go at my speed. Put the chalk where other people may look at it too. Just tell me where it starts and let me make the turn.’"
        "Edna asked for a public sign and a chance to try the route independently."
        :after #("worked-out-route") :group "route-plan" :pattern "offer the chalk route to ?thing")
      (Beat "borrowed-tin" "borrow-weight" anwar.id
        "Anwar shakes the tin once beside his ear, then gives it to you with the lid firmly shut. ‘That'll hold the slip down. Leave it flat, and put it well back from the pavement. Folk shouldn't have to walk around it.’"
        "Anwar lent Naji his closed tin to keep the route slip from blowing away."
        :after #("chose-chalk") :reveal #(#(tin.id "pack")) :pattern "ask ?thing for the tin")
      (Beat "marked-route" "chalk-slate" sign
        (+ "The slate is small enough to reach from the dry side of the bend. You chalk a drain, a bend and the number " (str (get kim.fields "number"))
           ". Under the number you write ‘Knock softly.’ You press the paper slip down with the tin in case anybody prefers words to pictures. "
           "Edna looks from the first arrow to the actual drain, then puts the strap of her sketchbook over her wrist. ‘Go on ahead,’ she says. ‘I think I can do this one from here.’ "
           "You put the unused chalk in your bag.")
        "The chalk slate and diagram went up at Lime Fold. Edna chose to follow them herself."
        :after #("borrowed-tin") :carry #(slip tin.id chalk.id bag.id)
        :reveal #(#(slip sign) #(tin.id sign) #(chalk.id bag.id) #(edna.id orchard.id))
        :pattern "draw the route on ?thing")
      (Beat "shared-chalk" "check-chalk" noel.id
        "Noel has just put a clean sheet on the sketch board when two quiet taps come at the door. He leans back so you can see Edna on the mat. ‘I passed the drain, then found the mat exactly the way it lay in your picture.’ She holds the pen out to you. ‘You can start drawing instead of coming back to fetch me next time.’"
        "Edna followed the chalk and knocked at Noel's door on her own."
        :after #("marked-route") :reveal #(#(edna.id kim.id))
        :pattern "wait for the taps with ?thing")
      (Beat "chose-walk" "choose-walk" edna.id
        (+ "‘I could walk beside you this time,’ you say. ‘I'll leave the slate clean. You can take the little map in case you come another day.’ "
           "Edna looks at the sun still on one side of the street. ‘Let's go together. That way I can ask why you've drawn the drain twice.’ "
           "You stop long enough to take a sip from your " (bottle.attribute "hue" period) " bottle, tighten its lid and put it in the bag. "
           "Edna takes a few steps toward Orchard Bank and waits by the corner for you to point out the sign.")
        "You agreed to walk together and keep the directions as a private paper copy."
        :after #("worked-out-route") :carry #(bag.id bottle.id) :group "route-plan"
        :reveal #(#(bottle.id bag.id) #(edna.id orchard.id)) :pattern "offer to walk with ?thing")
      (Beat "saw-the-mat" "point-out-mat" edna.id
        (+ "At the corner you point to the " (orchard.attribute "sign" period) " sign and the drain underneath it. Edna lines up your fold with the curb. "
           "‘That little arrow makes more sense from this side,’ she says. You point out the long mat at the first door. She keeps her eyes on it as she walks the last few steps ahead of you.")
        "You met Edna at the Orchard Bank corner and showed her why the turn and the mat are useful landmarks."
        :after #("chose-walk") :reveal #(#(edna.id kim.id)) :pattern "show the turn to ?thing")
      (Beat "shared-walk" "pass-private-map" edna.id
        "You reach the mat beside Edna. She gives the door two taps, then waits for an answer. You pass her the slip. ‘I can try it without you next time,’ she says. ‘And you can walk this way if you feel like it, without having to be the arrow.’ She folds it with her sketchbook as Noel opens the door."
        "You walked alongside Edna and she kept the folded map for her next trip."
        :after #("saw-the-mat") :carry #(slip) :reveal #(#(slip edna.id))
        :pattern "give the folded map to ?thing"))

    :rooms [home.id lime.id orchard.id kim.id]
    :cast {anwar.id home.id noel.id kim.id edna.id lime.id}
    :props {tin.id None chalk.id None bottle.id None notebook.id None bag.id None
            peep.id sill scoop.id None mat.id None pad.id None cloth.id None
            sign lime.id slip None sill kim.id}
    :local {sign (Entity "feature" "the dry slate" #("slate" "sign")
                         "The slate leans just inside the wall at the start of the path. Someone can read it without stepping into the street.")
            slip (Entity "item" "the route slip" #("slip" "folded map")
                         "The little diagram shows the edge of the drain, a bend and a long doormat. There's a clear place to fold it.")
            sill (Entity "feature" "the window sill" #("sill")
                         "A broad sill with a place for the seed scoop. Peep can see out without having to come near the open door.")}
    :details {home.id (+ "At " home.name " the front path is dry in patches. Anwar leans in the doorway in his "
                         (anwar.attribute "coat" period) " coat, watching the last of the rain run off the gate.")
              lime.id (+ "At " lime.name " the low wall ends just before the drain. There's just enough space behind the wall for the slate.")
              orchard.id (+ "A " (orchard.attribute "sign" period) " sign stands at the bend on " orchard.name ". "
                             "From this side you can see the path up to " kim.name " without taking another step.")
              kim.id (+ "At " kim.name " the " (mat.attribute "base" period) " doormat lies lengthwise under the sill. There is enough room here to leave the wet paving behind.")
              anwar.id "Anwar is thinking ahead to whoever has to brush the path after it dries."
              noel.id "Noel remembers a route by the landmarks that come after each turn."
              edna.id "Edna wants directions she can use at her own pace."
              mat.id (+ "The " (mat.attribute "hue" period) " doormat lies lengthwise beneath the window.")
              tin.id (+ "The " (tin.attribute "hue" period) " pocket tin has a close lid and a flat bottom.")
              chalk.id (+ "A few dry sticks of chalk knock gently together in the " (chalk.attribute "hue" period) " box.")
              bottle.id (+ "Your " (bottle.attribute "hue" period) " bottle has a screw lid and fits in your cloth bag.")
              notebook.id "Your notebook has a blank page waiting for a drawing."
              bag.id "Your cloth bag opens wide enough to slide a notebook in flat."
              peep.id (+ "Peep is a small finch with a " (peep.attribute "back" period)
                         " back. Its tail tips down when it listens to something below.")
              scoop.id (+ "The light " (scoop.attribute "base" period)
                          " scoop has a thin lip. A tap against bare wood carries to the front path.")
              pad.id "Noel's route pad has room for landmarks beside the turns."
              cloth.id "Noel uses the cloth bag as a soft mat for the scoop when he puts it down."}
    :aliases {anwar.id #("anwar" "dad") noel.id #("noel") edna.id #("edna")
              tin.id #("tin" "pocket tin") chalk.id #("chalk" "chalk box")
              bottle.id #("bottle") notebook.id #("notebook") pad.id #("route pad")
              scoop.id #("scoop") mat.id #("doormat")}
    :fixtures [mat.id pad.id scoop.id tin.id cloth.id]
    :answers {"where are the directions" directions-answer
              "how did edna get there" arrival-answer
              "where is peep's scoop" (fn [world] (at-item world scoop.id))
              "where is my notebook" (fn [world] (at-item world notebook.id))}
    :open-holders {bag.id "in" cloth.id "on" sign "on" sill "on"}
    :village village))

(setv route-questions
  {"shared-chalk" [["Where are the directions?" "on the slate at Lime Fold"]
                   ["How did Edna get there?" "found 27 Orchard Bank on her own"]
                   ["Where is Peep's scoop?" "on Noel's cloth bag"]
                   ["Where is my notebook?" "in Naji's cloth bag"]]
   "shared-walk" [["Where are the directions?" "Edna Marsh has the directions folded"]
                  ["How did Edna get there?" "walked with Edna from Lime Fold"]
                  ["Where is Peep's scoop?" "on Noel's cloth bag"]
                  ["Where is my notebook?" "in Naji's cloth bag"]]})

(defn verify-sampler []
  (setv endings (Counter
    (gfor seed (range 60) (get (sample-one RouteInChalk (random.Random seed) None "story") "ending"))))
  (assert (= (set endings) #{"chalk-route" "walked-together"}) endings)
  (print endings))

(when (= __name__ "__main__")
  (if (= (cut sys.argv 1 None) ["--check-sampler"])
    (verify-sampler)
    (run-story-check RouteInChalk route-questions)))
