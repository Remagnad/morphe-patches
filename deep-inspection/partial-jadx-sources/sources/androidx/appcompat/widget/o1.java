package androidx.appcompat.widget;

import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;

/* JADX INFO: loaded from: classes.dex */
public abstract class o1 implements View.OnTouchListener, View.OnAttachStateChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float f1192e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f1193h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f1194i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final View f1195j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public n1 f1196k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public n1 f1197l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f1198m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f1199n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int[] f1200o = new int[2];

    public o1(View view) {
        this.f1195j = view;
        view.setLongClickable(true);
        view.addOnAttachStateChangeListener(this);
        this.f1192e = ViewConfiguration.get(view.getContext()).getScaledTouchSlop();
        int tapTimeout = ViewConfiguration.getTapTimeout();
        this.f1193h = tapTimeout;
        this.f1194i = (ViewConfiguration.getLongPressTimeout() + tapTimeout) / 2;
    }

    public final void a() {
        n1 n1Var = this.f1197l;
        View view = this.f1195j;
        if (n1Var != null) {
            view.removeCallbacks(n1Var);
        }
        n1 n1Var2 = this.f1196k;
        if (n1Var2 != null) {
            view.removeCallbacks(n1Var2);
        }
    }

    public abstract k.d0 b();

    public abstract boolean c();

    /* JADX WARN: Code duplicated, block: B:22:0x005d  */
    /* JADX WARN: Code duplicated, block: B:55:0x00d6  */
    @Override // android.view.View.OnTouchListener
    public final boolean onTouch(View view, MotionEvent motionEvent) {
        boolean z2;
        boolean z3;
        boolean z9;
        l1 l1VarH;
        boolean z10 = this.f1198m;
        View view2 = this.f1195j;
        if (z10) {
            k.d0 d0VarB = b();
            if (d0VarB == null || !d0VarB.a() || (l1VarH = d0VarB.h()) == null || !l1VarH.isShown()) {
                z9 = false;
            } else {
                MotionEvent motionEventObtainNoHistory = MotionEvent.obtainNoHistory(motionEvent);
                int[] iArr = this.f1200o;
                view2.getLocationOnScreen(iArr);
                motionEventObtainNoHistory.offsetLocation(iArr[0], iArr[1]);
                l1VarH.getLocationOnScreen(iArr);
                motionEventObtainNoHistory.offsetLocation(-iArr[0], -iArr[1]);
                boolean zB = l1VarH.b(motionEventObtainNoHistory, this.f1199n);
                motionEventObtainNoHistory.recycle();
                int actionMasked = motionEvent.getActionMasked();
                boolean z11 = (actionMasked == 1 || actionMasked == 3) ? false : true;
                if (zB && z11) {
                    z9 = true;
                } else {
                    z9 = false;
                }
            }
            if (z9) {
                z3 = true;
            } else {
                k.d0 d0VarB2 = b();
                if (d0VarB2 != null && d0VarB2.a()) {
                    d0VarB2.dismiss();
                }
                z3 = false;
            }
        } else {
            if (view2.isEnabled()) {
                int actionMasked2 = motionEvent.getActionMasked();
                if (actionMasked2 == 0) {
                    this.f1199n = motionEvent.getPointerId(0);
                    if (this.f1196k == null) {
                        this.f1196k = new n1(this, 0);
                    }
                    view2.postDelayed(this.f1196k, this.f1193h);
                    if (this.f1197l == null) {
                        this.f1197l = new n1(this, 1);
                    }
                    view2.postDelayed(this.f1197l, this.f1194i);
                } else if (actionMasked2 == 1) {
                    a();
                } else if (actionMasked2 == 2) {
                    int iFindPointerIndex = motionEvent.findPointerIndex(this.f1199n);
                    if (iFindPointerIndex >= 0) {
                        float x2 = motionEvent.getX(iFindPointerIndex);
                        float y2 = motionEvent.getY(iFindPointerIndex);
                        float f10 = this.f1192e;
                        float f11 = -f10;
                        if (!(x2 >= f11 && y2 >= f11 && x2 < ((float) (view2.getRight() - view2.getLeft())) + f10 && y2 < ((float) (view2.getBottom() - view2.getTop())) + f10)) {
                            a();
                            view2.getParent().requestDisallowInterceptTouchEvent(true);
                            z2 = true;
                        }
                    }
                } else if (actionMasked2 == 3) {
                    a();
                }
                z2 = false;
            } else {
                z2 = false;
            }
            z3 = z2 && c();
            if (z3) {
                long jUptimeMillis = SystemClock.uptimeMillis();
                MotionEvent motionEventObtain = MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 3, 0.0f, 0.0f, 0);
                view2.onTouchEvent(motionEventObtain);
                motionEventObtain.recycle();
            }
        }
        this.f1198m = z3;
        return z3 || z10;
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewAttachedToWindow(View view) {
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewDetachedFromWindow(View view) {
        this.f1198m = false;
        this.f1199n = -1;
        n1 n1Var = this.f1196k;
        if (n1Var != null) {
            this.f1195j.removeCallbacks(n1Var);
        }
    }
}
