package vl;

import android.content.Context;
import android.content.res.Configuration;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.FrameLayout;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.PanelWindow;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyFactory;
import com.honeyspace.sdk.HoneyInfo;
import com.honeyspace.sdk.HoneyType;
import gi.k;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends PanelWindow implements LogTag, View.OnUnhandledKeyEventListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneyGeneratedComponentManager f24591e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Honey f24592h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f24593i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final j f24594j;

    public c(HoneyGeneratedComponentManager honeyGeneratedComponentManager, Context context) {
        k.m(honeyGeneratedComponentManager, "generatedComponentManager");
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams();
        layoutParams.type = PanelWindow.DEFAULT_TYPE;
        layoutParams.flags = 25427968;
        layoutParams.format = -3;
        layoutParams.gravity = 8388691;
        layoutParams.setFitInsetsTypes(0);
        layoutParams.setTitle("Task Switcher");
        super(context, -1, -1, 0, false, false, layoutParams, false, 184, null);
        this.f24591e = honeyGeneratedComponentManager;
        this.f24593i = "TaskSwitcherPanel";
        this.f24594j = k.G(new gf.a(18, this));
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f24593i;
    }

    @Override // com.honeyspace.common.ui.window.PanelWindow
    public final void onConfigurationChanged(Configuration configuration) {
        k.m(configuration, "newConfig");
        super.onConfigurationChanged(configuration);
        Honey honey = this.f24592h;
        k.k(honey, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.taskswitcher.presentation.TaskSwitcherPot");
        ((af.j) honey).f436j = false;
        onDestroy();
    }

    @Override // com.honeyspace.common.ui.window.PanelWindow
    public final void onCreate(ViewGroup viewGroup) {
        k.m(viewGroup, "root");
        super.onCreate(viewGroup);
        viewGroup.addOnUnhandledKeyEventListener(this);
        LogTagBuildersKt.info(this, "onCreate");
        Honey honeyCreate = ((HoneyFactory) this.f24594j.getValue()).create(new HoneyInfo(null, null, HoneyType.TASKSWITCHER.getType(), 1, null), new HoneyData(6, null, null, null, 14, null), this);
        this.f24592h = honeyCreate;
        if (honeyCreate != null) {
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2);
            layoutParams.gravity = 17;
            viewGroup.addView(honeyCreate.getView(), layoutParams);
        }
    }

    @Override // com.honeyspace.common.ui.window.PanelWindow
    public final void onDestroy() {
        super.onDestroy();
        LogTagBuildersKt.info(this, "onDestroy");
        Honey honey = this.f24592h;
        if (honey != null) {
            honey.onDestroy();
        }
        this.f24592h = null;
    }

    @Override // android.view.View.OnUnhandledKeyEventListener
    public final boolean onUnhandledKeyEvent(View view, KeyEvent keyEvent) {
        if (keyEvent == null) {
            return false;
        }
        int keyCode = keyEvent.getKeyCode();
        if (keyCode != 4 && keyCode != 66 && keyCode != 111) {
            return false;
        }
        onDestroy();
        return true;
    }
}
