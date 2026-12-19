package fd;

import android.animation.ValueAnimator;
import android.graphics.Point;
import android.view.DragEvent;
import android.view.View;
import com.honeyspace.ui.common.drag.DragInfo;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ DragInfo f11099e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f11100h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ DragEvent f11101i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(DragInfo dragInfo, View view, DragEvent dragEvent, Continuation continuation) {
        super(2, continuation);
        this.f11099e = dragInfo;
        this.f11100h = view;
        this.f11101i = dragEvent;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n(this.f11099e, this.f11100h, this.f11101i, continuation);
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
        Point point = this.f11099e.getDragItems().get(0).getPoint();
        int[] iArr = new int[2];
        View view = this.f11100h;
        view.getLocationOnScreen(iArr);
        DragEvent dragEvent = this.f11101i;
        float x2 = dragEvent.getX() - iArr[0];
        float y2 = dragEvent.getY() - iArr[1];
        float f10 = x2 - (point != null ? point.x : 0);
        float f11 = y2 - (point != null ? point.y : 0);
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(1.0f, 0.0f);
        valueAnimatorOfFloat.addUpdateListener(new ic.b(view, f10, f11, 1));
        valueAnimatorOfFloat.addListener(new m6.s(11, view));
        valueAnimatorOfFloat.start();
        return mm.n.f17980a;
    }
}
