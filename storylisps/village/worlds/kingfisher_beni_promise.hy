"Beni and Fia repair a promise around a real work deadline."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) beni (v.fact "beni-saab") fia (v.fact "fia-saab") rami (v.fact "rami-saab")
 ruler (v.fact "beni-saab-pocket-ruler") home (v.one beni.id "home") way (v.one home.id "street")
 workshop (v.fact "leat-boat-workshop") jetty (v.fact "leat-boat-workshop-short-jetty") jetty-marker (v.fact "leat-boat-workshop-short-jetty-location-marker")
 ropes (v.fact "leat-boat-workshop-rope-shelf") slip (v.fact "leat-boat-workshop-rope-shelf-stock-slip")
 keel (v.fact "leat-boat-workshop-keel-bay") marker (v.fact "leat-boat-workshop-keel-bay-location-marker")
 oars (v.fact "leat-boat-workshop-oar-stand") oar-marker (v.fact "leat-boat-workshop-oar-stand-location-marker")
 key (v.fact "leat-boat-workshop-kit-bench-key")
 drawing "beni-promise-drawing" strip "beni-promise-strip" board "beni-promise-board" seat "beni-promise-seat" note "beni-promise-note")
(assert (in fia.id (beni.targets "child"))) (assert (in rami.id (beni.targets "child")))
(assert (= (ruler.one "owner") beni.id)) (assert (not (ruler.allowed? "take" fia.id)))
(assert (= (v.initial-placement ruler.id) #(home.id "hook")))
(assert (= (get workshop.fields "access") "staff")) (assert (workshop.allowed? "manage" beni.id))
(assert (= (workshop.one "street") way.id)) (assert (= (get jetty.fields "access") "public"))
(for [item [jetty-marker slip marker oar-marker key]] (assert (= (item.one "owner") workshop.id))
 (assert (item.allowed? "shift" beni.id)) (assert (not (item.allowed? "take" fia.id))))

(defn promise-answer [w]
 (cond (in "talk-today" w.story) "Beni gives Fia a short, uninterrupted look at her drawing today and names the work he will finish afterward."
       (in "make-time" w.story) "Beni finishes the work that must be finished first first and meets Fia at the jetty at their agreed time."
       (in "ask-rami" w.story) "Fia shares the drawing with Rami first; Beni agrees to see it with both children after the work."
       True "Beni and Fia have not yet agreed how to repair the missed promise."))
(defn first-answer [w]
 (cond (in "choose-listen" w.story) "Beni chose to hear what mattered to Fia before checking his work time."
       (in "choose-time" w.story) "Beni chose to check the work time before asking Fia what she wanted to share."
       True "Beni has not chosen what to do first."))
(defn work-answer [w]
 (if (in "check-deadline" w.story) "The work must be left in a safe place before Beni can step away; he can either finish that step first or make a shorter pause now." "Beni has not checked the point at which his work can safely pause."))
(setv story-type
 (connected-story "Beni Keeps the Next Promise" way.id
  (+ "Beni promised Fia he would look at her drawing after breakfast. He began work at " (get workshop.fields "address") " and did not notice the time. Fia has brought the drawing to the public jetty, but she holds it folded against her side. ‘You said after breakfast,’ she says. Beni starts to explain the work, then stops. ‘I did say that. I want to make a promise I can keep now.’ The workshop is for staff, and some work cannot be left halfway.")
  "Help Beni understand what Fia wanted, check when his work can pause, and agree a next promise."
  {"talk-today" #("a-short-look-kept" "Beni sits beside Fia and looks at the whole drawing before speaking. He names the part she wanted him to notice. When the short time ends, he tells her he is returning to work and says when he will see her again.")
   "make-time" #("a-time-after-the-work" "Beni finishes the safe stopping step and arrives at the jetty at the time he named. Fia opens the drawing without checking the door again. This time the promise has a place as well as a time.")
   "ask-rami" #("a-drawing-shared-twice" "Rami asks Fia about the smallest mark, and she tells him the story behind it. Beni joins them after the work and listens to both. Fia had company while waiting without losing the chance to show her father.")}
  #((Beat "ask-beni" "ask-about-the-promise" beni.id
     "‘I should have said I was still working instead of letting the time pass,’ Beni says. Fia looks at the folded drawing. ‘I waited at the table. I didn't know if you forgot or if I was supposed to bring it here.’ Beni says he is sorry and asks what would help now. Fia wants him to look without measuring it or telling her how to change it. He agrees to ask before offering advice."
     "Beni acknowledges the missed time; Fia wants attention to her drawing, not a repair lesson." :pattern "ask ?thing about the promise")
    (Beat "ask-access" "ask-about-the-workshop" beni.id
     (str "Beni manages the staff workshop, and he will keep the visitor outside. The public Short Jetty has a location marker on its shelf. He may shift it but Fia cannot take it; he leaves it where visitors expect it. ‘I can speak here without opening the workroom,’ he says. Fia asks whether they are talking now or after he checks the work. Beni lets her choose what they should settle first.")
     "Beni offers the public jetty while keeping the staff workshop and its marker protected." :after #("ask-beni") :pattern "ask ?thing about the workshop")
    (Beat "choose-listen" "hear-fia-first" fia.id
     "Fia asks Beni to hear why she brought the drawing before he checks the time. She points to a small blue line. ‘It's the bit I made for you. I wanted you to find it.’ Beni does not unfold the rest yet. He repeats what she wants him to look for and says he will check the work next. The work-first route is set aside for this first conversation."
     "Beni first hears that Fia wants him to notice a small blue line." :after #("ask-access") :group "first-choice" :pattern "hear fia first with ?thing")
    (Beat "choose-time" "check-work-first" beni.id
     "Fia asks Beni to find out when the work can pause before she explains the drawing. ‘I don't want you looking at me and thinking about the job,’ she says. Beni agrees and tells her he will return to the jetty with an honest time, not call an answer through the staff door. The listen-first route is set aside for this first conversation."
     "Beni first checks his work because Fia wants his attention when they look." :after #("ask-access") :group "first-choice" :pattern "check the work first with ?thing")
    (Beat "hear-detail" "ask-about-the-blue-line" fia.id
     "Fia opens only one corner of the drawing. The blue line shows a path to a small window. ‘I wanted you to find where it begins,’ she says. Beni looks without touching. ‘May I ask about the bend?’ Fia nods. She says it is where someone stops to listen before going inside. Beni says he remembers that part and folds the corner back only when Fia hands it to him. She takes the drawing again."
     "Fia shares the blue path and asks Beni to look for where it begins." :after #("choose-listen") :reveal #(#(drawing way.id)) :pattern "ask ?thing about the blue line")
    (Beat "check-deadline" "check-the-stopping-point" beni.id
     "Beni goes into the staff workshop while Fia and the visitor wait outside. He checks the work in Keel Bay and returns. One part must be set safely down before he can leave for a longer talk; he can make a short pause now if he puts his tool away first. ‘I can finish that step and meet you at a time, or take a short look now and return to finish it,’ he tells Fia. He does not promise to do both at once."
     "Beni identifies a safe stopping step and can offer a short pause or a later meeting." :after #("ask-access") :pattern "check the stopping point with ?thing")
    (Beat "hear-after-check" "ask-what-fia-wants" fia.id
     "After Beni reports the stopping point, Fia opens one corner of her drawing. ‘I made this blue line for you. I wanted you to find where it starts.’ Beni asks whether she wants a question or a suggestion. ‘A question,’ she says. He asks about the bend and waits while she describes someone stopping there to listen. Beni says he can remember that detail even if they choose to look at the whole picture later."
     "After the work check, Fia explains that she wants Beni to notice the blue path and ask a question." :after #("choose-time" "check-deadline") :reveal #(#(drawing way.id)) :pattern "ask what fia wants with ?thing")
    (Beat "check-jetty" "check-jetty-place" jetty-marker.id
     (+ "The " (jetty-marker.attribute "hue" "spring-morning") " marker stays on its shelf at the public Short Jetty. Fia can sit on the side without covering the path. Beni walks past with an empty board to check the space and leaves the workshop door clear. Fia holds the drawing on her knees rather than putting it near the edge. They agree the jetty is a named place where they can find each other after the work.")
     "The public jetty offers a side place to meet while the route stays clear." :after #("ask-access") :reveal #(#(seat jetty.id)) :pattern "check the jetty place by ?thing")
    (Beat "check-ruler" "ask-about-ruler" beni.id
     (+ "Beni's " (ruler.attribute "hue" "spring-morning") " pocket ruler belongs to him and came from its hook at home. Fia asks him to leave it in his bag when he looks at her drawing. ‘I don't need you to measure the blue line,’ she says. Beni agrees. The ruler is useful for his work, but this conversation is about noticing what she chose to draw. He will not lend or use it without a reason she accepts.")
     "Beni keeps his own ruler in his bag and agrees not to measure Fia's drawing." :after #("ask-access") :pattern "ask ?thing about the ruler")
    (Beat "check-rope" "ask-about-rope-shelf" beni.id
     (+ "Beni checks the staff rope shelf and its stock slip inside; the slip lists " (str (get slip.fields "count")) " items and stays on the shelf. He tells Fia the work needs the shelf clear before he can put a length away safely. Fia asks whether the count itself is the deadline. ‘No,’ he says. ‘The important part is finishing the safe stopping step, not making you wait for me to count everything again.’")
     "Beni checks the staff rope shelf and distinguishes the safe stopping step from a full count he does not need." :after #("check-deadline") :pattern "ask ?thing about the rope shelf")
    (Beat "check-keel" "ask-about-keel-bay" beni.id
     (+ "The " (marker.attribute "hue" "spring-morning") " Keel Bay marker belongs to the workshop and remains on its staff shelf. Beni explains that he must leave the work stable there before stepping away for a longer time. Fia asks whether she can come in to remind him. He says he will come to the public jetty himself; the workroom and its marker do not become a family waiting place.")
     "Beni keeps Keel Bay and its marker for staff work and promises to return to the public jetty." :after #("check-deadline") :pattern "ask ?thing about keel bay")
    (Beat "ask-rami-help" "ask-about-ramis-turn" rami.id
     "Rami says he would like to see Fia's drawing if she wants to show him. Fia asks him to look for the blue line without telling her what to change. Rami agrees and promises not to open the folded picture until she says yes. Beni says he can join them after the work, but only if Fia wants that arrangement. Rami's company is an offer, not a way to replace the time Beni promised."
     "Rami offers to look with Fia under her terms while Beni finishes work." :after #("ask-access") :pattern "ask ?thing about a turn with fia")
    (Beat "practice-short-look" "practice-listening" beni.id
     "Fia points to a corner of the drawing and asks Beni what he notices. ‘A blue line bends beside the window,’ he says. He starts to suggest a ruler, catches himself, and asks a question instead: ‘Who stops at the bend?’ Fia answers. Beni tells her when he has to go back to the safe stopping step, rather than looking over her shoulder at the workshop. She says a short look could work if he really keeps that time for her."
     "Beni practices noticing and asking without measuring or taking over the drawing." :after #("check-deadline" "check-jetty") :pattern "practice listening with ?thing")
    (Beat "agree-time" "agree-on-a-time" fia.id
     "Beni names a time after the safe stopping step and a place beside the jetty marker. Fia asks what happens if the work takes longer. ‘I'll come tell you before that time, not leave you waiting without a word,’ he says. She repeats the place and time. They make a separate note together, not on the workshop's stock slip. The plan gives Beni uninterrupted work first and Fia an answer she can rely on."
     "Beni and Fia agree a time and place, including what Beni will do if the work runs long." :after #("check-deadline" "check-jetty") :reveal #(#(note way.id)) :pattern "agree on a time with ?thing")
    (Beat "discuss-promise" "discuss-the-next-promise" fia.id
     "Fia goes over the offers: a short uninterrupted look now, a named time after Beni's stopping step, or time with Rami first and Beni joining later. Beni says the last option does not take away his part. Fia asks him not to promise a long look now if he has to think about the work. He answers honestly that he can make a short pause, or a longer one after the safe step. She chooses the arrangement she wants."
     "Fia chooses between a short look, an agreed later time, and sharing first with Rami." :after #("check-deadline" "check-jetty") :pattern "discuss the next promise with ?thing")
    (Beat "talk-today" "give-a-short-look" beni.id
     "Beni puts his work tool safely away and sits beside Fia at the public jetty for the short time they agreed. He asks where the blue line begins and waits while she shows him. He does not take out his ruler or suggest a change. At the end he tells her he must return to finish the safe step and says when he can see her next. Fia folds the drawing herself and keeps it."
     "Beni gives Fia a short uninterrupted look now and names when he must return to work." :after #("discuss-promise" "practice-short-look") :group "promise-result" :reveal #(#(beni.id jetty.id) #(fia.id jetty.id) #(drawing fia.id)) :pattern "give a short look with ?thing")
    (Beat "make-time" "meet-after-the-work" fia.id
     "Beni finishes the safe stopping step, puts his workshop tool away, and comes to the jetty at the agreed time. Fia opens the drawing and points to the blue path. He follows it with his eyes to the little window and asks her who waits at the bend. The staff markers, key, and stock slip remain inside. Fia keeps the drawing; the separate time note can come down because the meeting has happened."
     "Beni meets Fia at the agreed jetty time after finishing the safe stopping step." :after #("discuss-promise" "agree-time") :group "promise-result" :reveal #(#(beni.id jetty.id) #(fia.id jetty.id) #(drawing fia.id)) :pattern "meet after the work with ?thing")
    (Beat "ask-rami" "share-first-with-rami" fia.id
     "Fia tells Rami he may open the drawing and asks him to look for the blue line. He asks about the smallest mark and waits while she tells him what it means. Beni finishes the safe stopping step and joins them at the jetty afterward. He asks Fia whether he may see the whole picture; she says yes. Rami's earlier turn did not replace Beni's promise, and Fia keeps the drawing when they finish."
     "Fia shares first with Rami, then Beni joins after the work; Fia retains the drawing." :after #("discuss-promise" "ask-rami-help" "agree-time") :group "promise-result" :reveal #(#(beni.id jetty.id) #(fia.id jetty.id) #(rami.id jetty.id) #(drawing fia.id)) :pattern "share first with rami and ?thing"))
  :rooms [way.id home.id workshop.id jetty.id ropes.id keel.id oars.id] :closed [home.id workshop.id ropes.id keel.id oars.id]
  :cast {beni.id way.id fia.id way.id rami.id way.id}
  :props {ruler.id None jetty-marker.id None slip.id None marker.id None oar-marker.id None key.id None drawing None strip None board None seat None note None}
  :local {drawing (Entity "item" "Fia's drawing" #("drawing") "A blue path bends beside a small window.") strip (Entity "item" "the promise strip" #("strip") "A separate strip can hold the agreed place and time.") board (Entity "feature" "the clear side board" #("board") "A separate board can test space beside the public jetty.") seat (Entity "feature" "the jetty side seat" #("seat") "A place to look together without blocking the route.") note (Entity "item" "the meeting note" #("note") "The note records an agreed time and place, including a change plan.")}
  :fixtures [ruler.id jetty-marker.id slip.id marker.id oar-marker.id key.id drawing strip note]
  :aliases {beni.id #("beni") fia.id #("fia") rami.id #("rami") ruler.id #("ruler") jetty-marker.id #("jetty marker") slip.id #("rope slip") marker.id #("keel marker") oar-marker.id #("oar marker") key.id #("bench key")}
  :answers {"what is the next promise" promise-answer "what did beni do first" first-answer "when can the work pause" work-answer "where is fia's drawing" (fn [w] (at-item w drawing)) "where is the workshop key" (fn [w] (at-item w key.id))}
  :village v))
(defclass PromiseStory [story-type]
 (defn heard-fia? [self] (or (in "hear-detail" self.story) (in "hear-after-check" self.story)))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
   (when (and (= beat.id "check-deadline") (not (or (in "choose-time" self.story) (in "hear-detail" self.story))))
    "Choose what to do first, and hear Fia if she chose to speak first.")
   (when (and (= beat.id "discuss-promise") (not (self.heard-fia?))) "Hear what Fia wants before deciding.")))
 (defn toward-beat [self id]
  (cond
   (and (= id "check-deadline") (not (or (in "choose-time" self.story) (in "hear-detail" self.story)))) (self.toward-beat "hear-detail")
   (and (= id "discuss-promise") (not (self.heard-fia?))) (self.toward-beat (if (in "choose-time" self.story) "hear-after-check" "hear-detail"))
   True (.toward-beat (super) id))))
(setv story-type PromiseStory)
(setv entry-room way.id anchor-facts #("beni-saab" "fia-saab" "rami-saab" "beni-saab-pocket-ruler" "leat-boat-workshop" "leat-boat-workshop-short-jetty-location-marker" "leat-boat-workshop-rope-shelf-stock-slip" "leat-boat-workshop-keel-bay-location-marker" "leat-boat-workshop-oar-stand-location-marker" "leat-boat-workshop-kit-bench-key"))
(setv walkthroughs {"talk-today" #("Ask Beni Saab about the promise." "Ask Beni Saab about the workshop." "Hear fia first with Fia Saab." "Ask Fia Saab about the blue line." "Check the stopping point with Beni Saab." "Go to Short Jetty." "Check the jetty place by Short Jetty location marker." "Go to Kingfisher Way." "Discuss the next promise with Fia Saab." "Practice listening with Beni Saab." "Give a short look with Beni Saab.")
 "make-time" #("Ask Beni Saab about the promise." "Ask Beni Saab about the workshop." "Hear fia first with Fia Saab." "Ask Fia Saab about the blue line." "Check the stopping point with Beni Saab." "Go to Short Jetty." "Check the jetty place by Short Jetty location marker." "Go to Kingfisher Way." "Discuss the next promise with Fia Saab." "Agree on a time with Fia Saab." "Meet after the work with Fia Saab.")
 "ask-rami" #("Ask Beni Saab about the promise." "Ask Beni Saab about the workshop." "Hear fia first with Fia Saab." "Ask Fia Saab about the blue line." "Check the stopping point with Beni Saab." "Go to Short Jetty." "Check the jetty place by Short Jetty location marker." "Go to Kingfisher Way." "Discuss the next promise with Fia Saab." "Ask Rami Saab about a turn with fia." "Agree on a time with Fia Saab." "Share first with rami and Fia Saab.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
