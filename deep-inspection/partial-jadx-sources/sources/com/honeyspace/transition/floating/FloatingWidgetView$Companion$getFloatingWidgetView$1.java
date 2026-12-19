package com.honeyspace.transition.floating;

import android.graphics.RectF;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import androidx.fragment.app.y;
import com.honeyspace.common.utils.ViewExtensionKt;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.transition.floating.FloatingWidgetView$Companion$getFloatingWidgetView$1", f = "FloatingWidgetView.kt", i = {1}, l = {331, 348}, m = "invokeSuspend", n = {"listener"}, s = {"L$0"})
public final class FloatingWidgetView$Companion$getFloatingWidgetView$1 extends SuspendLambda implements e {
    final /* synthetic */ View $originalView;
    final /* synthetic */ ViewGroup $parent;
    final /* synthetic */ FloatingWidgetView $view;
    final /* synthetic */ RectF $widgetBackgroundPosition;
    Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FloatingWidgetView$Companion$getFloatingWidgetView$1(FloatingWidgetView floatingWidgetView, RectF rectF, View view, ViewGroup viewGroup, Continuation<? super FloatingWidgetView$Companion$getFloatingWidgetView$1> continuation) {
        super(2, continuation);
        this.$view = floatingWidgetView;
        this.$widgetBackgroundPosition = rectF;
        this.$originalView = view;
        this.$parent = viewGroup;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new FloatingWidgetView$Companion$getFloatingWidgetView$1(this.$view, this.$widgetBackgroundPosition, this.$originalView, this.$parent, continuation);
    }

    /* JADX WARN: Code duplicated, block: B:37:0x0081  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws Throwable {
        n nVar;
        ViewTreeObserver.OnDrawListener onDrawListener;
        ViewTreeObserver viewTreeObserver;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableStateFlow mutableStateFlow = this.$view._finalPosition;
            RectF rectF = this.$widgetBackgroundPosition;
            this.label = 1;
            if (mutableStateFlow.emit(rectF, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                onDrawListener = (FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1) this.L$0;
                try {
                    uh.a.l0(obj);
                    throw new y();
                } catch (Throwable th2) {
                    th = th2;
                    viewTreeObserver = this.$originalView.getViewTreeObserver();
                    if (viewTreeObserver != null) {
                        viewTreeObserver.removeOnDrawListener(onDrawListener);
                    }
                    throw th;
                }
            }
            uh.a.l0(obj);
        }
        final z zVar = new z();
        View view = this.$view.widgetBackgroundView;
        n nVar2 = n.f17980a;
        if (view != null) {
            zVar.f16619e = view;
            nVar = nVar2;
        } else {
            nVar = null;
        }
        if (nVar == null) {
            return nVar2;
        }
        final FloatingWidgetView floatingWidgetView = this.$view;
        final View view2 = this.$originalView;
        final ViewGroup viewGroup = this.$parent;
        ViewTreeObserver.OnDrawListener onDrawListener2 = new ViewTreeObserver.OnDrawListener() { // from class: com.honeyspace.transition.floating.FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1
            @Override // android.view.ViewTreeObserver.OnDrawListener
            public void onDraw() {
                RectF rectF2 = new RectF();
                FloatingWidgetView floatingWidgetView2 = floatingWidgetView;
                View view3 = view2;
                Object obj2 = zVar.f16619e;
                if (obj2 == null) {
                    k.Z("descendant");
                    throw null;
                }
                boolean relativePositionOrNot = floatingWidgetView2.getRelativePositionOrNot(view3, (View) obj2, viewGroup, rectF2);
                FloatingWidgetView floatingWidgetView3 = floatingWidgetView;
                if (!relativePositionOrNot || k.d(rectF2, floatingWidgetView3.getFinalPosition().getValue())) {
                    return;
                }
                BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(floatingWidgetView), null, null, new FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1$onDraw$2(floatingWidgetView, rectF2, null), 3, null);
            }
        };
        try {
            ViewTreeObserver viewTreeObserver2 = this.$originalView.getViewTreeObserver();
            if (viewTreeObserver2 != null) {
                viewTreeObserver2.addOnDrawListener(onDrawListener2);
            }
            this.L$0 = onDrawListener2;
            this.label = 2;
            if (DelayKt.awaitCancellation(this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            onDrawListener = onDrawListener2;
            throw new y();
        } catch (Throwable th3) {
            th = th3;
            onDrawListener = onDrawListener2;
            viewTreeObserver = this.$originalView.getViewTreeObserver();
            if (viewTreeObserver != null) {
                viewTreeObserver.removeOnDrawListener(onDrawListener);
            }
            throw th;
        }
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((FloatingWidgetView$Companion$getFloatingWidgetView$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
