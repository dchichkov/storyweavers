"Ott's Shadow at the Rail"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) rail (v.fact "gorsewell-laundry-drying-rail") laundry (v.one rail.id "building") road (v.one laundry.id "street") eva (v.one laundry.id "stewards") ott (v.fact "ott-piper") enid (v.fact "enid-pike") clip (v.fact "gorsewell-laundry-drying-rail-spring-clip") cloth "rail-shadow-cloth" lamp "rail-shadow-light" tray "rail-shadow-tray" cover "rail-shadow-cover" shape "rail-shadow-paper" shadow "rail-shadow-outline" card "rail-shadow-enid-card")
(assert (= "public" (get laundry.fields "access"))) (assert (= "public" (get rail.fields "access"))) (assert (laundry.allowed? "manage" eva.id)) (assert (= eva.id (ott.one "parent"))) (assert (= laundry.id (clip.one "owner"))) (assert (= rail.id (get (v.initial-placement clip.id) 0)))
(defn seen [w] (cond (in "show-face" w.story) "Enid saw Ott's round paper and its red line after he chose to show the face." (in "make-shadow" w.story) "Enid sees a round shadow on the cloth; the mark on Ott's paper has not been shown." True "Enid has not yet seen the shadow or Ott's marked paper."))
(defn paper-answer [w] (cond (in "show-face" w.story) "Ott's paper is at the front of the rail, with its marked face visible." (in "make-shadow" w.story) "Ott's paper is behind the cloth that hides the mark; its marked face is not visible from Enid's side." (in "prepare" w.story) "Ott's paper remains in its folded cover on the waiting tray." True "Ott has not yet set out his covered paper."))
(defn drawing [w] (cond (in "draw-face" w.story) "Enid's own card has a round outline and the red line she saw on Ott's paper." (in "draw-shadow" w.story) "Enid's own card has a round outline only; she has not seen the hidden mark." (in "prepare" w.story) "Enid's drawing card is blank." True "Enid has not yet set out her card."))
(setv base (connected-story "Ott's Shadow at the Rail" road.id
 "Ott uses a dry cloth held by the laundry clip to show Enid a shadow. He chooses whether to keep the marked face hidden or show it, and Enid draws only what she actually sees."
 "Make the shadow, let Ott decide what to show, and leave Enid's own drawing in agreement with her view."
 {"finish-shadow" #("finish-shadow" "Enid draws the round shadow while Ott keeps the marked face hidden.") "finish-face" #("finish-face" "Ott shows the marked face and Enid draws the visible line.")}
 #(
 (Beat "ask-eva" "ask-eva" eva.id
  "Eva manages Gorsewell Laundry. Ott wants to show Enid a small shadow game while the clear end of Drying Rail is free. Eva offers a short demonstration there, with a dry clean cloth and a small light. She will use the laundry spring clip herself and keep the customer way clear."
  "Eva manages Gorsewell Laundry." :pattern "ask ?thing about the rail game")
 (Beat "ask-ott" "ask-ott" ott.id
  "Ott says he made a small paper shape with a mark on one face. He wants Enid to see its shadow, but has not decided whether to show her the marked face. He keeps the shape in a folded cover for now. Enid agrees that guessing from a shadow is different from seeing the paper itself."
  "Ott says he made a small paper shape with a mark on one face." :pattern "ask ?thing about his paper shape" :after #("ask-eva"))
 (Beat "ask-enid" "ask-enid" enid.id
  "Enid says she would like to draw what she can actually see. If Ott leaves the face hidden, she can draw the outline without pretending to know the mark. If he shows the face, she can add the mark he permits her to see. Eva says the game uses only a clear end of the rail for this short visit."
  "Enid says she would like to draw what she can actually see." :pattern "ask ?thing about the shadow" :after #("ask-ott"))
 (Beat "visit" "visit" eva.id
  "Eva invites the group to the public Drying Rail inside the public laundry. She will handle the laundry spring clip; Ott keeps control of his own covered shape. Enid brings a blank card for her own drawing. The group will leave the way past the rail clear and will not move anyone else's laundry."
  "Eva invites the group to the public Drying Rail inside the public laundry." :pattern "visit the drying rail with ?thing" :after #("ask-enid") :reveal #(#(eva.id rail.id) #(ott.id rail.id) #(enid.id rail.id)))
 (Beat "prepare" "prepare" eva.id
  "Eva hangs a separate dry cloth from the actual laundry clip at the clear end of the rail and places a small light behind it. Ott's covered paper shape stays on a separate waiting tray. Enid puts her blank drawing card beside the rail. The cloth hides the paper for this game; no shadow has been made yet."
  "Eva hangs a separate dry cloth from the actual laundry clip at the clear end of the rail and places a small light behind it." :pattern "set out the shadow game with ?thing" :after #("visit") :reveal #(#(cloth clip.id) #(lamp rail.id) #(tray rail.id) #(cover tray) #(shape cover) #(card rail.id)))
 (Beat "check-space" "check-space" enid.id
  "Enid checks that the small light and waiting tray leave the customer way clear. Eva points to the laundry clip holding the dry cloth. The clip belongs to the laundry and stays at the rail; the light and Ott's paper are separate. Enid's drawing card is still blank."
  "Enid checks that the small light and waiting tray leave the customer way clear." :pattern "check the space by the rail with ?thing" :after #("prepare"))
 (Beat "ask-cover" "ask-cover" ott.id
  "Ott says the folded cover hides the marked face of his own paper shape. He will put the paper behind the cloth for the shadow game, but that does not mean Enid may open the cover or see the mark. He can later choose to show it. Eva stays with Ott."
  "Ott says the folded cover hides the marked face of his own paper shape." :pattern "ask ?thing about the folded cover" :after #("check-space"))
 (Beat "make-shadow" "make-shadow" ott.id
  "Ott takes his paper shape out of its cover behind the cloth and puts it between the light and the cloth. From Enid's side a round dark outline appears on the screen. The marked face of the paper remains behind the cloth that hides the mark. Enid says she can see a round outline but cannot see the mark."
  "Ott takes his paper shape out of its cover behind the cloth and puts it between the light and the cloth." :pattern "make the shadow with ?thing" :after #("ask-cover") :reveal #(#(shape cloth) #(shadow rail.id)))
 (Beat "check-shadow" "check-shadow" enid.id
  "Enid points to the actual round outline on the screen. She can tell its shape from this view, but not the color or mark on the hidden paper. Ott agrees that he has shown her a shadow, not the marked face. The paper stays behind the screen and the drawing card remains blank."
  "Enid points to the actual round outline on the screen." :pattern "check the round shadow with ?thing" :after #("make-shadow"))
 (Beat "discuss" "discuss" ott.id
  "Ott can keep the marked face behind the screen and let Enid draw only the outline, or bring the paper around and show her the face so she can add its mark. Enid says either is fine. Eva will leave the cloth on the clip during the choice. Ott controls his paper throughout."
  "Ott can keep the marked face behind the screen and let Enid draw only the outline, or bring the paper around and show her the face so she can add its mark." :pattern "discuss the shadow choice with ?thing" :after #("check-shadow"))
 (Beat "ask-privacy" "ask-privacy" ott.id
  "Ott says the mark is his to show if he wants. Seeing a round shadow has not given Enid permission to open his cover or claim she saw the marked face. She can make her own outline from the shadow. If Ott chooses to reveal the face, she may look at that specific mark."
  "Ott says the mark is his to show if he wants." :pattern "ask ?thing about showing the mark" :after #("discuss"))
 (Beat "ask-drawing" "ask-drawing" enid.id
  "Enid says she has a blank card of her own. If the paper stays hidden, she will draw the round outline she can see. If Ott shows the face, she can add the visible mark. Her card is a response to the view he chooses, not a copy of a hidden detail or a gift of his paper."
  "Enid says she has a blank card of her own." :pattern "ask ?thing about her drawing" :after #("ask-privacy"))
 (Beat "choose-shadow" "choose-shadow" ott.id
  "Ott chooses to keep the marked face behind the cloth. Enid agrees to draw only the round outline visible on the screen. The actual paper stays behind the cloth, and its face has not been shown. Enid's card remains blank until she draws."
  "Ott chooses to keep the marked face behind the cloth." :pattern "choose to keep the face hidden with ?thing" :after #("ask-drawing") :group "choice")
 (Beat "draw-shadow" "draw-shadow" enid.id
  "Enid draws a round outline on her own card while looking at the screen. She does not add a mark she cannot see. Ott's paper remains behind the cloth and the round shadow stays visible. Eva says the drawing records the view Enid had, not the hidden face of Ott's paper."
  "Enid draws a round outline on her own card while looking at the screen." :pattern "draw the round shadow with ?thing" :after #("choose-shadow"))
 (Beat "finish-shadow" "finish-shadow" eva.id
  "Eva checks that Ott's paper remains behind the cloth and that Enid's card shows a round outline only. Enid has not seen or described the hidden mark. Ott keeps control of his paper; the laundry clip still holds the dry cloth at the rail for this short game."
  "Eva checks that Ott's paper remains behind the cloth and that Enid's card shows a round outline only." :pattern "finish the shadow view with ?thing" :after #("draw-shadow") :group "ending")
 (Beat "choose-show" "choose-show" ott.id
  "Ott chooses to show Enid the marked face of his paper. He says she may look at it and draw its mark on her own card. The paper is still behind the cloth until he actually brings it around. The shadow remains visible and Enid's card is still blank."
  "Ott chooses to show Enid the marked face of his paper." :pattern "choose to show the marked face with ?thing" :after #("ask-drawing") :group "choice")
 (Beat "show-face" "show-face" ott.id
  "Ott brings his actual round paper out from behind the cloth to the front of the rail. Enid sees a red line on the face. The paper no longer makes the shadow behind the screen. Ott keeps ownership; he has allowed Enid to look and draw this mark, not to take his paper."
  "Ott brings his actual round paper out from behind the cloth to the front of the rail." :pattern "show the paper face with ?thing" :after #("choose-show") :reveal #(#(shape rail.id) #(shadow None)))
 (Beat "draw-face" "draw-face" enid.id
  "Enid draws a round outline and a red line on her own card after seeing Ott's actual paper. She points to the line on his paper and then the one she drew. Ott confirms she may keep her own drawing. His paper remains separately at the front of the rail."
  "Enid draws a round outline and a red line on her own card after seeing Ott's actual paper." :pattern "draw the shown mark with ?thing" :after #("show-face"))
 (Beat "finish-face" "finish-face" eva.id
  "Eva checks that Ott's paper is at the front of the rail and Enid's separate card shows a round outline with the red line she saw. The paper is still Ott's. The laundry clip holds the dry cloth at the rail; the group has not claimed that the hidden mark was visible through the cloth."
  "Eva checks that Ott's paper is at the front of the rail and Enid's separate card shows a round outline with the red line she saw." :pattern "finish the shown face with ?thing" :after #("draw-face") :group "ending")
 (Beat "ask-clip" "ask-clip" eva.id
  "Eva says the spring clip belongs to the laundry and stays at Drying Rail. She may shift or lend it, but has not offered it to the visitor. She is using it to hold the separate dry cloth for this short game. Ott's paper and Enid's card are not owned by the laundry."
  "Eva says the spring clip belongs to the laundry and stays at Drying Rail." :pattern "ask ?thing about the laundry clip" :after #("prepare"))
 (Beat "ask-view" "ask-view" enid.id
  "Enid says she can see a round outline on the cloth, but not the mark on Ott's paper behind it. Her card is still blank and Ott has not chosen whether to show the face. A shadow can show an outline without giving a view of every detail on the object."
  "Enid says she can see a round outline on the cloth, but not the mark on Ott's paper behind it." :pattern "ask ?thing what she can see" :after #("check-shadow"))
 ) :rooms [road.id laundry.id rail.id] :cast {eva.id road.id ott.id road.id enid.id road.id} :props {clip.id rail.id cloth None lamp None tray None cover None shape None shadow None card None}
 :local {cloth (Entity "feature" "the dry cloth screen" #("cloth screen" "screen") "A separate dry cloth that hides the mark held by the laundry clip.") lamp (Entity "feature" "the small light" #("small light" "light") "The light behind the cloth for this short game.") tray (Entity "feature" "the paper waiting tray" #("waiting tray" "tray") "A separate tray for Ott's covered paper.") cover (Entity "feature" "Ott's folded cover" #("folded cover" "cover") "Ott's own cover for his paper shape.") shape (Entity "feature" "Ott's paper shape" #("paper shape") "Ott's own paper shape.") shadow (Entity "feature" "the round shadow" #("round shadow" "shadow") "A round dark outline on the cloth; the paper's marked face is not visible.") card (Entity "feature" "Enid's drawing card" #("drawing card") "Enid's own card for the view she sees.")}
 :fixtures [clip.id cloth lamp tray cover shape shadow card] :open-holders {clip.id "in" tray "on"} :aliases {eva.id #("eva") ott.id #("ott") enid.id #("enid") clip.id #("laundry clip")} :answers {"what has enid seen" seen "where is otts paper" paper-answer "what is on enids card" drawing "where is the laundry clip" (fn [w] (at-item w clip.id))} :village v))
(defclass RailShadow [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "show-face") (not (in "choose-show" self.story))) "Ott has not chosen to show the marked face." ) (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond
  (and (= beat.id "ask-view") (or (in "choose-shadow" self.story) (in "choose-show" self.story) (in "show-face" self.story))) (.play-beat (super) (beat._replace :reply (seen self)))
  True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item shape) (if (in "show-face" self.story) "Ott's round paper has a red line on its visible face." "Ott's paper shape is not shown face up.") (= item card) (drawing self) True (.description (super) item))))
(setv story-type RailShadow entry-room road.id anchor-facts #("gorsewell-laundry-drying-rail" "gorsewell-laundry-drying-rail-spring-clip" "gorsewell-laundry" "gorse-way" "eva-piper" "ott-piper" "enid-pike")
 walkthroughs {"finish-shadow" #("ask eva about the rail game" "ask ott about his paper shape" "ask enid about the shadow" "visit the drying rail with eva" "go to gorsewell laundry" "go to drying rail" "set out the shadow game with eva" "check the space by the rail with enid" "ask ott about the folded cover" "make the shadow with ott" "check the round shadow with enid" "discuss the shadow choice with ott" "ask ott about showing the mark" "ask enid about her drawing" "choose to keep the face hidden with ott" "draw the round shadow with enid" "finish the shadow view with eva") "finish-face" #("ask eva about the rail game" "ask ott about his paper shape" "ask enid about the shadow" "visit the drying rail with eva" "go to gorsewell laundry" "go to drying rail" "set out the shadow game with eva" "check the space by the rail with enid" "ask ott about the folded cover" "make the shadow with ott" "check the round shadow with enid" "discuss the shadow choice with ott" "ask ott about showing the mark" "ask enid about her drawing" "choose to show the marked face with ott" "show the paper face with ott" "draw the shown mark with enid" "finish the shown face with eva")})
(setv optional-walkthroughs {"finish-shadow" #("ask eva about the rail game" "ask ott about his paper shape" "ask enid about the shadow" "visit the drying rail with eva" "go to gorsewell laundry" "go to drying rail" "set out the shadow game with eva" "ask eva about the laundry clip" "check the space by the rail with enid" "ask ott about the folded cover" "make the shadow with ott" "check the round shadow with enid" "ask enid what she can see" "discuss the shadow choice with ott" "ask ott about showing the mark" "ask enid about her drawing" "choose to keep the face hidden with ott" "draw the round shadow with enid" "finish the shadow view with eva")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
