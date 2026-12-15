"Glint and the Agreed Visit"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      glint (village.fact "birchfield-glint") basket (village.fact "birchfield-glint-hay-basket")
      tess (village.one glint.id "owner") home (village.one glint.id "home") edna (village.fact "edna-marsh")
      walk (village.one home.id "street") rise (village.fact "kite-rise")
      hutch "glint-familiar-hutch" dish "prepared-hay-dish" hay "glint-prepared-hay")
(assert (= "rabbit" (get glint.fields "species")))
(assert (= tess.id (basket.one "owner")))
(assert (= glint.id (basket.one "used-with")))
(assert (= (village.initial-placement basket.id) #(home.id "shelf")))
(assert (basket.allowed? "shift" tess.id))
(assert (not (basket.allowed? "take" edna.id)))
(assert (in edna.id (tess.targets "neighbor")))
(assert (in rise.id (walk.targets "joins")))
(defn plan-answer [w]
  (cond (in "finish-now" w.story) "Tess put the hay in before leaving and Edna reported a doorway check." (in "finish-later" w.story) "Edna offered the prepared hay later by Tess’s invitation and reported it." (in "choose-now" w.story) "Tess placed the hay now; Edna will check from the doorway." (in "choose-later" w.story) "Tess prepared a separate portion and invited Edna to offer it later." True "Tess and Edna have not chosen a hay plan."))
(defn hay-answer [w]
  (cond (in "feed-later" w.story) "The prepared hay moved from the dish to Glint’s hutch." (in "choose-now" w.story) "Tess placed the hay in Glint’s hutch." (in "choose-later" w.story) "Tess set the prepared portion in the separate dish." True "The hay plan has not begun."))
(defn basket-answer [w]
  (cond (in "ask-basket" w.story) "Tess kept Glint’s hay basket on its shelf and described a separate dish." True "Glint’s hay basket remains at home."))
(defn permission-answer [w]
  (cond (in "ask-private" w.story) "Any invitation is limited to Edna’s agreed task today." True "Tess has not discussed the limits of an invitation."))

(setv story-type
 (connected-story "Glint and the Agreed Visit" walk.id
 "On Birch Walk, Tess needs to plan Glint's hay while she goes out. Her neighbor Edna can help, but wants a clear agreement about entering the private home and touching the rabbit's things. Glint remains in the familiar hutch indoors while the conversation happens on the public path."
 "Agree whether Tess feeds Glint now or invites Edna to offer prepared hay later."
 {"finish-now" #("finish-now" "Tess feeds now and Edna checks from the doorway later.") "finish-later" #("finish-later" "Edna enters by invitation to offer the prepared hay later.")}
 #(
  (Beat "ask-tess" "ask-tess" tess.id
   "Tess is outside her home on Birch Walk with Edna. ‘I need to go out for a while, and Glint's usual hay time is close,’ she says. ‘I can put hay in now and ask Edna to check later, or I can leave a measured portion for Edna to offer at the usual time.’ Glint remains in the familiar hutch indoors. Tess will decide who enters and handles the rabbit's things; she asks you to help make the order clear before she leaves."
   "Tess offers to feed Glint now or invite Edna to offer a prepared portion later." :pattern "ask ?thing about glint")
  (Beat "ask-edna" "ask-edna" edna.id
   "Edna says she can stop by while Tess is out. ‘I don't want to move anything in your home without knowing what you mean by check,’ she says. Tess explains that a look from the doorway is enough for the first plan. For the second, she would invite Edna inside to offer the prepared hay, then close the hutch as Tess shows her. ‘I'll ask before I do the part we haven't agreed,’ Edna says. Tess agrees to choose the plan before giving her the invitation."
   "Edna can check from the doorway or offer prepared hay after Tess invites her." :pattern "ask ?thing about helping" :after #("ask-tess"))
  (Beat "ask-basket" "ask-basket" tess.id
   "Tess shows you Glint's hay basket from the doorway. It belongs to Tess and normally stays on a shelf at home. ‘I'll handle the basket myself,’ she says. ‘If Edna offers hay later, I can put one portion in a separate clean dish. She won't need to take the basket or guess how much to use.’ Edna agrees. The player stays on the public path; Tess returns the basket to its shelf after showing it."
   "Tess kept the hay basket in its home and can prepare a separate portion for Edna." :pattern "ask ?thing about the hay basket" :after #("ask-edna"))
  (Beat "test-message" "test-message" edna.id
   "Edna practices telling Tess what she would report after a check. ‘I'll say whether I saw Glint and whether the hay is where you showed me. I won't say what Glint is feeling just from a glance,’ she says. Tess asks her to get in touch if she cannot see what she needs to check. You repeat the plan without turning a missing observation into a good or bad result. The actual feeding order has not been chosen yet."
   "Edna will report what she observes and ask Tess if she cannot check." :pattern "practice the check with ?thing" :after #("ask-basket"))
  (Beat "choose-now" "choose-now" tess.id
   "Tess chooses to put the hay in now. She goes inside, takes the portion from her own basket, and places it at Glint's hutch. She returns the basket to its shelf and comes back to the public path. Edna will look from the doorway later rather than enter to feed. This early choice means the hay is already in place before Tess leaves, and Edna's responsibility is a check rather than a feeding turn."
   "Tess placed the hay now and asked Edna for a later doorway check." :pattern "choose hay now with ?thing" :after #("test-message") :group "order" :reveal #(#(hay hutch)))
  (Beat "choose-later" "choose-later" tess.id
   "Tess chooses the later feeding. She puts a portion from her basket into a separate clean dish and returns the basket to its shelf. At the doorway she invites Edna inside at the usual time to offer that portion and close the hutch as shown. Edna repeats the invitation and says she will not take the basket. This early choice leaves the hay in the dish until Edna's visit and gives Edna a specific feeding turn."
   "Tess prepared a separate portion and invited Edna to offer it later." :pattern "choose hay later with ?thing" :after #("test-message") :group "order" :reveal #(#(hay dish)))
  (Beat "check-now" "check-now" edna.id
   "Later, Edna stops at the doorway. She sees Glint by the hutch and the hay where Tess placed it. She does not go inside or shift the basket. She tells you what she saw and says she will tell Tess the same when Tess returns. The check completes the part Tess requested; it does not make Edna responsible for an extra feeding that nobody planned."
   "Edna checked from the doorway and saw Glint and the hay Tess placed." :pattern "make the doorway check with ?thing" :after #("choose-now"))
  (Beat "feed-later" "feed-later" edna.id
   "At the agreed time Edna uses Tess's invitation to enter. She offers the prepared portion from the separate dish and closes the hutch as Tess showed her. Glint can approach the hay in the familiar place; Edna does not take the basket from its shelf or lift Glint out. She returns to the public path and tells you which part she completed. The hay has moved from the dish to the hutch by the agreed helper's action."
   "Edna used Tess’s invitation to offer the prepared hay and close the hutch." :pattern "offer the prepared hay with ?thing" :after #("choose-later") :reveal #(#(hay hutch)))
  (Beat "finish-now" "finish-now" tess.id
   "Tess returns and Edna tells her she saw Glint and the hay from the doorway. Tess thanks her and checks the hutch herself. The hay was placed before Tess left; Edna did not enter or handle the basket. Tess keeps the basket at home and says she can ask for the same kind of check another time. Edna knows her promise ended with the report, not with a task she was never asked to do."
   "Tess fed Glint before leaving; Edna completed a doorway check and report." :pattern "finish the doorway plan with ?thing" :after #("check-now") :group "ending")
  (Beat "finish-later" "finish-later" tess.id
   "Tess returns and Edna says she offered the prepared hay and closed the hutch. Tess thanks her and checks the hutch herself. The hay went in at the agreed later time, and the basket stayed on its shelf. Edna's invitation was for this visit and this task; she will ask again before entering on another day. Tess knows what was done and can resume Glint's routine without guessing."
   "Edna offered the prepared hay later by invitation and reported the completed task." :pattern "finish the feeding plan with ?thing" :after #("feed-later") :group "ending")
  (Beat "ask-glint" "ask-glint" tess.id
   "You ask whether Glint needs to come outside to meet Edna. Tess says no. ‘The hutch is familiar, and Edna can learn the check without lifting Glint out.’ She describes the rabbit's gray front and long ears, then asks Edna to wait for an invitation rather than reaching into the hutch. Glint stays inside. Tess will decide whether a person needs to enter; the public sidewalk is enough for the planning conversation."
   "Tess kept Glint in the familiar hutch while the group planned outside." :pattern "ask ?thing where glint will stay" :after #("ask-tess"))
  (Beat "ask-portion" "ask-portion" tess.id
   "Tess explains that a prepared portion means the hay she has set aside, not an amount Edna must estimate. She points to the clean dish she would use and then to the basket on its shelf. ‘The dish travels to the hutch. The basket stays here,’ she says. Edna repeats the difference. Tess does not set the portion out yet; the group has not chosen whether Edna will need it."
   "Tess distinguished a prepared dish from Glint’s basket on the shelf." :pattern "ask ?thing about a prepared portion" :after #("ask-basket"))
  (Beat "ask-doorway" "ask-doorway" edna.id
   "Edna stands at the public threshold and asks which part of the hutch she can see. Tess points from inside without inviting her farther in. Edna can see the place where the hay would go, but says she would call Tess if her view were blocked. Tess agrees that an honest ‘I couldn't see’ is more useful than a guessed check. They step back to the path and keep the house door clear."
   "Edna checked what can be seen from the doorway and will report an obstructed view honestly." :pattern "ask ?thing about the doorway" :after #("ask-edna"))
  (Beat "ask-close" "ask-close" tess.id
   "Tess demonstrates closing the hutch while Edna watches from the threshold. She checks the catch by opening and closing it herself, without inviting Edna to practice inside yet. Edna describes the movement back to her and asks what to do if it does not close as expected. ‘Stop and contact me,’ Tess says. The later plan would include permission for the visit and the specific task; this demonstration alone is not that invitation."
   "Tess showed the hutch catch and asked Edna to stop and contact her if it does not close." :pattern "ask ?thing about closing the hutch" :after #("ask-basket"))
  (Beat "ask-water" "ask-water" tess.id
   "Edna asks whether the plan also includes changing the water. Tess says she will check water herself before leaving; Edna's agreed task will be only the chosen hay check or offering. If Edna notices something she cannot assess, she should contact Tess rather than add an unagreed task. You repeat the limit. Tess thanks you for distinguishing what she will do from what Edna has offered to do."
   "Tess will check water herself; Edna’s agreed task concerns the hay." :pattern "ask ?thing about the water" :after #("ask-edna"))
  (Beat "ask-time" "ask-time" edna.id
   "You ask how Edna will remember the later visit if it is chosen. She says she can put it beside her own afternoon errand, but wants Tess to give her the actual time before leaving. Tess agrees. For the doorway plan, Edna will also need to know when the check is useful. They do not invent a time while planning; the key point is that both people will agree on it before Tess goes."
   "Edna and Tess will agree on a visit time before Tess leaves." :pattern "ask ?thing about the visit time" :after #("test-message"))
  (Beat "ask-private" "ask-private" edna.id
   "Edna asks whether today's invitation, if Tess gives it, would let her come in whenever she passes. ‘Only for the agreed task today,’ Tess says. ‘Please ask again another time.’ Edna agrees and says she prefers knowing the boundary. You stay on the public path throughout. Tess can authorize her neighbor to do a specific job without opening the home to every visitor or every future visit."
   "Any invitation will be limited to Edna’s agreed task today." :pattern "ask ?thing about the invitation" :after #("test-message"))
  (Beat "ask-report" "ask-report" tess.id
   "Tess asks Edna what she will say on her return. Edna practices both versions: ‘I saw the hay from the doorway,’ or ‘I offered the prepared portion and closed the hutch.’ Tess says naming the action matters because the two plans leave different work for her afterward. They agree not to say simply ‘all done’ without saying which task was done. The practice does not choose a plan for them."
   "Edna practiced reporting the specific task she completed." :pattern "ask ?thing about the report" :after #("test-message")))
 :rooms [walk.id rise.id home.id]
 :cast {tess.id walk.id edna.id walk.id glint.id home.id}
 :props {basket.id None hutch home.id dish home.id hay None}
 :local {hutch (Entity "feature" "Glint hutch" #("hutch") "Glint stays in the familiar hutch inside Tess home.") dish (Entity "feature" "the prepared hay dish" #("dish") "A separate dish Tess can use for one prepared portion.") hay (Entity "feature" "the prepared hay" #("hay") "The portion Tess sets aside for Glint.")}
 :fixtures [basket.id hutch dish hay] :closed [home.id]
 :aliases {tess.id #("tess") edna.id #("edna")}
 :answers {"plan" plan-answer "hay" hay-answer "basket" basket-answer "permission" permission-answer}
 :village village))
(setv entry-room walk.id anchor-facts #("birchfield-glint" "birchfield-glint-hay-basket" "tess-lark" "birchfield-29-birch-walk" "edna-marsh" "birch-walk" "kite-rise")
 walkthroughs {"finish-now" #("ask tess about glint" "ask edna about helping" "ask tess about the hay basket" "practice the check with edna" "choose hay now with tess" "make the doorway check with edna" "finish the doorway plan with tess") "finish-later" #("ask tess about glint" "ask edna about helping" "ask tess about the hay basket" "practice the check with edna" "choose hay later with tess" "offer the prepared hay with edna" "finish the feeding plan with tess")})
(setv optional-walkthroughs {"finish-later" #("ask tess about glint" "ask tess where glint will stay" "ask edna about helping" "ask edna about the doorway" "ask tess about the water" "ask tess about the hay basket" "ask tess about a prepared portion" "ask tess about closing the hutch" "practice the check with edna" "ask edna about the visit time" "ask edna about the invitation" "ask tess about the report" "choose hay later with tess" "offer the prepared hay with edna" "finish the feeding plan with tess")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
