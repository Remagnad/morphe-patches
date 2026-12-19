package com.honeyspace.gesture.datasource;

import android.app.ActivityManager;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.List;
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
@DebugMetadata(c = "com.honeyspace.gesture.datasource.TopTaskSource$1$listener$1$onActivityUnpinned$1", f = "TopTaskSource.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class TopTaskSource$1$listener$1$onActivityUnpinned$1 extends SuspendLambda implements e {
    int label;
    final /* synthetic */ TopTaskSource$1$listener$1 this$0;
    final /* synthetic */ TopTaskSource this$1;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TopTaskSource$1$listener$1$onActivityUnpinned$1(TopTaskSource$1$listener$1 topTaskSource$1$listener$1, TopTaskSource topTaskSource, Continuation<? super TopTaskSource$1$listener$1$onActivityUnpinned$1> continuation) {
        super(2, continuation);
        this.this$0 = topTaskSource$1$listener$1;
        this.this$1 = topTaskSource;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new TopTaskSource$1$listener$1$onActivityUnpinned$1(this.this$0, this.this$1, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object value;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        super/*com.android.systemui.shared.system.TaskStackChangeListener*/.onActivityUnpinned();
        LogTagBuildersKt.info(this.this$1, "onActivityUnpinned");
        MutableStateFlow mutableStateFlow = this.this$1._pinnedTaskId;
        do {
            value = mutableStateFlow.getValue();
            ((Number) value).intValue();
        } while (!mutableStateFlow.compareAndSet(value, Boxing.boxInt(-1)));
        TopTaskSource topTaskSource = this.this$1;
        topTaskSource.updateRunningTasks(TopTaskSourceKt.moveToFirst((List<? extends ActivityManager.RunningTaskInfo>) topTaskSource._runningTaskInfos.getValue(), (List<? extends ActivityManager.RunningTaskInfo>) this.this$1.loadTopTasks(false)));
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((TopTaskSource$1$listener$1$onActivityUnpinned$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
