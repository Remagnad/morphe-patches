package com.honeyspace.ui.common.taskbar;

import com.honeyspace.sdk.NaviMode;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;
import uh.a;
import um.i;

/* JADX INFO: loaded from: classes2.dex */
@DebugMetadata(c = "com.honeyspace.ui.common.taskbar.HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1", f = "HotseatAndTaskbarSALoggingHelper.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1 extends SuspendLambda implements i {
    /* synthetic */ Object L$0;
    /* synthetic */ Object L$1;
    /* synthetic */ Object L$2;
    /* synthetic */ Object L$3;
    /* synthetic */ boolean Z$0;
    int label;
    final /* synthetic */ HotseatAndTaskbarSALoggingHelper this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1(HotseatAndTaskbarSALoggingHelper hotseatAndTaskbarSALoggingHelper, Continuation<? super HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1> continuation) {
        super(6, continuation);
        this.this$0 = hotseatAndTaskbarSALoggingHelper;
    }

    public final Object invoke(Integer num, Integer num2, Integer num3, NaviMode naviMode, boolean z2, Continuation<? super Integer> continuation) {
        HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1 hotseatAndTaskbarSALoggingHelper$showHideTaskbar$1 = new HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1(this.this$0, continuation);
        hotseatAndTaskbarSALoggingHelper$showHideTaskbar$1.L$0 = num;
        hotseatAndTaskbarSALoggingHelper$showHideTaskbar$1.L$1 = num2;
        hotseatAndTaskbarSALoggingHelper$showHideTaskbar$1.L$2 = num3;
        hotseatAndTaskbarSALoggingHelper$showHideTaskbar$1.L$3 = naviMode;
        hotseatAndTaskbarSALoggingHelper$showHideTaskbar$1.Z$0 = z2;
        return hotseatAndTaskbarSALoggingHelper$showHideTaskbar$1.invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        a.l0(obj);
        return Boxing.boxInt(this.this$0.getTaskbarShowHideValue((Integer) this.L$0, (Integer) this.L$1, (Integer) this.L$2, (NaviMode) this.L$3, this.Z$0));
    }

    @Override // um.i
    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3, Object obj4, Object obj5, Object obj6) {
        return invoke((Integer) obj, (Integer) obj2, (Integer) obj3, (NaviMode) obj4, ((Boolean) obj5).booleanValue(), (Continuation<? super Integer>) obj6);
    }
}
