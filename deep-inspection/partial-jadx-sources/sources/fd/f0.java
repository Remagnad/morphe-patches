package fd;

import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetFastRecyclerView;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class f0 extends kotlin.jvm.internal.j implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11052e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f0(int i6, Object obj) {
        super(0, obj, v0.class, "handleDropCancelForDragOutItem", "handleDropCancelForDragOutItem()V");
        this.f11052e = i6;
        if (i6 != 1) {
        } else {
            super(0, obj, v0.class, "handleDropForDragOutItem", "handleDropForDragOutItem()V");
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        switch (this.f11052e) {
            case 0:
                invoke();
                break;
            default:
                invoke();
                break;
        }
        return nVar;
    }

    public final void invoke() {
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        switch (this.f11052e) {
            case 0:
                v0 v0Var = (v0) this.receiver;
                LogTagBuildersKt.info(v0Var, "Id=" + v0Var.e().f7145r + " handleDropCancelForDragOutItem");
                StackedWidgetViewModel stackedWidgetViewModelE = v0Var.e();
                int size = stackedWidgetViewModelE.f7150x.size();
                int size2 = ((ad.e) stackedWidgetViewModelE.f7129h).f403e.getHoneyData(ContainerType.STACK_WIDGET, stackedWidgetViewModelE.f7145r).size();
                LogTagBuildersKt.info(stackedWidgetViewModelE, "itemId=" + stackedWidgetViewModelE.f7145r + " isChildWidgetPopped - poppedStackedWidgetChildContent: " + stackedWidgetViewModelE.f7140m0 + ", childItemsCount: " + size + ", childCountFromRepository: " + size2);
                cd.e eVar = stackedWidgetViewModelE.f7140m0;
                if (((eVar == null || size2 == size) ? false : true) && eVar != null) {
                    cd.f fVar = eVar.f4532a;
                    LogTagBuildersKt.info(stackedWidgetViewModelE, "pushPoppedWidget rank=" + fVar.f4541m);
                    MutableLiveData mutableLiveData = stackedWidgetViewModelE.W;
                    mutableLiveData.setValue(Boolean.TRUE);
                    stackedWidgetViewModelE.c(fVar.f4541m, eVar.f4533b, fVar);
                    mutableLiveData.setValue(Boolean.FALSE);
                }
                v0Var.j();
                bd.c cVar = v0Var.f11150r;
                if (cVar != null && (stackedWidgetFastRecyclerView = cVar.f3756h) != null) {
                    stackedWidgetFastRecyclerView.resetScroll();
                    break;
                }
                break;
            default:
                v0 v0Var2 = (v0) this.receiver;
                LogTagBuildersKt.info(v0Var2, "Id=" + v0Var2.e().f7145r + " handleDropForDragOutItem");
                if (v0Var2.e().r()) {
                    v0Var2.e().v();
                }
                break;
        }
    }
}
