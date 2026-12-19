package w8;

import android.database.Cursor;
import com.android.systemui.shared.system.PeopleProviderUtils;
import com.honeyspace.sdk.database.entity.SpaceData;
import f3.l0;
import java.util.ArrayList;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
public final class g0 implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24850a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ l0 f24851b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ h0 f24852c;

    public /* synthetic */ g0(h0 h0Var, l0 l0Var, int i6) {
        this.f24850a = i6;
        this.f24852c = h0Var;
        this.f24851b = l0Var;
    }

    @Override // java.util.concurrent.Callable
    public final Object call() {
        int i6 = this.f24850a;
        SpaceData spaceData = null;
        String string = null;
        l0 l0Var = this.f24851b;
        h0 h0Var = this.f24852c;
        switch (i6) {
            case 0:
                Cursor cursorT = zn.a.T((f3.d0) h0Var.f24860a, l0Var);
                try {
                    int iU = xn.s.u(cursorT, "db_name");
                    int iU2 = xn.s.u(cursorT, "title");
                    int iU3 = xn.s.u(cursorT, "unique_key");
                    int iU4 = xn.s.u(cursorT, PeopleProviderUtils.EXTRAS_KEY_PACKAGE_NAME);
                    ArrayList arrayList = new ArrayList(cursorT.getCount());
                    while (cursorT.moveToNext()) {
                        arrayList.add(new SpaceData(cursorT.isNull(iU) ? null : cursorT.getString(iU), cursorT.isNull(iU2) ? null : cursorT.getString(iU2), cursorT.isNull(iU3) ? null : cursorT.getString(iU3), cursorT.isNull(iU4) ? null : cursorT.getString(iU4)));
                        break;
                    }
                    return arrayList;
                } finally {
                    cursorT.close();
                    l0Var.Z();
                }
            default:
                Cursor cursorT2 = zn.a.T((f3.d0) h0Var.f24860a, l0Var);
                try {
                    int iU5 = xn.s.u(cursorT2, "db_name");
                    int iU6 = xn.s.u(cursorT2, "title");
                    int iU7 = xn.s.u(cursorT2, "unique_key");
                    int iU8 = xn.s.u(cursorT2, PeopleProviderUtils.EXTRAS_KEY_PACKAGE_NAME);
                    if (cursorT2.moveToFirst()) {
                        String string2 = cursorT2.isNull(iU5) ? null : cursorT2.getString(iU5);
                        String string3 = cursorT2.isNull(iU6) ? null : cursorT2.getString(iU6);
                        String string4 = cursorT2.isNull(iU7) ? null : cursorT2.getString(iU7);
                        if (!cursorT2.isNull(iU8)) {
                            string = cursorT2.getString(iU8);
                        }
                        spaceData = new SpaceData(string2, string3, string4, string);
                    }
                    return spaceData;
                } finally {
                    cursorT2.close();
                    l0Var.Z();
                }
        }
    }
}
