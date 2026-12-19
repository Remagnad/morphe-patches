package hb;

import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.ui.common.model.PackageEventOperator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ i0 f13106e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ List f13107h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ PackageOperation f13108i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(i0 i0Var, List list, PackageOperation packageOperation, Continuation continuation) {
        super(2, continuation);
        this.f13106e = i0Var;
        this.f13107h = list;
        this.f13108i = packageOperation;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new k(this.f13106e, this.f13107h, this.f13108i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        k kVar = (k) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        kVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        kotlin.jvm.internal.v vVar = new kotlin.jvm.internal.v();
        i0 i0Var = this.f13106e;
        PackageEventOperator packageEventOperatorG0 = i0Var.g0();
        PackageOperation packageOperation = this.f13108i;
        a2.c cVar = new a2.c(21, i0Var, vVar);
        g gVar = new g(4, i0Var);
        packageEventOperatorG0.handleShortcutChanged(this.f13107h, (PackageOperation.ShortcutChanged) packageOperation, cVar, gVar);
        if (vVar.f16615e) {
            i0.d(i0Var);
        }
        i0Var.f13084p0.invoke(uh.a.O(((PackageOperation.ShortcutChanged) packageOperation).getPackageName()));
        return mm.n.f17980a;
    }
}
