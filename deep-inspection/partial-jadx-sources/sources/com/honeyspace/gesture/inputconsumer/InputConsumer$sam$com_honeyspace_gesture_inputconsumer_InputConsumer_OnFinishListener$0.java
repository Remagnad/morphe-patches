package com.honeyspace.gesture.inputconsumer;

import gi.k;
import kotlin.jvm.internal.g;

/* JADX INFO: loaded from: classes.dex */
public final class InputConsumer$sam$com_honeyspace_gesture_inputconsumer_InputConsumer_OnFinishListener$0 implements InputConsumer.OnFinishListener, g {
    private final /* synthetic */ um.c function;

    public InputConsumer$sam$com_honeyspace_gesture_inputconsumer_InputConsumer_OnFinishListener$0(um.c cVar) {
        k.m(cVar, "function");
        this.function = cVar;
    }

    public final boolean equals(Object obj) {
        if ((obj instanceof InputConsumer.OnFinishListener) && (obj instanceof g)) {
            return k.d(getFunctionDelegate(), ((g) obj).getFunctionDelegate());
        }
        return false;
    }

    @Override // kotlin.jvm.internal.g
    public final mm.a getFunctionDelegate() {
        return this.function;
    }

    public final int hashCode() {
        return getFunctionDelegate().hashCode();
    }

    @Override // com.honeyspace.gesture.inputconsumer.InputConsumer.OnFinishListener
    public final /* synthetic */ void onFinished(InputConsumer inputConsumer) {
        this.function.invoke(inputConsumer);
    }
}
