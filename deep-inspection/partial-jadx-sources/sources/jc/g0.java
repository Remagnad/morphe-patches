package jc;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.ExternalMethodTarget;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class g0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f15263e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15264h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g0(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15264h = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        g0 g0Var = new g0(this.f15264h, continuation);
        g0Var.f15263e = obj;
        return g0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g0) create((ExternalMethodEvent) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        ExternalMethodEvent externalMethodEvent = (ExternalMethodEvent) this.f15263e;
        ExternalMethodTarget target = externalMethodEvent.getTarget();
        ExternalMethodTarget externalMethodTarget = ExternalMethodTarget.HOTSEAT;
        mm.n nVar = mm.n.f17980a;
        if (target != externalMethodTarget) {
            return nVar;
        }
        int i6 = f0.f15254a[externalMethodEvent.getActionType().ordinal()];
        HotseatViewModel hotseatViewModel = this.f15264h;
        if (i6 != 1) {
            if (i6 != 2) {
                LogTagBuildersKt.warn(hotseatViewModel, "not supported ExternalMethodActionType. " + externalMethodEvent);
            } else {
                int[] intList = externalMethodEvent.getIntList(ExternalMethodEvent.ID_LIST);
                List listL1 = intList != null ? nm.j.l1(intList) : nm.o.f18313e;
                if (!listL1.isEmpty()) {
                    hotseatViewModel.P.removeIf(new com.honeyspace.ui.common.widget.d(13, new t.a(listL1, 2)));
                    HotseatViewModel.U(hotseatViewModel, hotseatViewModel.L);
                }
            }
        } else {
            if (hotseatViewModel.f6994l.getHoneyData(externalMethodEvent.getItemId()) == null) {
                LogTagBuildersKt.warn(hotseatViewModel, "not supported ExternalMethodActionType. " + externalMethodEvent);
                return nVar;
            }
            HotseatViewModel.U(hotseatViewModel, hotseatViewModel.L);
        }
        LogTagBuildersKt.info(hotseatViewModel, "externalMethodEventSource " + externalMethodEvent);
        return nVar;
    }
}
