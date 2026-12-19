package xd;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.view.View;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarGesturesLayout;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ NavigationBarGesturesLayout f25494e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f25495h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f25496i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ View f25497j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f25498k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ long f25499l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(NavigationBarGesturesLayout navigationBarGesturesLayout, int i6, int i10, View view, int i11, long j10, Continuation continuation) {
        super(2, continuation);
        this.f25494e = navigationBarGesturesLayout;
        this.f25495h = i6;
        this.f25496i = i10;
        this.f25497j = view;
        this.f25498k = i11;
        this.f25499l = j10;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new g(this.f25494e, this.f25495h, this.f25496i, this.f25497j, this.f25498k, this.f25499l, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        g gVar = (g) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        gVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        NavigationBarGesturesLayout navigationBarGesturesLayout = this.f25494e;
        float dragArea = navigationBarGesturesLayout.getDragArea();
        float maxDragArea = navigationBarGesturesLayout.getMaxDragArea();
        int iAbs = navigationBarGesturesLayout.f7202p == 1 ? Math.abs(this.f25496i) : this.f25495h;
        float f10 = iAbs;
        float f11 = (maxDragArea * f10) / dragArea;
        float fMin = iAbs > 0 ? Math.min(maxDragArea, f11) : Math.max(-maxDragArea, f11);
        float maxScale = navigationBarGesturesLayout.getMaxScale();
        float fMin2 = Math.min((((maxScale - 1.0f) * f10) / dragArea) + 1.0f, maxScale);
        int i6 = navigationBarGesturesLayout.f7202p;
        View view = this.f25497j;
        if (i6 == 1) {
            if (view != null) {
                view.setTranslationY(-fMin);
            }
        } else if (view != null) {
            view.setTranslationX(fMin);
        }
        if (view != null) {
            view.setScaleX(fMin2);
        }
        if (view != null) {
            view.setTranslationZ(1000.0f);
        }
        if (this.f25498k == 1) {
            if (this.f25499l == 0) {
                AnimatorSet animatorSet = navigationBarGesturesLayout.f7201o;
                if (animatorSet != null) {
                    animatorSet.cancel();
                }
                navigationBarGesturesLayout.f7201o = null;
            } else if (view != null && navigationBarGesturesLayout.f7201o == null) {
                ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(view, "scaleX", 1.0f);
                navigationBarGesturesLayout.f7201o = new AnimatorSet();
                AnimatorSet animatorSet2 = navigationBarGesturesLayout.f7201o;
                if (animatorSet2 != null) {
                    animatorSet2.playTogether(objectAnimatorOfFloat);
                }
                AnimatorSet animatorSet3 = navigationBarGesturesLayout.f7201o;
                if (animatorSet3 != null) {
                    animatorSet3.setDuration(500L);
                }
                AnimatorSet animatorSet4 = navigationBarGesturesLayout.f7201o;
                if (animatorSet4 != null) {
                    animatorSet4.setInterpolator(a1.a.b(0.17f, 0.17f, 0.1f, 1.0f));
                }
                AnimatorSet animatorSet5 = navigationBarGesturesLayout.f7201o;
                if (animatorSet5 != null) {
                    animatorSet5.start();
                }
                view.setScaleY(1.0f);
            }
        }
        return mm.n.f17980a;
    }
}
