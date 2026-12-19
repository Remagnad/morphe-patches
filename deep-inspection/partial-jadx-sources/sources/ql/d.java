package ql;

import android.content.Context;
import android.content.res.Configuration;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.AlignedPanelWindow;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyInfo;
import com.honeyspace.sdk.HoneyType;
import com.sec.android.app.launcher.R;
import gi.k;
import gl.q;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends AlignedPanelWindow implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final y8.b f21032e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f21033h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public View f21034i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(Context context, y8.b bVar, AlignedPanelWindow.Align align) {
        super(context, null, align, false, 10, null);
        k.m(bVar, "oneUiSpaceAccessor");
        k.m(align, "align");
        this.f21032e = bVar;
        this.f21033h = "PreviewWindowPanel";
    }

    @Override // com.honeyspace.common.ui.window.PanelWindow
    public final void destroy() {
        this.f21034i = null;
        super.destroy();
    }

    @Override // com.honeyspace.common.ui.window.AlignedPanelWindow
    public final View getAnchorView() {
        return this.f21034i;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f21033h;
    }

    @Override // com.honeyspace.common.ui.window.PanelWindow
    public final void onConfigurationChanged(Configuration configuration) {
        k.m(configuration, "newConfig");
        super.onConfigurationChanged(configuration);
        destroy();
    }

    @Override // com.honeyspace.common.ui.window.AlignedPanelWindow, com.honeyspace.common.ui.window.PanelWindow
    public final void onCreate(ViewGroup viewGroup) {
        k.m(viewGroup, "root");
        super.onCreate(viewGroup);
        View view = this.f21034i;
        y8.b bVar = this.f21032e;
        bVar.getClass();
        Honey honeyCreate = ((q) bVar.a()).getHoneyFactory().create(new HoneyInfo(null, null, HoneyType.PREVIEW_WINDOW.getType(), 1, null), new HoneyData(-1, uh.a.O(view), null, null, 12, null), this);
        if (honeyCreate != null) {
            LogTagBuildersKt.info(this, "honey : " + honeyCreate);
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2);
            layoutParams.gravity = 17;
            viewGroup.addView(honeyCreate.getView(), layoutParams);
            viewGroup.setClipToPadding(false);
            viewGroup.setClipChildren(false);
            viewGroup.setClipToOutline(false);
            int dimensionPixelSize = getContext().getResources().getDimensionPixelSize(R.dimen.preview_window_panel_shadow_padding);
            getRootView().setBackgroundResource(R.drawable.preview_window_panel_root);
            getRootView().setPadding(dimensionPixelSize, dimensionPixelSize, dimensionPixelSize, dimensionPixelSize);
        }
    }
}
