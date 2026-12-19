package xd;

import android.graphics.drawable.Drawable;
import android.os.Trace;
import android.widget.ImageView;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarGesturesLayout;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ NavigationBarGesturesLayout f25472e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(NavigationBarGesturesLayout navigationBarGesturesLayout, Continuation continuation) {
        super(2, continuation);
        this.f25472e = navigationBarGesturesLayout;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e(this.f25472e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e eVar = (e) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        eVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        NavigationBarGesturesLayout navigationBarGesturesLayout = this.f25472e;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        try {
            Trace.beginSection("applyNavbarGestureHandles");
            for (ImageView imageView : navigationBarGesturesLayout.getHandleList()) {
                int iIntValue = ((Number) navigationBarGesturesLayout.f7209x.mo181invoke()).intValue();
                td.b bVar = navigationBarGesturesLayout.w;
                boolean z2 = true;
                Drawable drawableA = bVar != null ? bVar.a(iIntValue == 1 ? "TYPE_GESTURE_HANDLE_HINT" : "TYPE_GESTURE_HINT") : null;
                if (iIntValue == 1) {
                    int defaultGestureHintWidth = navigationBarGesturesLayout.getDefaultGestureHintWidth();
                    int intrinsicWidth = 0;
                    if (drawableA == null || drawableA.getIntrinsicWidth() != defaultGestureHintWidth) {
                        z2 = false;
                    }
                    if (!z2 && drawableA != null) {
                        intrinsicWidth = drawableA.getIntrinsicWidth();
                    }
                    navigationBarGesturesLayout.m(intrinsicWidth, imageView);
                }
                imageView.setImageDrawable(drawableA);
                imageView.setImageTintBlendMode(null);
                imageView.postInvalidate();
            }
            NavigationBarGesturesLayout.f(navigationBarGesturesLayout);
            return mm.n.f17980a;
        } finally {
            Trace.endSection();
        }
    }
}
