import hy
from storylisps.village.worlds import alderbank_parts_sort as m
from storylisps.adventures.runtime import AdventureSession
for end,route in m.walkthroughs.items():
 s=AdventureSession(m.story_type())
 commands=[*route[:5], 'look','what is in the trays','make two mixed sets with rafi','what is in the trays',*route[5:8], 'what is in the trays','look at left tray','look at right tray',*route[8:], 'what is in the trays','where is the second ring','where is the second pin','look at left tray','look at right tray','look at left card','ask rafi about the first placement','go to brook cycle shed','go to parts counter']
 for c in commands: print(end,c,repr(s.turn(c)))
