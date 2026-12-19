package com.honeyspace.ui.honeypots.workspace.presentation;

import android.content.Context;
import android.graphics.drawable.GradientDrawable;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingUtil;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.ui.common.minusonepage.MinusOnePageUtils;
import com.honeyspace.ui.common.minusonepage.ResourceData;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import com.sec.android.app.launcher.R;
import gi.k;
import ie.a1;
import kf.c;
import kf.e;
import kf.f;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.StateFlow;
import lf.r;
import mm.j;
import nm.m;
import of.n;
import of.o;

/* JADX INFO: loaded from: classes2.dex */
public final class MinusOneEditPage extends LinearLayout implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f7473e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final j f7474h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final j f7475i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final j f7476j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final j f7477k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final j f7478l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public MinusOneEditPage(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f7473e = "MinusOneEditPage";
        this.f7474h = k.G(new a1(context, 11));
        this.f7475i = k.G(new a1(context, 10));
        this.f7476j = k.G(new n(this, 0));
        this.f7477k = k.G(new n(this, 2));
        this.f7478l = k.G(new n(this, 1));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final c getBinding() {
        return (c) this.f7476j.getValue();
    }

    private final CommonSettingsDataSource getCommonDataSource() {
        return (CommonSettingsDataSource) this.f7475i.getValue();
    }

    private final WorkspaceFastRecyclerViewModel getFrvModel() {
        return (WorkspaceFastRecyclerViewModel) this.f7478l.getValue();
    }

    private final MinusOnePageUtils getMinusOnePageUtils() {
        return (MinusOnePageUtils) this.f7474h.getValue();
    }

    private final WorkspaceViewModel getViewModel() {
        return (WorkspaceViewModel) this.f7477k.getValue();
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f7473e;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        StateFlow stateFlowW;
        r rVar;
        super.onAttachedToWindow();
        FlowKt.launchIn(FlowKt.onEach(getCommonDataSource().getMediaPage(), new o(this, null)), ViewExtensionKt.getViewScope(this));
        for (ResourceData resourceData : m.W0(getMinusOnePageUtils().getResourceData().getValue())) {
            e eVar = (e) DataBindingUtil.inflate(LayoutInflater.from(getContext()), R.layout.minus_one_edit_page_content, this, true);
            eVar.c(resourceData);
            eVar.d(getViewModel());
            ((f) eVar).f16492n = getFrvModel();
        }
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(0);
        WorkspaceViewModel viewModel = getViewModel();
        if (viewModel != null && (stateFlowW = viewModel.W()) != null && (rVar = (r) stateFlowW.getValue()) != null) {
            int orientation = getOrientation();
            j jVar = rVar.V;
            if (orientation == 1) {
                gradientDrawable.setSize(0, ((Number) jVar.getValue()).intValue());
            } else {
                gradientDrawable.setSize(((Number) jVar.getValue()).intValue(), 0);
            }
        }
        setDividerDrawable(gradientDrawable);
    }
}
