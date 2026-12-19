package hd;

import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13588e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f13589h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ long f13590i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ StackedWidgetViewModel f13591j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(long j10, StackedWidgetViewModel stackedWidgetViewModel, Continuation continuation) {
        super(2, continuation);
        this.f13590i = j10;
        this.f13591j = stackedWidgetViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b bVar = new b(this.f13590i, this.f13591j, continuation);
        bVar.f13589h = obj;
        return bVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CoroutineScope coroutineScope;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13588e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope2 = (CoroutineScope) this.f13589h;
            this.f13589h = coroutineScope2;
            this.f13588e = 1;
            if (DelayKt.delay(this.f13590i, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            coroutineScope = coroutineScope2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            coroutineScope = (CoroutineScope) this.f13589h;
            uh.a.l0(obj);
        }
        if (CoroutineScopeKt.isActive(coroutineScope)) {
            StackedWidgetViewModel stackedWidgetViewModel = this.f13591j;
            stackedWidgetViewModel.f7127e0 = null;
            stackedWidgetViewModel.u();
        }
        return n.f17980a;
    }
}
