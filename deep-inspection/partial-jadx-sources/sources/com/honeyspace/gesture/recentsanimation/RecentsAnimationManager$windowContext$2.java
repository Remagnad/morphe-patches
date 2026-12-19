package com.honeyspace.gesture.recentsanimation;

import android.content.Context;
import android.hardware.display.DisplayManager;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class RecentsAnimationManager$windowContext$2 extends k implements um.a {
    final /* synthetic */ RecentsAnimationManager this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RecentsAnimationManager$windowContext$2(RecentsAnimationManager recentsAnimationManager) {
        super(0);
        this.this$0 = recentsAnimationManager;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Context mo181invoke() {
        return this.this$0.getContext().createWindowContext(((DisplayManager) this.this$0.getContext().getSystemService(DisplayManager.class)).getDisplay(0), 2, null);
    }
}
