package l8;

import android.app.Activity;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ActivityExtensionKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f16753e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ g f16754h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Activity f16755i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f16756j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(g gVar, Activity activity, int i6, Continuation continuation) {
        super(2, continuation);
        this.f16754h = gVar;
        this.f16755i = activity;
        this.f16756j = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f(this.f16754h, this.f16755i, this.f16756j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f16753e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f16753e = 1;
            if (DelayKt.delay(1500L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        g gVar = this.f16754h;
        if (!gVar.isRecentsVisible() && !gVar.isLauncherVisible()) {
            ActivityExtensionKt.setTrim(this.f16755i, this.f16756j);
            LogTagBuildersKt.info(gVar, "runTrim");
        }
        gVar.f16764n = null;
        return n.f17980a;
    }
}
