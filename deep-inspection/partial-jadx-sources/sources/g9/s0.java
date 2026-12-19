package g9;

import android.util.Log;
import com.honeyspace.sdk.source.entity.PackageOperation;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes.dex */
public final class s0 implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ c1 f11968e;

    public s0(c1 c1Var) {
        this.f11968e = c1Var;
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        Object objEmit;
        PackageOperation packageOperation = (PackageOperation) obj;
        c1 c1Var = this.f11968e;
        Log.i(c1Var.f11698r, "packageUpdateEvent: " + packageOperation);
        boolean z2 = packageOperation instanceof PackageOperation.Added;
        mm.n nVar = mm.n.f17980a;
        MutableSharedFlow mutableSharedFlow = c1Var.f11735j;
        String str = c1Var.f11698r;
        if (z2) {
            android.support.v4.media.e.y("package added: ", ((PackageOperation.Added) packageOperation).getPackageName(), str);
            int i6 = c1Var.f11699s;
            c1Var.f11699s = i6 + 1;
            objEmit = mutableSharedFlow.emit(Boxing.boxInt(i6), continuation);
            if (objEmit != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                return nVar;
            }
        } else if (packageOperation instanceof PackageOperation.Removed) {
            android.support.v4.media.e.y("package removed: ", ((PackageOperation.Removed) packageOperation).getPackageName(), str);
            int i10 = c1Var.f11699s;
            c1Var.f11699s = i10 + 1;
            objEmit = mutableSharedFlow.emit(Boxing.boxInt(i10), continuation);
            if (objEmit != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                return nVar;
            }
        } else {
            if (!(packageOperation instanceof PackageOperation.Changed)) {
                return nVar;
            }
            android.support.v4.media.e.y("package changed: ", ((PackageOperation.Changed) packageOperation).getPackageName(), str);
            int i11 = c1Var.f11699s;
            c1Var.f11699s = i11 + 1;
            objEmit = mutableSharedFlow.emit(Boxing.boxInt(i11), continuation);
            if (objEmit != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                return nVar;
            }
        }
        return objEmit;
    }
}
