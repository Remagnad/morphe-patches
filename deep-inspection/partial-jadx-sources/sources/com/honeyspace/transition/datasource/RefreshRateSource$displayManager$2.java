package com.honeyspace.transition.datasource;

import android.content.Context;
import android.hardware.display.DisplayManager;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes.dex */
public final class RefreshRateSource$displayManager$2 extends k implements a {
    final /* synthetic */ Context $context;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RefreshRateSource$displayManager$2(Context context) {
        super(0);
        this.$context = context;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final DisplayManager mo181invoke() {
        return (DisplayManager) this.$context.getSystemService(DisplayManager.class);
    }
}
