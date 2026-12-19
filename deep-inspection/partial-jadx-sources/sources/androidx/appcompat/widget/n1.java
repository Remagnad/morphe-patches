package androidx.appcompat.widget;

import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewParent;

/* JADX INFO: loaded from: classes.dex */
public final class n1 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f1187e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o1 f1188h;

    public /* synthetic */ n1(o1 o1Var, int i6) {
        this.f1187e = i6;
        this.f1188h = o1Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f1187e;
        o1 o1Var = this.f1188h;
        switch (i6) {
            case 0:
                ViewParent parent = o1Var.f1195j.getParent();
                if (parent != null) {
                    parent.requestDisallowInterceptTouchEvent(true);
                }
                break;
            default:
                o1Var.a();
                View view = o1Var.f1195j;
                if (view.isEnabled() && !view.isLongClickable() && o1Var.c()) {
                    view.getParent().requestDisallowInterceptTouchEvent(true);
                    long jUptimeMillis = SystemClock.uptimeMillis();
                    MotionEvent motionEventObtain = MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 3, 0.0f, 0.0f, 0);
                    view.onTouchEvent(motionEventObtain);
                    motionEventObtain.recycle();
                    o1Var.f1198m = true;
                    break;
                }
                break;
        }
    }
}
