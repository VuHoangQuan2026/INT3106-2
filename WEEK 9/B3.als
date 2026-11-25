sig Name, Addr {}
sig Book { addr: Name -> lone Addr } // Anh xa Name -> Address
// Moi Name chi tuong ung voi 1 address
pred add[b, b1: Book, n: Name, a: Addr] {
  b1.addr = b.addr + n->a
} // cap nhat trang thai cua so sau thao tac
pred del[b, b1: Book, n: Name] {
  b1.addr = b.addr - n->Addr
}
fun lookup[b: Book, n: Name]: set Addr {
  n.(b.addr)
} // tra ve dia chi, ve co ban la n[b[addr]]

assert delUndoesAdd {
	all b, b1, b2: Book, n: Name, a: Addr |
		add[b, b1, n, a] and del[b1,b2,n]
			implies b.addr=b2.addr
}

check delUndoesAdd for 3
