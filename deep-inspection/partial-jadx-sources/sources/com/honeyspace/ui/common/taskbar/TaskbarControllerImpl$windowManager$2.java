package com.honeyspace.ui.common.taskbar;

import android.content.Context;
import android.support.v4.media.e;
import android.view.WindowManager;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.k;
import n0.g;
import o0.c;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class TaskbarControllerImpl$windowManager$2 extends k implements a {
    final /* synthetic */ TaskbarControllerImpl this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TaskbarControllerImpl$windowManager$2(TaskbarControllerImpl taskbarControllerImpl) {
        super(0);
        this.this$0 = taskbarControllerImpl;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final WindowManager mo181invoke() {
        Context context = this.this$0.applicationContext;
        Object obj = g.f17990a;
        Object objB = c.b(context, WindowManager.class);
        if (objB != null) {
            return (WindowManager) objB;
        }
        throw new IllegalStateException(e.r("Cannot find system service ", a0.a(WindowManager.class).b(), ".").toString());
    }
}
