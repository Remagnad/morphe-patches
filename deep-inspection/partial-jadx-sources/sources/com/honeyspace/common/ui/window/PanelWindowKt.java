package com.honeyspace.common.ui.window;

import android.view.MotionEvent;
import android.view.View;
import androidx.picker.features.composable.widget.b;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class PanelWindowKt {
    private static final String TAG = "HoneySpacePanelWindow";

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setOutSideTouchListener(View view, um.a aVar) {
        view.setOnTouchListener(new b(2, aVar));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setOutSideTouchListener$lambda$0(um.a aVar, View view, MotionEvent motionEvent) {
        k.m(aVar, "$listener");
        int action = motionEvent.getAction();
        if (action != 0) {
            if (action == 1) {
                view.performClick();
                return true;
            }
            if (action != 4) {
                return false;
            }
        }
        aVar.mo181invoke();
        return true;
    }
}
