package g9;

import com.honeyspace.sdk.source.entity.PackageOperation;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes.dex */
public final class m1 implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ u1 f11875e;

    public m1(u1 u1Var) {
        this.f11875e = u1Var;
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        String packageName;
        PackageOperation packageOperation = (PackageOperation) obj;
        if (packageOperation instanceof PackageOperation.Added) {
            packageName = ((PackageOperation.Added) packageOperation).getPackageName();
        } else if (packageOperation instanceof PackageOperation.Removed) {
            packageName = ((PackageOperation.Removed) packageOperation).getPackageName();
        } else {
            packageName = packageOperation instanceof PackageOperation.Changed ? ((PackageOperation.Changed) packageOperation).getPackageName() : "";
        }
        u1 u1Var = this.f11875e;
        boolean zD = gi.k.d(packageName, u1Var.f12001q);
        mm.n nVar = mm.n.f17980a;
        if (!zD) {
            return nVar;
        }
        int i6 = u1Var.f12002r;
        u1Var.f12002r = i6 + 1;
        Object objEmit = u1Var.f11735j.emit(Boxing.boxInt(i6), continuation);
        return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : nVar;
    }
}
