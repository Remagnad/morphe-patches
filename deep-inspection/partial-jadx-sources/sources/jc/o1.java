package jc;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.Outcome;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class o1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15351e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f15352h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ RunningTaskViewModel f15353i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o1(RunningTaskViewModel runningTaskViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15353i = runningTaskViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        o1 o1Var = new o1(this.f15353i, continuation);
        o1Var.f15352h = obj;
        return o1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((o1) create((Outcome) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        RunningTaskViewModel runningTaskViewModel;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15351e;
        if (i6 == 0) {
            uh.a.l0(obj);
            Outcome outcome = (Outcome) this.f15352h;
            boolean z2 = outcome instanceof Outcome.Progress;
            RunningTaskViewModel runningTaskViewModel2 = this.f15353i;
            if (z2) {
                yc.g gVar = (yc.g) ((Outcome.Progress) outcome).getData();
                if (gVar != null) {
                    LogTagBuildersKt.info(runningTaskViewModel2, "Load RunningTasks - " + gVar.f26068i);
                    this.f15352h = runningTaskViewModel2;
                    this.f15351e = 1;
                    if (RunningTaskViewModel.a(runningTaskViewModel2, gVar, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    runningTaskViewModel = runningTaskViewModel2;
                }
            } else if (!(outcome instanceof Outcome.Success) && (outcome instanceof Outcome.Failure)) {
                LogTagBuildersKt.info(runningTaskViewModel2, "loading running task list failed");
                runningTaskViewModel2.f7038v.clear();
                runningTaskViewModel2.g();
            }
            return mm.n.f17980a;
        }
        if (i6 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        runningTaskViewModel = (RunningTaskViewModel) this.f15352h;
        uh.a.l0(obj);
        Iterator it = runningTaskViewModel.f7038v.iterator();
        while (it.hasNext()) {
            IconItem iconItem = ((yc.g) it.next()).f26073n;
            if (iconItem instanceof AppItem) {
                gi.k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                AppItem appItem = (AppItem) iconItem;
                appItem.getBadgeCount().postValue(Boxing.boxInt(runningTaskViewModel.f7028l.get(appItem.getComponent())));
            }
        }
        return mm.n.f17980a;
    }
}
