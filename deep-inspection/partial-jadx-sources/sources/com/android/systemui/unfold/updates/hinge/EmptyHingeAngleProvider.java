package com.android.systemui.unfold.updates.hinge;

import gi.k;
import x0.a;

/* JADX INFO: loaded from: classes.dex */
public final class EmptyHingeAngleProvider implements HingeAngleProvider {
    public static final EmptyHingeAngleProvider INSTANCE = new EmptyHingeAngleProvider();

    private EmptyHingeAngleProvider() {
    }

    @Override // com.android.systemui.unfold.util.CallbackController
    public void addCallback(a aVar) {
        k.m(aVar, "listener");
    }

    @Override // com.android.systemui.unfold.util.CallbackController
    public void removeCallback(a aVar) {
        k.m(aVar, "listener");
    }

    @Override // com.android.systemui.unfold.updates.hinge.HingeAngleProvider
    public void start() {
    }

    @Override // com.android.systemui.unfold.updates.hinge.HingeAngleProvider
    public void stop() {
    }
}
