package ma;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.Outcome;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class c1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ApplistViewModel f17573e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Iterator f17574h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f17575i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17576j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c1(ApplistViewModel applistViewModel, Continuation continuation) {
        super(2, continuation);
        this.f17576j = applistViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c1(this.f17576j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Iterator it;
        ApplistViewModel applistViewModel;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17575i;
        ApplistViewModel applistViewModel2 = this.f17576j;
        if (i6 == 0) {
            uh.a.l0(obj);
            it = applistViewModel2.S1.iterator();
            applistViewModel = applistViewModel2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            it = this.f17574h;
            applistViewModel = this.f17573e;
            uh.a.l0(obj);
        }
        while (it.hasNext()) {
            Outcome outcome = (Outcome) it.next();
            LogTagBuildersKt.info(applistViewModel, "runPendingTasks: outcome = " + outcome);
            ha.r rVar = applistViewModel.f6699x;
            this.f17573e = applistViewModel;
            this.f17574h = it;
            this.f17575i = 1;
            if (ApplistViewModel.g(applistViewModel, outcome, rVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        applistViewModel2.S1.clear();
        return mm.n.f17980a;
    }
}
