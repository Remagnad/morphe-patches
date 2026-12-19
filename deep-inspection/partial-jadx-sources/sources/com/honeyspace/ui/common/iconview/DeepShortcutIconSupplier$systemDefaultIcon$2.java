package com.honeyspace.ui.common.iconview;

import android.graphics.drawable.BitmapDrawable;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class DeepShortcutIconSupplier$systemDefaultIcon$2 extends k implements um.a {
    final /* synthetic */ DeepShortcutIconSupplier this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DeepShortcutIconSupplier$systemDefaultIcon$2(DeepShortcutIconSupplier deepShortcutIconSupplier) {
        super(0);
        this.this$0 = deepShortcutIconSupplier;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final BitmapDrawable mo181invoke() {
        return new BitmapDrawable(this.this$0.context.getResources(), this.this$0.honeySystemSource.getIconSource().getDefaultIcon());
    }
}
