package oc;

import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ s f18900e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(s sVar, Continuation continuation) {
        super(2, continuation);
        this.f18900e = sVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new p(this.f18900e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((p) create((String) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        s sVar = this.f18900e;
        boolean z2 = sVar.f18921z;
        mm.n nVar = mm.n.f17980a;
        if (z2) {
            sVar.f18921z = false;
            return nVar;
        }
        if (dn.n.K0((String) sVar.d().f7054n.getValue()).toString().length() == 0) {
            Honey honey = sVar.f18910n;
            if (honey != null) {
                honey.updateData(new HoneyData(sVar.f18911o, uh.a.O(OverlayAppsHelper.DATA_RESET_SEARCH), null, null, 12, null));
            }
        } else {
            Honey honey2 = sVar.f18910n;
            if (honey2 != null) {
                honey2.updateData(new HoneyData(sVar.f18911o, uh.a.P(OverlayAppsHelper.DATA_SEARCH, dn.n.K0((String) sVar.d().f7054n.getValue()).toString()), null, null, 12, null));
            }
        }
        return nVar;
    }
}
