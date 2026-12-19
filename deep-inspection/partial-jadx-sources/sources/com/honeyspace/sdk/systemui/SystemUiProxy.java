package com.honeyspace.sdk.systemui;

import android.os.Bundle;
import android.os.IBinder;
import android.view.MotionEvent;
import com.android.systemui.shared.recents.ISystemUiProxy;

/* JADX INFO: loaded from: classes.dex */
public interface SystemUiProxy {
    IBinder asBinder();

    void cancelSearcle();

    void connectToFgsManager(boolean z2);

    void invokeSearcle();

    boolean isActive();

    void moveHintDistance(int i6, int i10, int i11, long j10);

    void notifyAccessibilityButtonClicked(int i6);

    void notifyAccessibilityButtonLongClicked();

    void notifyOnLongPressRecentsWithMultiStar();

    void notifyTaskbarNavigationBarInitialized();

    void notifyTaskbarSPluginButtonClicked();

    void onAssistantGestureCompletion(float f10);

    void onAssistantProgress(float f10);

    void onBackPressed();

    void onImeSwitcherPressed();

    void onStatusBarMotionEvent(MotionEvent motionEvent);

    void resetHintVI();

    void setProxy(ISystemUiProxy iSystemUiProxy);

    void showFgsManagerDialog();

    void startAssistant(Bundle bundle);

    void startHintVI(int i6);

    void startScreenPinning(int i6, boolean z2, String str);

    void startSearcle();

    void stopScreenPinning();
}
