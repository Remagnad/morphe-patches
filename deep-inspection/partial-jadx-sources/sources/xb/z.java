package xb;

import android.animation.ValueAnimator;
import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class z extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f25396e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m0 f25397h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z(m0 m0Var, Continuation continuation) {
        super(2, continuation);
        this.f25397h = m0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        z zVar = new z(this.f25397h, continuation);
        zVar.f25396e = ((Boolean) obj).booleanValue();
        return zVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        z zVar = (z) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        zVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f25396e;
        m0 m0Var = this.f25397h;
        LogTagBuildersKt.info(m0Var, "StartPageReorder, start? " + z2 + ", state? " + m0Var.f25370z);
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setInterpolator(e.a.f9126c);
        valueAnimatorOfFloat.setDuration(z2 ? 150L : 400L);
        valueAnimatorOfFloat.addUpdateListener(new r8.c(m0Var, valueAnimatorOfFloat, z2, 3));
        valueAnimatorOfFloat.addListener(new m6.s(7, m0Var));
        valueAnimatorOfFloat.start();
        return mm.n.f17980a;
    }
}
