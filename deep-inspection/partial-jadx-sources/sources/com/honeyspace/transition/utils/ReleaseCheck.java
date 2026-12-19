package com.honeyspace.transition.utils;

import f.e;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public class ReleaseCheck {
    private Runnable afterApplyCallback;
    private boolean canRelease;

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addOnSafeToReleaseCallback$lambda$0(Runnable runnable, Runnable runnable2) {
        k.m(runnable, "$callback");
        k.m(runnable2, "$oldCallback");
        runnable.run();
        runnable2.run();
    }

    public final void addOnSafeToReleaseCallback(Runnable runnable) {
        k.m(runnable, "callback");
        if (this.canRelease) {
            runnable.run();
            return;
        }
        Runnable runnable2 = this.afterApplyCallback;
        if (runnable2 != null) {
            runnable = new e(23, runnable, runnable2);
        }
        this.afterApplyCallback = runnable;
    }

    public final boolean getCanRelease() {
        return this.canRelease;
    }

    public final void setCanRelease(boolean z2) {
        Runnable runnable;
        this.canRelease = z2;
        if (!z2 || (runnable = this.afterApplyCallback) == null) {
            return;
        }
        this.afterApplyCallback = null;
        runnable.run();
    }
}
