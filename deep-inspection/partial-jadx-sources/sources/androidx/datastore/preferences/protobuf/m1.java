package androidx.datastore.preferences.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class m1 {
    public static boolean a(Object obj, c1 c1Var) throws d0 {
        int tag = c1Var.getTag();
        int i6 = tag >>> 3;
        int i10 = tag & 7;
        if (i10 == 0) {
            ((l1) obj).c((i6 << 3) | 0, Long.valueOf(c1Var.K()));
        } else if (i10 == 1) {
            ((l1) obj).c((i6 << 3) | 1, Long.valueOf(c1Var.d()));
        } else if (i10 == 2) {
            ((l1) obj).c((i6 << 3) | 2, c1Var.B());
        } else if (i10 == 3) {
            l1 l1VarB = l1.b();
            int i11 = i6 << 3;
            int i12 = i11 | 4;
            while (c1Var.y() != Integer.MAX_VALUE && a(l1VarB, c1Var)) {
            }
            if (i12 != c1Var.getTag()) {
                throw new d0("Protocol message end-group tag did not match expected tag.");
            }
            l1VarB.f1821e = false;
            ((l1) obj).c(i11 | 3, l1VarB);
        } else {
            if (i10 == 4) {
                return false;
            }
            if (i10 != 5) {
                int i13 = d0.f1745e;
                throw new c0();
            }
            ((l1) obj).c((i6 << 3) | 5, Integer.valueOf(c1Var.h()));
        }
        return true;
    }

    public static l1 b() {
        return l1.b();
    }

    public static void c(Object obj, Object obj2) {
        ((z) obj).unknownFields = (l1) obj2;
    }
}
