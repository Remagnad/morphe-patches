package androidx.appcompat.widget;

import android.content.Context;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class x1 implements View.OnTouchListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f1354e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f1355h;

    public /* synthetic */ x1(int i6, Object obj) {
        this.f1354e = i6;
        this.f1355h = obj;
    }

    /* JADX WARN: Code duplicated, block: B:28:0x006b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:29:0x006d  */
    @Override // android.view.View.OnTouchListener
    public final boolean onTouch(View view, MotionEvent motionEvent) {
        y1 y1Var;
        b0 b0Var;
        int i6 = this.f1354e;
        Object obj = this.f1355h;
        switch (i6) {
            case 0:
                int action = motionEvent.getAction();
                int x2 = (int) motionEvent.getX();
                int y2 = (int) motionEvent.getY();
                if (action == 0 && (b0Var = (y1Var = (y1) obj).D) != null && b0Var.isShowing() && x2 >= 0) {
                    b0 b0Var2 = y1Var.D;
                    if (x2 < b0Var2.getWidth() && y2 >= 0 && y2 < b0Var2.getHeight()) {
                        y1Var.f1379z.postDelayed(y1Var.f1376v, 250L);
                    } else if (action == 1) {
                        y1 y1Var2 = (y1) obj;
                        y1Var2.f1379z.removeCallbacks(y1Var2.f1376v);
                    }
                } else if (action == 1) {
                    y1 y1Var3 = (y1) obj;
                    y1Var3.f1379z.removeCallbacks(y1Var3.f1376v);
                }
                return false;
            case 1:
                int action2 = motionEvent.getAction();
                if (action2 == 0) {
                    ((v4) obj).c();
                    return true;
                }
                if (action2 != 4) {
                    return false;
                }
                ((v4) obj).c();
                return false;
            case 2:
                return true;
            default:
                gi.k.m(view, "v");
                gi.k.m(motionEvent, "event");
                return ((GestureDetector) obj).onTouchEvent(motionEvent);
        }
    }

    public x1(Context context, vc.d dVar) {
        this.f1354e = 3;
        gi.k.m(context, "context");
        this.f1355h = new GestureDetector(context, new wc.a(dVar));
    }
}
