package fd;

import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.MainCoroutineDispatcher;

/* JADX INFO: loaded from: classes2.dex */
public final class r extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11121e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y f11122h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f11123i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(View view, y yVar, Continuation continuation) {
        super(2, continuation);
        this.f11122h = yVar;
        this.f11123i = view;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new r(this.f11123i, this.f11122h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((r) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f11121e;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        this.f11121e = 1;
        if (DelayKt.delay(400L, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        y yVar = this.f11122h;
        Job job = yVar.f11172t;
        if (job != null && job.isActive()) {
            LogTagBuildersKt.info(yVar, "Drag exited and Removed Item position=" + yVar.f11175x + " ");
            MainCoroutineDispatcher main = Dispatchers.getMain();
            q qVar = new q(this.f11123i, yVar, null);
            this.f11121e = 2;
            if (BuildersKt.withContext(main, qVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return mm.n.f17980a;
    }
}
