package com.android.systemui.shared.rotation;

import android.view.MotionEvent;
import android.view.View;
import com.honeyspace.common.data.PanelState;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import hc.i2;
import hc.m2;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b implements View.OnHoverListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f4896e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f4897h;

    public /* synthetic */ b(int i6, Object obj) {
        this.f4896e = i6;
        this.f4897h = obj;
    }

    @Override // android.view.View.OnHoverListener
    public final boolean onHover(View view, MotionEvent motionEvent) {
        int i6 = this.f4896e;
        Object obj = this.f4897h;
        switch (i6) {
            case 0:
                return ((RotationButtonController) obj).onRotateSuggestionHover(view, motionEvent);
            case 1:
                i2 i2Var = (i2) obj;
                k.m(i2Var, "this$0");
                int action = motionEvent.getAction();
                if (action == 9) {
                    i2.b(view, true);
                } else if (action == 10) {
                    if (!i2Var.f13332e.b((int) motionEvent.getRawX(), (int) motionEvent.getRawY())) {
                        i2.b(view, false);
                    }
                }
                return false;
            default:
                m2 m2Var = (m2) obj;
                k.m(m2Var, "this$0");
                if (motionEvent.getAction() == 10) {
                    LogTagBuildersKt.info(m2Var, "[AERO] [PWP] ACTION_HOVER_EXIT");
                    if (!m2Var.b((int) motionEvent.getRawX(), (int) motionEvent.getRawY())) {
                        m2Var.f13403j.b(null, PanelState.CLOSE);
                    }
                }
                return false;
        }
    }
}
