package com.honeyspace.gesture.keyinject;

import android.os.Binder;
import android.os.SystemClock;
import android.os.UserHandle;
import android.view.KeyEvent;
import com.android.systemui.shared.launcher.InputManagerCompat;
import com.android.systemui.shared.launcher.KeyEventCompat;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.UserHandleWrapper;
import gi.k;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class KeyInjectorImpl implements KeyInjector, LogTag {
    private final String tag = "KeyInjector";

    @Inject
    public KeyInjectorImpl() {
    }

    private final int addSystemHardKeyFlags(int i6) {
        return i6 | 8 | 64;
    }

    private final String asKeyType(int i6) {
        if (i6 == 3) {
            return "HOME";
        }
        if (i6 != 4) {
            return i6 != 187 ? "UNKNOWN" : "RECENT";
        }
        return "BACK";
    }

    private final boolean isLongPress(int i6) {
        return (i6 & 128) != 0;
    }

    private final void pressKey(int i6, int i10) {
        LogTagBuildersKt.info(this, "pressKey, " + i6 + ", displayId = " + i10);
        sendEvent(i6, 0, 0, SystemClock.uptimeMillis(), i10);
        sendEvent(i6, 1, 0, SystemClock.uptimeMillis(), i10);
    }

    private final void sendEvent(int i6, int i10, int i11, long j10, int i12) {
        boolean zIsLongPress = isLongPress(i11);
        KeyEvent keyEvent = new KeyEvent(j10, j10, i10, i6, zIsLongPress ? 1 : 0, 0, -1, 0, addSystemHardKeyFlags(i11), 257);
        KeyEventCompat.setDisplayId(keyEvent, i12);
        InputManagerCompat.injectInputEvent(keyEvent, 0);
    }

    private final boolean verifyCaller(int i6) {
        UserHandleWrapper userHandleWrapper = UserHandleWrapper.INSTANCE;
        UserHandle callingUserHandle = Binder.getCallingUserHandle();
        k.l(callingUserHandle, "getCallingUserHandle()");
        int identifier = userHandleWrapper.getIdentifier(callingUserHandle);
        if (identifier == i6) {
            return true;
        }
        LogTagBuildersKt.warn(this, "verifyCaller, invalid user: callerId = " + identifier + ", userId = " + i6);
        return false;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.gesture.keyinject.KeyInjector
    public void injectKey(int i6, int i10, int i11) {
        LogTagBuildersKt.info(this, "injectKey " + i6 + "[" + asKeyType(i6) + "]");
        if (verifyCaller(i10)) {
            long jClearCallingIdentity = Binder.clearCallingIdentity();
            try {
                pressKey(i6, i11);
            } finally {
                Binder.restoreCallingIdentity(jClearCallingIdentity);
            }
        }
    }
}
