package q;

import android.support.v4.media.n;
import androidx.fragment.app.n0;

/* JADX INFO: loaded from: classes.dex */
public abstract class j implements t.h {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final k f20447e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public n0 f20448h;

    public j(Object obj, k kVar) {
        this.f20447e = kVar;
        this.f20448h = new n0(obj);
    }

    public final Object a() {
        n0 n0Var = this.f20448h;
        n nVar = t.g.f22693a;
        gi.k.m(n0Var, "<this>");
        t.c cVarA = t.g.a();
        n0 n0Var2 = null;
        while (n0Var != null) {
            int i6 = n0Var.f2174e;
            if (((i6 == 0 || i6 > cVarA.f22662b || cVarA.f22661a.s(i6)) ? false : true) && (n0Var2 == null || n0Var2.f2174e < n0Var.f2174e)) {
                n0Var2 = n0Var;
            }
            n0Var.getClass();
            n0Var = null;
        }
        n0 n0Var3 = n0Var2 != null ? n0Var2 : null;
        if (n0Var3 != null) {
            return n0Var3.f2175h;
        }
        throw new IllegalStateException("Reading a state that was created after the snapshot was taken or in a snapshot that has not yet been applied".toString());
    }

    public final String toString() {
        n0 n0Var = this.f20448h;
        t.c cVarA = t.g.a();
        gi.k.m(n0Var, "r");
        n0 n0Var2 = null;
        while (n0Var != null) {
            int i6 = n0Var.f2174e;
            if (((i6 == 0 || i6 > cVarA.f22662b || cVarA.f22661a.s(i6)) ? false : true) && (n0Var2 == null || n0Var2.f2174e < n0Var.f2174e)) {
                n0Var2 = n0Var;
            }
            n0Var.getClass();
            n0Var = null;
        }
        n0 n0Var3 = n0Var2 != null ? n0Var2 : null;
        if (n0Var3 == null) {
            throw new IllegalStateException("Reading a state that was created after the snapshot was taken or in a snapshot that has not yet been applied".toString());
        }
        return "MutableState(value=" + n0Var3.f2175h + ")@" + hashCode();
    }
}
