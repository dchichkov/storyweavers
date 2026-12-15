"Interactive worlds that use the Storylisps rule learner."

(import copy re)
(import collections [deque namedtuple])
(import functools [cache])
(import ..blocks [Session normalize])
(import ..language [Ambiguous])
(import ..rules [RuleError read-rule])

(setv Entity (namedtuple "Entity" ["kind" "name" "aliases" "detail"])
      Beat (namedtuple "Beat" ["id" "verb" "item" "reply" "reason" "after" "carry" "reveal" "group" "pattern"]
        :defaults #(#() #() #() None None))
      Episode (namedtuple "Episode" ["title" "start" "opening" "goal" "outcomes"])
      Gateway (namedtuple "Gateway" ["room" "world" "arrival" "name" "aliases"])
      Event (namedtuple "Event" ["verb" "item" "target" "room" "reply" "gained"] :defaults #(#()))
      common-actions {"go" 1 "take" 1 "drop" 1 "look-at" 1 "move" 2 "mark" 2 "unmark" 2 "require-at" 2}
      common-tests {"at" 2 "marked" 2 "carried" 1}
      common-rules #("(rule (go to ?place) (go ?place))"
                    "(rule (go back to ?place) (go ?place))"
                    "(rule (take ?item) (take ?item))"
                    "(rule (pick up ?item) (take ?item))"
                    "(rule (drop ?item) (drop ?item))"
                    "(rule (put down ?item) (drop ?item))"
                    "(rule (examine ?item) (look-at ?item))"
                    "(rule (look at ?item) (look-at ?item))"))

(defn noun [phrase]
  (re.sub "^(the|a|an|my|this) " "" phrase))

(defn normalize-adventure [line]
  (normalize (.replace line "," " ")))

(defn item-names [id entry]
  (+ #(id (noun (normalize-adventure entry.name))) (tuple (map normalize-adventure entry.aliases))))

(defn beat-pattern [beat] (or beat.pattern (+ beat.verb " ?thing")))

(defn beat-rules [beats]
  (tuple (dict.fromkeys (gfor beat beats
    (+ "(rule (" (beat-pattern beat) ") (" beat.verb " ?thing))")))))

(defclass Adventure []
  (setv beats #() episodes {} gateways {} linked-outcomes {} linked-epilogues #{} import-views {} offstage {}
        world-aliases #())

  (defn __init__ [self start positions]
    (setv self.location start
          self.positions (.copy positions)
          self.marks {}
          self.messages []
          self.story {}
          self.history #()
          self.visited #{start}
          self.premise "classic"
          self.episode None
          self.resolution None
          self.linked False
          self.imports {}
          self.departure None
          self.crossing None
          self.ending None))

  (defn enable-links [self]
    (setv reserved (lfor view (.values self.import-views) view.id))
    (when (or (!= (len reserved) (len (set reserved)))
              (any (gfor id reserved (or (in id self.entities) (in id self.gateways)))))
      (raise (ValueError (+ "Duplicate imported item identifier in " self.title "."))))
    (setv self.linked True
          self.entities (| self.entities (dfor [id gate] (.items self.gateways)
            id (Entity "gateway" gate.name gate.aliases "An exit into another part of the story.")))))

  (defn start-episode [self premise]
    (when (!= premise "classic")
      (setv self.premise premise
            self.episode (get self.episodes premise)
            self.location self.episode.start
            self.visited #{self.location})
      (when (and self.linked (in premise self.linked-outcomes))
        (setv self.episode (self.episode._replace
          :outcomes (| self.episode.outcomes (get self.linked-outcomes premise)))))))

  (defn fork [self]
    (setv trial (copy.copy self)
          trial.positions (.copy self.positions)
          trial.marks (.copy self.marks)
          trial.story (.copy self.story)
          trial.visited (.copy self.visited)
          trial.messages [])
    (when self.linked
      (setv trial.entities (.copy self.entities) trial.imports (.copy self.imports)))
    trial)

  (defn name [self id] (. (get self.entities id) name))
  (defn kind [self id] (. (get self.entities id) kind))
  (defn named-items [self wanted]
    (lfor [id entry] (.items self.entities) :if (in wanted (item-names id entry)) id))
  (defn carried? [self id] (= (.get self.positions id) "pack"))
  (defn cargo [self]
    (lfor item self.positions :if (and (self.carried? item) (= (self.kind item) "item")) item))
  (defn worn? [self item]
    (setv imported (.get self.imports item))
    (and imported imported.worn))
  (defn here? [self id] (or (= id self.location) (= (.get self.positions id) self.location)))
  (defn accessible? [self id] (or (self.here? id) (self.carried? id)))
  (defn tell [self message] (.append self.messages message))
  (defn note [self id reason] (setv (get self.story id) reason))

  (defn command [self verb item] (+ (.capitalize verb) " " (self.name item) "."))
  (defn beat-command [self beat]
    (+ (.replace (.capitalize (beat-pattern beat)) "?thing" (self.name beat.item)) "."))
  (defn did? [self verb item]
    (any (gfor event self.history (and (= event.verb verb) (= event.item item)))))

  (defn beat-blocker [self beat]
    (cond
      (in beat.id self.story) "You've already done that."
      (and beat.group (any (gfor other self.beats
        (and (= other.group beat.group) (in other.id self.story)))))
        "You already made your choice here."
      (not (all (gfor earlier beat.after (in earlier self.story))))
        "There's something to discover or put right first."
      True (next (gfor item beat.carry :if (not (self.carried? item))
                    (+ "Bring "
                       (if (in item self.entities) (self.name item)
                         (next (gfor view (.values self.import-views) :if (= item view.id) view.entity.name) "the missing item"))
                       " first.")) None)))

  (defn play-beat [self beat]
    (self.require-access beat.item)
    (setv blocker (self.beat-blocker beat))
    (when blocker (raise (RuleError blocker)))
    (self.note beat.id beat.reason)
    (for [[item place] beat.reveal]
      (setv (get self.positions item) (if (= place "here") self.location place)))
    (self.tell beat.reply)
    (when (and self.episode (in beat.id self.episode.outcomes))
      (setv [self.ending closing] (get self.episode.outcomes beat.id)
            self.resolution beat.id)
      (self.tell closing)))

  (defn toward-beat [self id]
    (setv beat (next (gfor beat self.beats :if (= beat.id id) beat))
          prerequisite (next (gfor previous beat.after :if (not (in previous self.story)) previous) None)
          equipment (next (gfor item beat.carry :if (not (self.carried? item)) item) None))
    (cond
      (and equipment (self.here? equipment)) (self.retrieve equipment)
      prerequisite (self.toward-beat prerequisite)
      equipment (self.retrieve equipment)
      (self.accessible? beat.item) (self.beat-command beat)
      True (self.go-toward (self.target-room beat.item))))

  (defn target-room [self id]
    (if (= (self.kind id) "room") id (.get self.positions id)))

  (defn episode-plans [self]
    (dfor outcome self.episode.outcomes outcome (self.toward-beat outcome)))

  (defn epilogue? [self beat]
    (and self.linked (in beat.id self.linked-epilogues)))

  (defn beat-commands [self]
    (lfor beat self.beats
      :if (and (or (not self.ending) (self.epilogue? beat))
               (self.accessible? beat.item) (not (self.beat-blocker beat)))
      (self.beat-command beat)))

  (defn activities [self]
    (+ (self.beat-commands)
       (lfor item self.positions :if (and (= (self.kind item) "item") (self.here? item)
                  (any (gfor beat self.beats (in item beat.carry))))
          (self.command "take" item))))

  (defn go-toward [self destination]
    (setv queue (deque [[self.location None]]) visited #{self.location})
    (while queue
      (setv [room first-hop] (.popleft queue))
      (when (= room destination)
        (return (when first-hop (self.command "go to" first-hop))))
      (for [adjacent (get self.exits room)]
        (when (and (not (in adjacent visited)) (self.can-enter? adjacent))
          (.add visited adjacent)
          (.append queue [adjacent (or first-hop adjacent)])))))

  (defn retrieve [self item]
    (if (self.here? item) (self.command "take" item)
      (self.go-toward (.get self.positions item))))

  (defn can-enter? [self room]
    (try (self.before-travel room) True (except [RuleError] False)))

  (defn travel-options [self]
    (dfor room (get self.exits self.location) :if (self.can-enter? room)
      room (self.command "go to" room)))

  (defn local-gates [self]
    (if self.linked
      (dfor [id gate] (.items self.gateways) :if (and (= gate.room self.location) (self.can-depart? id))
        id (self.command "go to" id))
      {}))

  (defn can-depart? [self id]
    (try (self.before-departure id) True (except [RuleError] False)))

  (defn toward-gateway [self id]
    (setv room (. (get self.gateways id) room))
    (if (= room self.location) (.get (self.local-gates) id) (self.go-toward room)))

  (defn questions [self]
    (+ ["Where am I?" "What am I carrying?" "Who is here?"]
       (if self.history ["What just happened?" "Where was I before this?"] [])
       (if self.story ["Why did that matter?"] [])
       (if self.episode [(if self.resolution "What solved the problem?" "What am I trying to do?")] [])))

  (defn require-access [self id]
    (when (not (self.accessible? id))
      (raise (RuleError (+ (self.name id) " is out of reach.")))))

  (defn scene-detail [self] (. (get self.entities self.location) detail))

  (defn look [self]
    (setv visible (lfor item self.positions :if (self.here? item) (self.name item))
          exits (lfor room (+ (list (self.travel-options)) (list (self.local-gates))) (self.name room)))
    (+ (if (and self.episode (not self.history) (= self.location self.episode.start))
           self.episode.opening (self.scene-detail))
       (if visible (+ "\nHere you can see " (.join ", " visible) ".") "")
       (if exits (+ "\nYou can go to " (.join " or " exits) ".") "")
       (if self.ending "\nThe story is complete." "")))

  (defn inventory [self]
    (setv carried (lfor item (self.cargo) :if (not (self.worn? item)) (self.name item))
          worn (lfor item (self.cargo) :if (self.worn? item) (self.name item)))
    (+ (if worn (+ "You're wearing " (.join ", " worn) ". ") "")
       (if carried (+ "You're carrying " (.join ", " carried) ".")
         (if worn "You're carrying nothing loose." "You're carrying nothing."))))

  (defn query [self command] None)
  (defn problem-answer [self]
    (cond
      self.resolution (get self.story self.resolution)
      self.ending self.classic-finish
      True "You haven't solved it yet."))

  (defn model-state [self] "")

  (defn description [self item]
    (. (get self.entities item) detail))

  (defn travel [self place]
    (when (and self.linked (in place self.gateways))
      (setv gate (get self.gateways place))
      (when (!= gate.room self.location)
        (raise (RuleError (+ "To go to " gate.name ", first go to " (self.name gate.room) "."))))
      (self.before-departure place)
      (setv self.departure gate)
      (self.tell (+ "You head for " gate.name "."))
      (return))
    (when (!= (self.kind place) "room") (raise (RuleError "Choose a place you can go.")))
    (when (= self.location place) (raise (RuleError "You're already there.")))
    (when (not (in place (get self.exits self.location)))
      (raise (RuleError (+ "You can't go straight to " (self.name place) " from here."))))
    (self.before-travel place)
    (setv self.location place)
    (.add self.visited place)
    (self.tell (self.scene-detail)))

  (defn before-travel [self place] None)
  (defn before-departure [self gate] None)

  (defn take [self item]
    (self.require-access item)
    (when (!= (self.kind item) "item") (raise (RuleError "You can carry loose items.")))
    (when (self.carried? item) (raise (RuleError (+ "You're already carrying " (self.name item) "."))))
    (setv (get self.positions item) "pack")
    (self.tell (+ "You pick up " (self.name item) ".")))

  (defn drop [self item]
    (when (not (self.carried? item)) (raise (RuleError (+ "You're not carrying " (self.name item) "."))))
    (when (self.worn? item) (raise (RuleError "Take it off first.")))
    (setv (get self.positions item) self.location)
    (self.tell (+ "You set down " (self.name item) ".")))

  (defn test [self predicate item [target None]]
    (cond
      (= predicate "at") (= (if (= (self.kind item) "room") item
                              (if (self.carried? item) self.location (.get self.positions item))) target)
      (= predicate "carried") (self.carried? item)
      (= predicate "marked") (in target (.get self.marks item #{}))
      True (self.scene-test predicate item)))

  (defn scene-test [self predicate item]
    (raise (RuleError (+ "Unknown condition " predicate "."))))

  (defn act [self verb item [target None]]
    (when self.departure (raise (RuleError "A world crossing needs to be the last action in the command.")))
    (when (= verb "look-at")
      (self.require-access item)
      (self.tell (self.description item))
      (setv labels (sorted (.get self.marks item #{})))
      (when labels (self.tell (+ "It bears " (.join ", " labels) " markings.")))
      (return))
    (when (and self.ending
               (not (and self.linked
                         (or (in verb #("go" "take" "drop" "move"))
                             (any (gfor beat self.beats
                               (and (= beat.verb verb) (= beat.item item) (self.epilogue? beat))))))))
      (raise (RuleError "The story is complete. You can still look around.")))
    (cond
      (= verb "go") (self.travel item)
      (= verb "take") (self.take item)
      (= verb "drop") (self.drop item)
      (= verb "move")
        (do
          (when (!= target self.location) (raise (RuleError "Carry it to that place first.")))
          (self.drop item))
      (= verb "require-at")
        (when (not (self.test "at" item target)) (raise (RuleError "That isn't at the required place.")))
      (in verb #("mark" "unmark"))
        (do
          (self.require-access item)
          (setv labels (.get self.marks item #{})
                (get self.marks item) (if (= verb "mark") (| labels #{target}) (- labels #{target})))
          (self.tell (+ "You " (if (= verb "mark") "add" "remove") " the " target " mark on " (self.name item) ".")))
      True
        (do
          (setv beat (next (gfor beat self.beats :if (and (= beat.verb verb) (= beat.item item)) beat) None))
          (if beat (self.play-beat beat) (self.scene-action verb item target)))))

  (defn scene-action [self verb item target]
    (raise (RuleError (+ "Unknown action " verb ".")))))

(defclass AdventureSession [Session]
  (defn __init__ [self world [propose None] [rule-log None] [network None]]
    (setv self.adventure-type (type world) self.network network)
    (.__init__ (super) :propose propose :rule-log rule-log :seed False)
    (setv self.world world
          self.baseline (compiled-baseline self.adventure-type (bool network))))

  (defn compile-rule [self source]
    (setv t self.adventure-type)
    (read-rule source (action-signatures t) (| common-tests t.predicates) t.exits))

  (defn label [self item] (self.world.name item))
  (defn look [self] (self.world.look))

  (defn proposal-scene [self]
    (+ self.world.title "\n" (self.look) "\n" (self.world.inventory)
       "\n" (self.world.model-state)
       (if self.world.episode (+ "\nCurrent goal: " self.world.episode.goal) "")
       (if self.network
         (+ "\nWorld exits here: " (.join " " (.values (self.world.local-gates))) ".")
         "")
       "\nRoom IDs: " (.join ", " self.world.exits) "."))

  (defn select-items [self phrase]
    (setv wanted (noun phrase))
    (when (in wanted #("it" "them" "that"))
      (return (if self.focus [self.focus] [])))
    (when (= wanted "here") (return [self.world.location]))
    (self.world.named-items wanted))

  (defn resolve-item [self phrase overrides]
    (when (in phrase overrides) (return (get overrides phrase)))
    (setv possibilities (self.select-items phrase))
    (when (not possibilities) (raise (RuleError (+ "I can't find '" phrase "'."))))
    (setv reachable (lfor item possibilities :if (self.world.accessible? item) item)
          choices (or reachable possibilities))
    (when (> (len choices) 1)
      (setv wanted (noun phrase)
            exact (lfor item choices
                    :if (or (= wanted item)
                            (= wanted (noun (normalize-adventure (self.label item)))))
                    item)
            choices (or exact choices)))
    (when (> (len choices) 1)
      (raise (Ambiguous phrase choices (+ "Which do you mean, " (.join " or " (map self.label choices)) "?"))))
    (get choices 0))

  (defn execute-rule [self steps bindings save]
    (setv trial (self.world.fork) focus None)
    (defn argument [name] (.get bindings name name))
    (defn run-step [step]
      (nonlocal focus)
      (setv [verb subject #* operands] step)
      (if (= verb "if")
        (do
          (setv [test thing #* args] subject
                applies (trial.test test (argument thing) (when args (argument (get args 0)))))
          (run-step (get operands (if applies 0 1))))
        (do
          (setv focus (argument subject)
                room trial.location
                target (when operands (argument (get operands 0)))
                previous (len trial.messages)
                carried (when self.network (set (trial.cargo))))
          (trial.act verb focus target)
          (when (> (len trial.messages) previous)
            (setv gained (if self.network (tuple (gfor item (trial.cargo) :if (not (in item carried)) item)) #()))
            (+= trial.history #((Event verb focus target room (.join "\n" (cut trial.messages previous None)) gained)))))))
    (for [step steps] (run-step step))
    (when trial.departure
      (setv trial.crossing (self.network.prepare-crossing trial))
      (trial.tell (trial.crossing.world.look)))
    (save)
    #(trial focus))

  (defn rule-reply [self trial]
    (or (.join "\n" trial.messages) "OK."))

  (defn commit [self trial operation items]
    (setv previous self.world self.world trial)
    (when self.network
      (self.network.accept-trial previous trial))
    (when items (self.mention items)))

  (defn answer [self command]
    (setv world self.world)
    (cond
      (= command "where am i") (+ "You are at " (world.name world.location) ".")
      (in command #("what am i carrying" "what do i have")) (world.inventory)
      (= command "who is here")
        (do
          (setv people (lfor item world.positions :if (and (= (world.kind item) "person") (world.here? item)) (world.name item)))
          (if people (+ "You're here with " (.join " and " people) ".") "You don't see anyone else here."))
      (= command "what can i see") (world.look)
      (in command #("what just happened" "what did i just do"))
        (if world.history (. (get world.history -1) reply) "Your adventure has just begun.")
      (= command "why did that matter")
        (if world.story (get world.story (next (reversed world.story))) "You haven't made a choice that changed the story yet.")
      (= command "what am i trying to do")
        (if world.episode world.episode.goal world.classic-goal)
      (= command "what solved the problem") (world.problem-answer)
      (= command "where was i before this")
        (do
          (setv previous (next (gfor event (reversed world.history) :if (= event.verb "go") event.room) None))
          (if previous (+ "You came from " (world.name previous) ".") "You haven't gone anywhere yet."))
      (= command "what can i do")
        (if (and world.ending (not self.network)) "The story is complete. You can look around or ask about what happened."
          (do
            (setv finish (when (and (not world.episode) (not world.ending)) (world.finish-command))
                  commands (+ (if world.ending
                                (+ (world.beat-commands)
                                   (lfor item world.positions :if (and (= (world.kind item) "item") (world.here? item))
                                     (world.command "take" item)))
                                (world.activities))
                             (list (.values (world.travel-options)))
                             (list (.values (world.local-gates)))
                             (if (and world.episode (not world.ending))
                               (lfor plan (.values (world.episode-plans)) :if plan plan) [])
                             (if finish [finish] [])))
            (.join " " (dict.fromkeys commands))))
      True (or (world.query command)
                   (when (.startswith command "where is ")
                     (self.attempt (fn [overrides]
                       (setv item (self.resolve-item (cut command 9 None) overrides)
                             place (.get world.positions item))
                       (cond
                         (= place "pack") (+ "You're carrying " (world.name item) ".")
                         (in place world.visited) (+ (.capitalize (world.name item)) " is at " (world.name place) ".")
                         (and (= (world.kind item) "room") (in item world.visited)) (+ (world.name item) " is a place you've visited.")
                         True "You haven't found that yet.")) {})))))

  (defn turn [self line]
    (setv command (normalize-adventure line))
    (cond
      (in command #("look" "/look")) (return (self.look))
      (in command #("inventory" "i" "/inventory")) (return (self.world.inventory))
      (in command #("help" "/help")) (return self.world.help))
    (setv reply (self.control line command))
    (when (is-not reply None) (return reply))
    (setv reply (self.resume-pending command))
    (when (is-not reply None) (return reply))
    (setv reply (or (when self.network (self.network.answer self command)) (self.answer command)))
    (when (is-not reply None) (return reply))
    (for [rule self.baseline]
      (setv phrases (rule.match command))
      (when (is-not phrases None)
        (setv self.pending None self.missing None)
        (return (self.attempt (fn [overrides] (self.apply-rule rule phrases overrides)) {}))))
    (self.extensions command)))

(defn [cache] compiled-baseline [world-type [linked False]]
  (lfor source (+ common-rules world-type.seed-rules (beat-rules world-type.beats)
                  (if linked #("(rule (go ?place) (go ?place))" "(rule (enter ?place) (go ?place))") #()))
    (read-rule source (action-signatures world-type) (| common-tests world-type.predicates) world-type.exits)))

(defn action-signatures [world-type]
  (| common-actions world-type.actions (dfor beat world-type.beats beat.verb 1)))

(setv rule-instructions "Add a reusable rule to a small interactive fiction simulator. Return only lowercase
(rule (command pattern) action ...) or SKIP. Keep literal words and their order
as in the user's normalized command. Use ?slots for phrases that identify real
people, objects, and rooms. Articles may go inside a slot. Separate slots with
literal words and use each slot in the body. For example, 'wander over to the
park bench' can use (rule (wander over to ?place) (go ?place)).
Rules run on a copy and commit only on success. The simulator checks reach,
inventory and physical preconditions. Never invent objects, use marks to fake
a physical outcome, or carry out a different intent. Return SKIP for actions
or questions the allowed operations cannot express.

Shared actions:
(go ?room) takes one adjacent route. (take ?item) picks up a reachable
portable object. (drop ?item) sets down an item you are carrying.
(look-at ?thing) examines a reachable object or person.
(move ?item place) sets down a carried item in your current room.
(mark ?thing label) and (unmark ?thing label) change a named annotation only.
(require-at ?thing place) checks the current location of a thing.
Shared tests: (at ?thing place), (carried ?item), and (marked ?thing label).
Use (if test action action) for a conditional. A place may be a room slot
or an exact room ID from the scene.")

(defn authoring-prefix [world-type [linked False]]
  (+ world-type.instructions "\n\nNames and vocabulary of the opening scene\n"
     (.join "\n" (lfor [id entity] (.items world-type.entities)
                    (+ id " (" entity.kind ") is " entity.name
                       (if entity.aliases (+ ". Also: " (.join ", " entity.aliases)) "")
                       ". " entity.detail)))
     "\n\nThe baseline already recognizes these commands:\n"
     (.join "\n" (+ common-rules world-type.seed-rules (beat-rules world-type.beats)))
     "\nThe additional single-operand actions act on these exact subjects:\n"
     (.join "\n" (lfor beat world-type.beats (+ beat.verb " " beat.item)))
     "\nThese actions check prior discoveries, carried equipment and access. Preserve those prerequisites."
     (if linked
       (+ "\nWorld exits are destinations for (go ?place). They must be reached from the current room."
          "\nA world crossing ends the command. These are the named exits for this world:\n"
          (.join "\n" (lfor [id gate] (.items world-type.gateways) (+ gate.name " from " gate.room))))
       "")))
