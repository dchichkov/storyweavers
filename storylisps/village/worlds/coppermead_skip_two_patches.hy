"Two Patches for Skip"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) skip (v.fact "coppermead-skip") june (v.one skip.id "owner") home (v.one skip.id "home") road (v.one home.id "street") lew (v.fact "lew-cope") bowl (v.fact "coppermead-skip-hay-bowl") table "skip-patch-table" pen "skip-patch-home" rest "skip-patch-rest" turn "skip-patch-turn" drawing "skip-patch-drawing" front "skip-patch-front" back "skip-patch-back" tan "skip-tan-patch" brown "skip-brown-patch" tray "skip-patch-tray")
(assert (= "guinea" (get skip.fields "species")))
(assert (= june.id (bowl.one "owner")))
(assert (= skip.id (bowl.one "used-with")))
(assert (= home.id (get (v.initial-placement bowl.id) 0)))
(assert (= june.id (lew.one "parent")))
(defn view-answer [w] (cond (in "check-back" w.story) "The group saw Skip's tan front and, after Skip turned by itself, its brown back." (in "check-first" w.story) "The group saw Skip's tan front. The back has not yet been checked." True "The group has not yet checked either side of Skip."))
(defn picture-answer [w] (cond (in "fix" w.story) "The tan patch is at the drawn front and the brown patch at the drawn back." (in "plain" w.story) "The outline is plain and both loose patches are in the tray." (in "prepare" w.story) "The brown patch is at the drawn front and the tan patch at the drawn back; they have not been moved." True "Lew has not yet set out the picture and patches for the visit."))
(defn skip-answer [w] (cond (in "wait" w.story) "Skip turned by itself and remains in its secure home; no one picked it up." (in "prepare" w.story) "Skip is resting in its secure home, with June responsible for its care." True "Skip lives in the family home; the group has not yet visited."))
(setv story-type (connected-story "Two Patches for Skip" road.id
 "Lew wants to give June a picture of their guinea pig Skip. He has placed tan and brown paper patches on an outline, but is unsure which side of the animal he saw. During a quiet supervised visit Skip may turn by itself, letting the group compare what they actually see with the drawing. Lew can correct his paper or keep the outline plain."
 "Compare the actual paper patches with two views, then let Lew decide how to leave his picture."
 {"finish-fix" #("finish-fix" "Lew leaves the observed colors on the correct ends of the picture.") "finish-plain" #("finish-plain" "Lew removes both patches and leaves a plain outline.")}
 #(
 (Beat "ask-june" "ask-june" june.id
  "June meets you on public Bell Green. Skip, her small guinea pig, lives inside the family home. Lew has made a picture of Skip using two loose paper patches for the front and back. June says the patches are only a guess until they have actually looked; Skip will not be picked up or made to turn for a picture."
  "June meets you on public Bell Green." :pattern "ask ?thing about skip")
 (Beat "ask-lew" "ask-lew" lew.id
  "Lew says his drawing is on the family table and the two loose patches are not stuck down. He remembers a tan front and a brown back, but admits he may have put them in the wrong places. He would like to give June a picture she can recognize, and would rather leave it plain than claim a side he cannot see."
  "Lew says his drawing is on the family table and the two loose patches are not stuck down." :pattern "ask ?thing about the picture" :after #("ask-june"))
 (Beat "agree-look" "agree-look" june.id
  "June agrees to one quiet visit. Skip can stay inside the closed home and choose where to rest. The group can watch from beside the table without touching Skip, and if the back remains hidden Lew will leave that side undecided. June keeps responsibility for the hay bowl and care for the animal."
  "June agrees to one quiet visit." :pattern "agree a quiet look with ?thing" :after #("ask-lew"))
 (Beat "invite" "invite" june.id
  "June invites you and Lew into the family home for one supervised visit. ‘Please stay by the table, and let Skip choose whether to move,’ she says. The visit ends when you leave. The invitation is for this look and does not make the family home a public room."
  "June invites you and Lew into the family home for one supervised visit." :pattern "ask ?thing to invite us to see skip" :after #("agree-look") :reveal #(#(june.id home.id) #(lew.id home.id)))
 (Beat "prepare" "prepare" june.id
  "June opens the family home for the agreed visit and points out Skip resting in its secure home. Lew lays his outline drawing on the table, along with two separate loose paper patches and a small tray. The tan patch is at the back of the drawing and the brown patch at its front. Neither is fixed; both can be moved after the group has evidence."
  "June opens the family home for the agreed visit and points out Skip resting in its secure home." :pattern "prepare the picture table with ?thing" :after #("invite") :reveal #(#(table home.id) #(pen home.id) #(rest pen) #(turn pen) #(skip.id rest) #(drawing table) #(front drawing) #(back drawing) #(tan back) #(brown front) #(tray table) #(bowl.id home.id)))
 (Beat "check-drawing" "check-drawing" lew.id
  "Lew points to the front end of the outline, then to the back. He can tell which end is which from the drawn face. The brown paper lies over the front and tan over the back. ‘That is what I placed, not what I know,’ he says. June asks him to keep the parts separate while they look."
  "Lew points to the front end of the outline, then to the back." :pattern "check the loose patches with ?thing" :after #("prepare"))
 (Beat "check-first" "check-first" june.id
  "Skip rests quietly with its front visible. June points out the tan at the front. The back is partly hidden by Skip's own resting position, so the group does not yet claim what color they can see there. The brown patch on the front of Lew's outline does not match the front they have just seen."
  "Skip rests quietly with its front visible." :pattern "check skips visible front with ?thing" :after #("check-drawing"))
 (Beat "compare-first" "compare-first" lew.id
  "Lew compares the visible tan front with the brown patch lying on the front of his picture. They differ. He can see that the front needs a change, but he cannot settle the hidden back merely by moving the tan patch there. June agrees: one observed side is evidence for that side, not a view of the other."
  "Lew compares the visible tan front with the brown patch lying on the front of his picture." :pattern "compare the front patch with ?thing" :after #("check-first"))
 (Beat "wait" "wait" june.id
  "The group waits beside the table. Skip is free to remain where it is; June does not touch the hutch or call it with the hay bowl. After a while Skip turns by itself, showing its back to the table while remaining in its secure home. June points out the change and leaves the animal to settle."
  "The group waits beside the table." :pattern "wait quietly for skip with ?thing" :after #("compare-first") :reveal #(#(skip.id turn)))
 (Beat "check-back" "check-back" june.id
  "From the table the group can now see Skip's brown back. June says the back is brown and the front they saw earlier was tan. These are two views at different moments, not a claim that Skip must hold either position for the visitor. The tan patch is still at the back of the drawing, where it does not match."
  "From the table the group can now see Skip's brown back." :pattern "check skips back with ?thing" :after #("wait"))
 (Beat "compare-back" "compare-back" lew.id
  "Lew compares the tan paper on the back of the drawing with the brown back just seen. That patch is also in the wrong place. The two separate pieces can be exchanged: tan to the drawn front and brown to the drawn back. Or he can leave the outline without either color if he prefers a plain picture."
  "Lew compares the tan paper on the back of the drawing with the brown back just seen." :pattern "compare the back patch with ?thing" :after #("check-back"))
 (Beat "check-bowl" "check-bowl" june.id
  "June says Skip's hay bowl belongs to her and stays at the feeding place at home. The group does not need to shift it, use it to call Skip, or make a claim about whether Skip has eaten. Watching from the table and checking the paper are enough for this visit."
  "June says Skip's hay bowl belongs to her and stays at the feeding place at home." :pattern "ask ?thing about skips bowl" :after #("prepare"))
 (Beat "discuss" "discuss" lew.id
  "Lew sets out the choices for the picture he made. He can exchange the two loose patches to match the observed front and back, and leave them there for June to see. Or he can lift both patches to the tray and give June the plain outline. The second choice leaves color out; it does not say the two views were never checked."
  "Lew sets out the choices for the picture he made." :pattern "discuss the picture choices with ?thing" :after #("compare-back"))
 (Beat "choose-fix" "choose-fix" lew.id
  "Lew chooses to correct the colored picture. June says she would enjoy seeing the matched sides and will let him decide what to do with his own drawing. The patches are still in their original places until Lew moves them; choosing is not itself a correction."
  "Lew chooses to correct the colored picture." :pattern "choose the matching patches with ?thing" :after #("discuss") :group "choice")
 (Beat "fix" "fix" lew.id
  "Lew lifts the tan patch from the drawn back and puts it on the front. He lifts the brown patch from the front and puts it on the back. June compares the actual paper positions with the two things the group saw: tan front, brown back. Skip remains in the secure home and was not handled."
  "Lew lifts the tan patch from the drawn back and puts it on the front." :pattern "exchange the two patches with ?thing" :after #("choose-fix") :reveal #(#(tan front) #(brown back)))
 (Beat "finish-fix" "finish-fix" june.id
  "June checks the separate tan patch at the front of the drawing and brown patch at its back. The picture stays on the family table for her to see; the tray is empty. She thanks Lew for changing his first guess after looking, and leaves Skip and the hay bowl in the family home."
  "June checks the separate tan patch at the front of the drawing and brown patch at its back." :pattern "finish the matching picture with ?thing" :after #("fix") :group "ending")
 (Beat "choose-plain" "choose-plain" lew.id
  "Lew chooses the outline without color. He likes the shape and wants to keep the loose patches for a different picture. June agrees that a plain drawing is a real choice; it does not pretend that the group did not observe the two sides. Both patches remain on the drawing until he lifts them."
  "Lew chooses the outline without color." :pattern "choose the plain picture with ?thing" :after #("discuss") :group "choice")
 (Beat "plain" "plain" lew.id
  "Lew lifts the brown and tan patches from the outline and puts both in the separate tray. The actual drawing on the table now shows neither color. He tells June that the group saw a tan front and a brown back even though he has chosen not to show those colors on this picture."
  "Lew lifts the brown and tan patches from the outline and puts both in the separate tray." :pattern "lift both patches to the tray with ?thing" :after #("choose-plain") :reveal #(#(tan tray) #(brown tray)))
 (Beat "finish-plain" "finish-plain" june.id
  "June checks the plain outline on the table and both loose patches in the tray. The picture can be enjoyed without treating its blank areas as a claim about Skip's coat. Skip remains in its secure home and June keeps its hay bowl at the feeding place."
  "June checks the plain outline on the table and both loose patches in the tray." :pattern "finish the plain picture with ?thing" :after #("plain") :group "ending")
 (Beat "ask-front" "ask-front" lew.id
  "Lew says the group saw a tan front while Skip rested. The brown patch at the drawn front is a paper placement, not evidence of Skip's color. They still need an actual view before describing the hidden back."
  "Lew says the group saw a tan front while Skip rested." :pattern "ask ?thing about the front" :after #("check-first"))
 (Beat "ask-picture" "ask-picture" lew.id
  "Lew says the patches can be moved without changing Skip. He can match each observed side or remove both, but has not yet moved either piece. June may look at his drawing; she decides on the visit and care of Skip, while Lew decides what to put on his own picture."
  "Lew says the patches can be moved without changing Skip." :pattern "ask ?thing about the patches" :after #("discuss"))
 ) :rooms [road.id home.id] :cast {june.id road.id lew.id road.id skip.id home.id}
 :props {bowl.id home.id table None pen None rest None turn None drawing None front None back None tan None brown None tray None}
 :local {table (Entity "feature" "the family table" #("table") "The table for Lew's picture.") pen (Entity "feature" "Skip's secure home" #("secure home") "Skip's secure place inside the family home.") rest (Entity "feature" "Skip's resting place" #("resting place") "A place inside Skip's secure home.") turn (Entity "feature" "Skip's turned place" #("turned place") "The place Skip reaches by turning itself.") drawing (Entity "feature" "Lew's outline drawing" #("drawing" "picture") "Lew's picture with separate front and back places.") front (Entity "feature" "the drawn front" #("drawn front" "front") "The front of Lew's outline.") back (Entity "feature" "the drawn back" #("drawn back" "back") "The back of Lew's outline.") tan (Entity "feature" "the tan patch" #("tan patch") "A separate tan paper patch.") brown (Entity "feature" "the brown patch" #("brown patch") "A separate brown paper patch.") tray (Entity "feature" "the patch tray" #("patch tray" "tray") "A tray for both patches if Lew removes them.")}
 :fixtures [bowl.id table pen rest turn drawing front back tan brown tray] :open-holders {table "on" pen "in" rest "in" turn "in" drawing "on" front "on" back "on" tray "in"} :aliases {skip.id #("skip") june.id #("june") lew.id #("lew") bowl.id #("hay bowl")}
 :answers {"what sides of skip did they see" view-answer "where are the picture patches" picture-answer "where is skip" skip-answer} :village v))
(defclass SkipPatches [story-type]
 (defn before-travel [self room]
  (when (= room home.id)
   (when (not (in "invite" self.story)) (raise (RuleError "June must invite you for the supervised visit first.")))
   (when (in home.id self.visited) (raise (RuleError "That supervised family visit has ended; the home is closed to this visitor."))))
  (.before-travel (super) room))
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "check-back") (not (in "wait" self.story))) "First wait quietly with June; Skip may choose to turn.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-front") (in "check-back" self.story)) (.play-beat (super) (beat._replace :reply "Lew says the group saw a tan front and then, after Skip turned, a brown back. The paper patches can be compared with those observations."))
        (and (= beat.id "ask-picture") (in "fix" self.story)) (.play-beat (super) (beat._replace :reply "Lew says he exchanged the pieces: tan now rests on the drawn front and brown on the back."))
        (and (= beat.id "ask-picture") (in "plain" self.story)) (.play-beat (super) (beat._replace :reply "Lew says the picture is plain and both loose pieces are in the tray."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item tan) (cond (= (.get self.positions tan) front) "The tan patch is on the drawn front." (= (.get self.positions tan) tray) "The tan patch is in the tray." True "The tan patch is on the drawn back.")
        (= item brown) (cond (= (.get self.positions brown) back) "The brown patch is on the drawn back." (= (.get self.positions brown) tray) "The brown patch is in the tray." True "The brown patch is on the drawn front.")
        (= item drawing) (picture-answer self)
        (= item front) (cond (= (.get self.positions tan) front) "The drawn front holds the tan patch." (= (.get self.positions brown) front) "The drawn front holds the brown patch." True "The drawn front is plain.")
        (= item back) (cond (= (.get self.positions brown) back) "The drawn back holds the brown patch." (= (.get self.positions tan) back) "The drawn back holds the tan patch." True "The drawn back is plain.")
        (= item tray) (if (= (.get self.positions tan) tray) "The tray holds both the tan and brown patches." "The patch tray is empty.")
        (= item skip.id) (skip-answer self)
        True (.description (super) item))))
(setv story-type SkipPatches entry-room road.id anchor-facts #("coppermead-skip" "coppermead-skip-hay-bowl" "coppermead-23-bell-green" "bell-green" "june-cope" "lew-cope")
 walkthroughs {"finish-fix" #("ask june about skip" "ask lew about the picture" "agree a quiet look with june" "ask june to invite us to see skip" "go to 23 bell green" "prepare the picture table with june" "check the loose patches with lew" "check skips visible front with june" "compare the front patch with lew" "wait quietly for skip with june" "check skips back with june" "compare the back patch with lew" "discuss the picture choices with lew" "choose the matching patches with lew" "exchange the two patches with lew" "finish the matching picture with june")
 "finish-plain" #("ask june about skip" "ask lew about the picture" "agree a quiet look with june" "ask june to invite us to see skip" "go to 23 bell green" "prepare the picture table with june" "check the loose patches with lew" "check skips visible front with june" "compare the front patch with lew" "wait quietly for skip with june" "check skips back with june" "compare the back patch with lew" "discuss the picture choices with lew" "choose the plain picture with lew" "lift both patches to the tray with lew" "finish the plain picture with june")})
(setv optional-walkthroughs {"finish-fix" #("ask june about skip" "ask lew about the picture" "agree a quiet look with june" "ask june to invite us to see skip" "go to 23 bell green" "prepare the picture table with june" "ask june about skips bowl" "check the loose patches with lew" "check skips visible front with june" "ask lew about the front" "compare the front patch with lew" "wait quietly for skip with june" "check skips back with june" "compare the back patch with lew" "discuss the picture choices with lew" "ask lew about the patches" "choose the matching patches with lew" "exchange the two patches with lew" "finish the matching picture with june")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
