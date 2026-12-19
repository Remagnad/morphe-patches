package xf;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.util.Property;
import android.view.View;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyScreen;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ p f25692e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(p pVar, Continuation continuation) {
        super(2, continuation);
        this.f25692e = pVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n(this.f25692e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        n nVar = (n) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar2 = mm.n.f17980a;
        nVar.invokeSuspend(nVar2);
        return nVar2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        p pVar = this.f25692e;
        HoneyScreen screen = pVar.getHoneyScreenManager().getScreen(pVar.getHoneyScreenManager().getCurrentHoneyScreen());
        View view = screen != null ? ((Honey) screen).getView() : null;
        if (view == null) {
            view = pVar.f25702m;
        }
        if (view != null) {
            AnimatorSet animatorSet = new AnimatorSet();
            Property property = View.SCALE_X;
            float f10 = p.f25695n;
            animatorSet.play(ObjectAnimator.ofFloat(view, (Property<View, Float>) property, f10, 0.8f).setDuration(200L));
            animatorSet.play(ObjectAnimator.ofFloat(view, (Property<View, Float>) View.SCALE_Y, f10, 0.8f).setDuration(200L));
            animatorSet.play(ObjectAnimator.ofFloat(view, (Property<View, Float>) View.ALPHA, f10, 0.8f).setDuration(200L));
            animatorSet.addListener(new m(pVar, view));
            animatorSet.start();
        }
        return mm.n.f17980a;
    }
}
