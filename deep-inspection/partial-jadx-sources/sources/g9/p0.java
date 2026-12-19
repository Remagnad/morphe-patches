package g9;

import android.util.Log;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes.dex */
public final class p0 implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11927e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ c1 f11928h;

    public /* synthetic */ p0(c1 c1Var, int i6) {
        this.f11927e = i6;
        this.f11928h = c1Var;
    }

    public final Object a(int i6, Continuation continuation) {
        mm.n nVar = mm.n.f17980a;
        int i10 = this.f11927e;
        c1 c1Var = this.f11928h;
        switch (i10) {
            case 0:
                Log.i(c1Var.f11698r, "gridXFlow changed " + i6 + " " + c1Var.hashCode());
                int i11 = c1Var.f11699s;
                c1Var.f11699s = i11 + 1;
                Object objEmit = c1Var.f11735j.emit(Boxing.boxInt(i11), continuation);
                return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : nVar;
            case 1:
            case 2:
            case 3:
            default:
                android.support.v4.media.e.x("workspaceCellXForCover changed ", i6, c1Var.f11698r);
                c1Var.f11697q.a();
                return nVar;
            case 4:
                android.support.v4.media.e.x("applistCellX changed ", i6, c1Var.f11698r);
                c1Var.f11697q.a();
                return nVar;
            case 5:
                android.support.v4.media.e.x("applistCellXForCover changed ", i6, c1Var.f11698r);
                c1Var.f11697q.a();
                return nVar;
            case 6:
                android.support.v4.media.e.x("workspaceCellX changed ", i6, c1Var.f11698r);
                c1Var.f11697q.a();
                return nVar;
        }
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f11927e;
        c1 c1Var = this.f11928h;
        switch (i6) {
            case 0:
                return a(((Number) obj).intValue(), continuation);
            case 1:
                i4.e.t("Pref changed: Apps ", ((Boolean) obj).booleanValue(), c1Var.f11698r);
                int i10 = c1Var.f11699s;
                c1Var.f11699s = i10 + 1;
                Object objEmit = c1Var.f11735j.emit(Boxing.boxInt(i10), continuation);
                return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : nVar;
            case 2:
                Log.i(c1Var.f11698r, "launch history changed");
                int i11 = c1Var.f11699s;
                c1Var.f11699s = i11 + 1;
                Object objEmit2 = c1Var.f11735j.emit(Boxing.boxInt(i11), continuation);
                return objEmit2 == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit2 : nVar;
            case 3:
                Log.i(c1Var.f11698r, "hideApp changed");
                int i12 = c1Var.f11699s;
                c1Var.f11699s = i12 + 1;
                Object objEmit3 = c1Var.f11735j.emit(Boxing.boxInt(i12), continuation);
                return objEmit3 == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit3 : nVar;
            case 4:
                return a(((Number) obj).intValue(), continuation);
            case 5:
                return a(((Number) obj).intValue(), continuation);
            case 6:
                return a(((Number) obj).intValue(), continuation);
            default:
                return a(((Number) obj).intValue(), continuation);
        }
    }
}
