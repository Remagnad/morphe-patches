package com.honeyspace.common.plugin;

import android.content.Context;
import android.content.SharedPreferences;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes.dex */
public final class HPlugInAutoBackup$sharedPreferences$2 extends k implements a {
    final /* synthetic */ Context $context;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HPlugInAutoBackup$sharedPreferences$2(Context context) {
        super(0);
        this.$context = context;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final SharedPreferences mo181invoke() {
        return this.$context.getSharedPreferences("com.sec.android.app.launcher.prefs", 0);
    }
}
