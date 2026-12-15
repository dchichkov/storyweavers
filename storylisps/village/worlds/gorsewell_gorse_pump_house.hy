"A surprise on Gorse Way."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      house (v.fact "gorse-pump-house")
      road (v.fact "gorse-way")
      lou (v.fact "lou-hart")
      dev (v.fact "dev-patel")
      kit (v.fact "kit-hart")
      tap (v.fact "gorse-pump-house-tap-stand"))

(assert (= (get house.fields "access") "staff"))
(assert (house.allowed? "manage" lou.id))
(assert (= (road.attribute "access") "open"))
(assert (= (get tap.fields "setting") "inside"))
(assert (and (= (get lou.fields "pronouns") "they")
             (= (get dev.fields "pronouns") "he")
             (= (get kit.fields "pronouns") "he")))

(setv entry-room road.id
      anchor-facts #("gorse-pump-house" "gorse-way" "lou-hart" "dev-patel"
                     "kit-hart" "gorse-pump-house-tap-stand")
      drawing "pump-surprise-drawing"
      patch "pump-surprise-patch"
      tray "pump-surprise-tray"
      folder "pump-surprise-folder"
      stone "pump-surprise-stone"
      band "pump-surprise-band")

(defn drawing-place [w]
  (at-item w drawing))

(defn dev-needs [w]
  (cond
    (.get w.story "compare-plans")
      "Dev knows what the drawing is and has suggested a tray or a folder."
    (.get w.story "show-plan")
      "Dev has seen the drawing. He wants to find a place for it without covering the drain."
    (.get w.story "ask-dev")
      "Dev needs to know what Kit is trying to protect before he can help."
    True
      "Dev has not yet been asked to help with Kit's surprise."))

(defn first-idea [w]
  (if (.get w.story "suggest-drain")
    "You suggested covering the drain. Dev didn't agree: he wants to leave the drain cover clear."
    "You haven't suggested a place for the drawing yet."))

(defn kit-test [w]
  (cond
    (.get w.story "warn-dev")
      "Kit tried the patch; the paper's edge lifted toward the drain, and Dev saw it."
    (.get w.story "test-patch")
      "Kit tried the patch. An edge lifted toward the drain."
    True
      "Kit hasn't tried the paper on the patch."))

(defn lou-sees [w]
  (cond
    (.get w.story "folder-end")
      "Lou has seen the drawing and is holding it."
    (.get w.story "tray-end")
      "Lou has seen the drawing on the tray."
    True
      "Lou hasn't seen the drawing yet."))

(defn surprise-state [w]
  (if (.get w.story "ask-kit")
    "Kit has drawn the pump house for Lou. He wants Lou to see it as a surprise."
    "Kit is keeping something folded close to him."))

