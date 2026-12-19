package s8;

import android.app.ActivityManager;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ k f22033e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ActivityManager.RunningTaskInfo f22034h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(k kVar, ActivityManager.RunningTaskInfo runningTaskInfo, Continuation continuation) {
        super(2, continuation);
        this.f22033e = kVar;
        this.f22034h = runningTaskInfo;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f(this.f22033e, this.f22034h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f fVar = (f) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        fVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        k kVar = this.f22033e;
        LogTagBuildersKt.info(kVar, "onRunningTaskAppeared");
        Iterator it = kVar.f22047m.iterator();
        while (it.hasNext()) {
            ((g5.g) it.next()).x(this.f22034h);
        }
        return mm.n.f17980a;
    }
}
