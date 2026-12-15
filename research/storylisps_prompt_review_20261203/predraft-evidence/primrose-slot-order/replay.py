import hy
from storylisps.village.worlds import primrose_slot_order as m
from storylisps.adventures.runtime import AdventureSession
for end,route in m.walkthroughs.items():
 s=AdventureSession(m.story_type())
 commands=[*route[:6], 'look','has tari received the order','where is the card','give the order card to tari','has tari received the order','where is the card',*route[6:7],'look','look at order card','has tari received the order','where is the card',*route[7:8],'has tari received the order','where is tari',*route[8:],'has tari received the order','where is the card','ask farah about the card back','ask tari about waiting']
 for c in commands: print(end,c,repr(s.turn(c)))
