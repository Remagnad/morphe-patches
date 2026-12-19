package ka;

import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistSharedViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class h0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f16268e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16269h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h0(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16269h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        h0 h0Var = new h0(this.f16269h, continuation);
        h0Var.f16268e = ((Number) obj).intValue();
        return h0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        h0 h0Var = (h0) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        h0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f16268e;
        ApplistSharedViewModel applistSharedViewModelG = this.f16269h.g();
        DeviceStatusSource deviceStatusSource = applistSharedViewModelG.deviceStatusSource;
        if (deviceStatusSource == null) {
            gi.k.Z("deviceStatusSource");
            throw null;
        }
        boolean zIsMainState$default = DeviceStatusSource.DefaultImpls.isMainState$default(deviceStatusSource, false, 1, null);
        Integer[] numArr = applistSharedViewModelG.f6627e;
        if (zIsMainState$default) {
            numArr[0] = Integer.valueOf(i6);
        } else {
            numArr[1] = Integer.valueOf(i6);
        }
        return mm.n.f17980a;
    }
}
