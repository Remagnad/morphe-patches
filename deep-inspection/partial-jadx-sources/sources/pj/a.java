package pj;

import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.ui.common.ModelFeature;
import com.samsung.app.honeyspace.edge.appsedge.ui.setting.viewmodel.AvailableListViewModel;
import java.util.LinkedHashMap;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowKt;
import lj.m;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f20390e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AvailableListViewModel f20391h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(AvailableListViewModel availableListViewModel, Continuation continuation) {
        super(2, continuation);
        this.f20391h = availableListViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        a aVar = new a(this.f20391h, continuation);
        aVar.f20390e = ((Number) obj).intValue();
        return aVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        a aVar = (a) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        n nVar = n.f17980a;
        aVar.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0033  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        String str;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f20390e;
        AvailableListViewModel availableListViewModel = this.f20391h;
        m mVar = (m) availableListViewModel.f7788h;
        mVar.getClass();
        availableListViewModel.h(FlowKt.flow(new lj.c(mVar, i6, null)));
        SALoggingUtils sALoggingUtils = SALoggingUtils.INSTANCE;
        if (ModelFeature.Companion.isFoldModel()) {
            boolean z2 = ki.c.f16551a;
            if (ki.b.a()) {
                str = "EG_202_S1";
            } else {
                str = "EG_202";
            }
        } else {
            str = "EG_202";
        }
        sALoggingUtils.sendEvent(str, (12 & 2) != 0 ? "" : "EG_2072", (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : null);
        return n.f17980a;
    }
}
