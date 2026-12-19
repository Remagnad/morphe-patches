package xd;

import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.view.View;
import android.view.animation.PathInterpolator;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.AnimatorExtentionsKt;
import com.honeyspace.common.utils.CoroutineUtilKt;
import com.honeyspace.common.utils.DeviceType;
import com.honeyspace.common.utils.KeyguardManagerHelper;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final class e1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public AnimatorSet f25475e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ValueAnimator f25476h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ValueAnimator f25477i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f25478j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ f1 f25479k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ Runnable f25480l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ View f25481m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e1(f1 f1Var, Runnable runnable, View view, Continuation continuation) {
        super(2, continuation);
        this.f25479k = f1Var;
        this.f25480l = runnable;
        this.f25481m = view;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e1(this.f25479k, this.f25480l, this.f25481m, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:66:0x0168  */
    /* JADX WARN: Code duplicated, block: B:68:0x0172  */
    /* JADX WARN: Code duplicated, block: B:69:0x0175  */
    /* JADX WARN: Code duplicated, block: B:80:0x01ae  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        AnimatorSet animatorSet;
        ValueAnimator valueAnimatorOfFloat;
        ValueAnimator valueAnimatorOfFloat2;
        long j10;
        Job job;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f25478j;
        mm.n nVar = mm.n.f17980a;
        Runnable runnable = this.f25480l;
        View view = this.f25481m;
        f1 f1Var = this.f25479k;
        if (i6 != 0) {
            if (i6 == 1) {
                ValueAnimator valueAnimator = this.f25477i;
                valueAnimatorOfFloat = this.f25476h;
                animatorSet = this.f25475e;
                uh.a.l0(obj);
                valueAnimatorOfFloat2 = valueAnimator;
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                job = null;
            }
            f1Var.f25491n = job;
            if (runnable != null) {
                runnable.run();
            }
            return nVar;
        }
        uh.a.l0(obj);
        animatorSet = new AnimatorSet();
        valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        KeyguardManagerHelper keyguardManagerHelper = KeyguardManagerHelper.INSTANCE;
        long j11 = keyguardManagerHelper.isDeviceLocked(f1Var.f25484e) ? 0L : 200L;
        valueAnimatorOfFloat.setStartDelay(f1Var.b() ? 133L : 0L);
        if (f1Var.b()) {
            j11 = 283;
        }
        valueAnimatorOfFloat.setDuration(j11);
        valueAnimatorOfFloat.setInterpolator(new PathInterpolator(0.22f, 0.0f, 0.0f, 1.0f));
        valueAnimatorOfFloat.addUpdateListener(new com.honeyspace.transition.anim.d(view, f1Var, 5, valueAnimatorOfFloat));
        DeviceType.Companion companion = DeviceType.Companion;
        if (companion.getIS_DEBUG_DEVICE()) {
            AnimatorExtentionsKt.addTraceTag(valueAnimatorOfFloat, "animateIconAlphaScale");
        }
        valueAnimatorOfFloat.addListener(new d1(view, f1Var, 2));
        valueAnimatorOfFloat.addListener(new d1(view, f1Var, 1));
        valueAnimatorOfFloat.addListener(new d1(view, f1Var, 0));
        valueAnimatorOfFloat2 = ValueAnimator.ofFloat(0.0f, 1.0f);
        long j12 = keyguardManagerHelper.isDeviceLocked(f1Var.f25484e) ? 0L : 66L;
        valueAnimatorOfFloat2.setStartDelay(f1Var.b() ? 133L : 0L);
        valueAnimatorOfFloat2.setDuration(f1Var.b() ? 283L : j12);
        valueAnimatorOfFloat2.addUpdateListener(new y0(1, view, valueAnimatorOfFloat2));
        if (companion.getIS_DEBUG_DEVICE()) {
            AnimatorExtentionsKt.addTraceTag(valueAnimatorOfFloat2, "animateIconAlphaScale");
        }
        valueAnimatorOfFloat2.addListener(new d1(view, f1Var, 5));
        valueAnimatorOfFloat2.addListener(new d1(view, f1Var, 4));
        valueAnimatorOfFloat2.addListener(new d1(view, f1Var, 3));
        Job job2 = f1Var.f25492o;
        if (job2 != null && job2.isActive()) {
            LogTagBuildersKt.info(f1Var, "skip animation because of stash animation running");
            if (f1Var.b()) {
                f1Var.f25491n = null;
                if (runnable != null) {
                    runnable.run();
                }
                return nVar;
            }
            this.f25475e = animatorSet;
            this.f25476h = valueAnimatorOfFloat;
            this.f25477i = valueAnimatorOfFloat2;
            this.f25478j = 1;
            if (DelayKt.delay(400L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        if (f1Var.f25486i.getNeedToHide()) {
            if (KeyguardManagerHelper.INSTANCE.isDeviceLocked(f1Var.f25484e)) {
                j10 = 0;
            } else {
                j10 = 283;
            }
            valueAnimatorOfFloat2.setStartDelay(0L);
            valueAnimatorOfFloat2.setDuration(j10);
            view.setTranslationY(0.0f);
            animatorSet.playTogether(valueAnimatorOfFloat2);
        } else {
            if ((view.getTranslationY() == 0.0f) && f1Var.b()) {
                if (KeyguardManagerHelper.INSTANCE.isDeviceLocked(f1Var.f25484e)) {
                    j10 = 0;
                } else {
                    j10 = 283;
                }
                valueAnimatorOfFloat2.setStartDelay(0L);
                valueAnimatorOfFloat2.setDuration(j10);
                view.setTranslationY(0.0f);
                animatorSet.playTogether(valueAnimatorOfFloat2);
            } else {
                animatorSet.playTogether(valueAnimatorOfFloat, valueAnimatorOfFloat2);
            }
        }
        if (f1Var.b()) {
            animatorSet.start();
        } else {
            animatorSet.reverse();
        }
        job = null;
        this.f25475e = null;
        this.f25476h = null;
        this.f25477i = null;
        this.f25478j = 2;
        if (CoroutineUtilKt.awaitEnd(animatorSet, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        f1Var.f25491n = job;
        if (runnable != null) {
            runnable.run();
        }
        return nVar;
    }
}
