package jc;

import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class x extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15426e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ PackageOperation f15427h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x(HotseatViewModel hotseatViewModel, PackageOperation packageOperation, Continuation continuation) {
        super(2, continuation);
        this.f15426e = hotseatViewModel;
        this.f15427h = packageOperation;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new x(this.f15426e, this.f15427h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        x xVar = (x) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        xVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f15426e.q(((PackageOperation.ShortcutChanged) this.f15427h).getPackageName());
        return mm.n.f17980a;
    }
}
