package hc;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.whitebg.WhiteBgColorUpdater;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class x0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f13550e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ q1 f13551h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x0(q1 q1Var, Continuation continuation) {
        super(2, continuation);
        this.f13551h = q1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        x0 x0Var = new x0(this.f13551h, continuation);
        x0Var.f13550e = ((Boolean) obj).booleanValue();
        return x0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        x0 x0Var = (x0) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        x0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IconStyle iconStyle;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        String str = "get white bg flag darkFont=" + this.f13550e;
        q1 q1Var = this.f13551h;
        LogTagBuildersKt.info(q1Var, str);
        HotseatViewModel hotseatViewModelK = q1Var.k();
        fc.m mVar = (fc.m) hotseatViewModelK.K().getValue();
        if (mVar != null && (iconStyle = mVar.f11011i) != null) {
            WhiteBgColorUpdater whiteBgColorUpdater = hotseatViewModelK.whiteBgColorUpdater;
            if (whiteBgColorUpdater == null) {
                gi.k.Z("whiteBgColorUpdater");
                throw null;
            }
            whiteBgColorUpdater.changeWhiteBgTextColor(iconStyle, 1);
            Iterator it = hotseatViewModelK.P.iterator();
            while (it.hasNext()) {
                IconItem iconItemB = ((fc.i) it.next()).b();
                if (!(iconItemB instanceof IconItem)) {
                    iconItemB = null;
                }
                if (iconItemB != null) {
                    iconItemB.getStyle().setValue(iconStyle);
                }
            }
        }
        return mm.n.f17980a;
    }
}
