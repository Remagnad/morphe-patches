package com.honeyspace.gesture.inputconsumer;

import com.honeyspace.gesture.entity.SettledEvent;
import kotlin.jvm.internal.k;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class HomeInputConsumer$sendKeyEvent$1 extends k implements um.c {
    final /* synthetic */ HomeInputConsumer this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HomeInputConsumer$sendKeyEvent$1(HomeInputConsumer homeInputConsumer) {
        super(1);
        this.this$0 = homeInputConsumer;
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke(((Number) obj).intValue());
        return n.f17980a;
    }

    public final void invoke(int i6) {
        if (this.this$0.keyPressed) {
            return;
        }
        this.this$0.keyPressed = true;
        this.this$0.getSettledAction().onSettledEvent(new SettledEvent.KeyPressEvent(i6, 0));
    }
}
