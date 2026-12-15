import hy
from storylisps.village.worlds import maplefold_basin_dry_cloths as m
from storylisps.adventures.runtime import AdventureSession
for end,route in m.walkthroughs.items():
 s=AdventureSession(m.story_type())
 commands=[*route[:5],'look','what did they find','where are the cloths','put the dry four on the shelf with erin','what did they find','where are the cloths',*route[5:8],'what did they find','where are the cloths','look at fifth cloth',*route[8:],'where are the cloths','where is the fifth cloth','where are the four cloths','where is the tray','look at plan card','ask erin about the total','go to maple first aid room','go to basin shelf']
 for c in commands: print(end,c,repr(s.turn(c)))
