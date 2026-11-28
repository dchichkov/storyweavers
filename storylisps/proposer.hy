(import hashlib json time)
(import urllib.error [HTTPError])
(import urllib.request [Request urlopen])
(import .rules [RuleError])

(setv model "gpt-6-luna"
      endpoint "https://api.openai.com/v1/responses"
      instructions "Write a reusable Lisp procedure for an unsupported command in a toy blocks world.
Return a single lowercase (rule (command pattern) action ...) form or SKIP.

A pattern must match the input command in full and start with literal words.
Use slots like ?toy for object descriptions, with a literal word between slots.
Use up to four unique slots and use every slot in the body.
Slots can capture articles, so 'stash the red block' matches (stash ?toy).
Keep literal words from the command verbatim, including pronouns and prepositions.
For 'lift the blue block with your hand', use (lift ?toy with your hand) as the pattern.
The pattern recognizes what the player typed. Use canonical operations only in the body.
Before returning, split the command into its exact literal tokens and slot spans.
Use shrdlu_rejection as context for the missing vocabulary, interpretation, or action.
If rejected contains a previous proposal, correct the reason given in its error.

Actions
(take ?toy) clears the toy's top, grasps it, and raises it in the hand.
(grasp ?toy) closes the hand on a toy at its current position.
(clear ?toy) moves anything supported by the toy out of the way.
(move ?toy place) places the toy and releases the hand.
(put-on ?toy place) places it on a support; (put-in ?toy place) puts it in the box.
(require-at ?toy place) fails the command unless the toy is at that place.
(mark ?toy label) or (unmark ?toy label) adds or removes a named fact about a toy.
Write a label as a literal symbol, such as fragile or inspected.
(if (at ?toy place) action action) and (if (marked ?toy label) action action)
choose an action according to the current world. Branches can contain another if.

A place is table, box, or a slot naming a support. Pyramids have pointed tops.
The blocks-world planner handles clearing, collision checks, and feasible placement.
Actions execute in order.
The engine rolls the whole command back if any action fails.
Use both branches when the command describes a state-dependent action.
Return SKIP if the request is unclear or needs capabilities outside this language.

Blocks world reference
The vocabulary includes blocks, cubes, pyramids, the box, the table, and
the robot hand. Cubes are a kind of block. Two large green cubes have
the same ordinary description, so keep any identifying spatial phrase
inside the slot. Use the live snapshot for support, containment, names,
and what the hand is holding. The snapshot can change between calls.
The table and box are fixed supports. The movable blocks and pyramids
are the items you can clear, grasp, or take. They can have other pieces
resting on them. Taking an item can therefore move more than one piece.
The hand can hold one piece at a time. Grasp and take leave the item in
the hand, whereas placement ends with the hand free. Select the verb
whose resulting state matches the command.

For 'toggle the red cube between the box and the table', a reusable rule
can match (toggle ?toy between the box and the table) and use
(if (at ?toy box) (move ?toy table) (move ?toy box)). This works on the
next invocation even though the first invocation changed the cube's
support. Preserve explicit distinctions in the request such as on top
of a block versus inside the box. A failed support or containment check
is a real error. A successful mark only changes an annotation. Comparisons,
explanations, and questions about past actions belong to the original
dialogue system and cannot be expressed by these extension actions.")

(setv authoring-contract "

Rule authoring and validation
The front end selects a rule by matching the entire normalized utterance against
its pattern. Its interpreter resolves each question-mark slot against the
current world and binds it to an object, person, or place. The command-pattern
slot stands for the whole noun phrase. For example, a slot can bind to the
object named by the phrase 'a red cube', while literal words such as 'inside
the box' must be present in the command pattern if they are outside a slot.
Words in a pattern are never synonyms. If the input says 'towards', a literal
'to' will not match. The action names can be different from the words in the
input; that separation is how the simulator learns new phrasing.

The evaluator resolves the slots before running any action and invokes only
the listed operations. It evaluates if-branches at execution time on the
state created by any previous actions in that rule. It can run several actions
in order, such as taking an item before moving it to the current destination.
If an action fails, preliminary changes are discarded. Every slot should
refer to something the player can actually name. If there are two objects
with the same name, leave their description intact so the front end can ask
which one. Do not substitute a guessed object, add a new entity, or make a
physical change by creating a text label.

Common examples, when their operations appear in the current scene:
'collect the towel' can use (rule (collect ?item) (take ?item)).
'label the blue cube checked' can use
(rule (label ?item checked) (mark ?item checked)).
'toggle the checked mark on the blue cube' can use
(rule (toggle the checked mark on ?item)
  (if (marked ?item checked) (unmark ?item checked) (mark ?item checked))).
The word 'checked' is literal in these examples because labels are written as
single symbols. Generalize over known entities with slots, while keeping the
surface grammar narrow enough to preserve what this utterance means.

Use the live scene snapshot to check which objects and rooms actually exist,
and the open action list to check what effects are available. If a previous
attempt is in rejected, inspect the exact command and error before revising.
Do not answer conversationally or put the form in a code fence. When you
cannot express the request with the documented operations, return SKIP.")

(defn luna-proposer [key [prompt instructions] [report None]]
  (setv prefix (+ prompt authoring-contract)
        cache-key (+ "storylisps:" (cut (.hexdigest (hashlib.sha256 (.encode (+ model "\n" prefix) "utf-8"))) 0 32))
        prefix-message {"role" "developer" "content" [{"type" "input_text" "text" prefix
                                                       "prompt_cache_breakpoint" {"mode" "explicit"}}]})
  (defn propose [command world rules [feedback None]]
    (when (not key)
      (raise (RuleError "Set OPENAI_API_KEY or use --api-key-file to ask Luna.")))
    (setv previous (or feedback {})
          rejected (when (in "rule" previous) {"rule" (get previous "rule") "error" (get previous "error")})
          packet {"command" command "world" world "rules" rules "rejected" rejected
                  "shrdlu_rejection" (.get previous "shrdlu_rejection")}
          request (Request endpoint
                    :headers {"Content-Type" "application/json"
                              "Authorization" (+ "Bearer " key)}
                    :data (.encode (json.dumps {"model" model
                                                "service_tier" "flex"
                                                "prompt_cache_key" cache-key
                                                "prompt_cache_options" {"mode" "explicit" "ttl" "30m"}
                                                "input" [prefix-message {"role" "user" "content" (json.dumps packet)}]
                                                "reasoning" {"effort" "low"}
                                                "store" False
                                                "max_output_tokens" 1000}) "utf-8"))
          started (time.perf-counter))
    (try
      (with [response (urlopen request :timeout 120)]
        (setv result (json.load response)))
      (when report
        (setv usage (or (.get result "usage") {})
              details (or (.get usage "input_tokens_details") {}))
        (report {"model" (.get result "model")
                 "service_tier" (.get result "service_tier")
                 "seconds" (round (- (time.perf-counter) started) 3)
                 "input_tokens" (.get usage "input_tokens")
                 "cached_tokens" (.get details "cached_tokens")
                 "cache_write_tokens" (.get details "cache_write_tokens")}))
      (setv proposal (.strip (.join "" (lfor item (get result "output")
                                       :if (= (.get item "type") "message")
                                       part (get item "content")
                                       :if (= (.get part "type") "output_text")
                                       (get part "text")))))
      (except [error HTTPError]
        (raise (RuleError (+ "Luna's API request returned HTTP " (str error.code) ".")) :from None))
      (except [[OSError ValueError KeyError TypeError AttributeError]]
        (raise (RuleError "Luna's API request failed or returned an unreadable response.") :from None)))
    (when (and proposal (!= proposal "SKIP")) proposal))
  propose)
