"""Test each new balanced group in both directions against the same unlinked selection."""
import argparse
import time
from mixed_walk import HERE, c, main, select


def next_group():
    already=set()
    for group in range(1,13):
        name="trial-heard" if group==1 else f"wave-{group:02d}"
        path=HERE/(name+".json")
        if path.exists():
            targets=set(c.b.read(path)["selection"]["targets"])
            assert len(targets)==144 and already.isdisjoint(targets)
            already.update(targets)
        else:
            candidates=[j for j in c.plan() if j["target"] not in already and c.stage(j)[0]=="live"]
            try:
                rows=select(candidates)
            except ValueError as e:
                return str(e)
            print("Starting group",group,flush=True)
            main(name,assignments=rows)
            return True
    assert already=={j["target"] for j in c.plan()}
    return False


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--watch",action="store_true",help="Wait for each group to pass release, then exit after the twelfth")
    args=parser.parse_args()
    while status:=next_group():
        if isinstance(status,str):
            if not args.watch:
                print(status)
                break
            time.sleep(30)
