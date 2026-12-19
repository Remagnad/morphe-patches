package oc;

import android.animation.ValueAnimator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ e f18865e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f18866h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ValueAnimator f18867i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(e eVar, boolean z2, ValueAnimator valueAnimator, Continuation continuation) {
        super(2, continuation);
        this.f18865e = eVar;
        this.f18866h = z2;
        this.f18867i = valueAnimator;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b(this.f18865e, this.f18866h, this.f18867i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        b bVar = (b) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        bVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        n8.b bVar;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        k kVar = this.f18865e.f18880e;
        if (kVar != null && (bVar = kVar.f18893c) != null) {
            bVar.invoke(Boxing.boxBoolean(this.f18866h), Boxing.boxFloat(this.f18867i.getAnimatedFraction()));
        }
        return mm.n.f17980a;
    }
}
