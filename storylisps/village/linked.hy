"Let visitors reach Rain on the Rail from the linked street."

(import storylisps.adventures.runtime [Beat Entity Gateway rule-instructions])
(import .checks.check_001 [RainOnTheRail board event-time ida lane])

(defclass Alderbank [RainOnTheRail]
  (setv place-name "Alderbank" world-aliases #("alderbank" "village" "wren lane")
        gateways {"street" (Gateway lane.id "street" "crossing" "the street" #("crossing"))}
        entities (| RainOnTheRail.entities
          {"mending-reminder" (Entity "item" "the mending reminder" #("reminder")
            (+ "Ida copied the time of the mending table at Alderbank Hall. " (event-time) "."))})
        beats (+ RainOnTheRail.beats #(
          (Beat "copied-reminder" "copy-reminder" ida.id
            (+ "Ida copies the day and time onto a dry scrap. “" (event-time)
               ". Pin it up at the library, would you? They always have people asking what goes on over here.”")
            "Ida copied the mending table's time from the protected notice."
            :reveal #(#("mending-reminder" "pack")) :pattern "ask ?thing for a mending reminder")))
        linked-epilogues #{"copied-reminder"}
        instructions (+ rule-instructions "

On Wren Lane, Ida is trying to keep the public mending notice dry. At the
notice board, ask Ida how to help. (report-rain ?ida) moves the notice under
cover. (fit-cover ?ida) uses the clear sleeve borrowed from Nora. Once the
notice is protected, (copy-reminder ?ida) makes a portable reminder with its
time. The street exit is on Wren Lane."))

  (defn beat-blocker [self beat]
    (or (.beat-blocker (super) beat)
        (when (and (= beat.id "copied-reminder") (not self.ending))
          "Help Ida protect the notice first.")))

  (defn scene-detail [self]
    (if (and self.ending (in self.location #(lane.id board.id)))
      (if (= self.ending "covered-in-place")
        "The hall light reaches the steps. Kit can still read the notice through its clear sleeve."
        "The hall light reaches the steps. The mending notice is clipped under the roof.")
      (.scene-detail (super)))))
