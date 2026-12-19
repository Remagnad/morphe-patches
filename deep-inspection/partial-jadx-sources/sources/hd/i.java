package hd;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.ui.common.Outcome;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13606e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ StackedWidgetViewModel f13607h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f13608i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(StackedWidgetViewModel stackedWidgetViewModel, int i6, Continuation continuation) {
        super(2, continuation);
        this.f13607h = stackedWidgetViewModel;
        this.f13608i = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        i iVar = new i(this.f13607h, this.f13608i, continuation);
        iVar.f13606e = obj;
        return iVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        i iVar = (i) create((Outcome) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        iVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Outcome outcome = (Outcome) this.f13606e;
        if (!(outcome instanceof Outcome.Start)) {
            boolean z2 = outcome instanceof Outcome.Success;
            int i6 = this.f13608i;
            StackedWidgetViewModel stackedWidgetViewModel = this.f13607h;
            if (z2) {
                LogTagBuildersKt.info(stackedWidgetViewModel, i6 + " load success");
                ItemData itemData = (ItemData) ((Outcome.Success) outcome).getData();
                if (itemData != null) {
                    cd.g gVar = new cd.g(itemData.getId(), itemData.getSpanX(), itemData.getSpanY(), itemData.getOptions() == 1, itemData.getRank());
                    stackedWidgetViewModel.U.setValue(Boolean.valueOf(gVar.f4549e));
                    stackedWidgetViewModel.f7146s = gVar;
                }
            } else if (outcome instanceof Outcome.Failure) {
                LogTagBuildersKt.info(stackedWidgetViewModel, i6 + " load failed");
            } else if (!(outcome instanceof Outcome.Progress)) {
                boolean z3 = outcome instanceof Outcome.PartialComplete;
            }
        }
        return n.f17980a;
    }
}
