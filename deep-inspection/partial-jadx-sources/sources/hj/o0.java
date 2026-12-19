package hj;

import android.view.View;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.ui.LongLongClickOperator;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class o0 extends LongLongClickOperator implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f13781e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o0(AppsEdgeViewModel appsEdgeViewModel, View view) {
        super(ViewExtensionKt.getViewScope(view));
        gi.k.m(appsEdgeViewModel, "viewModel");
        this.f13781e = "AppsEdge.ContainerDrag";
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f13781e;
    }
}
