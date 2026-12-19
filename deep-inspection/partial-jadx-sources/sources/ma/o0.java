package ma;

import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class o0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17649e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f17650h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17651i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o0(ApplistViewModel applistViewModel, Continuation continuation) {
        super(2, continuation);
        this.f17651i = applistViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        o0 o0Var = new o0(this.f17651i, continuation);
        o0Var.f17650h = obj;
        return o0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((o0) create((PackageOperation) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17649e;
        mm.n nVar = mm.n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            PackageOperation packageOperation = (PackageOperation) this.f17650h;
            ApplistViewModel applistViewModel = this.f17651i;
            if (((Boolean) applistViewModel.G.getValue()).booleanValue() || (!applistViewModel.f6666l0.isEmpty())) {
                applistViewModel.f6656i.pendingPackageOperation(packageOperation);
                return nVar;
            }
            this.f17649e = 1;
            if (ApplistViewModel.f(applistViewModel, packageOperation, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return nVar;
    }
}
