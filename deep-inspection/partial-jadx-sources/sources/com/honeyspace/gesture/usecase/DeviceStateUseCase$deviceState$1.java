package com.honeyspace.gesture.usecase;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.gesture.entity.DeviceState;
import com.honeyspace.gesture.entity.DisplayInfo;
import com.honeyspace.gesture.entity.ExtraDisplayInfo;
import com.honeyspace.sdk.NaviMode;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.channels.ProducerScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import mm.n;
import uh.a;
import um.e;
import um.h;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.gesture.usecase.DeviceStateUseCase$deviceState$1", f = "DeviceStateUseCase.kt", i = {}, l = {60}, m = "invokeSuspend", n = {}, s = {})
public final class DeviceStateUseCase$deviceState$1 extends SuspendLambda implements e {
    private /* synthetic */ Object L$0;
    int label;
    final /* synthetic */ DeviceStateUseCase this$0;

    /* JADX INFO: renamed from: com.honeyspace.gesture.usecase.DeviceStateUseCase$deviceState$1$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.usecase.DeviceStateUseCase$deviceState$1$1", f = "DeviceStateUseCase.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements h {
        /* synthetic */ Object L$0;
        /* synthetic */ Object L$1;
        /* synthetic */ Object L$2;
        /* synthetic */ boolean Z$0;
        int label;
        final /* synthetic */ DeviceStateUseCase this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(DeviceStateUseCase deviceStateUseCase, Continuation<? super AnonymousClass1> continuation) {
            super(5, continuation);
            this.this$0 = deviceStateUseCase;
        }

        public final Object invoke(DeviceStateUseCase.Data<? extends NaviMode, Integer, Boolean, Boolean> data, DisplayInfo displayInfo, ExtraDisplayInfo extraDisplayInfo, boolean z2, Continuation<? super DeviceState> continuation) {
            AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.this$0, continuation);
            anonymousClass1.L$0 = data;
            anonymousClass1.L$1 = displayInfo;
            anonymousClass1.L$2 = extraDisplayInfo;
            anonymousClass1.Z$0 = z2;
            return anonymousClass1.invokeSuspend(n.f17980a);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            DeviceStateUseCase.Data data = (DeviceStateUseCase.Data) this.L$0;
            DisplayInfo displayInfo = (DisplayInfo) this.L$1;
            ExtraDisplayInfo extraDisplayInfo = (ExtraDisplayInfo) this.L$2;
            boolean z2 = this.Z$0;
            NaviMode naviMode = (NaviMode) data.component1();
            int iIntValue = ((Number) data.component2()).intValue();
            boolean zBooleanValue = ((Boolean) data.component3()).booleanValue();
            boolean zBooleanValue2 = ((Boolean) data.component4()).booleanValue();
            DeviceStateUseCase deviceStateUseCase = this.this$0;
            StringBuilder sb2 = new StringBuilder("changed: ");
            sb2.append(naviMode);
            sb2.append(", ");
            sb2.append(iIntValue);
            sb2.append(", ");
            i4.e.v(sb2, zBooleanValue, ", ", zBooleanValue2, ", ");
            sb2.append(displayInfo);
            sb2.append(", ");
            sb2.append(extraDisplayInfo);
            sb2.append(", ");
            sb2.append(z2);
            LogTagBuildersKt.info(deviceStateUseCase, sb2.toString());
            return this.this$0.DeviceState(naviMode, iIntValue, zBooleanValue, zBooleanValue2, displayInfo, extraDisplayInfo, z2);
        }

        @Override // um.h
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3, Object obj4, Object obj5) {
            return invoke((DeviceStateUseCase.Data<? extends NaviMode, Integer, Boolean, Boolean>) obj, (DisplayInfo) obj2, (ExtraDisplayInfo) obj3, ((Boolean) obj4).booleanValue(), (Continuation<? super DeviceState>) obj5);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.usecase.DeviceStateUseCase$deviceState$1$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.usecase.DeviceStateUseCase$deviceState$1$2", f = "DeviceStateUseCase.kt", i = {0, 1}, l = {61, 62}, m = "invokeSuspend", n = {"it", "it"}, s = {"L$0", "L$0"})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        final /* synthetic */ ProducerScope<DeviceState> $$this$callbackFlow;
        /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ DeviceStateUseCase this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public AnonymousClass2(ProducerScope<? super DeviceState> producerScope, DeviceStateUseCase deviceStateUseCase, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$$this$callbackFlow = producerScope;
            this.this$0 = deviceStateUseCase;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$$this$callbackFlow, this.this$0, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // um.e
        public final Object invoke(DeviceState deviceState, Continuation<? super n> continuation) {
            return ((AnonymousClass2) create(deviceState, continuation)).invokeSuspend(n.f17980a);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            DeviceState deviceState;
            DeviceState deviceState2;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 != 0) {
                if (i6 == 1) {
                    DeviceState deviceState3 = (DeviceState) this.L$0;
                    a.l0(obj);
                    deviceState = deviceState3;
                } else {
                    if (i6 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    deviceState2 = (DeviceState) this.L$0;
                    a.l0(obj);
                }
                LogTagBuildersKt.info(this.this$0, "update: " + deviceState2);
                return n.f17980a;
            }
            a.l0(obj);
            deviceState = (DeviceState) this.L$0;
            this.L$0 = deviceState;
            this.label = 1;
            if (DelayKt.delay(100L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            ProducerScope<DeviceState> producerScope = this.$$this$callbackFlow;
            this.L$0 = deviceState;
            this.label = 2;
            if (producerScope.send(deviceState, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            deviceState2 = deviceState;
            LogTagBuildersKt.info(this.this$0, "update: " + deviceState2);
            return n.f17980a;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DeviceStateUseCase$deviceState$1(DeviceStateUseCase deviceStateUseCase, Continuation<? super DeviceStateUseCase$deviceState$1> continuation) {
        super(2, continuation);
        this.this$0 = deviceStateUseCase;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        DeviceStateUseCase$deviceState$1 deviceStateUseCase$deviceState$1 = new DeviceStateUseCase$deviceState$1(this.this$0, continuation);
        deviceStateUseCase$deviceState$1.L$0 = obj;
        return deviceStateUseCase$deviceState$1;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            a.l0(obj);
            ProducerScope producerScope = (ProducerScope) this.L$0;
            Flow flowCombine = FlowKt.combine(this.this$0.naviData, this.this$0.displayRepository.getInfo(), this.this$0.displayRepository.getExtraInfo(), this.this$0.taskChangerRepository.getTaskChangerOverlayWindow(), new AnonymousClass1(this.this$0, null));
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(producerScope, this.this$0, null);
            this.label = 1;
            if (FlowKt.collectLatest(flowCombine, anonymousClass2, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
        }
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(ProducerScope<? super DeviceState> producerScope, Continuation<? super n> continuation) {
        return ((DeviceStateUseCase$deviceState$1) create(producerScope, continuation)).invokeSuspend(n.f17980a);
    }
}
