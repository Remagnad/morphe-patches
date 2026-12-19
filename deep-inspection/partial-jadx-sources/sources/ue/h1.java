package ue;

import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.launcher.AppUsageLimitCompat;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import java.time.Duration;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class h1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23863e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskViewModel f23864h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ee.b f23865i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h1(ee.b bVar, TaskViewModel taskViewModel, Continuation continuation) {
        super(2, continuation);
        this.f23864h = taskViewModel;
        this.f23865i = bVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h1(this.f23865i, this.f23864h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0053  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Duration durationOfMillis;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23863e;
        ee.b bVar = this.f23865i;
        TaskViewModel taskViewModel = this.f23864h;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineDispatcher coroutineDispatcher = taskViewModel.f7361l;
            g1 g1Var = new g1(bVar, taskViewModel, null);
            this.f23863e = 1;
            obj = BuildersKt.withContext(coroutineDispatcher, g1Var, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        AppUsageLimitCompat appUsageLimitCompat = (AppUsageLimitCompat) obj;
        MutableLiveData mutableLiveData = bVar.f9710f;
        if (appUsageLimitCompat != null) {
            long usageRemaining = appUsageLimitCompat.getUsageRemaining();
            taskViewModel.getClass();
            if (usageRemaining > 60000) {
                long j10 = 60000;
                usageRemaining = (((usageRemaining + j10) - 1) / j10) * j10;
            }
            durationOfMillis = Duration.ofMillis(usageRemaining);
            if (durationOfMillis == null) {
                durationOfMillis = Duration.ZERO;
            }
        } else {
            durationOfMillis = Duration.ZERO;
        }
        mutableLiveData.setValue(durationOfMillis);
        return mm.n.f17980a;
    }
}
