package xc;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.recentscreen.viewmodel.RecentscreenViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25406e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ boolean f25407h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ RecentscreenViewModel f25408i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(RecentscreenViewModel recentscreenViewModel, Continuation continuation) {
        super(2, continuation);
        this.f25408i = recentscreenViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e eVar = new e(this.f25408i, continuation);
        eVar.f25407h = ((Boolean) obj).booleanValue();
        return eVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f25406e;
        if (i6 == 0) {
            uh.a.l0(obj);
            boolean z2 = this.f25407h;
            RecentscreenViewModel recentscreenViewModel = this.f25408i;
            LogTagBuildersKt.info(recentscreenViewModel, "isSuggestedAppsEnabled: " + z2);
            recentscreenViewModel.f7069i.setValue(Boxing.boxBoolean(z2));
            if (!((Boolean) recentscreenViewModel.f7069i.getValue()).booleanValue()) {
                sf.f fVar = recentscreenViewModel.f7070j;
                Integer numBoxInt = Boxing.boxInt(0);
                this.f25406e = 1;
                if (fVar.emit(numBoxInt, this) == coroutine_suspended) {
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
