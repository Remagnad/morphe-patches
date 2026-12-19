package jc;

import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class u extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public kotlin.jvm.internal.z f15409e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f15410h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.z f15411i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15412j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f15413k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(kotlin.jvm.internal.z zVar, HotseatViewModel hotseatViewModel, int i6, Continuation continuation) {
        super(2, continuation);
        this.f15411i = zVar;
        this.f15412j = hotseatViewModel;
        this.f15413k = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new u(this.f15411i, this.f15412j, this.f15413k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((u) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        kotlin.jvm.internal.z zVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15410h;
        if (i6 == 0) {
            uh.a.l0(obj);
            gc.a aVar = this.f15412j.f6992k;
            kotlin.jvm.internal.z zVar2 = this.f15411i;
            this.f15409e = zVar2;
            this.f15410h = 1;
            obj = ((dc.m) aVar).d(this.f15413k, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            zVar = zVar2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            zVar = this.f15409e;
            uh.a.l0(obj);
        }
        zVar.f16619e = obj;
        return mm.n.f17980a;
    }
}
