package com.honeyspace.gesture.inputconsumer;

import android.view.InputEvent;
import com.android.systemui.shared.system.InputConsumerController;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d implements InputConsumerController.InputListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6219a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ InputConsumerProxy f6220b;

    public /* synthetic */ d(InputConsumerProxy inputConsumerProxy, int i6) {
        this.f6219a = i6;
        this.f6220b = inputConsumerProxy;
    }

    @Override // com.android.systemui.shared.system.InputConsumerController.InputListener
    public final boolean onInputEvent(InputEvent inputEvent) {
        int i6 = this.f6219a;
        InputConsumerProxy inputConsumerProxy = this.f6220b;
        switch (i6) {
            case 0:
                return inputConsumerProxy.sendToHomeInputProxy(inputEvent);
            default:
                return inputConsumerProxy.sendToRecentInputProxy(inputEvent);
        }
    }
}
