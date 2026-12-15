(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "santi-vega-pocket-tin")
      santi (v.fact "santi-vega")
      inez (v.fact "inez-vega")
      lena (v.fact "lena-vega")
      home (v.fact "hazelcross-21-hazel-crescent")
      street (v.fact "hazel-crescent")
      bindery (v.fact "clock-lane-bookbindery")
      bird "pocket-shelter-paper-bird"
      crate "pocket-shelter-crate"
      dry "pocket-shelter-dry-place"
      edge "pocket-shelter-edge"
      side "pocket-shelter-side"
      rail "pocket-shelter-rail"
      ledge "pocket-shelter-ledge"
      tray "pocket-shelter-tray")

(assert (= (tin.one "owner") santi.id))
(assert (and (tin.allowed? "shift" santi.id) (= (tin.attribute "base") "tin")))
(assert (and (= (get home.fields "access") "family")
             (= (get bindery.fields "access") "staff")))
(assert (and (= (street.attribute "access") "open")
             (in bindery.id (street.targets "buildings"))))
(assert (and (= (get santi.fields "pronouns") "he")
             (= (get inez.fields "pronouns") "she")
             (= (get lena.fields "pronouns") "she")))

(setv entry-room street.id
      anchor-facts #("santi-vega-pocket-tin" "santi-vega" "inez-vega"
                     "lena-vega" "hazelcross-21-hazel-crescent"
                     "hazel-crescent" "clock-lane-bookbindery"))

(defn tin-place [w] (at-item w tin.id))
(defn bird-place [w] (at-item w bird))
(defn crate-place [w] (at-item w crate))

(defn wing-state [w]
  (cond
    (in "free-wing" w.story)
    "The wing bent when Inez tried the tin. You gently moved the bird away; the wing is still bent, but it has room."
    (in "try-tin" w.story)
    "The bird is on the tin. One wing bent over the round edge when Inez tried to make it fit."
    True
    "The paper bird has two wide wings. Nobody has tried it on the tin."))

(defn shelter-state [w]
  (cond
    (in "tray-end" w.story)
    "Inez and Santi are in the sheltered place. The crate stands on its side and the bird rests in the tray."
    (in "hang-end" w.story)
    "Inez and Santi are in the sheltered place. The crate is at the edge and the bird hangs from the rail."
    (in "invite-pair" w.story)
    "Inez and Santi are in the sheltered place beside the upright crate."
    (in "shift-crate" w.story)
    "The crate is at the edge, leaving the sheltered place clear. Inez and Santi have not stepped into it yet."
    (in "tip-crate" w.story)
    "The crate is on its side, leaving space in the sheltered place. Inez and Santi have not stepped into it yet."
    True
    "The crate takes up much of the sheltered place. Inez and Santi are still outside it."))

(defn santi-words [w]
  (cond
    (in "try-tin" w.story)
    "Santi told Inez that the bird was too wide for his tin. He saw the wing bend when she tried it."
    (in "trace-bird" w.story)
    "Santi showed you the paper bird and asked you to keep its wings wide."
    True
    "Santi has not yet shown you what he wants to keep dry."))

