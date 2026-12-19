package com.honeyspace.gesture.motiondetector;

import android.content.Context;
import android.content.res.Resources;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.concurrent.CancellationException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.JobKt__JobKt;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class MotionPauseDetector implements LogTag {
    public static final Companion Companion = new Companion(null);
    public static final long FORCE_PAUSE_TIMEOUT = 300;
    public static final long HARDER_TRIGGER_TIMEOUT = 400;
    public static final float RAPID_DECELERATION_FACTOR = 0.6f;
    private final boolean directionY;
    private boolean disallowPause;
    private boolean hasEverBeenPaused;
    private boolean isPaused;
    private Job job;
    private final boolean makePauseHarderToTrigger;
    private final MotionPauseListener motionPauseListener;
    private Float previousVelocity;
    private CoroutineScope scope;
    private long slowStartTime;
    private float speedFast;
    private float speedSlow;
    private float speedSomewhatFast;
    private float speedVerySlow;
    private final String tag;
    private SystemVelocityProvider velocityProvider;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public static final class SystemVelocityProvider {
        private final VelocityTracker velocityTracker;

        public SystemVelocityProvider() {
            VelocityTracker velocityTrackerObtain = VelocityTracker.obtain();
            k.l(velocityTrackerObtain, "obtain()");
            this.velocityTracker = velocityTrackerObtain;
        }

        public final void addMotionEvent(MotionEvent motionEvent) {
            this.velocityTracker.addMovement(motionEvent);
            this.velocityTracker.computeCurrentVelocity(1);
        }

        public final void clear() {
            this.velocityTracker.clear();
            this.velocityTracker.recycle();
        }

        public final float getXVelocity(int i6) {
            return this.velocityTracker.getXVelocity(i6);
        }

        public final float getYVelocity(int i6) {
            return this.velocityTracker.getYVelocity(i6);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.motiondetector.MotionPauseDetector$startForcePauseTimeout$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.motiondetector.MotionPauseDetector$startForcePauseTimeout$1", f = "MotionPauseDetector.kt", i = {}, l = {59}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ MotionEvent $ev;
        final /* synthetic */ long $timeoutMs;
        int label;
        final /* synthetic */ MotionPauseDetector this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(long j10, MotionPauseDetector motionPauseDetector, MotionEvent motionEvent, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$timeoutMs = j10;
            this.this$0 = motionPauseDetector;
            this.$ev = motionEvent;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$timeoutMs, this.this$0, this.$ev, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                long j10 = this.$timeoutMs;
                this.label = 1;
                if (DelayKt.delay(j10, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            LogTagBuildersKt.info(this.this$0, "motion pause detected by force pause timeout");
            this.this$0.updatePaused(this.$ev, true, "Force pause timeout");
            this.this$0.cancelForcePauseTimeout();
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public MotionPauseDetector(@ApplicationContext Context context, boolean z2, MotionPauseListener motionPauseListener, boolean z3) {
        k.m(context, "context");
        k.m(motionPauseListener, "motionPauseListener");
        this.makePauseHarderToTrigger = z2;
        this.motionPauseListener = motionPauseListener;
        this.directionY = z3;
        this.tag = "MotionPauseDetector";
        Resources resources = context.getResources();
        k.l(resources, "context.resources");
        this.speedVerySlow = resources.getDimension(R.dimen.motion_pause_detector_speed_very_slow);
        this.speedSlow = resources.getDimension(R.dimen.motion_pause_detector_speed_slow);
        this.speedSomewhatFast = resources.getDimension(R.dimen.motion_pause_detector_speed_somewhat_fast);
        this.speedFast = resources.getDimension(R.dimen.motion_pause_detector_speed_fast);
        this.velocityProvider = new SystemVelocityProvider();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void cancelForcePauseTimeout() {
        Job job = this.job;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
    }

    private final void checkMotionPaused(MotionEvent motionEvent, float f10, float f11) {
        String str;
        String str2;
        float fAbs = Math.abs(f10);
        float fAbs2 = Math.abs(f11);
        boolean z2 = true;
        boolean z3 = false;
        if (!this.isPaused) {
            if ((f10 < 0.0f) != (f11 < 0.0f)) {
                str2 = "Velocity changed directions";
            } else {
                float f12 = this.speedVerySlow;
                boolean z9 = fAbs < f12 && fAbs2 < f12;
                if (z9 || this.hasEverBeenPaused) {
                    str = "Pause requires back to back slow speeds";
                } else {
                    z9 = ((fAbs > (fAbs2 * 0.6f) ? 1 : (fAbs == (fAbs2 * 0.6f) ? 0 : -1)) < 0) && fAbs < this.speedSomewhatFast;
                    str = "Didn't have back to back slow speeds, checking for rapid deceleration on first pause only";
                }
                if (!this.makePauseHarderToTrigger) {
                    z3 = z9;
                    str2 = str;
                } else if (fAbs < this.speedSlow) {
                    if (this.slowStartTime == 0) {
                        this.slowStartTime = motionEvent.getEventTime();
                    }
                    z2 = motionEvent.getEventTime() - this.slowStartTime >= 400;
                    str2 = "Maintained slow speed for sufficient duration when making pause harder to trigger";
                } else {
                    this.slowStartTime = 0L;
                    str2 = "Intentionally making pause harder to trigger";
                }
            }
            updatePaused(motionEvent, z3, str2);
        }
        float f13 = this.speedFast;
        if (fAbs >= f13 && fAbs2 >= f13) {
            z2 = false;
        }
        str2 = "Was paused, but started moving at a fast speed";
        z3 = z2;
        updatePaused(motionEvent, z3, str2);
    }

    private final void startForcePauseTimeout(MotionEvent motionEvent) {
        long j10 = this.makePauseHarderToTrigger ? 400L : 300L;
        cancelForcePauseTimeout();
        this.job = JobKt__JobKt.Job$default((Job) null, 1, (Object) null);
        CoroutineDispatcher coroutineDispatcher = Dispatchers.getDefault();
        Job job = this.job;
        k.j(job);
        CoroutineScope CoroutineScope = CoroutineScopeKt.CoroutineScope(coroutineDispatcher.plus(job));
        this.scope = CoroutineScope;
        if (CoroutineScope != null) {
            BuildersKt__Builders_commonKt.launch$default(CoroutineScope, null, null, new AnonymousClass1(j10, this, motionEvent, null), 3, null);
        } else {
            k.Z("scope");
            throw null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updatePaused(MotionEvent motionEvent, boolean z2, String str) {
        boolean z3 = false;
        if (this.disallowPause) {
            str = "Disallow pause; otherwise, would have been " + z2 + " due to " + str;
            z2 = false;
        }
        if (this.isPaused != z2) {
            this.isPaused = z2;
            LogTagBuildersKt.debug(this, "updatePaused, " + ("onMotionPauseChanged, paused=" + z2 + ", reason=" + str));
            if (!this.hasEverBeenPaused && this.isPaused) {
                z3 = true;
            }
            if (this.isPaused) {
                this.hasEverBeenPaused = true;
            }
            MotionPauseListener motionPauseListener = this.motionPauseListener;
            if (motionPauseListener != null) {
                if (z3) {
                    motionPauseListener.onMotionPauseDetected();
                }
                MotionPauseListener motionPauseListener2 = this.motionPauseListener;
                k.j(motionPauseListener2);
                motionPauseListener2.onMotionPauseChanged(motionEvent, this.isPaused);
            }
        }
    }

    public final void addPosition(MotionEvent motionEvent) {
        k.m(motionEvent, "ev");
        addPosition(motionEvent, 0);
    }

    public final void clear() {
        LogTagBuildersKt.info(this, "clear");
        this.velocityProvider.clear();
        this.previousVelocity = null;
        this.hasEverBeenPaused = false;
        this.isPaused = false;
        this.slowStartTime = 0L;
        cancelForcePauseTimeout();
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final float getXVelocity(int i6) {
        return this.velocityProvider.getXVelocity(i6);
    }

    public final float getYVelocity(int i6) {
        return this.velocityProvider.getYVelocity(i6);
    }

    public final boolean isPaused() {
        return this.isPaused;
    }

    public final void setDisallowPause(MotionEvent motionEvent, boolean z2) {
        k.m(motionEvent, "event");
        this.disallowPause = z2;
        updatePaused(motionEvent, this.isPaused, "Set disallowPause=" + z2);
    }

    public final void addPosition(MotionEvent motionEvent, int i6) {
        k.m(motionEvent, "ev");
        startForcePauseTimeout(motionEvent);
        this.velocityProvider.addMotionEvent(motionEvent);
        float yVelocity = this.directionY ? this.velocityProvider.getYVelocity(motionEvent.getPointerId(i6)) : this.velocityProvider.getXVelocity(motionEvent.getPointerId(i6));
        Float f10 = this.previousVelocity;
        if (f10 != null && !k.c(f10, 0.0f)) {
            Float f11 = this.previousVelocity;
            k.j(f11);
            checkMotionPaused(motionEvent, yVelocity, f11.floatValue());
        }
        this.previousVelocity = Float.valueOf(yVelocity);
    }

    public /* synthetic */ MotionPauseDetector(Context context, boolean z2, MotionPauseListener motionPauseListener, boolean z3, int i6, f fVar) {
        this(context, z2, motionPauseListener, (i6 & 8) != 0 ? true : z3);
    }
}
