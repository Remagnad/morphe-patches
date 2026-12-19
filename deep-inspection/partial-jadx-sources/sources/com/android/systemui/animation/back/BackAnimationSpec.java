package com.android.systemui.animation.back;

import android.window.BackEvent;

/* JADX INFO: loaded from: classes.dex */
public interface BackAnimationSpec {
    public static final Companion Companion = Companion.$$INSTANCE;

    public static final class Companion {
        static final /* synthetic */ Companion $$INSTANCE = new Companion();

        private Companion() {
        }
    }

    void getBackTransformation(BackEvent backEvent, float f10, BackTransformation backTransformation);
}
