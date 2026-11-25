abstract sig Entry {
    parent: lone Dir
}
sig File extends Entry {}
sig Dir extends Entry {}
one sig Root extends Dir {}

fact TreeModel {
    no d: Dir | d in d.^parent
    no Root.parent
    all e: Entry - Root | one e.parent and Root in e.^parent
    all d: Dir | #(parent.d) <= 3
}

pred FileAtDepthThree {
    some f: File | Root in f.(parent.parent.parent)
}

pred DirWithTwoDirectFiles {
    some d: Dir | #(parent.d & File) = 2
}

pred DirWithAtLeastThreeSubtreeFiles {
    some d: Dir | #((^parent).d & File) >= 3
}

assert AllHaveRootAsAncestor {
    all e: Entry - Root | Root in e.^parent
}

assert AncestorAsymmetric {
    all a, b: Entry | (a in b.^parent) implies (b not in a.^parent)
}

assert MaxThreeFilesInSubtree {
    all d: Dir | (#(parent.d) <= 3) implies (#((^parent).d & File) <= 3)
}

run FileAtDepthThree for 6
run DirWithTwoDirectFiles for 6
run DirWithAtLeastThreeSubtreeFiles for 8

check AllHaveRootAsAncestor for 8
check AncestorAsymmetric for 8
check MaxThreeFilesInSubtree for 8
