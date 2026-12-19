package com.honeyspace.gesture.datasource;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.gesture.entity.StagePositions;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.gesture.datasource.SplitTaskSource$2$listener$1$onStagePositionChanged$1", f = "SplitTaskSource.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class SplitTaskSource$2$listener$1$onStagePositionChanged$1 extends SuspendLambda implements e {
    final /* synthetic */ int $position;
    final /* synthetic */ int $stage;
    int label;
    final /* synthetic */ SplitTaskSource this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public SplitTaskSource$2$listener$1$onStagePositionChanged$1(SplitTaskSource splitTaskSource, int i6, int i10, Continuation<? super SplitTaskSource$2$listener$1$onStagePositionChanged$1> continuation) {
        super(2, continuation);
        this.this$0 = splitTaskSource;
        this.$stage = i6;
        this.$position = i10;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new SplitTaskSource$2$listener$1$onStagePositionChanged$1(this.this$0, this.$stage, this.$position, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object value;
        StagePositions stagePositions;
        Object value2;
        StagePositions stagePositions2;
        Object value3;
        StagePositions stagePositions3;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        LogTagBuildersKt.info(this.this$0, android.support.v4.media.e.n("onStagePositionChanged(", this.$stage, ", ", this.$position, ")"));
        int i6 = this.$stage;
        if (i6 == 0) {
            MutableStateFlow mutableStateFlow = this.this$0._stagePositions;
            int i10 = this.$position;
            do {
                value = mutableStateFlow.getValue();
                stagePositions = (StagePositions) value;
            } while (!mutableStateFlow.compareAndSet(value, StagePositions.copy$default(stagePositions, StagePositions.StagePosition.copy$default(stagePositions.getMain(), 0, i10, 1, null), null, null, 6, null)));
        } else if (i6 != 2) {
            MutableStateFlow mutableStateFlow2 = this.this$0._stagePositions;
            int i11 = this.$position;
            do {
                value3 = mutableStateFlow2.getValue();
                stagePositions3 = (StagePositions) value3;
            } while (!mutableStateFlow2.compareAndSet(value3, StagePositions.copy$default(stagePositions3, null, StagePositions.StagePosition.copy$default(stagePositions3.getSide(), 0, i11, 1, null), null, 5, null)));
        } else {
            MutableStateFlow mutableStateFlow3 = this.this$0._stagePositions;
            int i12 = this.$position;
            do {
                value2 = mutableStateFlow3.getValue();
                stagePositions2 = (StagePositions) value2;
            } while (!mutableStateFlow3.compareAndSet(value2, StagePositions.copy$default(stagePositions2, null, null, StagePositions.StagePosition.copy$default(stagePositions2.getCell(), 0, i12, 1, null), 3, null)));
        }
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((SplitTaskSource$2$listener$1$onStagePositionChanged$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
