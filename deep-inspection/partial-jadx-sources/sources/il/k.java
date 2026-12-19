package il;

import android.content.Context;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.sec.android.app.launcher.bnr.SmartSwitchReceiver;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f14577e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SmartSwitchReceiver f14578h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Context f14579i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(SmartSwitchReceiver smartSwitchReceiver, Context context, Continuation continuation) {
        super(2, continuation);
        this.f14578h = smartSwitchReceiver;
        this.f14579i = context;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new k(this.f14578h, this.f14579i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f14577e;
        if (i6 == 0) {
            uh.a.l0(obj);
            Context context = this.f14579i;
            SmartSwitchReceiver smartSwitchReceiver = this.f14578h;
            LogTagBuildersKt.infoToFile$default(smartSwitchReceiver, context, smartSwitchReceiver.f8143l, "Rebuild by SmartSwitch", null, 8, null);
            q8.g gVar = smartSwitchReceiver.honeySpaceComponentManager;
            if (gVar == null) {
                gi.k.Z("honeySpaceComponentManager");
                throw null;
            }
            this.f14577e = 1;
            if (HoneyGeneratedComponentManager.DefaultImpls.rebuildComponent$default(gVar, 0, this, 1, null) == coroutine_suspended) {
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
