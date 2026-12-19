package com.google.android.material.snackbar;

import android.view.MotionEvent;
import android.view.View;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.google.android.material.behavior.SwipeDismissBehavior;
import r6.c;
import x6.h;
import x6.l;
import x6.q;
import x6.r;

/* JADX INFO: loaded from: classes.dex */
public class BaseTransientBottomBar$Behavior extends SwipeDismissBehavior<View> {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final c f5225i = new c(this);

    @Override // com.google.android.material.behavior.SwipeDismissBehavior, k0.c
    public final boolean h(CoordinatorLayout coordinatorLayout, View view, MotionEvent motionEvent) {
        c cVar = this.f5225i;
        cVar.getClass();
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 0) {
            if (actionMasked == 1 || actionMasked == 3) {
                r rVarB = r.b();
                h hVar = (h) cVar.f21244h;
                synchronized (rVarB.f25223a) {
                    if (rVarB.c(hVar)) {
                        q qVar = rVarB.f25225c;
                        if (qVar.f25221c) {
                            qVar.f25221c = false;
                            rVarB.d(qVar);
                        }
                    }
                }
            }
        } else if (coordinatorLayout.p((int) motionEvent.getX(), view, (int) motionEvent.getY())) {
            r rVarB2 = r.b();
            h hVar2 = (h) cVar.f21244h;
            synchronized (rVarB2.f25223a) {
                if (rVarB2.c(hVar2)) {
                    q qVar2 = rVarB2.f25225c;
                    if (!qVar2.f25221c) {
                        qVar2.f25221c = true;
                        rVarB2.f25224b.removeCallbacksAndMessages(qVar2);
                    }
                }
            }
        }
        return super.h(coordinatorLayout, view, motionEvent);
    }

    @Override // com.google.android.material.behavior.SwipeDismissBehavior
    public final boolean t(View view) {
        this.f5225i.getClass();
        return view instanceof l;
    }
}
