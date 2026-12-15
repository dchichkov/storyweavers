"Ada and Morgan agree how to carry a plant pot and Morgan's page."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) bag (v.fact "ada-firth-cloth-bag") ada (v.one bag.id "owner") home (v.one bag.id "kept-at") road (v.one home.id "street") close (v.fact "alder-close") morgan (v.fact "morgan-dill") jules (v.fact "jules-penn") table "ada-bag-space-table" tray "ada-bag-space-tray" inside "ada-bag-space-inside" pot "ada-bag-space-pot" page "ada-bag-space-page" edge "ada-bag-space-edge" note "ada-bag-space-note")
(assert (= (get home.fields "access") "family"))
(assert (= (bag.one "owner") ada.id))
(assert (bag.allowed? "shift" ada.id))
(assert (in morgan.id (ada.targets "neighbor")))
(assert (in jules.id (ada.targets "neighbor")))
(assert (in close.id (road.targets "joins")))
(setv entry-room road.id anchor-facts #("ada-firth-cloth-bag" "ada-firth" "morgan-dill" "jules-penn" "alderbank-25-wren-lane" "wren-lane" "alder-close"))
(defn bag-place [w] (at-item w bag.id))
(defn observed [w] (cond (in "flat-check" w.story) "Ada and Morgan saw the flat page reach above the bag beside the pot; no one folded it during that check." (in "flat-try" w.story) "Morgan's flat page is beside the pot in the open bag; the group has not yet checked its edge." (in "pot-check" w.story) "Ada and Morgan saw the pot stand inside the open bag; the flat page has not yet been tested beside it." (in "pot-in" w.story) "Ada placed the pot inside the open bag for a check." True "Ada has not yet put the pot in the bag."))
(defn decision [w] (cond (in "choose-fold" w.story) "Morgan agreed to fold their page so Ada can carry it beside her pot." (in "walk-flat" w.story) "Morgan chose to carry the page flat and Ada carried the pot in her bag." (in "choose-flat" w.story) "Morgan chose to carry their page flat; Ada will carry the pot in her bag." (in "plans" w.story) "Ada and Morgan are choosing between a folded page in the bag or Morgan carrying it flat." True "Ada and Morgan have not yet agreed how to carry the page."))
(defn result [w] (cond (in "walk-fold" w.story) "Ada and Morgan reached Alder Close with the pot and Morgan's folded page inside Ada's bag." (in "walk-flat" w.story) "Ada and Morgan reached Alder Close; Ada carried the pot in her bag and Morgan carried the flat page." (in "close-fold" w.story) "Ada closed her bag over the pot and Morgan's folded page." (in "close-flat" w.story) "Ada closed her bag over the pot; Morgan holds the flat page." True "The chosen carrying arrangement has not yet been completed."))
(setv story-type (connected-story "Ada's Bag and Morgan's Page" road.id
 "Ada wants to carry a small plant pot to Alder Close. Her neighbor Morgan wants to bring a page without losing the marks on it. They test the flat page beside the pot in Ada's own cloth bag, then decide together whether Morgan will fold the page for the bag or carry it flat."
 "Check the actual places in the bag, agree how the page will travel, and walk with Ada and Morgan."
 {"fold-end" #("pot-and-folded-page" "Ada carries the pot and Morgan's folded page in her bag.") "flat-end" #("pot-and-flat-page" "Ada carries the pot while Morgan carries the page flat.")}
 #((Beat "ask-ada" "ask-ada" ada.id
 "On Wren Lane, Ada holds her own cloth bag and a small plant pot. 'I want the pot to stay upright when we go to Alder Close,' she says. 'Morgan also has a page for the visit. We should see what fits before I promise space in my bag.' Her family home is private; the check will happen outside."
 "Ada wants to carry her plant pot upright." :pattern "ask ?thing about the bag")
 (Beat "ask-morgan" "ask-morgan" morgan.id
 "Morgan holds a page with their own marks. 'I want to bring this so we can look at it on Alder Close,' they say. 'Please ask me before folding it.' Ada agrees that a fit test is not permission to change Morgan's page. Morgan wants the marks readable whether the page travels flat or folded."
 "Morgan wants their page readable and controls whether it is folded." :after #("ask-ada") :pattern "ask ?thing about the page")
 (Beat "ask-jules" "ask-jules" jules.id
 "Jules offers a low table and a tray on Wren Lane. 'You can set the bag here and leave the path clear,' he says. 'I can watch the edge of the page, but Ada decides about her bag and Morgan decides about the page.' Both neighbors accept his help with the space."
 "Jules offered a clear table and a second pair of eyes." :after #("ask-morgan") :pattern "ask ?thing about a place")
 (Beat "set-out" "set-out" ada.id
 "Ada sets the table and tray where Jules pointed. She puts her closed cloth bag on the tray and sets the plant pot beside it. Morgan puts their flat page on the table. The page is still flat and the pot is not yet in the bag. The visitor can look but Ada has not lent the bag."
 "Ada set out her bag and pot; Morgan set down the flat page." :after #("ask-jules") :reveal #(#(table road.id) #(tray table) #(bag.id tray) #(pot table) #(page table)) :pattern "set out the bag and page with ?thing")
 (Beat "open-bag" "open-bag" ada.id
 "Ada opens the top of her cloth bag on the tray. The inside is empty and visible. Morgan's page remains flat on the table and the pot stands beside it. Ada says she will put the pot in herself before they try the page."
 "Ada opened her empty bag for the check." :after #("set-out") :reveal #(#(inside bag.id) #(edge bag.id)) :pattern "open the cloth bag with ?thing")
 (Beat "pot-in" "pot-in" ada.id
 "Ada places her small plant pot upright inside the open bag. It stays there for the group to inspect. Morgan has not put the page in yet, and nobody has said the bag can carry both things."
 "Ada put the pot upright inside the open bag." :after #("open-bag") :reveal #(#(pot inside)) :pattern "place the pot in the bag with ?thing")
 (Beat "pot-check" "pot-check" jules.id
 "Jules looks at the pot inside the open bag. Ada confirms it stands upright in this position. He says that is a check of this one pot, not a promise about every plant. Morgan asks to try their flat page beside it before choosing how to carry the page."
 "Jules and Ada checked the pot standing in the open bag." :after #("pot-in") :pattern "check the pot in the bag with ?thing")
 (Beat "flat-try" "flat-try" morgan.id
 "Morgan slides their flat page beside the pot inside the open bag. Its upper edge reaches above the bag. They leave it there for Ada and Jules to inspect before deciding what this means. Ada keeps the bag open; nobody presses the page down or folds it."
 "Morgan placed the flat page beside the pot for a check." :after #("pot-check") :reveal #(#(page inside)) :pattern "try the flat page with ?thing")
 (Beat "flat-check" "flat-check" jules.id
 "Jules points to the part of Morgan's page above the bag. Ada agrees the top cannot be folded over in this position without moving or changing the page. Morgan takes their still-flat page out and puts it back on the table. The pot stays upright in the open bag."
 "The group saw the flat page above the bag and Morgan removed it." :after #("flat-try") :reveal #(#(page table)) :pattern "check the flat page edge with ?thing")
 (Beat "plans" "plans" ada.id
 "Ada asks Morgan whether they would be comfortable folding the page along an empty part so it can travel beside the pot. Morgan says the marks would stay readable there. Or Morgan can carry it flat while Ada uses her bag for the pot. Both plans leave the decision about the page with Morgan; Ada decides what goes in her bag."
 "Ada and Morgan compared folding the page and carrying it flat." :after #("flat-check") :pattern "discuss the carrying plans with ?thing")
 (Beat "choose-fold" "choose-fold" morgan.id
 "Morgan agrees to fold their page along the empty part and asks Ada to carry it in her bag beside the pot. Ada agrees. Jules says he will watch the pot while Morgan folds. The page is still flat on the table until Morgan changes it."
 "Morgan agreed to fold the page and Ada agreed to carry it." :after #("plans") :group "choice" :pattern "choose to fold the page with ?thing")
 (Beat "fold-page" "fold-page" morgan.id
 "Morgan folds their own page along the empty part, keeping the marked face clear. They lay the folded page on the table so Ada and Jules can see it before it goes in the bag. The pot remains upright inside the open bag."
 "Morgan folded the page along its empty part." :after #("choose-fold") :pattern "fold the page with ?thing")
 (Beat "pack-page" "pack-page" ada.id
 "With Morgan's agreement, Ada places the folded page beside the pot in her open bag. Morgan checks that their marks remain readable at the folded edge. The top is still open for inspection; the bag has not yet been closed for the walk."
 "Ada placed Morgan's folded page beside her pot." :after #("fold-page") :reveal #(#(page inside)) :pattern "pack the folded page with ?thing")
 (Beat "close-fold" "close-fold" ada.id
 "Ada folds the top of her cloth bag over the upright pot and Morgan's folded page. She picks up her own bag from the tray. The two things remain inside, no longer visible through the closed top. Morgan keeps their hands free for the walk."
 "Ada closed her bag over the pot and folded page." :after #("pack-page") :reveal #(#(bag.id ada.id)) :pattern "close the bag over both with ?thing")
 (Beat "walk-fold" "walk-fold" ada.id
 "Ada and Morgan walk from Wren Lane to Alder Close with you. Ada carries her closed bag with the pot and folded page inside. Jules stays by the outside table. They have reached the street for their visit; neither has claimed that anything was delivered to someone else."
 "Ada and Morgan reached Alder Close with both things in the bag." :after #("close-fold") :reveal #(#(ada.id close.id) #(morgan.id close.id)) :pattern "walk with both in the bag with ?thing")
 (Beat "fold-end" "fold-end" morgan.id
 "Morgan thanks Ada for asking before folding their page. Ada says the pot stayed upright as she carried the bag. The closed bag is still with Ada on Alder Close, holding the pot and folded page. Morgan will take out the page when they are ready to look at it."
 "Ada carries both the pot and Morgan's folded page." :after #("walk-fold") :reveal #(#(note close.id)) :pattern "finish with both in the bag with ?thing")
 (Beat "choose-flat" "choose-flat" morgan.id
 "Morgan chooses to keep their page flat and carry it themselves. Ada agrees to use her own bag for the pot alone. Jules checks that Morgan can pick the page up without reaching across the open bag. The page is still on the table until Morgan takes it."
 "Morgan chose to carry the page flat." :after #("plans") :group "choice" :pattern "choose to carry the page flat with ?thing")
 (Beat "take-page" "take-page" morgan.id
 "Morgan lifts their own flat page from the table. The marks remain visible to Morgan and the page has not been folded. Ada keeps her pot upright in the open bag. Jules says both things now have separate carriers."
 "Morgan picked up their own flat page." :after #("choose-flat") :reveal #(#(page morgan.id)) :pattern "lift morgans page with ?thing")
 (Beat "close-flat" "close-flat" ada.id
 "Ada folds the top of her cloth bag over the pot and picks up her bag. Morgan holds the flat page separately. The pot remains inside the closed bag, no longer visible through its top. Nobody has folded Morgan's page."
 "Ada closed her bag around the pot; Morgan holds the flat page." :after #("take-page") :reveal #(#(bag.id ada.id)) :pattern "close the bag around the pot with ?thing")
 (Beat "walk-flat" "walk-flat" ada.id
 "Ada and Morgan walk from Wren Lane to Alder Close with you. Ada carries the closed bag with her pot; Morgan carries the page flat. Jules stays by the outside table. They have reached the street for their visit, and the page has not been handed to anyone else."
 "Ada and Morgan reached Alder Close carrying separate things." :after #("close-flat") :reveal #(#(ada.id close.id) #(morgan.id close.id)) :pattern "walk with the page flat with ?thing")
 (Beat "flat-end" "flat-end" morgan.id
 "Morgan thanks Ada for leaving the page flat when they asked. Ada says the pot stayed upright in her bag. Morgan still holds their page on Alder Close; Ada still has her closed bag. They can look at the marks together when they are ready."
 "Ada carries the pot and Morgan carries the flat page." :after #("walk-flat") :reveal #(#(note close.id)) :pattern "finish with the page flat with ?thing")
 (Beat "detail-bag" "detail-bag" ada.id "Ada says the cloth bag is hers and she has not lent it. She can invite the others to look while she opens or fills it. The family home stays private." "Ada explained control of her bag." :after #("set-out") :pattern "ask ?thing who moves the bag")
 (Beat "detail-page" "detail-page" morgan.id "Morgan says the page and its marks are theirs. An empty part may be folded only if they agree; nobody should infer that agreement from a fit check." "Morgan explained control of the page." :after #("set-out") :pattern "ask ?thing about the marks")
 (Beat "detail-check" "detail-check" jules.id "Jules says he saw the flat page reach above the open bag beside the pot. Morgan took it out without folding it. The group still needs a plan before the bag can be closed for the walk." "Jules recalled the flat-page check." :after #("flat-check") :pattern "ask ?thing what he saw")
 (Beat "detail-choice" "detail-choice" ada.id "Ada says one plan uses the bag for both things if Morgan chooses to fold; the other leaves Morgan carrying the page flat. Ada and Morgan each decide about their own thing." "Ada compared the two carrying plans." :after #("plans") :pattern "ask ?thing what the plans change")
 (Beat "detail-fold" "detail-fold" morgan.id "Morgan says the empty part of the page can be folded without covering the marks, if they choose that plan. A folded page and a flat page are different arrangements, and the check did not already fold it." "Morgan explained the empty part." :after #("plans") :pattern "ask ?thing about the empty part")
 (Beat "detail-pot" "detail-pot" ada.id "Ada says the pot was upright in the bag during the check. She wants to keep it upright on the walk and will not treat an untested arrangement as proof about another pot." "Ada explained the pot check." :after #("pot-check") :pattern "ask ?thing about the pot check")
 ) :rooms [road.id close.id home.id] :closed [home.id] :cast {ada.id road.id morgan.id road.id jules.id road.id} :props {bag.id ada.id table None tray None inside None pot None page None edge None note None}
 :local {table (Entity "feature" "the outside table" #("table") "Jules's table stands clear of the path.") tray (Entity "feature" "the outside tray" #("tray") "The tray for Ada's bag during the check.") inside (Entity "feature" "the bag inside" #("bag inside") "The inside of Ada's cloth bag.") pot (Entity "feature" "Ada's plant pot" #("plant pot" "pot") "Ada's small plant pot for the visit.") page (Entity "feature" "Morgan's page" #("morgans page" "page") "Morgan's page with their own marks.") edge (Entity "feature" "the bag edge" #("bag edge") "The top edge of Ada's cloth bag.") note (Entity "feature" "the carrying note" #("carrying note") "A note of the arrangement Ada and Morgan chose.")}
 :fixtures [bag.id table tray inside pot page edge note] :open-holders {table "on" tray "on" bag.id "in" inside "in"} :aliases {ada.id #("ada") morgan.id #("morgan") jules.id #("jules") bag.id #("cloth bag" "bag")}
 :answers {"where is adas bag" bag-place "what did the bag check show" observed "what did ada and morgan agree" decision "what happened on the walk" result "where is the plant pot" (fn [w] (at-item w pot)) "where is morgans page" (fn [w] (at-item w page))} :village v))
(defclass AdaBagSpace [story-type]
 (defn hidden-in-bag [self item] (and (in item #(inside pot page)) (in (.get self.positions item) #(inside bag.id)) (or (in "close-fold" self.story) (in "close-flat" self.story))))
 (defn here? [self item] (if (self.hidden-in-bag item) False (.here? (super) item)))
 (defn accessible? [self item] (if (self.hidden-in-bag item) False (.accessible? (super) item)))
 (defn play-beat [self beat]
  (cond
   (= beat.id "detail-bag") (.play-beat (super) (beat._replace :reply (+ "Ada says the bag is hers and she has not lent it. " (bag-place self))))
   (= beat.id "detail-page") (.play-beat (super) (beat._replace :reply (+ "Morgan says the page and marks are theirs. " (decision self))))
   (= beat.id "detail-check") (.play-beat (super) (beat._replace :reply (+ "Jules says he saw the flat page reach above the open bag beside the pot. Morgan took it out without folding it. " (if (or (in "walk-flat" self.story) (in "walk-fold" self.story)) "Jules stayed by the table when Ada and Morgan walked away." "Jules will stay by the table."))))
   (= beat.id "detail-pot") (.play-beat (super) (beat._replace :reply (+ "Ada says the pot was upright in the bag during the check. " (result self))))
   (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ (decision self) " " (result self))))
   (= beat.id "detail-fold") (.play-beat (super) (beat._replace :reply (+ "Morgan says the page has an empty part away from the marks. " (decision self))))
   True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item bag.id) (+ (if (or (not (in "open-bag" self.story)) (in "close-fold" self.story) (in "close-flat" self.story)) "Ada's cloth bag is closed. " "Ada's cloth bag is open. ") (bag-place self)) (= item page) (if (in "fold-page" self.story) "Morgan's page is folded along its empty part, with the marks clear." "Morgan's page is flat, with their own marks.") (= item note) (result self) True (.description (super) item))))
(setv story-type AdaBagSpace)
(setv walkthroughs {"fold-end" #("ask ada about the bag" "ask morgan about the page" "ask jules about a place" "set out the bag and page with ada" "open the cloth bag with ada" "place the pot in the bag with ada" "check the pot in the bag with jules" "try the flat page with morgan" "check the flat page edge with jules" "discuss the carrying plans with ada" "choose to fold the page with morgan" "fold the page with morgan" "pack the folded page with ada" "close the bag over both with ada" "walk with both in the bag with ada" "go to alder close" "finish with both in the bag with morgan") "flat-end" #("ask ada about the bag" "ask morgan about the page" "ask jules about a place" "set out the bag and page with ada" "open the cloth bag with ada" "place the pot in the bag with ada" "check the pot in the bag with jules" "try the flat page with morgan" "check the flat page edge with jules" "discuss the carrying plans with ada" "choose to carry the page flat with morgan" "lift morgans page with morgan" "close the bag around the pot with ada" "walk with the page flat with ada" "go to alder close" "finish with the page flat with morgan")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
