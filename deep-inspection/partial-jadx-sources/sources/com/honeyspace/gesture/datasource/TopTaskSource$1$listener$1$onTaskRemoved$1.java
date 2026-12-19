package com.honeyspace.gesture.datasource;

import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.ArrayList;
import java.util.Collection;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;
import nm.m;
import um.c;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.gesture.datasource.TopTaskSource$1$listener$1$onTaskRemoved$1", f = "TopTaskSource.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class TopTaskSource$1$listener$1$onTaskRemoved$1 extends SuspendLambda implements e {
    final /* synthetic */ int $taskId;
    int label;
    final /* synthetic */ TopTaskSource this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TopTaskSource$1$listener$1$onTaskRemoved$1(TopTaskSource topTaskSource, int i6, Continuation<? super TopTaskSource$1$listener$1$onTaskRemoved$1> continuation) {
        super(2, continuation);
        this.this$0 = topTaskSource;
        this.$taskId = i6;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean invokeSuspend$lambda$2$lambda$1(c cVar, Object obj) {
        return ((Boolean) cVar.invoke(obj)).booleanValue();
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new TopTaskSource$1$listener$1$onTaskRemoved$1(this.this$0, this.$taskId, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object value;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        LogTagBuildersKt.info(this.this$0, "onTaskRemoved: " + this.$taskId);
        MutableStateFlow mutableStateFlow = this.this$0._runningTaskInfosVisible;
        TopTaskSource topTaskSource = this.this$0;
        do {
            value = mutableStateFlow.getValue();
        } while (!mutableStateFlow.compareAndSet(value, topTaskSource.loadTopTasks(true)));
        TopTaskSource topTaskSource2 = this.this$0;
        ArrayList arrayListX0 = m.X0((Collection) topTaskSource2._runningTaskInfos.getValue());
        TopTaskSource topTaskSource3 = this.this$0;
        arrayListX0.removeIf(new a(0, new TopTaskSource$1$listener$1$onTaskRemoved$1$2$1(this.$taskId)));
        if (arrayListX0.isEmpty()) {
            arrayListX0.addAll(topTaskSource3.loadTopTasks(false));
        }
        topTaskSource2.updateRunningTasks(arrayListX0);
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((TopTaskSource$1$listener$1$onTaskRemoved$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
