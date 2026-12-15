"Joan chooses how to mend a torn pocket before the kiosk closes."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) joan (v.fact "joan-fox") ava (v.fact "ava-watt")
 home (v.one joan.id "home") lane (v.one home.id "street")
 needle (v.fact "joan-fox-needle-case") gloves (v.fact "joan-fox-gloves") pencil (v.fact "joan-fox-pencil")
 kiosk (v.fact "school-brae-kiosk") overhang (v.fact "school-brae-kiosk-overhang") marker (v.fact "school-brae-kiosk-overhang-location-marker")
 hatch (v.fact "school-brae-kiosk-hatch-counter") token (v.fact "school-brae-kiosk-hatch-counter-claim-token")
 tin (v.fact "school-brae-kiosk-tin-box") tin-marker (v.fact "school-brae-kiosk-tin-box-location-marker")
 holder (v.fact "school-brae-kiosk-kit-price-holder")
 coat "joan-pocket-coat" patch "joan-pocket-patch" card "joan-pocket-card" seat "joan-pocket-seat" thread "joan-pocket-thread")
(assert (= (get joan.fields "age") 70))
(assert (in ava.id (joan.targets "neighbor")))
(for [item [needle gloves pencil]] (assert (= (item.one "owner") joan.id))
 (assert (item.allowed? "shift" joan.id)) (assert (not (item.allowed? "take" ava.id))))
