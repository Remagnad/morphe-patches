package mk;

import android.database.Cursor;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import f3.d0;
import f3.l0;
import java.util.ArrayList;
import w8.e;
import xn.s;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d0 f17912a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final e f17913b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final fe.e f17914c;

    public b(d0 d0Var) {
        this.f17912a = d0Var;
        this.f17913b = new e(this, d0Var, 5);
        this.f17914c = new fe.e(this, d0Var, 2);
    }

    public final ArrayList a() {
        l0 l0VarY = l0.Y(0, "SELECT * FROM apps ORDER BY count DESC, lastUpdate DESC");
        d0 d0Var = this.f17912a;
        d0Var.b();
        Cursor cursorT = zn.a.T(d0Var, l0VarY);
        try {
            int iU = s.u(cursorT, ParserConstants.ATTR_PACKAGE_NAME);
            int iU2 = s.u(cursorT, ExternalMethodEvent.USER_ID);
            int iU3 = s.u(cursorT, "count");
            int iU4 = s.u(cursorT, "lastUpdate");
            int iU5 = s.u(cursorT, "id");
            ArrayList arrayList = new ArrayList(cursorT.getCount());
            while (cursorT.moveToNext()) {
                c cVar = new c(cursorT.getInt(iU2), cursorT.getInt(iU3), cursorT.getLong(iU4), cursorT.isNull(iU) ? null : cursorT.getString(iU));
                cVar.f17919e = cursorT.getLong(iU5);
                arrayList.add(cVar);
            }
            return arrayList;
        } finally {
            cursorT.close();
            l0VarY.Z();
        }
    }

    public final void b(int i6, String str) {
        d0 d0Var = this.f17912a;
        d0Var.c();
        try {
            zn.a.E(this, str, i6);
            d0Var.p();
        } finally {
            d0Var.l();
        }
    }
}
