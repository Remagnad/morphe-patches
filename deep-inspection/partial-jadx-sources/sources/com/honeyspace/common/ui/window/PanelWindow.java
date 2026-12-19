package com.honeyspace.common.ui.window;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.content.ComponentCallbacks;
import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Point;
import android.os.Bundle;
import android.util.Log;
import android.view.ContextThemeWrapper;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleRegistry;
import androidx.lifecycle.ViewModelStore;
import com.honeyspace.common.R;
import com.honeyspace.common.utils.ConfigChecker;
import com.honeyspace.common.utils.ViewExtensionKt;
import k9.c;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import mm.d;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public abstract class PanelWindow extends ContextThemeWrapper implements LifecycleOwner {
    public static final Companion Companion = new Companion(null);
    public static final int DEFAULT_FLAG = 262184;
    public static final int DEFAULT_FORMAT = -3;
    public static final int DEFAULT_GRAVITY = 8388693;
    public static final int DEFAULT_HEIGHT = -2;
    public static final int DEFAULT_TYPE = 2008;
    public static final int DEFAULT_WIDTH = -2;
    public static final long REPOSITION_DURATION = 250;
    private final ViewModelStore _viewModelStore;
    private ConfigChecker configChecker;
    private View contentView;
    private final Context context;
    private final boolean defaultGravity;
    private Bundle extras;
    private final int flags;
    private final int height;
    private final WindowManager.LayoutParams layoutParams;
    private final LifecycleRegistry lifecycleRegistry;
    private String name;
    private final boolean outsideTouchDismiss;
    public um.a outsideTouchHandler;
    private final PanelWindow$panelWindowConfigCallback$1 panelWindowConfigCallback;
    public ViewGroup rootView;
    private final PanelWindow$stateChangeListener$1 stateChangeListener;
    private final int width;
    private final d windowManager$delegate;
    protected Point windowPosition;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.ui.window.PanelWindow$attach$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements um.a {
        public AnonymousClass1() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m61invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m61invoke() {
            PanelWindow panelWindow = PanelWindow.this;
            if (panelWindow.outsideTouchHandler != null) {
                panelWindow.getOutsideTouchHandler().mo181invoke();
            } else {
                panelWindow.destroy();
            }
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.ui.window.PanelWindow$destroy$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.common.ui.window.PanelWindow$destroy$1", f = "PanelWindow.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01371 extends SuspendLambda implements e {
        int label;

        public C01371(Continuation<? super C01371> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return PanelWindow.this.new C01371(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            PanelWindow.this.detach();
            PanelWindow.this.getRootView().removeOnAttachStateChangeListener(PanelWindow.this.stateChangeListener);
            PanelWindow panelWindow = PanelWindow.this;
            panelWindow.unregisterComponentCallbacks(panelWindow.panelWindowConfigCallback);
            PanelWindow.this.onDestroy();
            PanelWindow.this.setLifecycle(Lifecycle.Event.ON_DESTROY);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01371) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public /* synthetic */ PanelWindow(Context context, int i6, int i10, int i11, boolean z2, boolean z3, WindowManager.LayoutParams layoutParams, boolean z9, int i12, f fVar) {
        WindowManager.LayoutParams layoutParams2;
        int i13 = (i12 & 2) != 0 ? -2 : i6;
        int i14 = (i12 & 4) == 0 ? i10 : -2;
        int i15 = (i12 & 8) != 0 ? DEFAULT_FLAG : i11;
        boolean z10 = false;
        boolean z11 = (i12 & 16) != 0 ? false : z2;
        if ((i12 & 32) == 0) {
            z10 = z3;
        } else if ((context.getResources().getConfiguration().uiMode & 48) == 32) {
            z10 = true;
        }
        if ((i12 & 64) != 0) {
            layoutParams2 = new WindowManager.LayoutParams(i13, i14, DEFAULT_TYPE, i15, -3);
            layoutParams2.setFitInsetsIgnoringVisibility(true);
            if (z11) {
                layoutParams2.gravity = DEFAULT_GRAVITY;
            }
        } else {
            layoutParams2 = layoutParams;
        }
        this(context, i13, i14, i15, z11, z10, layoutParams2, (i12 & 128) == 0 ? z9 : true);
    }

    private final void animateToNewPosition() {
        Point point = new Point(getWindowPosition());
        WindowManager.LayoutParams layoutParams = getLayoutParams();
        Point point2 = new Point(layoutParams.x, layoutParams.y);
        Log.i("HoneySpacePanelWindow", "animateToNewPosition - from " + point + " to " + point2);
        layoutParams.semAddPrivateFlags(64);
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(250L);
        valueAnimatorOfFloat.addUpdateListener(new a(layoutParams, point, point2, this, 0));
        valueAnimatorOfFloat.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.common.ui.window.PanelWindow$animateToNewPosition$$inlined$doOnEnd$1
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                gi.k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                gi.k.m(animator, "animator");
                if (this.this$0.getRootView().isAttachedToWindow()) {
                    this.this$0.getRootView().requestLayout();
                    this.this$0.getRootView().requestFocus();
                }
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationRepeat(Animator animator) {
                gi.k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                gi.k.m(animator, "animator");
            }
        });
        valueAnimatorOfFloat.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void animateToNewPosition$lambda$1(WindowManager.LayoutParams layoutParams, Point point, Point point2, PanelWindow panelWindow, ValueAnimator valueAnimator) {
        gi.k.m(layoutParams, "$params");
        gi.k.m(point, "$prevPosition");
        gi.k.m(point2, "$currPosition");
        gi.k.m(panelWindow, "this$0");
        gi.k.m(valueAnimator, "animation");
        Object animatedValue = valueAnimator.getAnimatedValue();
        gi.k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
        float fFloatValue = ((Float) animatedValue).floatValue();
        int i6 = point.x;
        layoutParams.x = tm.a.m0((point2.x - i6) * fFloatValue) + i6;
        int i10 = point.y;
        layoutParams.y = tm.a.m0((point2.y - i10) * fFloatValue) + i10;
        if (panelWindow.getRootView().isAttachedToWindow()) {
            panelWindow.getWindowManager().updateViewLayout(panelWindow.getRootView(), layoutParams);
        } else {
            valueAnimator.cancel();
        }
    }

    private final void detachChild() {
        getRootView().removeAllViews();
    }

    private final WindowManager getWindowManager() {
        return (WindowManager) this.windowManager$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void setLifecycle(Lifecycle.Event event) {
        this.lifecycleRegistry.handleLifecycleEvent(event);
    }

    public final void attach() {
        Log.i("HoneySpacePanelWindow", "PanelWindow Attached");
        getWindowManager().addView(getRootView(), getLayoutParams());
        getRootView().requestLayout();
        getRootView().requestFocus();
        if (this.outsideTouchDismiss) {
            PanelWindowKt.setOutSideTouchListener(getRootView(), new AnonymousClass1());
        }
        setLifecycle(Lifecycle.Event.ON_RESUME);
    }

    public void create() {
        View viewFindViewById = LayoutInflater.from(this).inflate(R.layout.panel_main, (ViewGroup) null).findViewById(R.id.container);
        gi.k.l(viewFindViewById, "from(this)\n            .…dViewById(R.id.container)");
        setRootView((ViewGroup) viewFindViewById);
        getRootView().addOnAttachStateChangeListener(this.stateChangeListener);
        registerComponentCallbacks(this.panelWindowConfigCallback);
        setLifecycle(Lifecycle.Event.ON_CREATE);
        onCreate(getRootView());
        Configuration configuration = getResources().getConfiguration();
        gi.k.l(configuration, "resources.configuration");
        this.configChecker = new ConfigChecker(configuration);
    }

    public void destroy() {
        if (this.lifecycleRegistry.getCurrentState() != Lifecycle.State.DESTROYED) {
            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(getRootView()), null, null, new C01371(null), 3, null);
        }
    }

    public void detach() {
        Log.i("HoneySpacePanelWindow", "PanelWindow Detached");
        ViewGroup rootView = getRootView();
        Log.d("HoneySpacePanelWindow", "rootView destroyed - " + this.name);
        rootView.removeAllViewsInLayout();
        try {
            getWindowManager().removeViewImmediate(rootView);
        } catch (IllegalArgumentException e3) {
            String message = e3.getMessage();
            if (message == null) {
                message = c.S0(e3);
            }
            Log.e("HoneySpacePanelWindow", message);
        }
        setLifecycle(Lifecycle.Event.ON_CREATE);
    }

    public final Context getContext() {
        return this.context;
    }

    public final Bundle getExtras() {
        return this.extras;
    }

    public WindowManager.LayoutParams getLayoutParams() {
        return this.layoutParams;
    }

    @Override // androidx.lifecycle.LifecycleOwner
    public Lifecycle getLifecycle() {
        return this.lifecycleRegistry;
    }

    public final String getName() {
        return this.name;
    }

    public final um.a getOutsideTouchHandler() {
        um.a aVar = this.outsideTouchHandler;
        if (aVar != null) {
            return aVar;
        }
        gi.k.Z("outsideTouchHandler");
        throw null;
    }

    public final ViewGroup getRootView() {
        ViewGroup viewGroup = this.rootView;
        if (viewGroup != null) {
            return viewGroup;
        }
        gi.k.Z("rootView");
        throw null;
    }

    public Point getWindowPosition() {
        Point point = this.windowPosition;
        if (point != null) {
            return point;
        }
        gi.k.Z("windowPosition");
        throw null;
    }

    public void hide() {
        getRootView().setVisibility(8);
        setLifecycle(Lifecycle.Event.ON_START);
    }

    public void onConfigurationChanged(Configuration configuration) {
        gi.k.m(configuration, "newConfig");
    }

    public void onCreate(ViewGroup viewGroup) {
        gi.k.m(viewGroup, "root");
    }

    public void onDestroy() {
    }

    public void onWindowAttached() {
    }

    public void onWindowDetached() {
    }

    public final void recreate() {
        if (getRootView().isAttachedToWindow()) {
            getRootView().removeAllViews();
            onCreate(getRootView());
            animateToNewPosition();
        }
    }

    public final void setContentView(View view) {
        gi.k.m(view, "view");
        this.contentView = view;
        ViewGroup rootView = getRootView();
        View view2 = this.contentView;
        if (view2 != null) {
            rootView.addView(view2);
        } else {
            gi.k.Z("contentView");
            throw null;
        }
    }

    public final void setExtras(Bundle bundle) {
        this.extras = bundle;
    }

    public final void setName(String str) {
        gi.k.m(str, "<set-?>");
        this.name = str;
    }

    public final void setOutsideTouchHandler(um.a aVar) {
        gi.k.m(aVar, "<set-?>");
        this.outsideTouchHandler = aVar;
    }

    public final void setRootView(ViewGroup viewGroup) {
        gi.k.m(viewGroup, "<set-?>");
        this.rootView = viewGroup;
    }

    public void setWindowPosition(Point point) {
        gi.k.m(point, "<set-?>");
        this.windowPosition = point;
    }

    public void show() {
        getRootView().setVisibility(0);
        getRootView().requestFocus();
        setLifecycle(Lifecycle.Event.ON_RESUME);
    }

    public final void updatePosition() {
        getWindowManager().updateViewLayout(getRootView(), getLayoutParams());
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Type inference failed for: r2v6, types: [com.honeyspace.common.ui.window.PanelWindow$panelWindowConfigCallback$1] */
    /* JADX WARN: Type inference failed for: r2v7, types: [com.honeyspace.common.ui.window.PanelWindow$stateChangeListener$1] */
    public PanelWindow(Context context, int i6, int i10, int i11, boolean z2, boolean z3, WindowManager.LayoutParams layoutParams, boolean z9) {
        super(context, z3 ? android.R.style.Theme.DeviceDefault : android.R.style.Theme.DeviceDefault.Light);
        gi.k.m(context, "context");
        gi.k.m(layoutParams, "layoutParams");
        this.context = context;
        this.width = i6;
        this.height = i10;
        this.flags = i11;
        this.defaultGravity = z2;
        this.layoutParams = layoutParams;
        this.outsideTouchDismiss = z9;
        this._viewModelStore = new ViewModelStore();
        this.name = "Anonymous";
        this.windowManager$delegate = gi.k.G(new PanelWindow$windowManager$2(this));
        this.lifecycleRegistry = new LifecycleRegistry(this);
        this.panelWindowConfigCallback = new ComponentCallbacks() { // from class: com.honeyspace.common.ui.window.PanelWindow$panelWindowConfigCallback$1
            @Override // android.content.ComponentCallbacks
            public void onConfigurationChanged(Configuration configuration) {
                gi.k.m(configuration, "newConfig");
                Log.d("HoneySpacePanelWindow", "[CCH]DeskPanel receives config change in Component callback");
                ConfigChecker configChecker = this.this$0.configChecker;
                if (configChecker == null) {
                    gi.k.Z("configChecker");
                    throw null;
                }
                if (configChecker.invoke(configuration)) {
                    Log.d("HoneySpacePanelWindow", "[CCH]DeskPanel send config change to handler function");
                    this.this$0.onConfigurationChanged(configuration);
                }
            }

            @Override // android.content.ComponentCallbacks
            public void onLowMemory() {
            }
        };
        this.stateChangeListener = new View.OnAttachStateChangeListener() { // from class: com.honeyspace.common.ui.window.PanelWindow$stateChangeListener$1
            @Override // android.view.View.OnAttachStateChangeListener
            public void onViewAttachedToWindow(View view) {
                gi.k.m(view, "v");
                this.this$0.onWindowAttached();
            }

            @Override // android.view.View.OnAttachStateChangeListener
            public void onViewDetachedFromWindow(View view) {
                gi.k.m(view, "v");
                this.this$0.onWindowDetached();
            }
        };
    }
}
