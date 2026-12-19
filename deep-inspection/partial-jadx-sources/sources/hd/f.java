package hd;

import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13600e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f13601h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ StackedWidgetViewModel f13602i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(StackedWidgetViewModel stackedWidgetViewModel, Continuation continuation) {
        super(2, continuation);
        this.f13602i = stackedWidgetViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        f fVar = new f(this.f13602i, continuation);
        fVar.f13601h = obj;
        return fVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f) create((PackageOperation) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13600e;
        n nVar = n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            PackageOperation packageOperation = (PackageOperation) this.f13601h;
            StackedWidgetViewModel stackedWidgetViewModel = this.f13602i;
            if (!gi.k.d(stackedWidgetViewModel.f7151y.getValue(), Boxing.boxBoolean(true))) {
                stackedWidgetViewModel.f7135k.pendingPackageOperation(packageOperation);
                return nVar;
            }
            this.f13600e = 1;
            if (StackedWidgetViewModel.a(stackedWidgetViewModel, packageOperation, this) == coroutine_suspended) {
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
