package p3;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.PathInterpolator;
import android.widget.ListView;
import com.samsung.android.sdk.cover.ScoverState;
import java.util.WeakHashMap;
import y0.q0;
import y0.r;
import y0.s;
import y0.t;
import y0.u;
import y0.v;
import y0.w;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public abstract class n extends ViewGroup implements v, u, r, s {
    public static final PathInterpolator Q = new PathInterpolator(0.17f, 0.17f, 0.4f, 1.0f);
    public static final boolean R = true;
    public static final int[] S = {R.attr.enabled};
    public boolean A;
    public a B;
    public int C;
    public float D;
    public float E;
    public final int F;
    public final int G;
    public int H;
    public f I;
    public h J;
    public h K;
    public i L;
    public boolean M;
    public int N;
    public boolean O;
    public final g P;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public View f19632e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public k f19633h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f19634i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f19635j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f19636k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public float f19637l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final w f19638m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final t f19639n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int[] f19640o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int[] f19641p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int[] f19642q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f19643r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f19644s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final int f19645t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f19646u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public float f19647v;
    public float w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f19648x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f19649y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final boolean f19650z;

    public n(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f19634i = false;
        this.f19636k = -1.0f;
        this.f19640o = new int[2];
        this.f19641p = new int[2];
        this.f19642q = new int[2];
        this.f19644s = false;
        this.f19649y = -1;
        this.f19650z = true;
        this.C = -1;
        this.P = new g(this, 0);
        new h(this, 2);
        new h(this, 3);
        this.f19635j = ViewConfiguration.get(context).getScaledTouchSlop();
        this.f19645t = getResources().getInteger(R.integer.config_mediumAnimTime);
        setWillNotDraw(false);
        new DecelerateInterpolator(2.0f);
        DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
        this.N = (int) (displayMetrics.density * 40.0f);
        this.B = new a(getContext());
        f fVar = new f(getContext());
        this.I = fVar;
        float f10 = fVar.f19619i;
        e eVar = fVar.f19617e;
        eVar.f19612i = 2.25f * f10;
        eVar.f19611h = f10 * 14.0f;
        fVar.invalidateSelf();
        this.B.setImageDrawable(this.I);
        this.B.setVisibility(8);
        addView(this.B);
        setChildrenDrawingOrderEnabled(true);
        float f11 = displayMetrics.density;
        int i6 = (int) (74.0f * f11);
        this.G = i6;
        this.f19636k = i6 + ((int) (f11 * 26.0f));
        this.f19638m = new w(0);
        this.f19639n = new t(this);
        setNestedScrollingEnabled(true);
        int i10 = -this.N;
        this.f19646u = i10;
        this.F = i10;
        setTargetOffsetTopAndBottom((((int) ((i10 - 0) * 1.0f)) + 0) - this.B.getTop());
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, S);
        setEnabled(typedArrayObtainStyledAttributes.getBoolean(0, true));
        typedArrayObtainStyledAttributes.recycle();
    }

    private void setColorViewAlpha(int i6) {
        this.B.getBackground().setAlpha(i6);
        this.I.setAlpha(i6);
    }

    public final boolean a() {
        View view = this.f19632e;
        return view instanceof ListView ? c1.h.a((ListView) view, -1) : view.canScrollVertically(-1);
    }

    @Override // y0.u
    public final void b(int i6, View view) {
        if (i6 == 0) {
            onStopNestedScroll(view);
        }
    }

    @Override // y0.v
    public final void c(View view, int i6, int i10, int i11, int i12, int i13, int[] iArr) {
        if (i13 != 0) {
            return;
        }
        int i14 = iArr[1];
        int[] iArr2 = this.f19641p;
        if (i13 == 0) {
            this.f19639n.d(i6, i10, i11, i12, iArr2, i13, iArr);
        }
        int i15 = i12 - (iArr[1] - i14);
        int i16 = i15 == 0 ? i12 + this.f19641p[1] : i15;
        if (i16 >= 0 || a() || !this.A) {
            return;
        }
        float fAbs = this.f19637l + Math.abs(i16);
        this.f19637l = fAbs;
        i(fAbs);
        iArr[1] = iArr[1] + i15;
    }

    @Override // y0.u
    public final void d(View view, int i6, int i10, int i11, int i12, int i13) {
        c(view, i6, i10, i11, i12, i13, this.f19642q);
    }

    @Override // android.view.View
    public final boolean dispatchNestedFling(float f10, float f11, boolean z2) {
        return this.f19639n.a(f10, f11, z2);
    }

    @Override // android.view.View
    public final boolean dispatchNestedPreFling(float f10, float f11) {
        return this.f19639n.b(f10, f11);
    }

    @Override // android.view.View
    public final boolean dispatchNestedPreScroll(int i6, int i10, int[] iArr, int[] iArr2) {
        return this.f19639n.c(i6, i10, iArr, iArr2, 0);
    }

    @Override // android.view.View
    public final boolean dispatchNestedScroll(int i6, int i10, int i11, int i12, int[] iArr) {
        return this.f19639n.e(i6, i10, i11, i12, iArr, 0, null);
    }

    @Override // y0.u
    public final boolean e(View view, View view2, int i6, int i10) {
        if (i10 == 0) {
            return onStartNestedScroll(view, view2, i6);
        }
        return false;
    }

    @Override // y0.u
    public final void f(View view, View view2, int i6, int i10) {
        if (i10 == 0) {
            onNestedScrollAccepted(view, view2, i6);
        }
    }

    @Override // y0.u
    public final void g(View view, int i6, int i10, int[] iArr, int i11) {
        if (i11 == 0) {
            onNestedPreScroll(view, i6, i10, iArr);
        }
    }

    @Override // android.view.ViewGroup
    public final int getChildDrawingOrder(int i6, int i10) {
        int i11 = this.C;
        if (i11 < 0) {
            return i10;
        }
        if (i10 == i6 - 1) {
            return i11;
        }
        return i10 >= i11 ? i10 + 1 : i10;
    }

    @Override // android.view.ViewGroup
    public int getNestedScrollAxes() {
        w wVar = this.f19638m;
        return wVar.f25895b | wVar.f25894a;
    }

    public int getProgressCircleDiameter() {
        return this.N;
    }

    public int getProgressViewEndOffset() {
        return this.G;
    }

    public int getProgressViewStartOffset() {
        return this.F;
    }

    public final void h() {
        if (this.f19632e == null) {
            for (int i6 = 0; i6 < getChildCount(); i6++) {
                View childAt = getChildAt(i6);
                if (!childAt.equals(this.B)) {
                    this.f19632e = childAt;
                    return;
                }
            }
        }
    }

    @Override // android.view.View
    public final boolean hasNestedScrollingParent() {
        return this.f19639n.g(0);
    }

    public final void i(float f10) {
        Math.max(((double) Math.min(1.0f, Math.abs(f10 / this.f19636k))) - 0.4d, 0.0d);
        float fAbs = Math.abs(f10) - this.f19636k;
        int i6 = this.H;
        int i10 = this.G;
        float f11 = i6 > 0 ? i6 : i10;
        Math.pow(Math.max(0.0f, Math.min(fAbs, 2.0f * f11) / f11) / 4.0f, 2.0d);
        boolean z2 = false;
        if (this.B.getVisibility() != 0) {
            this.B.setVisibility(0);
        }
        boolean z3 = this.f19650z;
        if (!z3) {
            this.B.setScaleX(1.0f);
            this.B.setScaleY(1.0f);
        }
        if (z3) {
            setAnimationProgress(Math.min(1.0f, ((0.8f * f10) / (this.f19636k / 4.0f)) + 0.2f));
            this.I.setAlpha((int) (Math.min(1.0f, f10 / (this.f19636k / 4.0f)) * 255.0f));
            this.B.getBackground().setAlpha((int) (Math.min(1.0f, f10 / (this.f19636k / 4.0f)) * 255.0f));
        }
        if (f10 < this.f19636k) {
            this.f19644s = false;
        } else {
            if (R && !this.f19644s) {
                performHapticFeedback(tm.a.n0(108));
            }
            this.f19644s = true;
            if (this.I.f19617e.f19613j < 255) {
                i iVar = this.L;
                if (iVar != null && iVar.hasStarted() && !iVar.hasEnded()) {
                    z2 = true;
                }
                if (!z2) {
                    i iVar2 = new i(this, this.I.f19617e.f19613j);
                    iVar2.setDuration(300L);
                    a aVar = this.B;
                    aVar.f19594e = null;
                    aVar.clearAnimation();
                    this.B.startAnimation(iVar2);
                    this.L = iVar2;
                }
            }
        }
        float f12 = this.f19636k;
        float f13 = f10 - (f12 / 4.0f);
        if (f13 > 0.0f) {
            this.I.a(f13 / ((f12 * 3.0f) / 4.0f));
        } else {
            this.I.a(0.0f);
        }
        setTargetOffsetTopAndBottom(i10 - this.f19646u);
    }

    @Override // android.view.View
    public final boolean isNestedScrollingEnabled() {
        return this.f19639n.f25891d;
    }

    public final void j() {
        this.B.clearAnimation();
        this.I.stop();
        this.B.setVisibility(8);
        this.B.setAlpha(1.0f);
        setColorViewAlpha(ScoverState.TYPE_NFC_SMART_COVER);
        if (this.f19650z) {
            setAnimationProgress(0.0f);
        } else {
            setTargetOffsetTopAndBottom(this.F - this.f19646u);
        }
        this.f19646u = this.B.getTop();
    }

    public final void k(boolean z2, boolean z3) {
        k kVar;
        if (this.f19634i != z2) {
            this.M = z3;
            h();
            this.f19634i = z2;
            if (!z2) {
                m(this.P);
                return;
            }
            if (!z2) {
                j();
                return;
            }
            this.I.setAlpha(ScoverState.TYPE_NFC_SMART_COVER);
            this.I.start();
            if (this.M && (kVar = this.f19633h) != null) {
                ((cl.k) kVar).a();
            }
            this.f19646u = this.B.getTop();
        }
    }

    public final void l(float f10) {
        float f11 = this.w;
        float f12 = f10 - f11;
        int i6 = this.f19635j;
        if (f12 <= i6 || this.f19648x) {
            return;
        }
        this.f19647v = f11 + i6;
        this.f19648x = true;
        this.B.setAlpha(1.0f);
        this.I.setAlpha(51);
    }

    public final void m(g gVar) {
        this.D = this.B.getScaleX();
        this.E = this.B.getAlpha();
        h hVar = new h(this, 1);
        this.K = hVar;
        hVar.setDuration(300L);
        this.K.setInterpolator(Q);
        a aVar = this.B;
        aVar.f19594e = gVar;
        aVar.clearAnimation();
        this.B.startAnimation(this.K);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        j();
    }

    /* JADX WARN: Code duplicated, block: B:45:0x007c  */
    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        h();
        int actionMasked = motionEvent.getActionMasked();
        if (this.A && (actionMasked == 1 || (actionMasked == 2 && a()))) {
            Log.d("n", "onInterceptTouchEvent() refresh cancelled by list scrolling or touch release, mActionDown = false");
            this.A = false;
        }
        if (!isEnabled() || a() || this.f19634i || this.f19643r) {
            return false;
        }
        if (actionMasked == 0) {
            Log.d("n", "onInterceptTouchEvent() ACTION_DOWN!");
            this.A = true;
            setTargetOffsetTopAndBottom(this.F - this.B.getTop());
            int pointerId = motionEvent.getPointerId(0);
            this.f19649y = pointerId;
            this.f19648x = false;
            int iFindPointerIndex = motionEvent.findPointerIndex(pointerId);
            if (iFindPointerIndex < 0) {
                return false;
            }
            this.w = motionEvent.getY(iFindPointerIndex);
        } else if (actionMasked == 1) {
            this.f19648x = false;
            this.f19649y = -1;
            Log.d("n", "onInterceptTouchEvent() ACTION_UP_CANCEL!");
            this.A = false;
        } else if (actionMasked == 2) {
            int i6 = this.f19649y;
            if (i6 == -1) {
                Log.e("n", "Got ACTION_MOVE event but don't have an active pointer id.");
                return false;
            }
            int iFindPointerIndex2 = motionEvent.findPointerIndex(i6);
            if (iFindPointerIndex2 < 0) {
                return false;
            }
            float y2 = motionEvent.getY(iFindPointerIndex2);
            if (!this.A) {
                this.f19648x = false;
                return false;
            }
            l(y2);
        } else if (actionMasked == 3) {
            this.f19648x = false;
            this.f19649y = -1;
            Log.d("n", "onInterceptTouchEvent() ACTION_UP_CANCEL!");
            this.A = false;
        } else if (actionMasked == 6) {
            int actionIndex = motionEvent.getActionIndex();
            if (motionEvent.getPointerId(actionIndex) == this.f19649y) {
                this.f19649y = motionEvent.getPointerId(actionIndex != 0 ? 0 : 1);
            }
        }
        return this.f19648x;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        int measuredWidth = getMeasuredWidth();
        int measuredHeight = getMeasuredHeight();
        if (getChildCount() == 0) {
            return;
        }
        if (this.f19632e == null) {
            h();
        }
        View view = this.f19632e;
        if (view == null) {
            return;
        }
        int paddingLeft = getPaddingLeft();
        int paddingTop = getPaddingTop();
        view.layout(paddingLeft, paddingTop, ((measuredWidth - getPaddingLeft()) - getPaddingRight()) + paddingLeft, ((measuredHeight - getPaddingTop()) - getPaddingBottom()) + paddingTop);
        int measuredWidth2 = this.B.getMeasuredWidth();
        int measuredHeight2 = this.B.getMeasuredHeight();
        int i13 = measuredWidth / 2;
        int i14 = measuredWidth2 / 2;
        int i15 = this.f19646u;
        this.B.layout(i13 - i14, i15, i13 + i14, measuredHeight2 + i15);
    }

    @Override // android.view.View
    public final void onMeasure(int i6, int i10) {
        super.onMeasure(i6, i10);
        if (this.f19632e == null) {
            h();
        }
        View view = this.f19632e;
        if (view == null) {
            return;
        }
        view.measure(View.MeasureSpec.makeMeasureSpec((getMeasuredWidth() - getPaddingLeft()) - getPaddingRight(), 1073741824), View.MeasureSpec.makeMeasureSpec((getMeasuredHeight() - getPaddingTop()) - getPaddingBottom(), 1073741824));
        this.B.measure(View.MeasureSpec.makeMeasureSpec(this.N, 1073741824), View.MeasureSpec.makeMeasureSpec(this.N, 1073741824));
        this.C = -1;
        for (int i11 = 0; i11 < getChildCount(); i11++) {
            if (getChildAt(i11) == this.B) {
                this.C = i11;
                return;
            }
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final boolean onNestedFling(View view, float f10, float f11, boolean z2) {
        return dispatchNestedFling(f10, f11, z2);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final boolean onNestedPreFling(View view, float f10, float f11) {
        return dispatchNestedPreFling(f10, f11);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void onNestedPreScroll(View view, int i6, int i10, int[] iArr) {
        if (i10 > 0) {
            float f10 = this.f19637l;
            if (f10 > 0.0f && this.A) {
                float f11 = i10;
                if (f11 > f10) {
                    iArr[1] = (int) f10;
                    this.f19637l = 0.0f;
                } else {
                    this.f19637l = f10 - f11;
                    iArr[1] = i10;
                }
                i(this.f19637l);
            }
        }
        int i11 = i6 - iArr[0];
        int i12 = i10 - iArr[1];
        int[] iArr2 = this.f19640o;
        if (dispatchNestedPreScroll(i11, i12, iArr2, null)) {
            iArr[0] = iArr[0] + iArr2[0];
            iArr[1] = iArr[1] + iArr2[1];
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void onNestedScroll(View view, int i6, int i10, int i11, int i12) {
        c(view, i6, i10, i11, i12, 0, this.f19642q);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void onNestedScrollAccepted(View view, View view2, int i6) {
        this.f19638m.f25894a = i6;
        startNestedScroll(i6 & 2);
        this.f19637l = 0.0f;
        this.f19643r = true;
        if (a()) {
            return;
        }
        this.A = true;
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        m mVar = (m) parcelable;
        super.onRestoreInstanceState(mVar.getSuperState());
        setRefreshing(mVar.f19631e);
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        return new m(super.onSaveInstanceState(), this.f19634i);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final boolean onStartNestedScroll(View view, View view2, int i6) {
        return (!isEnabled() || this.f19634i || (i6 & 2) == 0) ? false : true;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void onStopNestedScroll(View view) {
        this.f19638m.f25894a = 0;
        this.f19643r = false;
        this.A = false;
        float f10 = this.f19637l;
        if (f10 > 0.0f) {
            if (f10 > this.f19636k) {
                k(true, true);
            } else {
                this.f19634i = false;
                m(null);
                j();
            }
            this.f19637l = 0.0f;
        }
        stopNestedScroll();
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (!isEnabled() || a() || this.f19634i || this.f19643r) {
            return false;
        }
        if (actionMasked == 0) {
            this.f19649y = motionEvent.getPointerId(0);
            this.f19648x = false;
        } else {
            if (actionMasked == 1) {
                int iFindPointerIndex = motionEvent.findPointerIndex(this.f19649y);
                Log.d("n", "onTouchEvent() ACTION_UP!");
                this.A = false;
                if (iFindPointerIndex < 0) {
                    Log.e("n", "Got ACTION_UP event but don't have an active pointer id.");
                    return false;
                }
                if (this.f19648x) {
                    float y2 = (motionEvent.getY(iFindPointerIndex) - this.f19647v) * 0.5f;
                    this.f19648x = false;
                    if (y2 > this.f19636k) {
                        k(true, true);
                    } else {
                        this.f19634i = false;
                        m(null);
                        j();
                    }
                }
                this.f19649y = -1;
                return false;
            }
            if (actionMasked == 2) {
                int iFindPointerIndex2 = motionEvent.findPointerIndex(this.f19649y);
                if (iFindPointerIndex2 < 0) {
                    Log.e("n", "Got ACTION_MOVE event but have an invalid active pointer id.");
                    return false;
                }
                float y10 = motionEvent.getY(iFindPointerIndex2);
                if (!this.A) {
                    this.f19648x = false;
                    return false;
                }
                l(y10);
                if (this.f19648x) {
                    float f10 = (y10 - this.f19647v) * 0.5f;
                    if (f10 <= 0.0f) {
                        this.I.setAlpha(0);
                        this.B.getBackground().setAlpha(0);
                        return false;
                    }
                    getParent().requestDisallowInterceptTouchEvent(true);
                    i(f10);
                }
            } else {
                if (actionMasked == 3) {
                    Log.d("n", "onTouchEvent() ACTION_CANCEL XXXXXXX");
                    this.A = false;
                    return false;
                }
                if (actionMasked == 5) {
                    int actionIndex = motionEvent.getActionIndex();
                    if (actionIndex < 0) {
                        Log.e("n", "Got ACTION_POINTER_DOWN event but have an invalid action index.");
                        return false;
                    }
                    this.f19649y = motionEvent.getPointerId(actionIndex);
                } else if (actionMasked == 6) {
                    int actionIndex2 = motionEvent.getActionIndex();
                    if (motionEvent.getPointerId(actionIndex2) == this.f19649y) {
                        this.f19649y = motionEvent.getPointerId(actionIndex2 == 0 ? 1 : 0);
                    }
                }
            }
        }
        return true;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void requestDisallowInterceptTouchEvent(boolean z2) {
        ViewParent parent;
        View view = this.f19632e;
        if (view != null) {
            WeakHashMap weakHashMap = y0.f25901a;
            if (!q0.p(view)) {
                if (this.O || (parent = getParent()) == null) {
                    return;
                }
                parent.requestDisallowInterceptTouchEvent(z2);
                return;
            }
        }
        super.requestDisallowInterceptTouchEvent(z2);
    }

    public void setAnimationProgress(float f10) {
        this.B.setScaleX(f10);
        this.B.setScaleY(f10);
    }

    @Deprecated
    public void setColorScheme(int... iArr) {
        setColorSchemeResources(iArr);
    }

    public void setColorSchemeColors(int... iArr) {
        h();
        f fVar = this.I;
        fVar.f19617e.f19609f = iArr;
        fVar.invalidateSelf();
    }

    public void setColorSchemeResources(int... iArr) {
        Context context = getContext();
        int[] iArr2 = new int[iArr.length];
        for (int i6 = 0; i6 < iArr.length; i6++) {
            int i10 = iArr[i6];
            Object obj = n0.g.f17990a;
            iArr2[i6] = o0.c.a(context, i10);
        }
        setColorSchemeColors(iArr2);
    }

    public void setDistanceToTriggerSync(int i6) {
        this.f19636k = i6;
    }

    @Override // android.view.View
    public void setEnabled(boolean z2) {
        super.setEnabled(z2);
        if (z2) {
            return;
        }
        j();
    }

    @Deprecated
    public void setLegacyRequestDisallowInterceptTouchEventEnabled(boolean z2) {
        this.O = z2;
    }

    @Override // android.view.View
    public void setNestedScrollingEnabled(boolean z2) {
        t tVar = this.f19639n;
        if (tVar.f25891d) {
            WeakHashMap weakHashMap = y0.f25901a;
            q0.z(tVar.f25890c);
        }
        tVar.f25891d = z2;
    }

    public void setOnChildScrollUpCallback(j jVar) {
    }

    public void setOnRefreshListener(k kVar) {
        this.f19633h = kVar;
    }

    @Deprecated
    public void setProgressBackgroundColor(int i6) {
        setProgressBackgroundColorSchemeResource(i6);
    }

    public void setProgressBackgroundColorSchemeColor(int i6) {
        this.B.setBackgroundColor(i6);
    }

    public void setProgressBackgroundColorSchemeResource(int i6) {
        Context context = getContext();
        Object obj = n0.g.f17990a;
        setProgressBackgroundColorSchemeColor(o0.c.a(context, i6));
    }

    public void setRefreshing(boolean z2) {
        if (!z2 || this.f19634i == z2) {
            k(z2, false);
            return;
        }
        this.f19634i = z2;
        setTargetOffsetTopAndBottom((this.G + this.F) - this.f19646u);
        this.M = false;
        this.B.setVisibility(0);
        this.I.setAlpha(ScoverState.TYPE_NFC_SMART_COVER);
        h hVar = new h(this, 0);
        this.J = hVar;
        hVar.setDuration(this.f19645t);
        g gVar = this.P;
        if (gVar != null) {
            this.B.f19594e = gVar;
        }
        this.B.clearAnimation();
        this.B.startAnimation(this.J);
    }

    public void setSize(int i6) {
        if (i6 == 0 || i6 == 1) {
            DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
            if (i6 == 0) {
                this.N = (int) (displayMetrics.density * 56.0f);
            } else {
                this.N = (int) (displayMetrics.density * 40.0f);
            }
            this.B.setImageDrawable(null);
            f fVar = this.I;
            e eVar = fVar.f19617e;
            float f10 = fVar.f19619i;
            if (i6 == 0) {
                eVar.f19612i = 2.25f * f10;
                eVar.f19611h = f10 * 20.0f;
            } else {
                eVar.f19612i = 2.25f * f10;
                eVar.f19611h = f10 * 14.0f;
            }
            fVar.invalidateSelf();
            this.B.setImageDrawable(this.I);
        }
    }

    public void setSlingshotDistance(int i6) {
        this.H = i6;
    }

    public void setTargetOffsetTopAndBottom(int i6) {
        this.B.bringToFront();
        a aVar = this.B;
        WeakHashMap weakHashMap = y0.f25901a;
        aVar.offsetTopAndBottom(i6);
        this.f19646u = this.B.getTop();
    }

    @Override // android.view.View
    public final boolean startNestedScroll(int i6) {
        return this.f19639n.h(i6, 0);
    }

    @Override // y0.r
    public final void stopNestedScroll(int i6) {
    }

    @Override // android.view.View
    public final void stopNestedScroll() {
        this.f19639n.i(0);
    }
}
