package androidx.compose.ui.platform;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.os.Trace;
import android.util.Log;
import android.util.SparseArray;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewStructure;
import android.view.animation.AnimationUtils;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import androidx.lifecycle.DefaultLifecycleObserver;
import androidx.lifecycle.LifecycleOwner;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public final class AndroidComposeView extends ViewGroup implements y.c, DefaultLifecycleObserver {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static Class f1439m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static Method f1440n;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public c0.c f1441e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public um.c f1442h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f1443i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public g f1444j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public c0.a f1445k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f1446l;

    public static mm.f a(int i6) {
        int mode = View.MeasureSpec.getMode(i6);
        int size = View.MeasureSpec.getSize(i6);
        if (mode == Integer.MIN_VALUE) {
            return new mm.f(0, Integer.valueOf(size));
        }
        if (mode == 0) {
            return new mm.f(0, Integer.MAX_VALUE);
        }
        if (mode == 1073741824) {
            return new mm.f(Integer.valueOf(size), Integer.valueOf(size));
        }
        throw new IllegalStateException();
    }

    public static /* synthetic */ void getLastMatrixRecalculationAnimationTime$ui_release$annotations() {
    }

    public static /* synthetic */ void getShowLayoutBounds$annotations() {
    }

    public static /* synthetic */ void getTextInputService$annotations() {
    }

    private void setLayoutDirection(c0.d dVar) {
        throw null;
    }

    private final void setViewTreeOwners(d dVar) {
        throw null;
    }

    @Override // android.view.View
    public final void autofill(SparseArray sparseArray) {
        gi.k.m(sparseArray, "values");
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void dispatchDraw(Canvas canvas) {
        gi.k.m(canvas, "canvas");
        if (isAttachedToWindow()) {
            throw null;
        }
        getRoot();
        throw null;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchHoverEvent(MotionEvent motionEvent) {
        gi.k.m(motionEvent, "event");
        throw null;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        gi.k.m(keyEvent, "event");
        if (isFocused()) {
            throw null;
        }
        return super.dispatchKeyEvent(keyEvent);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        gi.k.m(motionEvent, "motionEvent");
        if (Float.isNaN(motionEvent.getX()) || Float.isNaN(motionEvent.getY()) || Float.isNaN(motionEvent.getRawX()) || Float.isNaN(motionEvent.getRawY())) {
            return false;
        }
        this.f1446l = AnimationUtils.currentAnimationTimeMillis();
        t5.f.A();
        throw null;
    }

    public final View findViewByAccessibilityIdTraversal(int i6) throws IllegalAccessException, InvocationTargetException {
        try {
            Method declaredMethod = View.class.getDeclaredMethod("findViewByAccessibilityIdTraversal", Integer.TYPE);
            declaredMethod.setAccessible(true);
            Object objInvoke = declaredMethod.invoke(this, Integer.valueOf(i6));
            if (objInvoke instanceof View) {
                return (View) objInvoke;
            }
            return null;
        } catch (NoSuchMethodException unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: getAccessibilityManager, reason: collision with other method in class */
    public b m0getAccessibilityManager() {
        return null;
    }

    public final g getAndroidViewsHandler$ui_release() {
        if (this.f1444j == null) {
            Context context = getContext();
            gi.k.l(context, "context");
            g gVar = new g(context);
            this.f1444j = gVar;
            addView(gVar);
        }
        g gVar2 = this.f1444j;
        gi.k.j(gVar2);
        return gVar2;
    }

    public u.a getAutofill() {
        return null;
    }

    public u.b getAutofillTree() {
        return null;
    }

    public c getClipboardManager() {
        return null;
    }

    public final um.c getConfigurationChangeObserver() {
        return this.f1442h;
    }

    public c0.b getDensity() {
        return this.f1441e;
    }

    public v.a getFocusManager() {
        return null;
    }

    public a0.a getFontLoader() {
        return null;
    }

    public x.a getHapticFeedBack() {
        return null;
    }

    public boolean getHasPendingMeasureOrLayout() {
        throw null;
    }

    public final long getLastMatrixRecalculationAnimationTime$ui_release() {
        return this.f1446l;
    }

    @Override // android.view.View, android.view.ViewParent
    public c0.d getLayoutDirection() {
        throw null;
    }

    public long getMeasureIteration() {
        throw null;
    }

    public y.a getRoot() {
        return null;
    }

    public y.c getRootForTest() {
        return null;
    }

    public z.a getSemanticsOwner() {
        return null;
    }

    public boolean getShowLayoutBounds() {
        return this.f1443i;
    }

    public y.b getSnapshotObserver() {
        return null;
    }

    public b0.a getTextInputService() {
        return null;
    }

    public k getTextToolbar() {
        return null;
    }

    public View getView() {
        return this;
    }

    public l getViewConfiguration() {
        return null;
    }

    public final d getViewTreeOwners() {
        throw null;
    }

    public n getWindowInfo() {
        return null;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        getRoot();
        throw null;
    }

    @Override // android.view.View
    public final boolean onCheckIsTextEditor() {
        throw null;
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        gi.k.m(configuration, "newConfig");
        super.onConfigurationChanged(configuration);
        Context context = getContext();
        gi.k.l(context, "context");
        this.f1441e = new c0.c(context.getResources().getDisplayMetrics().density, context.getResources().getConfiguration().fontScale);
        this.f1442h.invoke(configuration);
    }

    @Override // android.view.View
    public final InputConnection onCreateInputConnection(EditorInfo editorInfo) {
        gi.k.m(editorInfo, "outAttrs");
        throw null;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        getSnapshotObserver();
        throw null;
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        gi.k.m(canvas, "canvas");
    }

    @Override // android.view.View
    public final void onFocusChanged(boolean z2, int i6, Rect rect) {
        super.onFocusChanged(z2, i6, rect);
        Log.d("Compose Focus", "Owner FocusChanged(" + z2 + ')');
        throw null;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        this.f1445k = null;
        getLocationOnScreen(null);
        int i13 = t5.f.f22765i;
        throw null;
    }

    @Override // android.view.View
    public final void onMeasure(int i6, int i10) {
        Trace.beginSection("AndroidOwner:onMeasure");
        try {
            if (!isAttachedToWindow()) {
                getRoot();
                throw null;
            }
            mm.f fVarA = a(i6);
            int iIntValue = ((Number) fVarA.f17966e).intValue();
            int iIntValue2 = ((Number) fVarA.f17967h).intValue();
            mm.f fVarA2 = a(i10);
            long jA = zn.a.a(iIntValue, iIntValue2, ((Number) fVarA2.f17966e).intValue(), ((Number) fVarA2.f17967h).intValue());
            if (this.f1445k != null) {
                throw null;
            }
            this.f1445k = new c0.a(jA);
            throw null;
        } catch (Throwable th2) {
            Trace.endSection();
            throw th2;
        }
    }

    @Override // android.view.View
    public final void onProvideAutofillVirtualStructure(ViewStructure viewStructure, int i6) {
    }

    @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
    public final void onResume(LifecycleOwner lifecycleOwner) {
        gi.k.m(lifecycleOwner, "owner");
        boolean zBooleanValue = false;
        try {
            if (f1439m == null) {
                Class<?> cls = Class.forName("android.os.SystemProperties");
                f1439m = cls;
                f1440n = cls.getDeclaredMethod("getBoolean", String.class, Boolean.TYPE);
            }
            Method method = f1440n;
            Object objInvoke = method == null ? null : method.invoke(null, "debug.layout", Boolean.FALSE);
            Boolean bool = objInvoke instanceof Boolean ? (Boolean) objInvoke : null;
            if (bool != null) {
                zBooleanValue = bool.booleanValue();
            }
        } catch (Exception unused) {
        }
        setShowLayoutBounds(zBooleanValue);
    }

    @Override // android.view.View
    public final void onRtlPropertiesChanged(int i6) {
    }

    @Override // android.view.View
    public final void onWindowFocusChanged(boolean z2) {
        throw null;
    }

    public final void setConfigurationChangeObserver(um.c cVar) {
        gi.k.m(cVar, "<set-?>");
        this.f1442h = cVar;
    }

    public final void setLastMatrixRecalculationAnimationTime$ui_release(long j10) {
        this.f1446l = j10;
    }

    public final void setOnViewTreeOwnersAvailable(um.c cVar) {
        gi.k.m(cVar, "callback");
        getViewTreeOwners();
        isAttachedToWindow();
    }

    public void setShowLayoutBounds(boolean z2) {
        this.f1443i = z2;
    }

    public /* bridge */ /* synthetic */ a getAccessibilityManager() {
        m0getAccessibilityManager();
        return null;
    }

    /* JADX INFO: renamed from: getClipboardManager, reason: collision with other method in class */
    public /* bridge */ /* synthetic */ h m1getClipboardManager() {
        getClipboardManager();
        return null;
    }
}
