package com.honeyspace.ui.common.taskbar;

import android.content.SharedPreferences;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class TaskbarControllerImpl$_sharedPreferences$2 extends k implements a {
    final /* synthetic */ TaskbarControllerImpl this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TaskbarControllerImpl$_sharedPreferences$2(TaskbarControllerImpl taskbarControllerImpl) {
        super(0);
        this.this$0 = taskbarControllerImpl;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final SharedPreferences mo181invoke() {
        return this.this$0.applicationContext.getSharedPreferences("com.sec.android.app.launcher.prefs", 0);
    }
}
