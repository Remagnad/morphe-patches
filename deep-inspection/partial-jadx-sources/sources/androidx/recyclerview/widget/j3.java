package androidx.recyclerview.widget;

/* JADX INFO: loaded from: classes.dex */
public final class j3 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final androidx.collection.k f3262a = new androidx.collection.k();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final androidx.collection.d f3263b = new androidx.collection.d();

    public final void a(t2 t2Var, s1 s1Var) {
        androidx.collection.k kVar = this.f3262a;
        h3 h3VarA = (h3) kVar.get(t2Var);
        if (h3VarA == null) {
            h3VarA = h3.a();
            kVar.put(t2Var, h3VarA);
        }
        h3VarA.f3249c = s1Var;
        h3VarA.f3247a |= 8;
    }

    public final s1 b(t2 t2Var, int i6) {
        h3 h3Var;
        s1 s1Var;
        androidx.collection.k kVar = this.f3262a;
        int iIndexOfKey = kVar.indexOfKey(t2Var);
        if (iIndexOfKey >= 0 && (h3Var = (h3) kVar.valueAt(iIndexOfKey)) != null) {
            int i10 = h3Var.f3247a;
            if ((i10 & i6) != 0) {
                int i11 = i10 & (~i6);
                h3Var.f3247a = i11;
                if (i6 == 4) {
                    s1Var = h3Var.f3248b;
                } else {
                    if (i6 != 8) {
                        throw new IllegalArgumentException("Must provide flag PRE or POST");
                    }
                    s1Var = h3Var.f3249c;
                }
                if ((i11 & 12) == 0) {
                    kVar.removeAt(iIndexOfKey);
                    h3Var.f3247a = 0;
                    h3Var.f3248b = null;
                    h3Var.f3249c = null;
                    h3.f3246d.b(h3Var);
                }
                return s1Var;
            }
        }
        return null;
    }

    public final void c(t2 t2Var) {
        h3 h3Var = (h3) this.f3262a.get(t2Var);
        if (h3Var == null) {
            return;
        }
        h3Var.f3247a &= -2;
    }

    public final void d(t2 t2Var) {
        androidx.collection.d dVar = this.f3263b;
        for (int iF = dVar.f() - 1; iF >= 0; iF--) {
            if (t2Var == dVar.g(iF)) {
                Object[] objArr = dVar.f1413i;
                Object obj = objArr[iF];
                Object obj2 = androidx.collection.d.f1410k;
                if (obj == obj2) {
                    break;
                }
                objArr[iF] = obj2;
                dVar.f1411e = true;
                break;
            }
        }
        h3 h3Var = (h3) this.f3262a.remove(t2Var);
        if (h3Var != null) {
            h3Var.f3247a = 0;
            h3Var.f3248b = null;
            h3Var.f3249c = null;
            h3.f3246d.b(h3Var);
        }
    }
}
