package com.honeyspace.common.boost;

import android.os.CountDownTimer;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import androidx.activity.b;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.samsung.android.os.SemPerfManager;
import gi.k;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class TaskBooster implements LogTag {
    private final Runnable EXPIRE_BOOST;
    private final long INVERVAL;
    private final CoroutineDispatcher dispatcher;
    private final Handler handler;
    private final CoroutineScope scope;
    private final String tag;
    private final CountDownTimer timer;
    public static final Companion Companion = new Companion(null);
    private static final String BOOST_TYPE = "TASK_BOOST";
    private static final long TOTAL_MS = 3000;
    private static final long DURATION = 800;
    private static final long DETECT_STOP_EVENT_MS = 400;
    private static final long SHORT_DURATION = 400;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.boost.TaskBooster$boost$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.common.boost.TaskBooster$boost$1", f = "TaskBooster.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskBooster.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            LogTagBuildersKt.info(TaskBooster.this, "boost TASK_BOOST: " + Process.myPid());
            SemPerfManager.sendCommandToSsrm(TaskBooster.BOOST_TYPE, Process.myPid() + "/" + TaskBooster.SHORT_DURATION);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public TaskBooster(CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher) {
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher, "dispatcher");
        this.scope = coroutineScope;
        this.dispatcher = coroutineDispatcher;
        this.tag = "TaskBooster";
        this.EXPIRE_BOOST = new b(13, this);
        this.handler = new Handler(Looper.getMainLooper());
        final long j10 = (long) (DURATION * 0.98f);
        this.INVERVAL = j10;
        final long j11 = TOTAL_MS;
        this.timer = new CountDownTimer(j11, j10) { // from class: com.honeyspace.common.boost.TaskBooster$timer$1
            @Override // android.os.CountDownTimer
            public void onFinish() {
                LogTagBuildersKt.debug(this.this$0, "onFinish() called");
            }

            @Override // android.os.CountDownTimer
            public void onTick(long j12) {
                LogTagBuildersKt.info(this.this$0, "tick TASK_BOOST: " + Process.myPid() + "/" + TaskBooster.DURATION);
                SemPerfManager.sendCommandToSsrm(TaskBooster.BOOST_TYPE, Process.myPid() + "/" + TaskBooster.DURATION);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void EXPIRE_BOOST$lambda$0(TaskBooster taskBooster) {
        k.m(taskBooster, "this$0");
        taskBooster.stop();
    }

    public final void boost() {
        LogTagBuildersKt.debug(this, "boost() called");
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.dispatcher, null, new AnonymousClass1(null), 2, null);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void keepBoosting() {
        this.handler.removeCallbacks(this.EXPIRE_BOOST);
        this.handler.postDelayed(this.EXPIRE_BOOST, DETECT_STOP_EVENT_MS);
    }

    public final void start() {
        LogTagBuildersKt.debug(this, "start() called");
        this.timer.start();
        keepBoosting();
    }

    public final void stop() {
        LogTagBuildersKt.debug(this, "stop() called");
        this.handler.removeCallbacks(this.EXPIRE_BOOST);
        this.timer.cancel();
    }
}
