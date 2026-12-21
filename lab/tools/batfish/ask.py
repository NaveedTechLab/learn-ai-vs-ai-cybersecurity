"""Lab tool (not learner code): answers one Batfish question about a folder of IOS configs, as JSON.
Runs inside the batfish/allinone container, which ships pybatfish and the Batfish service."""
import json, os, shutil, sys, tempfile
from pybatfish.client.session import Session
from pybatfish.datamodel.flow import HeaderConstraints, PathConstraints

folder, question, params = sys.argv[1], sys.argv[2], json.loads(sys.argv[3])
snap = tempfile.mkdtemp()
os.makedirs(os.path.join(snap, "configs"))
for f in sorted(os.listdir(folder)):
    if f.endswith((".cfg", ".txt", ".ios")):
        shutil.copy(os.path.join(folder, f), os.path.join(snap, "configs", f))
bf = Session(host="localhost")
bf.set_network("valmora")
bf.init_snapshot(snap, name="snap", overwrite=True)
q = bf.q
def hdr():
    h = {}
    if "dst" in params: h["dstIps"] = params["dst"]
    if "app" in params: h["applications"] = params["app"]
    return HeaderConstraints(**h)
questions = {
    "init_issues": lambda: q.initIssues(),
    "undefined_refs": lambda: q.undefinedReferences(),
    "unused_structures": lambda: q.unusedStructures(),
    "unreachable_acl_lines": lambda: q.filterLineReachability(),
    "ospf_sessions": lambda: q.ospfSessionCompatibility(),
    "reachability": lambda: q.reachability(pathConstraints=PathConstraints(startLocation=params["src"]), headers=hdr(),
                                           actions=params.get("actions", "SUCCESS,FAILURE")),
    "traceroute": lambda: q.traceroute(startLocation=params["src"], headers=hdr()),
}
if question not in questions:
    sys.exit(f"Unknown question {question!r}. Choose one of: {', '.join(questions)}")
frame = questions[question]().answer().frame()
print(frame.to_json(orient="records", default_handler=str))
