package hd;

import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13610e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ StackedWidgetViewModel f13611h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f13612i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(StackedWidgetViewModel stackedWidgetViewModel, int i6, Continuation continuation) {
        super(2, continuation);
        this.f13611h = stackedWidgetViewModel;
        this.f13612i = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new k(this.f13611h, this.f13612i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13610e;
        StackedWidgetViewModel stackedWidgetViewModel = this.f13611h;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow mutableSharedFlow = stackedWidgetViewModel.Y;
            Integer numBoxInt = Boxing.boxInt(this.f13612i);
            this.f13610e = 1;
            if (mutableSharedFlow.emit(numBoxInt, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        cd.g gVar = stackedWidgetViewModel.f7146s;
        if (gVar != null) {
            gVar.f4548d = -1;
        }
        return n.f17980a;
    }
}
