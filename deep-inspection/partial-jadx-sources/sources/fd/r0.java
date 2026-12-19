package fd;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.source.entity.UpdateStackedWidgetEventData;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class r0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f11124e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ v0 f11125h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r0(v0 v0Var, Continuation continuation) {
        super(2, continuation);
        this.f11125h = v0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        r0 r0Var = new r0(this.f11125h, continuation);
        r0Var.f11124e = obj;
        return r0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((r0) create((UpdateStackedWidgetEventData) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        StackedWidgetViewModel stackedWidgetViewModelE;
        cd.g gVar;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int id2 = ((UpdateStackedWidgetEventData) this.f11124e).getId();
        v0 v0Var = this.f11125h;
        int id3 = v0Var.getHoneyData().getId();
        mm.n nVar = mm.n.f17980a;
        if (id2 == id3 && (gVar = (stackedWidgetViewModelE = v0Var.e()).f7146s) != null) {
            LogTagBuildersKt.info(stackedWidgetViewModelE, "id=" + stackedWidgetViewModelE.f7145r + " is updated");
            int i6 = stackedWidgetViewModelE.f7145r;
            ad.e eVar = (ad.e) stackedWidgetViewModelE.f7129h;
            eVar.getClass();
            HoneyDataSource honeyDataSource = eVar.f403e;
            ItemData honeyData = honeyDataSource.getHoneyData(i6);
            if (honeyData != null) {
                honeyData.setSpanX(gVar.f4546b);
                honeyData.setSpanY(gVar.f4547c);
                honeyDataSource.updateItem(honeyData);
            }
            Iterator it = stackedWidgetViewModelE.w.iterator();
            while (it.hasNext()) {
                eVar.c(((cd.e) it.next()).f4532a, stackedWidgetViewModelE.f7145r);
            }
        }
        return nVar;
    }
}