(setv story-type
  (connected-story
    "The Edge That Lifted"
    road.id
    "A corner of paper slips from Kit's arms on Gorse Way. He catches it against his coat and looks toward Lou, who is talking with Dev outside the pump house. ‘Don't tell yet,’ Kit whispers. The paper makes a sharp little sound in the air. He wants help, but he also wants to keep his surprise."
    "Help Kit protect his drawing and give Lou a surprise."
    {"tray-end" #("drawing-on-tray" "Lou smiles at Kit over the drawing.")
     "folder-end" #("drawing-in-hand" "Lou holds Kit's drawing up to the light.")}
    #(
      (Beat "ask-kit" "whisper-surprise" kit.id
        "Kit opens one corner of the fold for you, keeping his back to Lou. There is a little brick pump house, with a gray roof and a wide window. ‘It's for Lou,’ he says. ‘They look after the place. I want them to see the whole picture at once, not a bit of it flying away.’"
        "Kit showed you a corner and explained his surprise."
        :pattern "ask ?thing about the surprise")

      (Beat "suggest-drain" "suggest-grate" dev.id
        "You point to the drain and suggest covering it while Kit works. Dev shakes his head. ‘I'd rather leave the drain cover clear. And I don't know what we're protecting yet.’ His voice is quiet, but he stands beside the drain cover so you can see it. Kit presses the folded paper closer to his coat."
        "Dev didn't agree with covering the drain cover."
        :after #("ask-kit")
        :pattern "suggest covering the drain to ?thing")

      (Beat "ask-dev" "ask-help" dev.id
        "‘I can help,’ Dev says, ‘but I need more than a finger pointing at the ground.’ He glances at Kit rather than reaching for the paper. Kit watches Lou, then nods at you. Dev suggests that Kit show him just enough to understand the job, with Lou standing a little way off."
        "Dev asked to see enough of the surprise to help."
        :after #("suggest-drain")
        :pattern "ask ?thing what he needs")

      (Beat "show-plan" "show-privately" kit.id
        "Kit turns away from Lou and lets Dev see the drawing. Dev's face changes. ‘A picture! I thought it might be a note that needed to stay folded.’ Kit smiles at being understood, then closes the paper again. Lou is looking down the street; they have not seen the picture."
        "Kit showed Dev the drawing without showing Lou."
        :after #("ask-dev")
        :pattern "ask ?thing to show dev")

      (Beat "test-patch" "test-ground" kit.id
        "Kit spots a clear patch beside the path. ‘Here. It won't go far,’ he says, and puts the drawing down to open it. An edge lifts at once, pointing toward the drain. He had thought the paper would lie flat. His hand stops above it, and the picture remains on the patch."
        "Kit put the drawing on the patch; an edge lifted."
        :after #("show-plan")
        :reveal #(#(drawing patch))
        :pattern "ask ?thing to test the patch")

      (Beat "warn-dev" "warn-edge" dev.id
        "You call Dev's attention to the lifted edge. He crouches beside Kit and watches it rise and settle. ‘That patch looked quiet from where we stood,’ he says. Kit makes a face. ‘I was wrong about flat.’ Dev points out a tray and an open folder nearby, both clear of the drain cover."
        "Dev saw what happened in Kit's test."
        :after #("test-patch")
        :pattern "alert ?thing to the edge")

      (Beat "compare-plans" "compare-supports" dev.id
        "Dev holds up a small stone. ‘The tray would let Lou see the picture where it rests. I can set this beside it to help keep the tray steady.’ He points to the folder. ‘Or the folder can hold the drawing until Kit gives it to Lou.’ Kit considers both without moving the paper."
        "Dev offered a tray or a folder."
        :after #("warn-dev")
        :pattern "compare the plans with ?thing")

      (Beat "choose-tray" "choose-tray" kit.id
        "Kit points to the tray. ‘I want Lou to come and see it there,’ he says. He likes the idea of the whole picture waiting in the open. Dev keeps the stone in his hand and leaves room for you to reach the paper. Choosing the tray has not moved the drawing."
        "Kit chose the tray."
        :after #("compare-plans") :group "support-choice"
        :pattern "choose the tray with ?thing")

      (Beat "move-tray" "slide-to-tray" drawing
        "You lift the drawing from the patch and slide it onto the tray. The paper opens enough to show the gray roof, though one corner is still folded over. Kit holds his breath until your hands are clear. The patch beside the path is empty; the drawing now rests on the tray."
        "You moved the drawing from the patch to the tray."
        :after #("choose-tray")
        :reveal #(#(drawing tray))
        :pattern "slide ?thing onto the tray")

      (Beat "steady-tray" "steady-tray" dev.id
        "Dev places his small stone on the tray beside the paper, not on the picture. He presses the tray lightly and lets go. It stays where he put it. ‘That gives the tray a little weight,’ he says. Kit lifts the folded corner of the drawing so the whole roof can be seen."
        "Dev placed the stone on the tray."
        :after #("move-tray")
        :reveal #(#(stone tray))
        :pattern "ask ?thing to steady the tray")

      (Beat "tray-end" "invite-to-tray" lou.id
        "You invite Lou over. Kit points, and Lou bends to see the picture on the tray. ‘You gave the window all that light,’ they say. Kit grins. ‘And I made the roof gray.’ Lou looks again, slowly this time. The drawing stays on the tray beside Dev's little stone."
        "Lou saw Kit's drawing on the tray."
        :after #("steady-tray")
        :pattern "invite ?thing to see the tray")

      (Beat "choose-folder" "choose-folder" kit.id
        "Kit points to the folder. ‘I want to give it to Lou myself,’ he says. He likes the idea of carrying the picture hidden until the last moment. Dev sets the open folder where you can reach it. The choice has not moved the drawing; Kit waits for your help with that."
        "Kit chose the folder."
        :after #("compare-plans") :group "support-choice"
        :pattern "choose the folder with ?thing")

      (Beat "move-folder" "slide-to-folder" drawing
        "You lift the drawing from the patch and slide it into the open folder. Kit holds the edge of the folder while you do it, careful not to fold the picture again. He peers inside at the little gray roof. The patch beside the path is empty, and the drawing rests in the folder."
        "You moved the drawing from the patch into the folder."
        :after #("choose-folder")
        :reveal #(#(drawing folder))
        :pattern "slide ?thing into the folder")

      (Beat "band-folder" "band-folder" dev.id
        "Dev lays a soft band across the open folder, beside the drawing. ‘You can use this when you're ready to close it,’ he tells Kit. Kit touches the band but leaves the folder open for now. He can see the picture inside, and the band has not been put over it."
        "Dev put the band in the open folder."
        :after #("move-folder")
        :reveal #(#(band folder))
        :pattern "ask ?thing for the band")

      (Beat "folder-end" "offer-drawing" lou.id
        "You call Lou over, and Kit lifts his drawing from the folder and offers it to them. Lou takes the paper in both hands. ‘That's the pump house!’ they say. Kit points out the wide window, pleased that they noticed. Lou holds the drawing up, while the empty folder and band remain nearby."
        "Kit gave the drawing to Lou."
        :after #("band-folder")
        :reveal #(#(drawing lou.id))
        :pattern "invite ?thing to receive the drawing")

      (Beat "lou-work" "ask-work" lou.id
        "Lou tells you about the pump house in their warm, easy voice. ‘I look after it, and Dev works there too. It's a good place to hear your own steps when the street is quiet.’ They smile toward the brick wall. ‘Kit likes the wide window. He counts the pieces of glass in it when we walk past.’"
        "Lou spoke about the pump house and its window."
        :after #("ask-kit")
        :pattern "ask ?thing about the pump house")

      (Beat "kit-window" "ask-window" kit.id
        "Kit speaks softly enough that his words stay between you. ‘I made the window wide because Lou always looks through it when we pass. The gray roof was hard. I had to try it twice.’ He holds up two fingers, then smiles. ‘I didn't tell Lou about the second try.’"
        "Kit described drawing the window and roof."
        :after #("show-plan")
        :pattern "ask ?thing about the window")

      (Beat "dev-grate" "ask-grate" dev.id
        "Dev looks toward the drain cover. ‘When you first pointed at it, I thought you wanted to cover it. I wanted to see what Kit needed first.’ He gives a small smile. ‘A drawing is not what I expected. A tray and a folder are both easier to think about once you know what goes on them.’"
        "Dev explained why he wanted more information."
        :after #("compare-plans")
        :pattern "ask ?thing about the grate")
      )
    :rooms [road.id house.id tap.id]
    :closed [house.id tap.id]
    :cast {lou.id road.id dev.id road.id kit.id road.id}
    :props {drawing kit.id patch road.id tray road.id folder road.id
            stone dev.id band dev.id}
    :local {drawing (Entity "feature" "the drawing" #("drawing" "paper")
                            "A drawing on a sheet of paper.")
            patch (Entity "feature" "the clear patch" #("patch")
                          "A clear patch beside the path.")
            tray (Entity "feature" "the tray" #("tray")
                         "A small tray with room for a sheet of paper.")
            folder (Entity "feature" "the folder" #("folder")
                           "An open folder large enough for the drawing.")
            stone (Entity "feature" "the small stone" #("stone")
                          "A small stone with a flat side.")
            band (Entity "feature" "the soft band" #("band")
                         "A soft band for holding a folder closed.")}
    :fixtures [drawing patch tray folder stone band]
    :open-holders {patch "on" tray "on" folder "in"}
    :aliases {lou.id #("lou") dev.id #("dev") kit.id #("kit")}
    :answers {"where is the drawing" drawing-place
              "what does dev need" dev-needs
              "what was the first idea" first-idea
              "what did kit test" kit-test
              "what has lou seen" lou-sees
              "what is the surprise" surprise-state
              "where is the stone" (fn [w] (at-item w stone))
              "where is the band" (fn [w] (at-item w band))}
    :village v))

(setv common
  #("ask kit about the surprise"
    "where is the drawing"
    "suggest covering the drain to dev"
    "ask dev what he needs"
    "ask kit to show dev"
    "ask kit to test the patch"
    "where is the drawing"
    "alert dev to the edge"
    "compare the plans with dev"))

(setv tray-route
  #("choose the tray with kit"
    "where is the drawing"
    "slide drawing onto the tray"
    "where is the drawing"
    "ask dev to steady the tray"
    "invite lou to see the tray"))

(setv folder-route
  #("choose the folder with kit"
    "where is the drawing"
    "slide drawing into the folder"
    "where is the drawing"
    "ask dev for the band"
    "invite lou to receive the drawing"))

(setv walkthroughs
  {"tray-end" (+ common tray-route)
   "folder-end" (+ common folder-route)})

(setv optional-walkthroughs
  {"tray-end" (+ common
    #("ask lou about the pump house"
      "ask kit about the window"
      "ask dev about the grate"
      "what did kit test")
    tray-route)
   "folder-end" (+ common
    #("ask lou about the pump house"
      "ask kit about the window"
      "ask dev about the grate"
      "what does dev need")
    folder-route)})
