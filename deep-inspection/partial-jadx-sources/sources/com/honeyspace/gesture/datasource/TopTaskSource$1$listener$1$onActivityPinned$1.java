package com.honeyspace.gesture.datasource;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.gesture.datasource.TopTaskSource$1$listener$1$onActivityPinned$1", f = "TopTaskSource.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class TopTaskSource$1$listener$1$onActivityPinned$1 extends SuspendLambda implements e {
    final /* synthetic */ String $packageName;
    final /* synthetic */ int $stackId;
    final /* synthetic */ int $taskId;
    final /* synthetic */ int $userId;
    int label;
    final /* synthetic */ TopTaskSource this$0;
    final /* synthetic */ TopTaskSource$1$listener$1 this$1;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TopTaskSource$1$listener$1$onActivityPinned$1(TopTaskSource topTaskSource, String str, int i6, int i10, int i11, TopTaskSource$1$listener$1 topTaskSource$1$listener$1, Continuation<? super TopTaskSource$1$listener$1$onActivityPinned$1> continuation) {
        super(2, continuation);
        this.this$0 = topTaskSource;
        this.$packageName = str;
        this.$userId = i6;
        this.$taskId = i10;
        this.$stackId = i11;
        this.this$1 = topTaskSource$1$listener$1;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new TopTaskSource$1$listener$1$onActivityPinned$1(this.this$0, this.$packageName, this.$userId, this.$taskId, this.$stackId, this.this$1, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object value;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        TopTaskSource topTaskSource = this.this$0;
        String str = this.$packageName;
        int i6 = this.$userId;
        int i10 = this.$taskId;
        int i11 = this.$stackId;
        StringBuilder sbU = android.support.v4.media.e.u("onActivityPinned: ", str, ", ", i6, ", ");
        sbU.append(i10);
        sbU.append(", ");
        sbU.append(i11);
        LogTagBuildersKt.info(topTaskSource, sbU.toString());
        super/*com.android.systemui.shared.system.TaskStackChangeListener*/.onActivityPinned(this.$packageName, this.$userId, this.$taskId, this.$stackId);
        MutableStateFlow mutableStateFlow = this.this$0._pinnedTaskId;
        int i12 = this.$taskId;
        do {
            value = mutableStateFlow.getValue();
            ((Number) value).intValue();
        } while (!mutableStateFlow.compareAndSet(value, Boxing.boxInt(i12)));
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((TopTaskSource$1$listener$1$onActivityPinned$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
