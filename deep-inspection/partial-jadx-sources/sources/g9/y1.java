package g9;

import com.honeyspace.sdk.source.entity.PackageOperation;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes.dex */
public final class y1 implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ b2 f12051e;

    public y1(b2 b2Var) {
        this.f12051e = b2Var;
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
        b2 b2Var = this.f12051e;
        boolean zD = gi.k.d(packageName, b2Var.f11669r);
        mm.n nVar = mm.n.f17980a;
        if (!zD && !gi.k.d(packageName, b2Var.f11666o)) {
            return nVar;
        }
        int i6 = b2Var.f11672u;
        b2Var.f11672u = i6 + 1;
        Object objEmit = b2Var.f11735j.emit(Boxing.boxInt(i6), continuation);
        return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : nVar;
    }
}
