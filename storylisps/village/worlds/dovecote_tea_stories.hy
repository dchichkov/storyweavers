"The Chair in the Picture"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      tea (village.fact "dove-parish-hall-tea-nook") hall (village.one tea.id "building")
      marker (village.fact "dove-parish-hall-tea-nook-location-marker") nell (village.one hall.id "stewards")
      jo (village.fact "jo-reed") ivo (village.fact "ivo-daw") dove (village.one hall.id "street")
      spinney (village.fact "church-spinney") one "shared-story-card" two "two-ending-cards")
(assert (= "public" (get hall.fields "access") (get tea.fields "access")))
(assert (= hall.id (marker.one "owner")))
(assert (= (get (village.initial-placement marker.id) 0) tea.id))
(assert (hall.allowed? "manage" nell.id))
(assert (marker.allowed? "shift" nell.id))
(assert (in nell.id (jo.targets "parent")))
(assert (in spinney.id (dove.targets "joins")))
(defn story-answer [w]
  (cond (in "finish-one" w.story) "One shared story remains: a person leaves, returns for the cup, then a visitor sits." (in "finish-two" w.story) "Two possible endings remain: a returning person or an arriving visitor." (in "choose-one" w.story) "Jo and Ivo chose one shared sequence." (in "choose-two" w.story) "Jo and Ivo chose two separate possible endings." True "The children have not chosen how to leave the story."))
(defn picture-answer [w]
  (cond (in "ask-proof" w.story) "The picture shows a cup, table, chair and window; it does not prove who left or will arrive." (in "ask-ivo" w.story) "Ivo imagined someone leaving but could not prove it from the picture." True "The children have not discussed what the picture shows."))
(defn seat-answer [w]
  (cond (in "ask-seat" w.story) "Nell kept a chair and cup available while the group worked." True "The group has not checked the tea seat."))
(defn reader-answer [w]
  (cond (in "ask-reader" w.story) "A future reader may add another ending or leave the blank empty." True "The children have not discussed an ending from another reader."))