(setv story-type
  (connected-story
    "Santi's Bird in the Rain"
    street.id
    "Rain begins with a sharp patter on the bookbindery porch. A paper bird lifts one wing in the breeze, and Santi catches the crate before it can slide. Inez wants to get him under the porch with her, but the crate takes up most of the dry place. Lena stands by the street, holding her coat over the bird. Santi has a small tin in his hand."
    "Make room for Inez and Santi under the porch and find a dry place for the paper bird."
    {"hang-end" #("bird-on-rail"
                   "Rain taps the crate at the edge. Under the porch, the paper bird hangs clear of the people below.")
     "tray-end" #("bird-in-tray"
                   "The upright crate leaves a narrow sheltered place. The paper bird rests in the tray, where its wings have room.")}
    #(
      (Beat "call-inez" "call-inez" inez.id
        "Inez holds out a hand toward Santi, then stops when the crate rocks. ‘I thought this porch was wide enough,’ she says. ‘I want him beside me, not out in the rain while I stand in the dry.’ Lena keeps her coat above the paper bird. Santi watches the edge of the crate and says, ‘Don't flatten it.’"
        "Inez wants room for herself and Santi."
        :pattern "call ?thing to the porch")

      (Beat "show-tin" "show-tin" santi.id
        "Santi opens his hand to show you his small oval tin. ‘Mine,’ he says. Its tan surface is dull in the soft light. He sets it on the dry ledge himself and lifts the lid. ‘It keeps things.’ Inez looks from the tin to the paper bird, and Lena gives Santi a little room at the ledge."
        "Santi set his own open tin on the ledge."
        :after #("call-inez")
        :reveal #(#(tin.id ledge))
        :pattern "invite ?thing to show the tin")

      (Beat "trace-bird" "trace-bird" santi.id
        "Santi points along the paper bird without pressing it. Its body is folded narrow, but its two wings spread across the top of the crate. ‘Wide,’ he says, holding his arms out. Lena smiles. ‘He made it this morning. He wants to keep it dry and see both wings.’ A drop lands on her sleeve, and she shifts her coat above the paper."
        "Santi showed how wide he wants the bird's wings."
        :after #("show-tin")
        :pattern "follow ?thing to the bird")

      (Beat "try-tin" "try-tin" inez.id
        "‘The tin might do,’ Inez says. She lifts the bird from the crate and sets it across the open tin. One wing bends down over the round edge. ‘No, too wide!’ Santi says. Inez stops at once. ‘You're right. I saw the small body, not the wings.’ The bird remains across the tin; the bent wing needs room."
        "Inez tried the bird on the tin and Santi saw a wing bend."
        :after #("trace-bird")
        :reveal #(#(bird tin.id))
        :pattern "watch ?thing try the tin")

      (Beat "free-wing" "free-wing" bird
        "Santi nods when you offer to help. You lift the paper bird gently from the tin and set it back on the crate. Its bent wing rises a little, though the fold is still there. ‘There,’ he says, watching the tip. Inez leaves the tin open on the ledge. Lena keeps the coat above the bird while you draw your hands away."
        "You moved the bird from the tin back to the crate."
        :after #("try-tin")
        :reveal #(#(bird crate))
        :pattern "ease ?thing off the tin")

      (Beat "measure-space" "measure-space" lena.id
        "Lena stands at the edge of the porch and holds out both hands. ‘There's room for the two of them if the crate moves,’ she says. ‘The bird needs another place first.’ She points to a rail under the porch and a shallow tray on the ledge. Santi looks at both. Inez waits for him to decide where his bird should go."
        "Lena found two possible dry places for the bird."
        :after #("free-wing")
        :pattern "measure the porch with ?thing")

      (Beat "rain-sound" "rain-sound" lena.id
        "Lena tilts her head toward the street. The rain sounds quick on the paving and slower on the porch roof. ‘It came sooner than I thought,’ she says. ‘I was going to walk on, but I can stay here with you.’ She holds her coat up without pulling it over anyone's head, and waits to see what Santi wants to do."
        "Lena heard the rain and offered to stay."
        :pattern "listen to the rain with ?thing")

      (Beat "santi-wing" "santi-wing" santi.id
        "Santi holds his hands out again, one high and one low. ‘That wing went down,’ he says. He is talking about the moment Inez tried the tin, not asking her to try it again. ‘I want two wings.’ He gives you a quick smile and makes a small bird sound. Inez answers with a soft one of her own."
        "Santi described the wing he saw bend."
        :after #("try-tin")
        :pattern "ask ?thing about the wing")

      (Beat "inez-mistake" "inez-mistake" inez.id
        "Inez rubs a drop of rain from her sleeve. ‘I was so busy trying to find a dry place that I looked only at the bird's body,’ she says. ‘Santi saw the wings before I did.’ She gives him a small bow. ‘Thank you for telling me.’ Santi gives her a much lower bow in return and nearly loses his balance."
        "Inez said thank you to Santi for correcting her."
        :after #("try-tin")
        :pattern "ask ?thing about her idea")

      (Beat "ledge-detail" "ledge-detail" lena.id
        "Lena points out the shallow tray on the ledge. ‘The sides are low, so the wings can spread. The ledge is under the roof, but the tray doesn't have a lid.’ She points higher, to the rail. ‘We could hang the bird there instead. Both places are dry now; they would hold it in different ways.’"
        "Lena described the tray and the rail."
        :after #("free-wing")
        :pattern "compare the dry places with ?thing")

      (Beat "crate-detail" "crate-detail" inez.id
        "Inez studies the crate. ‘It can stand on its side under here, or go out to the edge,’ she says. ‘It's only an empty crate, but the bird shouldn't be on it when we move it.’ She presses one boot against the paving to show where she hopes to stand. ‘I'd like enough room for Santi beside me.’"
        "Inez described two ways to make room."
        :after #("free-wing")
        :pattern "consider the crate with ?thing")

      (Beat "choose-rail" "choose-rail" santi.id
        "Santi looks up at the rail. ‘Bird up there,’ he says. He stretches one hand toward it, then leaves the paper alone. Lena finds the little loop already folded into the bird's back and shows it to you. The bird is still on the crate. Inez waits by the porch while you get ready to hang it."
        "Santi chose the rail; the bird is still on the crate."
        :after #("measure-space")
        :group "bird-place-choice"
        :pattern "choose the rail with ?thing")

      (Beat "hang-bird" "hang-bird" bird
        "You lift the bird by its folded body and slip its paper loop over the rail. It hangs under the roof, both wings clear of the wood. The bent tip is still visible. Santi tips his head back. ‘Flying,’ he says. Lena lowers her coat now that the bird is under cover, and the top of the crate is empty."
        "You hung the bird from the rail."
        :after #("choose-rail")
        :reveal #(#(bird rail))
        :pattern "hang ?thing from the rail")

      (Beat "shift-crate" "shift-crate" crate
        "You slide the empty crate out to the edge of the pavement. Its bottom makes a rough sound against the paving, and rain spots its top. Inez steps aside to give you room. The dry place under the porch is clear now. Santi watches the hanging bird move a little in the air, but its loop stays on the rail."
        "You moved the empty crate to the edge."
        :after #("hang-bird")
        :reveal #(#(crate edge))
        :pattern "slide ?thing to the edge")

      (Beat "collect-tin" "collect-tin" santi.id
        "Santi reaches for his tin on the ledge. He closes it and picks it up himself, holding it against his coat. ‘Bird too big,’ he says, then points up and laughs. Inez laughs too. Lena looks at the clear sheltered place and offers Inez her arm, while Santi keeps his own tin in his hand."
        "Santi closed and picked up his tin."
        :after #("shift-crate")
        :reveal #(#(tin.id santi.id))
        :pattern "invite ?thing to collect his tin")

      (Beat "hang-end" "hang-end" inez.id
        "You invite Inez and Santi into the space you cleared. Inez takes Lena's arm for a step, then stands beside Santi under the porch. He holds his tin and looks up at the bird. ‘Its wing can stay wide,’ he says. A drop falls from the roof onto the crate at the edge, and Inez draws him a little closer."
        "Inez and Santi stepped into the sheltered place."
        :after #("collect-tin")
        :reveal #(#(inez.id dry) #(santi.id dry))
        :pattern "welcome ?thing under the porch")

      (Beat "choose-tray" "choose-tray" santi.id
        "Santi points to the shallow tray. ‘Bird there,’ he says. He holds his hands flat to show how the wings can spread. Lena moves her coat a little higher so you can reach the crate. The bird is still resting on it; choosing the tray has not moved the paper. Inez waits beside the porch and watches your hands."
        "Santi chose the tray; the bird is still on the crate."
        :after #("measure-space")
        :group "bird-place-choice"
        :pattern "choose the tray with ?thing")

      (Beat "tray-bird" "tray-bird" bird
        "You lift the bird by its folded body and settle it in the shallow tray. Its wings spread over the bottom without touching the sides. Santi points to the bent tip. ‘Still there,’ he says. ‘Yes,’ Lena answers, ‘but it has space now.’ She lowers her coat. The bird and the open tin are both on the dry ledge."
        "You placed the bird in the tray."
        :after #("choose-tray")
        :reveal #(#(bird tray))
        :pattern "settle ?thing in the tray")

      (Beat "tip-crate" "tip-crate" crate
        "With the bird clear, you tip the empty crate onto its side at the back of the porch. It makes a hollow clunk and stays upright on its narrow edge. Inez checks the space beside it with one careful step. ‘That gives us a place,’ she says. The crate remains under cover, and its broad top no longer blocks the sheltered place."
        "You stood the empty crate on its side."
        :after #("tray-bird")
        :reveal #(#(crate side))
        :pattern "stand ?thing on its side")

      (Beat "invite-pair" "invite-pair" inez.id
        "You offer Inez your arm as she steps into the sheltered place. Santi follows, keeping clear of the upright crate. There is room for them side by side. ‘I can see the bird from here,’ he says, looking toward the tray. Inez lets go of your arm and plants both boots on the dry paving. Lena stands just outside the space."
        "Inez and Santi stepped into the sheltered place."
        :after #("tip-crate")
        :reveal #(#(inez.id dry) #(santi.id dry))
        :pattern "guide ?thing into the shelter")

      (Beat "tray-end" "tray-end" santi.id
        "From beside Inez, Santi points at the bird in the tray. ‘Two wings,’ he says. The bent tip is easy to see, but nothing presses on it. His open tin remains on the ledge beside the tray. Inez looks where he points. ‘I can see them both,’ she says, and Santi gives her a quick, bright smile."
        "Santi can see both wings from the sheltered place."
        :after #("invite-pair")
        :pattern "show the spread wings to ?thing")
      )
    :rooms [street.id home.id bindery.id]
    :closed [home.id bindery.id]
    :cast {santi.id street.id inez.id street.id lena.id street.id}
    :props {tin.id santi.id
            bird crate
            crate dry
            dry street.id
            edge street.id
            side street.id
            rail street.id
            ledge street.id
            tray ledge}
    :local {bird (Entity "feature" "the paper bird" #("paper bird" "bird")
                   "A folded paper bird with two wide wings.")
            crate (Entity "feature" "the empty crate" #("crate")
                    "A wooden crate with a broad top and a narrow side.")
            dry (Entity "feature" "the sheltered place" #("sheltered place" "shelter")
                  "A dry place under the bookbindery porch.")
            edge (Entity "feature" "the pavement edge" #("edge")
                   "The edge of the pavement, outside the porch roof.")
            side (Entity "feature" "the back of the porch" #("porch back")
                   "A place at the back of the porch for a crate on its side.")
            rail (Entity "feature" "the porch rail" #("rail")
                   "A rail under the porch roof.")
            ledge (Entity "feature" "the dry ledge" #("ledge")
                    "A ledge under the porch roof.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with room for wide paper wings.")}
    :fixtures [tin.id bird crate dry edge side rail ledge tray]
    :open-holders {crate "on" dry "in" edge "on" side "on"
                   rail "on" ledge "on" tray "in" tin.id "on"}
    :aliases {santi.id #("santi") inez.id #("inez") lena.id #("lena")
              tin.id #("tin" "pocket tin")}
    :answers {"where is santis tin" tin-place
              "where is the paper bird" bird-place
              "where is the crate" crate-place
              "what happened to the wing" wing-state
              "where can they shelter" shelter-state
              "what did santi say" santi-words}
    :village v))

