package ka;

import com.google.android.material.tabs.TabLayout;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistFastRecyclerView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final class f0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f16254e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16255h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ HoneyState f16256i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f0(y1 y1Var, HoneyState honeyState, Continuation continuation) {
        super(2, continuation);
        this.f16255h = y1Var;
        this.f16256i = honeyState;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f0(this.f16255h, this.f16256i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f16254e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f16254e = 1;
            if (DelayKt.delay(2000L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        y1 y1Var = this.f16255h;
        ApplistFastRecyclerView applistFastRecyclerView = y1Var.A;
        if (applistFastRecyclerView == null) {
            gi.k.Z("applistFastRecyclerView");
            throw null;
        }
        Job showPageIndicatorJob = applistFastRecyclerView.getShowPageIndicatorJob();
        if ((showPageIndicatorJob == null || showPageIndicatorJob.isActive()) ? false : true) {
            ga.c cVar = y1Var.f16424v;
            if (cVar == null) {
                gi.k.Z("applistContainerBinding");
                throw null;
            }
            TabLayout tabLayout = cVar.f12094j.f12100e;
            HoneyState honeyState = this.f16256i;
            tabLayout.setVisibility(((honeyState instanceof AppScreen.Grid ? true : gi.k.d(honeyState, AppScreen.Drag.INSTANCE)) || !gi.k.d(y1Var.h().P0.getValue(), Boxing.boxBoolean(true))) ? 8 : 0);
        }
        return mm.n.f17980a;
    }
}
