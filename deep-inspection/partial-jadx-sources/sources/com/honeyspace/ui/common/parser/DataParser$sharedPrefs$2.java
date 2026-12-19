package com.honeyspace.ui.common.parser;

import android.content.SharedPreferences;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class DataParser$sharedPrefs$2 extends k implements um.a {
    final /* synthetic */ DataParser this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DataParser$sharedPrefs$2(DataParser dataParser) {
        super(0);
        this.this$0 = dataParser;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final SharedPreferences mo181invoke() {
        return this.this$0.context.getSharedPreferences("com.sec.android.app.launcher.prefs", 0);
    }
}
