package xd;

import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.view.View;
import com.honeyspace.common.performance.JankWrapper;
import com.honeyspace.common.utils.AnimatorExtentionsKt;
import com.honeyspace.common.utils.CoroutineUtilKt;
import com.honeyspace.common.utils.DeviceType;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class c1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25443e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f25444h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f25445i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Runnable f25446j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ f1 f25447k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c1(View view, boolean z2, Runnable runnable, f1 f1Var, Continuation continuation) {
        super(2, continuation);
        this.f25444h = view;
        this.f25445i = z2;
        this.f25446j = runnable;
        this.f25447k = f1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c1(this.f25444h, this.f25445i, this.f25446j, this.f25447k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f25443e;
        Runnable runnable = this.f25446j;
        f1 f1Var = this.f25447k;
        int i10 = 1;
        boolean z2 = this.f25445i;
        if (i6 == 0) {
            uh.a.l0(obj);
            JankWrapper jankWrapper = JankWrapper.INSTANCE;
            JankWrapper.CUJ cuj = z2 ? JankWrapper.CUJ.TASKBAR_COLLAPSE : JankWrapper.CUJ.TASKBAR_EXPAND;
            View view = this.f25444h;
            jankWrapper.begin(view, cuj);
            AnimatorSet animatorSet = new AnimatorSet();
            int i11 = 2;
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
            int i12 = 0;
            valueAnimatorOfFloat.addUpdateListener(new y0(0, view, valueAnimatorOfFloat));
            if (DeviceType.Companion.getIS_DEBUG_DEVICE()) {
                AnimatorExtentionsKt.addTraceTag(valueAnimatorOfFloat, "animateIconAlphaScale");
            }
            valueAnimatorOfFloat.addListener(new a1(view, f1Var, z2, i11));
            valueAnimatorOfFloat.addListener(new a1(view, f1Var, z2, i10));
            valueAnimatorOfFloat.addListener(new a1(view, f1Var, z2, i12));
            ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(0.0f, 1.0f);
            int taskbarHeight = f1Var.f25488k.getTaskbarHeight(f1Var.f25484e);
            valueAnimatorOfFloat2.addUpdateListener(new z0(taskbarHeight, view, valueAnimatorOfFloat2));
            valueAnimatorOfFloat2.addListener(new b1(view, taskbarHeight, 2, z2));
            valueAnimatorOfFloat2.addListener(new b1(view, taskbarHeight, 1, z2));
            valueAnimatorOfFloat2.addListener(new b1(view, taskbarHeight, 0, z2));
            animatorSet.playTogether(valueAnimatorOfFloat, valueAnimatorOfFloat2);
            animatorSet.setDuration(400L);
            animatorSet.setStartDelay(!z2 ? 300L : 0L);
            if (!z2 && runnable != null) {
                runnable.run();
            }
            if (z2) {
                animatorSet.reverse();
            } else {
                animatorSet.start();
            }
            this.f25443e = 1;
            if (CoroutineUtilKt.awaitEnd(animatorSet, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        if (z2 && runnable != null) {
            runnable.run();
        }
        f1Var.f25492o = null;
        return mm.n.f17980a;
    }
}
