package com.honeyspace.gesture.datasource;

import android.app.ActivityManager;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.gesture.datasource.TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1", f = "TopTaskSource.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1 extends SuspendLambda implements e {
    final /* synthetic */ int $taskId;
    int label;
    final /* synthetic */ TopTaskSource this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1(TopTaskSource topTaskSource, int i6, Continuation<? super TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1> continuation) {
        super(2, continuation);
        this.this$0 = topTaskSource;
        this.$taskId = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1(this.this$0, this.$taskId, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object next;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        LogTagBuildersKt.info(this.this$0, "onTaskWindowingModeChanged() called with: taskId = [" + this.$taskId + "]");
        List listLoadTopTasks = this.this$0.loadTopTasks(false);
        int i6 = this.$taskId;
        Iterator it = listLoadTopTasks.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((ActivityManager.RunningTaskInfo) next).taskId == i6));
        ActivityManager.RunningTaskInfo runningTaskInfo = (ActivityManager.RunningTaskInfo) next;
        if (runningTaskInfo != null) {
            TopTaskSource topTaskSource = this.this$0;
            topTaskSource.updateRunningTasks(TopTaskSourceKt.replace((List) topTaskSource._runningTaskInfos.getValue(), runningTaskInfo));
        }
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
