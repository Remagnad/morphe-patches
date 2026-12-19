package s8;

import android.app.ActivityManager;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ k f22035e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ActivityManager.RunningTaskInfo f22036h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(k kVar, ActivityManager.RunningTaskInfo runningTaskInfo, Continuation continuation) {
        super(2, continuation);
        this.f22035e = kVar;
        this.f22036h = runningTaskInfo;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new g(this.f22035e, this.f22036h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        g gVar = (g) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        gVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        k kVar = this.f22035e;
        LogTagBuildersKt.info(kVar, "onRunningTaskVanished");
        Iterator it = kVar.f22047m.iterator();
        while (it.hasNext()) {
            ((g5.g) it.next()).f(this.f22036h);
        }
        return mm.n.f17980a;
    }
}
