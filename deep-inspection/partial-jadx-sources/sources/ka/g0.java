package ka;

import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistSharedViewModel;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class g0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f16262e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16263h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ga.c f16264i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g0(ga.c cVar, y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16263h = y1Var;
        this.f16264i = cVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        g0 g0Var = new g0(this.f16264i, this.f16263h, continuation);
        g0Var.f16262e = ((Boolean) obj).booleanValue();
        return g0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g0) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code restructure failed: missing block: B:15:0x003a, code lost:
    
        if (r1 > (r7.T0 ? r7.M : r7.L)) goto L16;
     */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f16262e;
        y1 y1Var = this.f16263h;
        ApplistSharedViewModel applistSharedViewModelG = y1Var.g();
        DeviceStatusSource deviceStatusSource = applistSharedViewModelG.deviceStatusSource;
        if (deviceStatusSource == null) {
            gi.k.Z("deviceStatusSource");
            throw null;
        }
        boolean zIsMainState$default = DeviceStatusSource.DefaultImpls.isMainState$default(deviceStatusSource, false, 1, null);
        Integer[] numArr = applistSharedViewModelG.f6627e;
        int iIntValue = (zIsMainState$default ? numArr[0] : numArr[1]).intValue();
        mm.n nVar = mm.n.f17980a;
        if (!z2) {
            if (iIntValue != -1) {
                ApplistViewModel applistViewModelH = y1Var.h();
            }
            return nVar;
        }
        if (iIntValue != -1) {
            ga.c cVar = this.f16264i;
            cVar.f12092h.getFrViewModel().updateCurrentPage(iIntValue);
            cVar.f12092h.snapToPage(iIntValue);
        }
        return nVar;
    }
}
