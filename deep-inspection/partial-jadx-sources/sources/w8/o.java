package w8;

import android.os.CancellationSignal;
import com.honeyspace.data.db.IconDB;
import f3.l0;
import kotlin.coroutines.Continuation;

/* JADX INFO: loaded from: classes.dex */
public final class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final f3.d0 f24877a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final e f24878b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final oc.a f24879c = new oc.a();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final n f24880d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final n f24881e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final n f24882f;

    public o(IconDB iconDB) {
        this.f24877a = iconDB;
        int i6 = 1;
        this.f24878b = new e(this, iconDB, i6);
        int i10 = 0;
        new m(this, iconDB, i10);
        new m(this, iconDB, i6);
        this.f24880d = new n(iconDB, i10);
        new n(iconDB, i6);
        this.f24881e = new n(iconDB, 2);
        this.f24882f = new n(iconDB, 3);
    }

    public final Object a(int i6, String str, Continuation continuation) {
        l0 l0VarY = l0.Y(2, "SELECT * FROM icon WHERE component_name = ? AND profile_id = ?");
        l0VarY.i(1, str);
        l0VarY.x(2, i6);
        return gi.k.v(this.f24877a, new CancellationSignal(), new l(this, l0VarY, 0), continuation);
    }

    public final Object b(int i6, String str, Continuation continuation) {
        return gi.k.w(this.f24877a, new j(this, str, i6), continuation);
    }
}
