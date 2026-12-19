package re;

import android.os.VibrationEffect;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ g f21659e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f21660h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(g gVar, int i6, Continuation continuation) {
        super(2, continuation);
        this.f21659e = gVar;
        this.f21660h = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f(this.f21659e, this.f21660h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f fVar = (f) create((CoroutineScope) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        fVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        g gVar = this.f21659e;
        VibrationEffect vibrationEffectSemCreateWaveform = VibrationEffect.semCreateWaveform(gVar.f21672f ? g.f21664j : this.f21660h, -1, VibrationEffect.SemMagnitudeType.TYPE_TOUCH);
        k.l(vibrationEffectSemCreateWaveform, "semCreateWaveform(\n     ….TYPE_TOUCH\n            )");
        gVar.f21670d.vibrate(vibrationEffectSemCreateWaveform, g.f21663i);
        return n.f17980a;
    }
}
