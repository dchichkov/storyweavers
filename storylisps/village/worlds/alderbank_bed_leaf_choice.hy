"Leaves Beside Bed Three"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) bed (v.fact "bed-three") shed (v.one bed.id "building") road (v.one bed.id "street") salim (v.one shed.id "stewards") ada (v.fact "ada-firth") mei (v.fact "mei-vale") tin (v.fact "seed-tin") marker (v.fact "bed-three-marker") edge "bed-leaf-path-edge" soil "bed-leaf-open-soil" ledge "bed-leaf-dry-ledge" tray "bed-leaf-tray" leaves "bed-leaf-handful" card "bed-leaf-choice-card" line "bed-leaf-boundary")
(assert (= "public" (get bed.fields "access")))
(assert (= "staff" (get shed.fields "access")))
(assert (shed.allowed? "manage" salim.id))
(assert (marker.allowed? "shift" salim.id))
(assert (= bed.id (get (v.initial-placement marker.id) 0)))
(assert (= mei.id (tin.one "owner")))
(assert (= "radish" (get tin.fields "contents")))
(assert (= 12 (get tin.fields "count")))
(assert (tin.allowed? "open" mei.id))
(defn leaf-answer [w] (cond (in "spread-leaves" w.story) "Ada spread the separate handful of dry leaves on the clear soil patch inside Bed Three." (in "tray-leaves" w.story) "Ada moved the separate handful of dry leaves into the tray beside Bed Three for later." True "The handful of leaves is still at the path edge."))
(defn seed-answer [w] "Mei's seed tin stays closed on its dry ledge with the twelve radish seeds it started with. No seeds are sown in this leaf task.")
(defn marker-answer [w] "The Bed Three marker remains at its own place, and the group keeps a clear space around it and the public path.")
(setv story-type (connected-story "Leaves Beside Bed Three" road.id
 "A small handful of dry leaves has gathered at the public path beside Garden Bed Three. Ada would like to spread them on a clear patch of soil; Mei would rather save them in a separate tray until she decides what to plant. Salim looks after the staff shed. They can check the space, then let Mei and Ada agree where the actual leaves go without opening Mei's seed tin."
 "Check the clear patch and path, hear both gardeners, and move the leaves to the agreed place."
 {"finish-soil" #("finish-soil" "The leaves are spread on the checked clear patch of Bed Three.") "finish-tray" #("finish-tray" "The leaves are collected in a separate tray for later.")}
 #((Beat "ask-ada" "ask-ada" ada.id
  "Ada, a gardener, points out the small dry handful at the edge of the path on Alder Close. ‘I could spread these on an empty patch of Bed Three,’ she says. ‘First I want to check that the patch is clear and that we are not covering Mei's planned space or the bed marker.’ The leaves are separate from the seed tin."
  "Ada proposed moving the loose leaves to a checked clear soil patch." :pattern "ask ?thing about the leaves")
 (Beat "ask-mei" "ask-mei" mei.id
  "Mei says she has a closed tin of radish seeds at the public bed, but she has not chosen to use them for this task. She would like to keep a part of the bed open for a later plan. She offers a separate tray for the leaves if the group decides not to spread them today."
  "Mei wants space left open and offers a tray for the loose leaves." :pattern "ask ?thing about the bed" :after #("ask-ada"))
 (Beat "ask-salim" "ask-salim" salim.id
  "Salim looks after the garden shed. He says the shed is staff space, while Bed Three is public. The bed marker belongs to the shed and stays at its place; the visitor does not need to enter the shed or move it. Salim can help the group check the public path and the separate patch beside the bed."
  "Salim distinguished the public bed from the staff shed." :pattern "ask ?thing about the shed" :after #("ask-mei"))
 (Beat "visit-bed" "visit-bed" salim.id
  "Salim leads everyone to public Garden Bed Three. Ada identifies the path edge and the separate handful of leaves. Mei sets her empty tray beside the bed and points to her closed seed tin on its dry ledge. Salim leaves the bed marker at its own place and sets a small card down for the eventual choice."
  "The group reached Bed Three with the leaves, tray and closed tin separate." :pattern "visit bed three with ?thing" :after #("ask-salim") :reveal #(#(salim.id bed.id) #(ada.id bed.id) #(mei.id bed.id) #(edge bed.id) #(soil bed.id) #(ledge bed.id) #(tray bed.id) #(line bed.id) #(leaves edge) #(card bed.id) #(tin.id ledge) #(marker.id bed.id)))
 (Beat "check-leaves" "check-leaves" ada.id
  "Ada lifts one edge of the small handful and checks that these leaves are dry and separate from Mei's closed seed tin. She returns them to the path edge. The group is discussing this one handful, not claiming the whole bed needs covering or that the leaves will change it for the better by a particular amount."
  "Ada checked the one dry handful and left it at the path edge." :pattern "check the leaves with ?thing" :after #("visit-bed"))
 (Beat "check-patch" "check-patch" mei.id
  "Mei points to a small clear soil patch inside the bed, away from her dry ledge and the marker. She lays a separate boundary strip at its edge. Ada checks that the leaves could fit within the marked patch without reaching the public path. Mei keeps the rest of the bed open for her later plan."
  "Mei marked a clear soil patch separate from the ledge and marker." :pattern "check the soil patch with ?thing" :after #("check-leaves") :reveal #(#(line soil)))
 (Beat "check-path" "check-path" salim.id
  "Salim walks the public path beside the bed. The handful at its edge could be moved without anyone stepping into the staff shed. He checks that both the marked soil patch and Mei's tray are clear of the passing way. The bed marker remains visible in its own place."
  "Salim checked that both possible leaf places leave the public way clear." :pattern "check the public path with ?thing" :after #("check-patch"))
 (Beat "check-tin" "check-tin" mei.id
  "Mei checks that her seed tin is closed on the dry ledge. It began with twelve radish seeds; she does not open it or sow any for this leaf task. Ada agrees that spreading the separate leaves on the checked patch would not cover the tin or claim seeds have been planted."
  "Mei kept her twelve-seed tin closed and separate from the leaves." :pattern "check the closed tin with ?thing" :after #("check-path"))
 (Beat "compare" "compare" ada.id
  "Ada compares the actual choices. She can spread this handful across the marked clear patch while leaving Mei's other space and the marker free. Or she can lift the same handful into Mei's empty tray for a later decision. Both remove it from the path edge; only the first puts it on the bed today."
  "Ada compared spreading the leaves with saving them in the tray." :pattern "compare the leaf places with ?thing" :after #("check-tin"))
 (Beat "choose-soil" "choose-soil" mei.id
  "Mei agrees that Ada may spread this handful on the marked clear patch. Ada says she will keep it inside the boundary and leave Mei's other space and the marker clear. Mei's agreement concerns these leaves in this place today; it is not an instruction to cover the whole bed."
  "Mei agreed to use the checked clear patch for this handful." :pattern "choose the soil patch with ?thing" :after #("compare") :group "choice")
 (Beat "spread-leaves" "spread-leaves" ada.id
  "Ada lifts the actual handful from the path edge and spreads it across the checked soil patch. Mei points to the boundary strip and confirms the leaves remain within it. The separate tray stays empty, the path edge is clear of this handful, and the closed tin and marker remain at their places."
  "Ada moved the leaves from the path edge to the marked soil patch." :pattern "spread the leaves with ?thing" :after #("choose-soil") :reveal #(#(leaves soil)))
 (Beat "finish-soil" "finish-soil" mei.id
  "Mei checks the leaves on the clear patch and writes that Ada spread them there with her agreement. The tray is empty and the rest of the bed remains open for Mei's later plan. The note records a visible placement, not a promise about how plants grow or a claim that seeds have been sown."
  "The leaves remain on the marked soil patch and the tin stays closed." :pattern "finish the soil choice with ?thing" :after #("spread-leaves") :group "ending")
 (Beat "choose-tray" "choose-tray" mei.id
  "Mei chooses to save the leaves in her separate tray until she makes her later bed plan. Ada agrees and says she can still move the handful away from the public path. The marked soil patch will remain clear today. The choice does not give anyone permission to open Mei's seed tin."
  "Mei chose to save this handful in the separate tray." :pattern "choose the leaf tray with ?thing" :after #("compare") :group "choice")
 (Beat "tray-leaves" "tray-leaves" ada.id
  "Ada lifts the actual handful from the path edge and places it in Mei's tray. Mei checks the tray is beside the bed and outside the passing way. The marked soil patch stays clear, the path edge is clear of this handful, and the closed tin and marker remain at their places."
  "Ada moved the leaves from the path edge to the separate tray." :pattern "put the leaves in the tray with ?thing" :after #("choose-tray") :reveal #(#(leaves tray)))
 (Beat "finish-tray" "finish-tray" mei.id
  "Mei checks the leaves in her tray and writes that they are saved for a later decision. The marked patch remains clear and her seed tin is still closed. Ada agrees that moving leaves to a tray is not the same as putting them on the bed or making a future planting plan."
  "The leaves remain in the tray and the marked soil stays clear." :pattern "finish the tray choice with ?thing" :after #("tray-leaves") :group "ending")
 (Beat "ask-marker" "ask-marker" salim.id
  "Salim points to the Bed Three marker. It belongs to the garden shed and he may shift it, but the leaf task does not need it moved. The separate boundary strip shows the patch without replacing the marker. The visitor stays at the public bed and does not enter the staff shed."
  "Salim left the shed marker at the public bed." :pattern "ask ?thing about the marker" :after #("visit-bed"))
 (Beat "ask-ledge" "ask-ledge" mei.id
  "Mei points to the dry ledge where she keeps her seed tin. The twelve radish seeds are inside the closed tin. She may open it, and Mina may shift it, but no one needs either action to sort the separate leaves. The checked soil patch is away from the ledge."
  "Mei kept her seed tin closed on its separate dry ledge." :pattern "ask ?thing about the ledge" :after #("check-patch"))
 (Beat "ask-boundary" "ask-boundary" ada.id
  "Ada follows the small boundary strip with her finger. It identifies the clear patch for this handful; it is not a planting row or a measurement of the whole bed. She can stop spreading before the strip so Mei's other space and the path stay clear."
  "Ada identified the limit of the checked leaf patch." :pattern "ask ?thing about the boundary" :after #("check-patch"))
 (Beat "ask-tray" "ask-tray" mei.id
  "Mei shows her separate empty tray beside the bed. It is not the seed tin and will not contain the tin. If the group chooses it, Ada can place the leaves there for a later decision without claiming that they have been spread on the soil."
  "Mei distinguished her leaf tray from her closed seed tin." :pattern "ask ?thing about the tray" :after #("check-path"))
 (Beat "ask-growth" "ask-growth" ada.id
  "Ada says one placement of a handful of leaves cannot show how a future plant will grow. The group can see exactly where the leaves and boundary are today; any later change would need its own observation. Mei says that is enough for their present choice."
  "Ada limited their observation to the current leaf placement." :pattern "ask ?thing about future plants" :after #("compare")))
 :rooms [road.id shed.id bed.id] :closed [shed.id] :cast {ada.id road.id mei.id road.id salim.id road.id}
 :props {tin.id None marker.id None edge None soil None ledge None tray None leaves None card None line None}
 :local {edge (Entity "feature" "the path edge" #("path edge") "The place where the separate handful of leaves begins.") soil (Entity "feature" "the clear soil patch" #("soil patch" "patch") "A clear patch within Bed Three.") ledge (Entity "feature" "the dry ledge" #("dry ledge") "The dry ledge where Mei keeps her closed seed tin.") tray (Entity "feature" "Mei's leaf tray" #("leaf tray" "tray") "A separate empty tray beside the bed.") leaves (Entity "feature" "the dry handful of leaves" #("leaves" "handful") "One separate handful of dry leaves.") card (Entity "feature" "Mei's leaf choice card" #("card" "note") "A card for the agreed leaf placement.") line (Entity "feature" "the patch boundary strip" #("boundary" "strip") "A separate strip marking the checked clear patch.")}
 :fixtures [tin.id marker.id edge soil ledge tray leaves card line] :open-holders {edge "on" soil "on" ledge "on" tray "in"} :aliases {ada.id #("ada") mei.id #("mei") salim.id #("salim")}
 :answers {"where are the leaves" leaf-answer "what happened to the seeds" seed-answer "where is the bed marker" marker-answer} :village v))
(defclass BedLeaves [story-type]
 (defn play-beat [self beat]
  (if (and (= beat.id "ask-tray") (in "tray-leaves" self.story))
   (.play-beat (super) (beat._replace :reply "Mei shows her separate tray beside the bed. It now holds the leaves Ada moved from the path edge; the seed tin stays closed on its dry ledge." :reason "Mei identified the tray now holding the leaves."))
   (.play-beat (super) beat)))
 (defn description [self item]
  (if (= item card)
   (cond (in "finish-soil" self.story) "Mei's card says Ada spread the dry handful within the marked soil patch."
         (in "finish-tray" self.story) "Mei's card says Ada put the dry handful in the separate tray for later."
         True "Mei's card is ready for the agreed leaf placement.")
   (.description (super) item))))
(setv story-type BedLeaves entry-room road.id anchor-facts #("bed-three" "bed-three-marker" "seed-tin" "alderbank-garden-shed" "alder-close" "ada-firth" "mei-vale" "salim-dari")
 walkthroughs {"finish-soil" #("ask ada about the leaves" "ask mei about the bed" "ask salim about the shed" "visit bed three with salim" "go to garden bed three" "check the leaves with ada" "check the soil patch with mei" "check the public path with salim" "check the closed tin with mei" "compare the leaf places with ada" "choose the soil patch with mei" "spread the leaves with ada" "finish the soil choice with mei")
 "finish-tray" #("ask ada about the leaves" "ask mei about the bed" "ask salim about the shed" "visit bed three with salim" "go to garden bed three" "check the leaves with ada" "check the soil patch with mei" "check the public path with salim" "check the closed tin with mei" "compare the leaf places with ada" "choose the leaf tray with mei" "put the leaves in the tray with ada" "finish the tray choice with mei")})
(setv optional-walkthroughs {"finish-tray" #("ask ada about the leaves" "ask mei about the bed" "ask salim about the shed" "visit bed three with salim" "go to garden bed three" "ask salim about the marker" "check the leaves with ada" "check the soil patch with mei" "ask mei about the ledge" "ask ada about the boundary" "check the public path with salim" "ask mei about the tray" "check the closed tin with mei" "compare the leaf places with ada" "ask ada about future plants" "choose the leaf tray with mei" "put the leaves in the tray with ada" "finish the tray choice with mei")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
