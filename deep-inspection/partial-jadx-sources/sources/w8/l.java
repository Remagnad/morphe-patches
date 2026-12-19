package w8;

import android.database.Cursor;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.database.entity.IconData;
import com.honeyspace.ui.common.data.SharedDataConstants;
import f3.l0;
import java.util.ArrayList;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
public final class l implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24871a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ l0 f24872b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ o f24873c;

    public /* synthetic */ l(o oVar, l0 l0Var, int i6) {
        this.f24871a = i6;
        this.f24873c = oVar;
        this.f24872b = l0Var;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.concurrent.Callable
    public final Object call() {
        int i6 = this.f24871a;
        Object iconData = null;
        l0 l0Var = this.f24872b;
        o oVar = this.f24873c;
        switch (i6) {
            case 0:
                Cursor cursorT = zn.a.T(oVar.f24877a, l0Var);
                try {
                    int iU = xn.s.u(cursorT, "component_name");
                    int iU2 = xn.s.u(cursorT, "profile_id");
                    int iU3 = xn.s.u(cursorT, "last_updated");
                    int iU4 = xn.s.u(cursorT, "version");
                    int iU5 = xn.s.u(cursorT, ParserConstants.ATTR_ICON);
                    int iU6 = xn.s.u(cursorT, "icon_color");
                    int iU7 = xn.s.u(cursorT, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                    int iU8 = xn.s.u(cursorT, "system_state");
                    int iU9 = xn.s.u(cursorT, "theme");
                    if (cursorT.moveToFirst()) {
                        String string = cursorT.isNull(iU) ? null : cursorT.getString(iU);
                        int i10 = cursorT.getInt(iU2);
                        long j10 = cursorT.getLong(iU3);
                        long j11 = cursorT.getLong(iU4);
                        byte[] blob = cursorT.isNull(iU5) ? null : cursorT.getBlob(iU5);
                        oVar.f24879c.getClass();
                        iconData = new IconData(string, i10, j10, j11, oc.a.A(blob), cursorT.getInt(iU6), cursorT.isNull(iU7) ? null : cursorT.getString(iU7), cursorT.isNull(iU8) ? null : cursorT.getString(iU8), cursorT.isNull(iU9) ? null : cursorT.getString(iU9));
                        break;
                    }
                    return iconData;
                } finally {
                    cursorT.close();
                    l0Var.Z();
                }
            default:
                Cursor cursorT2 = zn.a.T(oVar.f24877a, l0Var);
                try {
                    int iU10 = xn.s.u(cursorT2, "component_name");
                    int iU11 = xn.s.u(cursorT2, "profile_id");
                    int iU12 = xn.s.u(cursorT2, "last_updated");
                    int iU13 = xn.s.u(cursorT2, "version");
                    int iU14 = xn.s.u(cursorT2, ParserConstants.ATTR_ICON);
                    int iU15 = xn.s.u(cursorT2, "icon_color");
                    int iU16 = xn.s.u(cursorT2, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                    int iU17 = xn.s.u(cursorT2, "system_state");
                    int iU18 = xn.s.u(cursorT2, "theme");
                    ArrayList arrayList = new ArrayList(cursorT2.getCount());
                    while (cursorT2.moveToNext()) {
                        String string2 = cursorT2.isNull(iU10) ? null : cursorT2.getString(iU10);
                        int i11 = cursorT2.getInt(iU11);
                        long j12 = cursorT2.getLong(iU12);
                        long j13 = cursorT2.getLong(iU13);
                        byte[] blob2 = cursorT2.isNull(iU14) ? null : cursorT2.getBlob(iU14);
                        oVar.f24879c.getClass();
                        arrayList.add(new IconData(string2, i11, j12, j13, oc.a.A(blob2), cursorT2.getInt(iU15), cursorT2.isNull(iU16) ? null : cursorT2.getString(iU16), cursorT2.isNull(iU17) ? null : cursorT2.getString(iU17), cursorT2.isNull(iU18) ? null : cursorT2.getString(iU18)));
                        break;
                    }
                    return arrayList;
                } finally {
                    cursorT2.close();
                    l0Var.Z();
                }
        }
    }
}
