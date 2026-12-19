package g9;

import com.honeyspace.sdk.source.entity.PackageOperation;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes.dex */
public final class e1 implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ l1 f11727e;

    public e1(l1 l1Var) {
        this.f11727e = l1Var;
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        Object objEmit;
        PackageOperation packageOperation = (PackageOperation) obj;
        boolean z2 = packageOperation instanceof PackageOperation.Added;
        mm.n nVar = mm.n.f17980a;
        l1 l1Var = this.f11727e;
        if (z2) {
            android.support.v4.media.e.y("package Added: ", ((PackageOperation.Added) packageOperation).getPackageName(), l1Var.f11860q);
            int i6 = l1Var.f11861r;
            l1Var.f11861r = i6 + 1;
            objEmit = l1Var.f11735j.emit(Boxing.boxInt(i6), continuation);
            if (objEmit != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                return nVar;
            }
        } else if (packageOperation instanceof PackageOperation.Removed) {
            android.support.v4.media.e.y("package Removed: ", ((PackageOperation.Removed) packageOperation).getPackageName(), l1Var.f11860q);
            int i10 = l1Var.f11861r;
            l1Var.f11861r = i10 + 1;
            objEmit = l1Var.f11735j.emit(Boxing.boxInt(i10), continuation);
            if (objEmit != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                return nVar;
            }
        } else {
            if (!(packageOperation instanceof PackageOperation.Changed)) {
                return nVar;
            }
            android.support.v4.media.e.y("package changed: ", ((PackageOperation.Changed) packageOperation).getPackageName(), l1Var.f11860q);
            int i11 = l1Var.f11861r;
            l1Var.f11861r = i11 + 1;
            objEmit = l1Var.f11735j.emit(Boxing.boxInt(i11), continuation);
            if (objEmit != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                return nVar;
            }
        }
        return objEmit;
    }
}
