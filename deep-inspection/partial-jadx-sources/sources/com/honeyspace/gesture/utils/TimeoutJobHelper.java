package com.honeyspace.gesture.utils;

import android.content.Context;
import android.provider.Settings;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import java.util.concurrent.CancellationException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Job;
import mm.n;
import um.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class TimeoutJobHelper implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final int TIMEOUT_DURATION_MS = 600;
    private final float animationDurationScale;
    private final CoroutineScope scope;
    private final String tag;
    private Job waitingJob;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.utils.TimeoutJobHelper$runAfterTimeoutDuration$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.utils.TimeoutJobHelper$runAfterTimeoutDuration$1", f = "TimeoutJobHelper.kt", i = {0}, l = {38}, m = "invokeSuspend", n = {"$this$launch"}, s = {"L$0"})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ String $reason;
        final /* synthetic */ a $timeoutCallback;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(String str, a aVar, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$reason = str;
            this.$timeoutCallback = aVar;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass1 anonymousClass1 = TimeoutJobHelper.this.new AnonymousClass1(this.$reason, this.$timeoutCallback, continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            CoroutineScope coroutineScope;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                CoroutineScope coroutineScope2 = (CoroutineScope) this.L$0;
                float f10 = TimeoutJobHelper.this.animationDurationScale;
                this.L$0 = coroutineScope2;
                this.label = 1;
                if (DelayKt.delay((long) (f10 * 600), this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                coroutineScope = coroutineScope2;
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                coroutineScope = (CoroutineScope) this.L$0;
                uh.a.l0(obj);
            }
            LogTagBuildersKt.info(TimeoutJobHelper.this, "Timeout reason : " + this.$reason);
            this.$timeoutCallback.mo181invoke();
            CoroutineScopeKt.cancel$default(coroutineScope, null, 1, null);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public TimeoutJobHelper(Context context, CoroutineScope coroutineScope) {
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        this.scope = coroutineScope;
        this.tag = "GestureTimeoutHandler";
        float f10 = Settings.Global.getFloat(context.getContentResolver(), "animator_duration_scale", 1.0f);
        this.animationDurationScale = f10 >= 1.0f ? f10 : 1.0f;
    }

    public final void cancelCurrentJob() {
        Job job = this.waitingJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
    }

    public final CoroutineScope getScope() {
        return this.scope;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void runAfterTimeoutDuration(a aVar, String str) {
        k.m(aVar, "timeoutCallback");
        k.m(str, "reason");
        cancelCurrentJob();
        this.waitingJob = BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new AnonymousClass1(str, aVar, null), 3, null);
    }
}
