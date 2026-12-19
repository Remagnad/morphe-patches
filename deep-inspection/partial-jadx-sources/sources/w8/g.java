package w8;

import android.database.Cursor;
import com.honeyspace.sdk.database.entity.DenyIconData;
import com.honeyspace.sdk.database.entity.IconData;
import f3.l0;
import java.util.AbstractList;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
public final class g implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24847a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f24848b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f24849c;

    public /* synthetic */ g(int i6, Object obj, Object obj2) {
        this.f24847a = i6;
        this.f24849c = obj;
        this.f24848b = obj2;
    }

    public final AbstractList a() {
        int i6 = this.f24847a;
        Object obj = this.f24848b;
        Object obj2 = this.f24849c;
        switch (i6) {
            case 2:
                Cursor cursorT = zn.a.T((f3.d0) ((fe.g) obj2).f11185h, (l0) obj);
                try {
                    int iU = xn.s.u(cursorT, "lock_id");
                    int iU2 = xn.s.u(cursorT, "affinity_name");
                    ArrayList arrayList = new ArrayList(cursorT.getCount());
                    while (cursorT.moveToNext()) {
                        String string = null;
                        String string2 = cursorT.isNull(iU) ? null : cursorT.getString(iU);
                        if (!cursorT.isNull(iU2)) {
                            string = cursorT.getString(iU2);
                        }
                        arrayList.add(new ee.c(string2, string));
                        break;
                    }
                    return arrayList;
                } finally {
                    cursorT.close();
                }
            default:
                ui.h hVar = (ui.h) obj2;
                f3.d0 d0Var = hVar.f24117a;
                f3.d0 d0Var2 = hVar.f24117a;
                d0Var.c();
                try {
                    om.b bVarL = ((ui.h) obj2).f24118b.l((List) obj);
                    ((ui.h) obj2).f24117a.p();
                    return bVarL;
                } finally {
                    d0Var2.l();
                }
        }
    }

    public final mm.n b() {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f24847a;
        Object obj = this.f24848b;
        Object obj2 = this.f24849c;
        switch (i6) {
            case 0:
                h hVar = (h) obj2;
                ((f3.d0) hVar.f24854h).c();
                try {
                    ((f3.m) ((h) obj2).f24855i).k((DenyIconData) obj);
                    ((f3.d0) ((h) obj2).f24854h).p();
                    return nVar;
                } finally {
                    ((f3.d0) hVar.f24854h).l();
                }
            default:
                o oVar = (o) obj2;
                f3.d0 d0Var = oVar.f24877a;
                f3.d0 d0Var2 = oVar.f24877a;
                d0Var.c();
                try {
                    ((o) obj2).f24878b.k((IconData) obj);
                    ((o) obj2).f24877a.p();
                    return nVar;
                } finally {
                    d0Var2.l();
                }
        }
    }

    @Override // java.util.concurrent.Callable
    public final /* bridge */ /* synthetic */ Object call() {
        int i6 = this.f24847a;
        mm.n nVar = mm.n.f17980a;
        switch (i6) {
            case 0:
                b();
                return nVar;
            case 1:
                b();
                return nVar;
            case 2:
                return a();
            default:
                return a();
        }
    }

    public final void finalize() throws Throwable {
        switch (this.f24847a) {
            case 2:
                ((l0) this.f24848b).Z();
                break;
            default:
                super.finalize();
                break;
        }
    }
}
