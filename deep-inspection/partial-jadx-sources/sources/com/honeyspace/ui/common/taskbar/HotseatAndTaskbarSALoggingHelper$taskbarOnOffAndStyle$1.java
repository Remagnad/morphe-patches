package com.honeyspace.ui.common.taskbar;

import com.honeyspace.sdk.NaviMode;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;
import uh.a;
import um.h;

/* JADX INFO: loaded from: classes2.dex */
@DebugMetadata(c = "com.honeyspace.ui.common.taskbar.HotseatAndTaskbarSALoggingHelper$taskbarOnOffAndStyle$1", f = "HotseatAndTaskbarSALoggingHelper.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class HotseatAndTaskbarSALoggingHelper$taskbarOnOffAndStyle$1 extends SuspendLambda implements h {
    /* synthetic */ int I$0;
    /* synthetic */ Object L$0;
    /* synthetic */ Object L$1;
    /* synthetic */ Object L$2;
    int label;
    final /* synthetic */ HotseatAndTaskbarSALoggingHelper this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HotseatAndTaskbarSALoggingHelper$taskbarOnOffAndStyle$1(HotseatAndTaskbarSALoggingHelper hotseatAndTaskbarSALoggingHelper, Continuation<? super HotseatAndTaskbarSALoggingHelper$taskbarOnOffAndStyle$1> continuation) {
        super(5, continuation);
        this.this$0 = hotseatAndTaskbarSALoggingHelper;
    }

    public final Object invoke(Integer num, Integer num2, NaviMode naviMode, int i6, Continuation<? super Integer> continuation) {
        HotseatAndTaskbarSALoggingHelper$taskbarOnOffAndStyle$1 hotseatAndTaskbarSALoggingHelper$taskbarOnOffAndStyle$1 = new HotseatAndTaskbarSALoggingHelper$taskbarOnOffAndStyle$1(this.this$0, continuation);
        hotseatAndTaskbarSALoggingHelper$taskbarOnOffAndStyle$1.L$0 = num;
        hotseatAndTaskbarSALoggingHelper$taskbarOnOffAndStyle$1.L$1 = num2;
        hotseatAndTaskbarSALoggingHelper$taskbarOnOffAndStyle$1.L$2 = naviMode;
        hotseatAndTaskbarSALoggingHelper$taskbarOnOffAndStyle$1.I$0 = i6;
        return hotseatAndTaskbarSALoggingHelper$taskbarOnOffAndStyle$1.invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        a.l0(obj);
        return Boxing.boxInt(this.this$0.getTaskbarOnOffValue((Integer) this.L$0, (Integer) this.L$1, (NaviMode) this.L$2, this.I$0));
    }

    @Override // um.h
    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3, Object obj4, Object obj5) {
        return invoke((Integer) obj, (Integer) obj2, (NaviMode) obj3, ((Number) obj4).intValue(), (Continuation<? super Integer>) obj5);
    }
}
