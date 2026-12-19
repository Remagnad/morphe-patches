package hj;

import android.content.Context;
import android.content.res.Configuration;
import android.view.View;
import androidx.lifecycle.ViewModelLazy;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import java.util.List;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class e0 extends HoneyPot {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySharedData f13720e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneySystemSource f13721h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f13722i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ViewModelLazy f13723j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f13724k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public g0 f13725l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public e0(Context context, HoneySharedData honeySharedData, HoneySystemSource honeySystemSource) {
        super(context, null, 2, null);
        gi.k.m(context, "context");
        gi.k.m(honeySharedData, "sharedData");
        gi.k.m(honeySystemSource, "systemSource");
        this.f13720e = honeySharedData;
        this.f13721h = honeySystemSource;
        this.f13722i = "AppsEdge.AppsEdgePot";
        d0 d0Var = new d0(this);
        this.f13723j = new ViewModelLazy(kotlin.jvm.internal.a0.a(AppsEdgeViewModel.class), new r9.l(this, 27), d0Var, null, 8, null);
        this.f13724k = true;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View createView() {
        LogTagBuildersKt.info(this, "createView()");
        List<Object> data = getHoneyData().getData();
        if (data != null && (!data.isEmpty()) && gi.k.d(data.get(0), 1)) {
            this.f13724k = false;
        }
        g0 g0Var = new g0(getContext(), this.f13720e, this.f13721h, this, (AppsEdgeViewModel) this.f13723j.getValue(), this.f13724k);
        this.f13725l = g0Var;
        return g0Var;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f13722i;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void onViewCreated() {
        super.onViewCreated();
        g0 g0Var = this.f13725l;
        if (g0Var != null) {
            z zVar = g0Var.f13733i;
            zVar.j(((Number) zVar.f13824h.f7784y.getValue()).intValue(), false);
            if (zVar.f13826j) {
                return;
            }
            zVar.f13838v = ((Number) zVar.f13824h.f7784y.getValue()).intValue();
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void updateData(HoneyData honeyData) {
        g0 g0Var;
        gi.k.m(honeyData, "honeyData");
        super.updateData(honeyData);
        List<Object> data = honeyData.getData();
        if (!gi.k.d(data != null ? data.get(0) : null, "config_changed") || (g0Var = this.f13725l) == null) {
            return;
        }
        Configuration configuration = getContext().getResources().getConfiguration();
        gi.k.l(configuration, "context.resources.configuration");
        g0Var.a(configuration, null);
    }
}
