package td;

import android.provider.Settings;
import com.android.systemui.navigationbar.store.SystemBarProxy;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.ui.common.ModelFeature;
import com.samsung.android.view.SemWindowManager;
import gi.k;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public final class c implements SystemBarProxy, LogTag {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static volatile c f23038i;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f23039e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList f23040h = new ArrayList();

    @Override // com.android.systemui.navigationbar.store.SystemBarProxy
    public final void addCallback(Consumer consumer) {
        k.m(consumer, "action");
        try {
            this.f23040h.add(consumer);
        } catch (Exception unused) {
        }
    }

    @Override // com.android.systemui.navigationbar.store.SystemBarProxy
    public final void dump(FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        SystemBarProxy.DefaultImpls.dump(this, fileDescriptor, printWriter, strArr);
    }

    @Override // com.android.systemui.navigationbar.store.SystemBarProxy
    public final int getNavigationBarMode() {
        return SystemBarProxy.DefaultImpls.getNavigationBarMode(this);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "TaskbarProxy";
    }

    @Override // com.android.systemui.navigationbar.store.SystemBarProxy
    public final boolean isGesturalMode() {
        return Settings.Global.getInt(null, "navigation_bar_gesture_while_hidden", 0) == 1;
    }

    @Override // com.android.systemui.navigationbar.store.SystemBarProxy
    public final boolean isOpaqueNavigationBar() {
        return SystemBarProxy.DefaultImpls.isOpaqueNavigationBar(this);
    }

    @Override // com.android.systemui.navigationbar.store.SystemBarProxy
    public final boolean isRotationLocked() {
        return this.f23039e;
    }

    @Override // com.android.systemui.navigationbar.store.SystemBarProxy
    public final boolean isSupportPhoneLayoutProvider() {
        return SystemBarProxy.DefaultImpls.isSupportPhoneLayoutProvider(this);
    }

    @Override // com.android.systemui.navigationbar.store.SystemBarProxy
    public final boolean isTablet() {
        ModelFeature.Companion companion = ModelFeature.Companion;
        return (companion.isFoldModel() && !SemWindowManager.getInstance().isFolded()) || companion.isTabletModel();
    }

    @Override // com.android.systemui.navigationbar.store.SystemBarProxy
    public final void metricsAction(int i6) {
        SystemBarProxy.DefaultImpls.metricsAction(this, i6);
    }

    @Override // com.android.systemui.navigationbar.store.SystemBarProxy
    public final void metricsVisible(int i6) {
        SystemBarProxy.DefaultImpls.metricsVisible(this, i6);
    }

    @Override // com.android.systemui.navigationbar.store.SystemBarProxy
    public final void removeCallback(Consumer consumer) {
        k.m(consumer, "action");
        try {
            this.f23040h.remove(consumer);
        } catch (Exception unused) {
        }
    }
}