(setv common
  #("call inez to the porch"
    "where is santis tin"
    "invite santi to show the tin"
    "where is santis tin"
    "follow santi to the bird"
    "where is the paper bird"
    "watch inez try the tin"
    "where is the paper bird"
    "what happened to the wing"
    "ease paper bird off the tin"
    "where is the paper bird"
    "what happened to the wing"
    "measure the porch with lena"))

(setv rail-route
  #("choose the rail with santi"
    "where is the paper bird"
    "hang paper bird from the rail"
    "where is the paper bird"
    "where is the crate"
    "slide crate to the edge"
    "where is the crate"
    "where is santis tin"
    "invite santi to collect his tin"
    "where is santis tin"
    "where can they shelter"
    "welcome inez under the porch"))

(setv tray-route
  #("choose the tray with santi"
    "where is the paper bird"
    "settle paper bird in the tray"
    "where is the paper bird"
    "where is the crate"
    "stand crate on its side"
    "where is the crate"
    "where can they shelter"
    "guide inez into the shelter"
    "where can they shelter"
    "show the spread wings to santi"))

(setv walkthroughs
  {"hang-end" (+ common rail-route)
   "tray-end" (+ common tray-route)})

(setv optional-walkthroughs
  {"hang-end"
   (+ #("listen to the rain with lena") common
      #("ask santi about the wing"
        "ask inez about her idea"
        "compare the dry places with lena"
        "consider the crate with inez")
      rail-route)
   "tray-end"
   (+ #("listen to the rain with lena") common
      #("ask santi about the wing"
        "ask inez about her idea"
        "compare the dry places with lena"
        "consider the crate with inez")
      tray-route)})
