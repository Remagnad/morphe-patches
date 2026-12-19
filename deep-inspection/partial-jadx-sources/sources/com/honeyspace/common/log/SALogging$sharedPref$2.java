package com.honeyspace.common.log;

import android.content.SharedPreferences;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class SALogging$sharedPref$2 extends k implements um.a {
    final /* synthetic */ SALogging this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public SALogging$sharedPref$2(SALogging sALogging) {
        super(0);
        this.this$0 = sALogging;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final SharedPreferences mo181invoke() {
        return this.this$0.context.getSharedPreferences(SALogging.HOME_SA_STATUS_SHARED_PREFS, 0);
    }
}
