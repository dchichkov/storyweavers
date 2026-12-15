import hy
from storylisps.village.worlds import alderbank_mill_court_place as m
from storylisps.adventures.runtime import AdventureSession
for end,route in m.walkthroughs.items():
 s=AdventureSession(m.story_type())
 commands=[*route[:6], 'look','where is the box','what passing space was checked','give jules the packet in court with ada','finish the court handover with jules','where is the box','what passing space was checked',*route[6:7], 'where is the box','what passing space was checked','look at box',*route[7:8],'what passing space was checked','look at check card',*route[8:], 'where is the box','where is the packet','where did the handover happen','ask jules about the box']
 for c in commands: print(end,c,repr(s.turn(c)))