(setv story-type
 (connected-story "The Chair in the Picture" tea.id
 "At the Tea Nook in Dove Parish Hall, Jo and Ivo have a picture of a cup, an empty chair and a window. They imagine different stories about the empty chair. Nell can listen while keeping a place ready for tea. The children want a story for the next reader without claiming the picture gives only one answer."
 "Try a shared story, then choose one sequence or two separate endings."
 {"finish-one" #("finish-one" "One shared three-part story remains beside the picture.") "finish-two" #("finish-two" "Two possible endings remain for the next reader to compare.")}
 #(
  (Beat "ask-nell" "ask-nell" nell.id
   "Nell is setting out cups in the Tea Nook when Jo and Ivo bring her a picture. It shows a cup on a table and an empty chair beside a window. ‘We want to make a short story for the next reader,’ Jo says. Ivo thinks someone has just left the chair; Jo thinks someone is about to arrive. Nell manages the hall and asks them to keep a place free for anyone who wants tea while they work. She offers to listen to either story."
   "Jo and Ivo see different possible stories in one picture; Nell keeps the tea place open." :pattern "ask ?thing about the picture")
  (Beat "ask-ivo" "ask-ivo" ivo.id
   "Ivo points to the empty chair. ‘Someone finished their drink and went out,’ he says. ‘The cup is still there because they will come back for it.’ Jo asks if he can prove that from the picture. Ivo looks again. ‘No. I can make it happen in my story, but the picture doesn't show a person leaving.’ He wants the next reader to know that his ending is a choice, not a hidden answer on the page."
   "Ivo imagines someone leaving but knows the picture does not prove it." :pattern "ask ?thing about the empty chair" :after #("ask-nell"))
  (Beat "ask-jo" "ask-jo" jo.id
   "Jo points to the same chair. ‘I thought a visitor was coming, and the cup was waiting for them,’ they say. Ivo says that also fits. Jo offers two ways forward: agree on one story with both a leaving person and an arriving visitor, or write two short endings so the next reader can choose. Ivo asks to test whether one story can hold both ideas before deciding."
   "Jo offers one shared story or two separate possible endings." :pattern "ask ?thing about the visitor" :after #("ask-ivo"))
  (Beat "test-story" "test-story" nell.id
   "Nell listens as Ivo says a person left the chair. Jo adds that a visitor is coming to use it. ‘Does the person who left come back for the cup?’ Nell asks. Ivo says yes; Jo says the visitor can wait until the cup is collected. That order makes both ideas fit, but it adds a wait that neither person had imagined at first. They can keep that shared story or leave their original endings separate."
   "The group made one possible shared order, at the cost of adding a wait." :pattern "test the shared story with ?thing" :after #("ask-jo"))
  (Beat "ask-first" "ask-first" jo.id
   "Jo asks you to name the first thing you noticed in the picture. You say the cup; Ivo says the empty chair. Nell says both are there even though the first thing each person noticed was different. Jo writes CUP and CHAIR on the practice paper, leaving a space between them. ‘That space is where we start making a story,’ they say. The group has not yet decided whether to put its ideas together or leave two endings."
   "Jo noted that people can notice different parts of the same picture first." :pattern "ask ?thing what people notice first" :after #("test-story"))
  (Beat "ask-space" "ask-space" nell.id
   "Nell asks Jo to leave enough room between the picture and the cup for a visitor to take a seat. Jo slides the cards closer to Ivo, who can still read both. You try reaching the chair without moving either the tea or the picture. There is space. Nell says a story can stay available to readers without taking away the place where another person came to drink tea. The place marker stays on its shelf."
   "Nell checked that a visitor can reach the chair while the cards are on the table." :pattern "ask ?thing to check the table space" :after #("test-story"))
  (Beat "choose-one" "choose-one" ivo.id
   "Ivo chooses one shared story. Jo agrees to add the returning person before the visitor sits down. They write three lines: a person leaves, returns for the cup, and a visitor takes the chair. The early choice gives the next reader one sequence to follow; the two original ideas will no longer be offered as separate endings on this card."
   "Ivo and Jo chose one shared sequence with a return before the visitor sits." :pattern "choose one shared story with ?thing" :after #("test-story") :group "story" :reveal #(#(one tea.id)))
  (Beat "choose-two" "choose-two" ivo.id
   "Ivo chooses two separate endings. Jo agrees to write their arriving visitor on one card while Ivo writes the returning person on another. Both cards begin with the same picture, but neither will be labeled as the only answer. The early choice preserves both original ideas; the next reader will have two endings to compare instead of one shared sequence."
   "Ivo and Jo chose two separate possible endings for the picture." :pattern "choose two endings with ?thing" :after #("test-story") :group "story" :reveal #(#(two tea.id)))
  (Beat "try-one" "try-one" jo.id
   "Jo reads the three lines while Ivo points to the chair. At the first line the chair is empty. At the second, the person takes the cup. At the third, the visitor sits. Nell asks where the visitor waited; Jo adds ‘by the window’ to the second line. Ivo likes the new detail but says it belongs to the story they made, not to the picture itself. Jo leaves a space between the drawing and the words."
   "Jo and Ivo checked the order of the shared story and added a waiting place." :pattern "read the shared story with ?thing" :after #("choose-one"))
  (Beat "try-two" "try-two" jo.id
   "Jo reads the arriving-visitor card. Ivo reads the returning-person card. Nell points to the picture and asks which one it proves. ‘Neither,’ Jo says. ‘Both are stories we can make from it.’ Ivo puts the cards side by side without covering the picture. Nell can choose one to read first and then read the other. Neither child has to give up their own idea to let the other be seen."
   "Jo and Ivo read two possible endings without calling either the hidden answer." :pattern "read the two endings with ?thing" :after #("choose-two"))
  (Beat "finish-one" "finish-one" nell.id
   "Nell puts the shared story beside the picture where the next reader can see it. The card has one agreed order: leave, return for the cup, then sit. Jo and Ivo have made room for both ideas in a single sequence, and the visitor waits by the window. A reader who wants to know the children's first separate guesses can ask them; those guesses are not written as two cards today."
   "One shared story remains beside the picture, with a clear order for the three events." :pattern "leave the shared story with ?thing" :after #("try-one") :group "ending")
  (Beat "finish-two" "finish-two" nell.id
   "Nell puts both ending cards beside the picture where the next reader can compare them. One person may have left and may return for the cup; a visitor may be on the way. Jo and Ivo have kept the two ideas separate rather than deciding on one order. The reader can choose which to read first or make another ending. Nell keeps the cups and the open seat available for tea."
   "Two possible ending cards remain beside the picture without a single fixed order." :pattern "leave the two endings with ?thing" :after #("try-two") :group "ending")
  (Beat "ask-cup" "ask-cup" ivo.id
   "You ask whether the cup is empty. Ivo leans close to the picture, then says he cannot tell. Jo asks if the person could have left it full. ‘They could, but that would be another choice,’ Ivo says. He takes a pencil away from the picture instead of filling the cup in. Nell says a blank detail can give a reader room to make a story without becoming a fact everyone must accept."
   "Ivo could not tell whether the drawn cup was empty and left that detail open." :pattern "ask ?thing about the cup" :after #("ask-ivo"))
  (Beat "ask-proof" "ask-proof" jo.id
   "You ask Jo what the picture does show. They name a cup, table, chair and window, then stop. Ivo points to a line that might be a curtain. Jo says it might also be the edge of the window. They agree not to call it a curtain in the common description unless the person who drew it says so. Each child can use a curtain in their own story, but the drawing itself has not settled the question."
   "Jo separated visible objects from a line that might have more than one meaning." :pattern "ask ?thing what the picture shows" :after #("ask-jo"))
  (Beat "ask-marker" "ask-marker" nell.id
   "You ask if the Tea Nook place marker can hold the picture open. Nell says the marker belongs to the hall and should remain on its shelf so people can find the nook. She puts a clean cup on a separate piece of paper beside the drawing instead, then moves the picture so it will not get wet. Jo holds the page by its own edge. The group keeps the hall fixture separate from the story game."
   "Nell kept the Tea Nook marker on its shelf and the picture away from the cup." :pattern "ask ?thing about the place marker" :after #("ask-nell"))
  (Beat "ask-wait" "ask-wait" ivo.id
   "You ask Ivo whether he likes the wait added to the shared story. ‘I didn't think of it, but the visitor can choose to wait,’ he says. Jo asks if the visitor must wait silently. Ivo says no; that detail is still open. They try a line in which the visitor looks out of the window. Nell says that is a story detail, not something the empty chair itself told them. Both children agree."
   "Ivo accepted a waiting visitor as one story choice, not a fact in the picture." :pattern "ask ?thing about the wait" :after #("test-story"))
  (Beat "ask-cards" "ask-cards" jo.id
   "Jo puts two blank cards side by side and asks whether one should be called RIGHT. Ivo says that would turn his imagined return into a wrong answer. Jo writes FIRST STORY and SECOND STORY on the practice cards instead. Nell asks which should be read first. Jo says a reader may choose either. They leave both cards blank until the group decides whether to use two endings at all."
   "Jo practiced naming two stories without calling either one right." :pattern "ask ?thing about the two cards" :after #("test-story"))
  (Beat "ask-seat" "ask-seat" nell.id
   "Nell asks you to sit where a tea visitor might sit. The drawing and the cards are on the near corner; the chair and cup remain reachable. Jo moves a pencil away from the cup so it will not roll into a visitor's place. Ivo can still point to the picture without leaning across the empty chair. Nell says the group can pause if someone needs the table. The story game is using the nook, not closing it to other visitors."
   "Nell kept a chair and cup available while the story group worked." :pattern "ask ?thing about the open seat" :after #("test-story"))
  (Beat "ask-reader" "ask-reader" ivo.id
   "You ask what the next reader can do if they imagine a third ending. ‘Tell us,’ Ivo says. Jo suggests leaving a blank line on the back of whichever card they make. Nell asks whether the new reader must write a name. Both children say no. The reader may add an idea or leave the line empty. This applies whether there is one shared story or two separate endings on the table."
   "Ivo and Jo will leave room for an ending from another reader." :pattern "ask ?thing about another ending" :after #("test-story"))
  (Beat "ask-order" "ask-order" jo.id
   "Jo puts three small paper squares in a row for the shared version: leave, return, sit. You move the last square ahead of the return. Ivo notices that the visitor would then need to use the chair while the cup was still waiting. ‘That could be another story, but it isn't the one we just agreed to try,’ he says. You put the squares back. The practice checks the order without saying that all stories must have that order."
   "Jo and Ivo checked the order of the shared version with three paper squares." :pattern "ask ?thing about the order" :after #("test-story")))
 :rooms [tea.id hall.id dove.id spinney.id]
 :cast {nell.id tea.id jo.id tea.id ivo.id tea.id}
 :props {marker.id None one None two None}
 :local {one (Entity "feature" "the shared story card" #("shared card") "One agreed sequence beside the picture.") two (Entity "feature" "the two ending cards" #("ending cards") "Two possible endings beside the picture.")}
 :fixtures [marker.id one two]
 :aliases {nell.id #("nell") jo.id #("jo") ivo.id #("ivo")}
 :answers {"story" story-answer "picture" picture-answer "seat" seat-answer "reader" reader-answer}
 :village village))
(setv entry-room tea.id anchor-facts #("dove-parish-hall-tea-nook" "dove-parish-hall" "dove-parish-hall-tea-nook-location-marker" "nell-reed" "jo-reed" "ivo-daw" "dove-street")
 walkthroughs {"finish-one" #("ask nell about the picture" "ask ivo about the empty chair" "ask jo about the visitor" "test the shared story with nell" "choose one shared story with ivo" "read the shared story with jo" "leave the shared story with nell") "finish-two" #("ask nell about the picture" "ask ivo about the empty chair" "ask jo about the visitor" "test the shared story with nell" "choose two endings with ivo" "read the two endings with jo" "leave the two endings with nell")})
(setv optional-walkthroughs {"finish-two" #("ask nell about the picture" "ask nell about the place marker" "ask ivo about the empty chair" "ask ivo about the cup" "ask jo about the visitor" "ask jo what the picture shows" "test the shared story with nell" "ask ivo about the wait" "ask jo about the two cards" "ask nell about the open seat" "ask ivo about another ending" "ask jo about the order" "ask jo what people notice first" "ask nell to check the table space" "choose two endings with ivo" "read the two endings with jo" "leave the two endings with nell")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
