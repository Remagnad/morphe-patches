package com.honeyspace.gesture.usecase;

import com.honeyspace.sdk.NaviMode;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;
import uh.a;
import um.h;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.gesture.usecase.DeviceStateUseCase$naviData$1", f = "DeviceStateUseCase.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class DeviceStateUseCase$naviData$1 extends SuspendLambda implements h {
    /* synthetic */ int I$0;
    /* synthetic */ Object L$0;
    /* synthetic */ boolean Z$0;
    /* synthetic */ boolean Z$1;
    int label;

    public DeviceStateUseCase$naviData$1(Continuation<? super DeviceStateUseCase$naviData$1> continuation) {
        super(5, continuation);
    }

    public final Object invoke(NaviMode naviMode, int i6, boolean z2, boolean z3, Continuation<? super DeviceStateUseCase.Data<? extends NaviMode, Integer, Boolean, Boolean>> continuation) {
        DeviceStateUseCase$naviData$1 deviceStateUseCase$naviData$1 = new DeviceStateUseCase$naviData$1(continuation);
        deviceStateUseCase$naviData$1.L$0 = naviMode;
        deviceStateUseCase$naviData$1.I$0 = i6;
        deviceStateUseCase$naviData$1.Z$0 = z2;
        deviceStateUseCase$naviData$1.Z$1 = z3;
        return deviceStateUseCase$naviData$1.invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        a.l0(obj);
        return new DeviceStateUseCase.Data((NaviMode) this.L$0, Boxing.boxInt(this.I$0), Boxing.boxBoolean(this.Z$0), Boxing.boxBoolean(this.Z$1));
    }

    @Override // um.h
    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3, Object obj4, Object obj5) {
        return invoke((NaviMode) obj, ((Number) obj2).intValue(), ((Boolean) obj3).booleanValue(), ((Boolean) obj4).booleanValue(), (Continuation<? super DeviceStateUseCase.Data<? extends NaviMode, Integer, Boolean, Boolean>>) obj5);
    }
}
