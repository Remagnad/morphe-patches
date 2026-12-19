package hc;

import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public kotlin.jvm.internal.z f13279e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f13280h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.z f13281i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ k f13282j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(kotlin.jvm.internal.z zVar, k kVar, Continuation continuation) {
        super(2, continuation);
        this.f13281i = zVar;
        this.f13282j = kVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new g(this.f13281i, this.f13282j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        kotlin.jvm.internal.z zVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13280h;
        if (i6 == 0) {
            uh.a.l0(obj);
            k kVar = this.f13282j;
            HotseatViewModel hotseatViewModel = kVar.f13359j;
            int itemId = kVar.f13356e.getItemId();
            kotlin.jvm.internal.z zVar2 = this.f13281i;
            this.f13279e = zVar2;
            this.f13280h = 1;
            obj = hotseatViewModel.H(itemId, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            zVar = zVar2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            zVar = this.f13279e;
            uh.a.l0(obj);
        }
        zVar.f16619e = obj;
        return mm.n.f17980a;
    }
}
