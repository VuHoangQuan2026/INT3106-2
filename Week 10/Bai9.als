abstract sig Entry {
    parent: lone Dir
}
sig File extends Entry {}
sig Dir extends Entry {}
one sig Root extends Dir {}

fact TreeConstraints {
    no Root.parent
    all e: Entry - Root | one e.parent
    no d: Dir | d = d.parent
    no d1, d2: Dir | d1.parent = d2 and d2.parent = d1
    no d1, d2, d3: Dir | d1.parent = d2 and d2.parent = d3 and d3.parent = d1
}

assert AllFilesHaveParent {
    all f: File | some f.parent
}

assert NoThreeCycle {
    no disj d1, d2, d3: Dir | d1.parent = d2 and d2.parent = d3 and d3.parent = d1
}

assert AllNonRootDirsHaveRootParent {
    all d: Dir - Root | d.parent = Root
}

run {} for 5
check AllFilesHaveParent for 6
check NoThreeCycle for 6
check AllNonRootDirsHaveRootParent for 6