(assert (= (v.initial-placement needle.id) #(home.id "shelf")))
(assert (= (get kiosk.fields "access") "public"))
(assert (= (kiosk.one "street") lane.id))
(assert (kiosk.allowed? "manage" ava.id))
(for [item [marker token tin-marker holder]] (assert (= (item.one "owner") kiosk.id))
 (assert (item.allowed? "shift" ava.id)) (assert (not (item.allowed? "take" joan.id))))

(defn plan-answer [w]
 (cond (in "mend-together" w.story) "Joan stitches the pocket with Ava holding the edge; the finished coat stays with Joan."
       (in "temporary-fold" w.story) "Joan folds and pins the pocket for the walk home, then plans a full mend at her own table."
       (in "later-help" w.story) "Joan keeps the coat and makes an agreed time for Ava to help after the kiosk closes."
       True "Joan has not yet chosen how to mend the pocket."))
(defn permission-answer [w]
 (if (in "ask-tools" w.story) "Joan owns the needle case and decides who may handle it. Ava asks before taking a needle and returns it afterward." "Joan has not yet offered the needle case for the trial."))
(defn test-answer [w]
 (if (in "test-pocket" w.story) "The pocket holds the card when its torn edge is supported, but the card slips out if the edge is left open." "The pocket has not yet been tested with the card."))
(setv story-type
 (connected-story "Joan's Pocket of Time" lane.id
  (+ "Joan is outside " (get kiosk.fields "address") " when a folded shopping card falls from her coat pocket. Ava, her neighbor, catches it before the wind takes it along " lane.name ". The pocket has opened at one corner. Ava offers to mend it now, but the kiosk has customers and will close soon. Joan takes the card back. ‘I brought my needle case,’ she says. ‘I want to decide whether this needs help now or only a way to get it home.’")
  "Help Joan test the pocket and choose the help she wants before the kiosk closes."
  {"mend-together" #("a-mend-held-together" "Joan makes the final stitch and asks Ava to let go. The card stays in the pocket when Joan turns the coat over. Ava returns to the hatch before the next customer reaches it, and Joan puts her own needle away.")
   "temporary-fold" #("a-fold-for-the-walk" "Joan tests the folded corner once more and puts the card inside. It holds for the short walk. She knows the fold is a temporary answer, and the full mend can wait for her table at home.")
   "later-help" #("a-time-after-closing" "Ava writes the agreed time on a separate card and hands it to Joan. Joan leaves with her coat and tools. At closing, Ava knows when to come, and Joan knows the decision has not been made for her.")}
  #((Beat "ask-joan" "ask-about-pocket" joan.id
     "‘I can sew it,’ Joan says, turning the coat so you can see the open corner. ‘I cannot hold both sides in line and thread the needle at the same time while standing here.’ Ava says she can hold the cloth. Joan smiles. ‘That may be useful. First I want to know whether the card can wait until I get home.’ Ava agrees to keep the card safe while Joan tests the empty pocket."
     "Joan can sew but needs the pocket edge held steady; she wants to test a temporary option too." :pattern "ask ?thing about the pocket")
    (Beat "ask-ava" "ask-about-time" ava.id
     (+ "Ava points to the public kiosk at " (get kiosk.fields "address") ". ‘I have a little time between customers, but I need the hatch and the path to it open. I close later this afternoon. I can hold the edge now if a customer can still reach me, or come by after I close.’ Joan says she does not want Ava to abandon the kiosk. Ava answers, ‘Then we'll test the space as carefully as the pocket.’")
     "Ava offers brief help between customers or a definite time after closing, while keeping the hatch open." :after #("ask-joan") :pattern "ask ?thing about time")
    (Beat "check-hatch" "check-hatch" token.id
     (+ "The " (token.attribute "hue" "spring-morning") " claim token is at Hatch Counter. It belongs to the kiosk and helps a customer collect an order. Ava leaves it on its shelf. You stand where a customer would collect a parcel while Joan holds the coat to one side. There is room only if the coat stays off the counter. Joan moves it to her lap. ‘My pocket can be mended without becoming somebody else's obstacle,’ she says.")
     "The claim token and hatch stay free; Joan can keep the coat in her lap." :after #("ask-ava") :reveal #(#(coat lane.id)) :pattern "check the hatch by ?thing")
    (Beat "check-overhang" "check-overhang" marker.id
     "The overhang marker is on its shelf. Ava points to a place just outside the route to the hatch, where Joan can sit and still see a customer approach. Joan tries the seat. Her coat fits on her knees, but a long piece of cloth would reach the walkway if it hung down. You fold the coat rather than spreading it out. Ava leaves the kiosk's marker in place, and Joan says the smaller working area feels manageable."
     "A seat at the side of the overhang gives Joan a place to work without covering the path." :after #("check-hatch") :reveal #(#(seat overhang.id)) :pattern "check the overhang by ?thing")
    (Beat "ask-tools" "ask-about-needle-case" joan.id
     (+ "Joan's needle case came from the shelf at her home. Its " (needle.attribute "hue" "spring-morning") " cover is closed in her bag. She opens it herself and shows Ava the needle she intends to use. Ava asks before lifting it, then puts it back when Joan says she wants to test the pocket first. ‘You can hold the edge later if I ask,’ Joan says. ‘The case stays with me.’ Ava agrees.")
     "Joan controls her own needle case and offers Ava a specific role if she asks." :after #("check-overhang") :reveal #(#(needle.id joan.id)) :pattern "ask ?thing about her needle case")
    (Beat "test-pocket" "test-the-pocket" joan.id
     "Joan slips the folded shopping card into the pocket and holds the torn edge together. The card stays in place when she lifts the coat. When she lets the edge fall open, one corner of the card begins to slide out. Ava catches the coat rather than the card so Joan can see what happened. ‘The rest of the pocket holds,’ Joan says. ‘It's this one opening that needs support.’ She removes the card before it can fall."
     "The card stays when the torn edge is supported and slips when the edge is open." :after #("ask-tools") :reveal #(#(card overhang.id)) :pattern "test the pocket with ?thing")
    (Beat "test-fold" "try-a-fold" joan.id
     "Joan folds the loose corner inward and presses it flat. You put the card back in only after she asks. She tilts the coat gently; the card stays, but the fold opens when she gives the cloth a harder shake. ‘That might do for a careful walk,’ she says, ‘if I secure it and keep the pocket light. It is not a finished mend.’ Ava agrees not to call the fold a repair."
     "A supported fold can hold the card for a careful walk but needs a later mend." :after #("test-pocket") :pattern "try a fold with ?thing")
    (Beat "test-stitch" "try-a-stitch" joan.id
     "Joan asks Ava to hold the two edges together while she makes one trial stitch through a spare cloth strip. Ava holds it too tightly at first. ‘A little slack, please,’ Joan says. Ava relaxes her grip and Joan can move the needle through without pulling the cloth out of place. They take the stitch out of the practice strip. Joan says the coat will need several careful stitches, not a single pull."
     "Ava learns to hold the edge with enough slack for Joan to make her own stitches." :after #("test-pocket") :reveal #(#(patch overhang.id) #(thread overhang.id)) :pattern "try a stitch with ?thing")
    (Beat "check-tin" "check-waiting-place" tin-marker.id
     "At Tin Box, a visitor can wait without blocking the hatch. Its location marker stays on its shelf. Ava asks you to stand there as if waiting to collect an order. From the overhang she can see you raise a hand. ‘If I am holding the cloth and someone arrives, I'll tell Joan before I let go,’ she says. Joan agrees to pause her needle and put it in the case before Ava moves. Neither person needs to rush the other."
     "Ava can see a waiting customer and agree a safe pause before releasing the cloth." :after #("test-pocket") :pattern "check the waiting place by ?thing")
    (Beat "check-holder" "ask-about-price-holder" ava.id
     (+ "The " (holder.attribute "hue" "spring-morning") " price holder hangs on the kiosk hook. Ava shows Joan that its card is for the prices customers need. Joan was looking for somewhere to put a note about a later visit, but agrees a separate card in her own pocket is better. Ava leaves the holder in place and offers to write a time only after Joan chooses one.")
     "The kiosk's price holder stays available; a later appointment belongs on Joan's own card." :after #("test-pocket") :pattern "ask ?thing about the price holder")
    (Beat "choose-help" "discuss-help" joan.id
     "You describe the options: Joan can stitch while Ava holds the edge between customers, secure the fold for a careful walk, or arrange a time after closing. Joan looks at Ava. ‘Which can you really do without leaving a customer waiting?’ Ava answers, ‘I can hold the edge now if we both pause when someone arrives. Or I can come after closing. Either is a real offer.’ Joan says she will decide after one more look at the pocket."
     "Joan can choose a shared mend now, a temporary fold, or an agreed visit after closing." :after #("test-pocket") :pattern "discuss help with ?thing")
    (Beat "mend-together" "mend-with-ava" joan.id
     "Joan asks Ava to hold the pocket edge with the slack they practiced. Joan makes three small stitches, pauses when a customer approaches, and puts the needle safely back in its case. Ava serves the customer and returns to hold the edge again. Joan finishes the seam and turns the coat over with the card inside. It stays put. She takes the needle case and coat with her; Ava returns to the hatch."
     "Joan completes the mend with Ava holding the edge and pausing for a customer." :after #("choose-help" "test-stitch" "check-tin") :group "pocket-plan" :reveal #(#(coat joan.id) #(needle.id joan.id) #(card coat)) :pattern "mend the pocket with ?thing")
    (Beat "temporary-fold" "secure-fold" joan.id
     "Joan folds the corner inward and uses a spare fastening from her own case to hold it for the short walk. She tests the card with a gentle tilt, then takes it out and puts it in a different pocket for the journey. ‘The fold keeps the edge from catching,’ she says. ‘I will sew it properly at home.’ Ava watches her stand and keeps the hatch clear. Joan takes the coat and her needle case; the kiosk's holder and token remain where they belong."
     "Joan secures a temporary fold, carries the card separately, and plans a full mend at home." :after #("choose-help" "test-fold") :group "pocket-plan" :reveal #(#(coat joan.id) #(needle.id joan.id) #(card joan.id)) :pattern "secure the fold with ?thing")
    (Beat "later-help" "arrange-a-visit" ava.id
     "Joan asks Ava to come after the kiosk closes. Ava checks her own time and agrees on an hour, rather than saying ‘sometime later.’ She writes it on a separate card for Joan, leaving the kiosk's price holder untouched. Joan puts the shopping card in another pocket and takes her coat and needle case home. She will make the stitches; Ava will hold the edge if Joan still wants her to. Both know either can say if the time needs to change."
     "Joan and Ava agree a specific visit after closing; Joan keeps her coat and tools." :after #("choose-help" "check-holder") :group "pocket-plan" :reveal #(#(coat joan.id) #(needle.id joan.id) #(card joan.id)) :pattern "arrange a visit with ?thing"))
  :rooms [lane.id home.id kiosk.id overhang.id hatch.id tin.id] :closed [home.id] :cast {joan.id lane.id ava.id hatch.id}
  :props {needle.id lane.id gloves.id None pencil.id None marker.id None token.id None tin-marker.id None holder.id None coat None patch None card None seat None thread None}
  :local {coat (Entity "item" "Joan's coat" #("coat") "One corner of its pocket is open.") patch (Entity "item" "the practice cloth" #("cloth") "A spare strip for trying how to hold a seam.") card (Entity "item" "the folded card" #("card") "Joan's shopping card can test the pocket.") seat (Entity "feature" "the side seat" #("seat") "A seat clear of the route to the hatch.") thread (Entity "item" "the practice thread" #("thread") "Thread for the practice strip.")}
  :fixtures [needle.id gloves.id pencil.id marker.id token.id tin-marker.id holder.id coat patch card thread]
  :aliases {joan.id #("joan") ava.id #("ava") needle.id #("needle case") marker.id #("overhang marker") token.id #("claim token") tin-marker.id #("tin marker") holder.id #("price holder")}
  :answers {"what is the pocket plan" plan-answer "who controls the needle case" permission-answer "what did the pocket test show" test-answer "where is joan's coat" (fn [w] (at-item w coat)) "where is the claim token" (fn [w] (at-item w token.id))}
  :village v))
(setv entry-room lane.id anchor-facts #("joan-fox" "joan-fox-needle-case" "joan-fox-gloves" "joan-fox-pencil" "ava-watt" "school-brae-kiosk" "school-brae-kiosk-overhang-location-marker" "school-brae-kiosk-hatch-counter-claim-token" "school-brae-kiosk-tin-box-location-marker" "school-brae-kiosk-kit-price-holder"))
(setv walkthroughs {"mend-together" #("Ask Joan Fox about the pocket." "Go to School Brae Kiosk." "Go to Hatch Counter." "Ask Ava Watt about time." "Check the hatch by Hatch Counter claim token." "Go to School Brae Kiosk." "Go to Overhang." "Check the overhang by Overhang location marker." "Go to School Brae Kiosk." "Go to Cress Lane." "Ask Joan Fox about her needle case." "Test the pocket with Joan Fox." "Discuss help with Joan Fox." "Try a stitch with Joan Fox." "Go to School Brae Kiosk." "Go to Tin Box." "Check the waiting place by Tin Box location marker." "Go to School Brae Kiosk." "Go to Cress Lane." "Mend the pocket with Joan Fox.")
 "temporary-fold" #("Ask Joan Fox about the pocket." "Go to School Brae Kiosk." "Go to Hatch Counter." "Ask Ava Watt about time." "Check the hatch by Hatch Counter claim token." "Go to School Brae Kiosk." "Go to Overhang." "Check the overhang by Overhang location marker." "Go to School Brae Kiosk." "Go to Cress Lane." "Ask Joan Fox about her needle case." "Test the pocket with Joan Fox." "Discuss help with Joan Fox." "Try a fold with Joan Fox." "Secure the fold with Joan Fox.")
 "later-help" #("Ask Joan Fox about the pocket." "Go to School Brae Kiosk." "Go to Hatch Counter." "Ask Ava Watt about time." "Check the hatch by Hatch Counter claim token." "Go to School Brae Kiosk." "Go to Overhang." "Check the overhang by Overhang location marker." "Go to School Brae Kiosk." "Go to Cress Lane." "Ask Joan Fox about her needle case." "Test the pocket with Joan Fox." "Discuss help with Joan Fox." "Go to School Brae Kiosk." "Go to Hatch Counter." "Ask Ava Watt about the price holder." "Arrange a visit with Ava Watt.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
