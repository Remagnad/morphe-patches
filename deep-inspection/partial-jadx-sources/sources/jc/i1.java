package jc;

import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class i1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15291e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ um.a f15292h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f15293i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15294j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ boolean f15295k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i1(um.a aVar, boolean z2, HotseatViewModel hotseatViewModel, boolean z3, Continuation continuation) {
        super(2, continuation);
        this.f15292h = aVar;
        this.f15293i = z2;
        this.f15294j = hotseatViewModel;
        this.f15295k = z3;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new i1(this.f15292h, this.f15293i, this.f15294j, this.f15295k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((i1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15291e;
        if (i6 == 0) {
            uh.a.l0(obj);
            um.a aVar = this.f15292h;
            if (aVar != null) {
                aVar.mo181invoke();
            }
            if (!this.f15293i) {
                MutableSharedFlow mutableSharedFlow = this.f15294j.N;
                Boolean boolBoxBoolean = Boxing.boxBoolean(this.f15295k);
                this.f15291e = 1;
                if (mutableSharedFlow.emit(boolBoxBoolean, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
