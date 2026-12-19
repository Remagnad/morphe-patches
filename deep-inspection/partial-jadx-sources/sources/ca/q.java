package ca;

import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.RepeatOnLifecycleKt;
import com.honeyspace.search.ui.setting.SearchLocationSettingActivity;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class q extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f4335e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SearchLocationSettingActivity f4336h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(SearchLocationSettingActivity searchLocationSettingActivity, Continuation continuation) {
        super(2, continuation);
        this.f4336h = searchLocationSettingActivity;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new q(this.f4336h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((q) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f4335e;
        if (i6 == 0) {
            uh.a.l0(obj);
            SearchLocationSettingActivity searchLocationSettingActivity = this.f4336h;
            Lifecycle lifecycle = searchLocationSettingActivity.getLifecycle();
            gi.k.l(lifecycle, "lifecycle");
            Lifecycle.State state = Lifecycle.State.STARTED;
            p pVar = new p(searchLocationSettingActivity, null);
            this.f4335e = 1;
            if (RepeatOnLifecycleKt.repeatOnLifecycle(lifecycle, state, pVar, this) == coroutine_suspended) {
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
