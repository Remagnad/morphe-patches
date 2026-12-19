package com.honeyspace.ui.common.taskbar;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;
import uh.a;
import um.g;

/* JADX INFO: loaded from: classes2.dex */
@DebugMetadata(c = "com.honeyspace.ui.common.taskbar.HotseatAndTaskbarSALoggingHelper$recentAppsInTaskbar$1", f = "HotseatAndTaskbarSALoggingHelper.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class HotseatAndTaskbarSALoggingHelper$recentAppsInTaskbar$1 extends SuspendLambda implements g {
    /* synthetic */ Object L$0;
    /* synthetic */ Object L$1;
    /* synthetic */ Object L$2;
    int label;
    final /* synthetic */ HotseatAndTaskbarSALoggingHelper this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HotseatAndTaskbarSALoggingHelper$recentAppsInTaskbar$1(HotseatAndTaskbarSALoggingHelper hotseatAndTaskbarSALoggingHelper, Continuation<? super HotseatAndTaskbarSALoggingHelper$recentAppsInTaskbar$1> continuation) {
        super(4, continuation);
        this.this$0 = hotseatAndTaskbarSALoggingHelper;
    }

    @Override // um.g
    public final Object invoke(Integer num, Integer num2, Integer num3, Continuation<? super Integer> continuation) {
        HotseatAndTaskbarSALoggingHelper$recentAppsInTaskbar$1 hotseatAndTaskbarSALoggingHelper$recentAppsInTaskbar$1 = new HotseatAndTaskbarSALoggingHelper$recentAppsInTaskbar$1(this.this$0, continuation);
        hotseatAndTaskbarSALoggingHelper$recentAppsInTaskbar$1.L$0 = num;
        hotseatAndTaskbarSALoggingHelper$recentAppsInTaskbar$1.L$1 = num2;
        hotseatAndTaskbarSALoggingHelper$recentAppsInTaskbar$1.L$2 = num3;
        return hotseatAndTaskbarSALoggingHelper$recentAppsInTaskbar$1.invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        a.l0(obj);
        return Boxing.boxInt(this.this$0.getTaskbarRecentValue((Integer) this.L$0, (Integer) this.L$1, (Integer) this.L$2));
    }
}
