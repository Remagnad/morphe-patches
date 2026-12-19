package t8;

import com.honeyspace.core.repository.e1;
import com.honeyspace.sdk.source.entity.OverviewEvent;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class l extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22838e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ u f22839h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f22840i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ boolean f22841j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(u uVar, boolean z2, boolean z3, Continuation continuation) {
        super(2, continuation);
        this.f22839h = uVar;
        this.f22840i = z2;
        this.f22841j = z3;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new l(this.f22839h, this.f22840i, this.f22841j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((l) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22838e;
        if (i6 == 0) {
            uh.a.l0(obj);
            e1 e1VarA0 = this.f22839h.a0();
            OverviewEvent.OverviewHidden overviewHidden = new OverviewEvent.OverviewHidden(this.f22840i, this.f22841j);
            this.f22838e = 1;
            if (e1VarA0.invokeEvent(overviewHidden, this) == coroutine_suspended) {
                return coroutine_suspended;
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
