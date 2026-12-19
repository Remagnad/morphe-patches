package s8;

import android.os.Bundle;
import android.os.IBinder;
import android.view.MotionEvent;
import com.android.internal.util.ScreenshotRequest;
import com.android.systemui.shared.recents.ISystemUiProxy;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.systemui.SystemUiProxy;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class r implements ISystemUiProxy, SystemUiProxy, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ISystemUiProxy f22071e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ISystemUiProxy f22072h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f22073i;

    @Inject
    public r() {
        ISystemUiProxy.Default r10 = new ISystemUiProxy.Default();
        this.f22071e = r10;
        this.f22072h = r10;
        this.f22073i = "SystemUiProxyImpl";
    }

    @Override // android.os.IInterface, com.honeyspace.sdk.systemui.SystemUiProxy
    public final IBinder asBinder() {
        return null;
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void cancelSearcle() {
        try {
            this.f22071e.cancelSearcle();
        } catch (Exception e3) {
            i4.e.s("fail: ", e3, this);
        }
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void connectToFgsManager(boolean z2) {
        try {
            this.f22071e.connectToFgsManager(z2);
        } catch (Exception e3) {
            i4.e.s("fail: ", e3, this);
        }
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void expandNotificationPanel() {
        this.f22072h.expandNotificationPanel();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f22073i;
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void invokeSearcle() {
        try {
            this.f22071e.invokeSearcle();
        } catch (Exception e3) {
            i4.e.s("fail: ", e3, this);
        }
    }

    @Override // com.honeyspace.sdk.systemui.SystemUiProxy
    public final boolean isActive() {
        return this.f22071e != null;
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void moveHintDistance(int i6, int i10, int i11, long j10) {
        try {
            this.f22071e.moveHintDistance(i6, i10, i11, j10);
        } catch (Exception e3) {
            i4.e.s("fail: ", e3, this);
        }
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void notifyAccessibilityButtonClicked(int i6) {
        try {
            this.f22071e.notifyAccessibilityButtonClicked(i6);
        } catch (Exception e3) {
            i4.e.s("fail: ", e3, this);
        }
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void notifyAccessibilityButtonLongClicked() {
        try {
            this.f22071e.notifyAccessibilityButtonLongClicked();
        } catch (Exception e3) {
            i4.e.s("fail: ", e3, this);
        }
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void notifyOnLongPressRecentsWithMultiStar() {
        try {
            this.f22071e.notifyOnLongPressRecentsWithMultiStar();
        } catch (Exception e3) {
            i4.e.s("fail: ", e3, this);
        }
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void notifyPrioritizedRotation(int i6) {
        this.f22072h.notifyPrioritizedRotation(i6);
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void notifyTaskbarAutohideSuspend(boolean z2) {
        this.f22072h.notifyTaskbarAutohideSuspend(z2);
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void notifyTaskbarNavigationBarInitialized() {
        try {
            this.f22071e.notifyTaskbarNavigationBarInitialized();
        } catch (Exception e3) {
            i4.e.s("fail: ", e3, this);
        }
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void notifyTaskbarSPluginButtonClicked() {
        try {
            this.f22071e.notifyTaskbarSPluginButtonClicked();
        } catch (Exception e3) {
            i4.e.s("fail: ", e3, this);
        }
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void notifyTaskbarStatus(boolean z2, boolean z3) {
        this.f22072h.notifyTaskbarStatus(z2, z3);
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void onAssistantGestureCompletion(float f10) {
        try {
            this.f22071e.onAssistantGestureCompletion(f10);
        } catch (Exception e3) {
            i4.e.s("fail: ", e3, this);
        }
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void onAssistantProgress(float f10) {
        try {
            this.f22071e.onAssistantProgress(f10);
        } catch (Exception e3) {
            i4.e.s("fail: ", e3, this);
        }
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void onBackPressed() {
        try {
            this.f22071e.onBackPressed();
        } catch (Exception e3) {
            i4.e.s("fail: ", e3, this);
        }
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void onImeSwitcherPressed() {
        try {
            this.f22071e.onImeSwitcherPressed();
        } catch (Exception e3) {
            i4.e.s("fail: ", e3, this);
        }
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void onOverviewShown(boolean z2) {
        this.f22072h.onOverviewShown(z2);
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void onStatusBarMotionEvent(MotionEvent motionEvent) {
        try {
            this.f22071e.onStatusBarMotionEvent(motionEvent);
        } catch (Exception e3) {
            i4.e.s("fail: ", e3, this);
        }
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void resetHintVI() {
        try {
            LogTagBuildersKt.info(this, "resetHintVI");
            this.f22071e.resetHintVI();
        } catch (Exception e3) {
            i4.e.s("fail: ", e3, this);
        }
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void setHomeRotationEnabled(boolean z2) {
        this.f22072h.setHomeRotationEnabled(z2);
    }

    @Override // com.honeyspace.sdk.systemui.SystemUiProxy
    public final void setProxy(ISystemUiProxy iSystemUiProxy) {
        gi.k.m(iSystemUiProxy, "proxy");
        this.f22071e = iSystemUiProxy;
        connectToFgsManager(true);
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void showFgsManagerDialog() {
        try {
            this.f22071e.showFgsManagerDialog();
        } catch (Exception e3) {
            i4.e.s("fail: ", e3, this);
        }
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void startAssistant(Bundle bundle) {
        gi.k.m(bundle, "bundle");
        try {
            this.f22071e.startAssistant(bundle);
        } catch (Exception e3) {
            i4.e.s("fail: ", e3, this);
        }
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void startHintVI(int i6) {
        try {
            LogTagBuildersKt.info(this, "startHintVI, id = " + i6);
            this.f22071e.startHintVI(i6);
        } catch (Exception e3) {
            i4.e.s("fail: ", e3, this);
        }
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void startScreenPinning(int i6, boolean z2, String str) {
        try {
            this.f22071e.startScreenPinning(i6, z2, str);
        } catch (Exception e3) {
            i4.e.s("fail: ", e3, this);
        }
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void startSearcle() {
        try {
            this.f22071e.startSearcle();
        } catch (Exception e3) {
            i4.e.s("fail: ", e3, this);
        }
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void stopScreenPinning() {
        try {
            this.f22071e.stopScreenPinning();
        } catch (Exception e3) {
            i4.e.s("fail: ", e3, this);
        }
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void takeScreenshot(ScreenshotRequest screenshotRequest) {
        this.f22072h.takeScreenshot(screenshotRequest);
    }

    @Override // com.android.systemui.shared.recents.ISystemUiProxy
    public final void toggleNotificationPanel() {
        this.f22072h.toggleNotificationPanel();
    }
}
