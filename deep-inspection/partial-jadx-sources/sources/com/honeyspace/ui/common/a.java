package com.honeyspace.ui.common;

import android.view.MotionEvent;
import android.view.View;
import com.honeyspace.ui.common.tips.TaskbarRecentTips;
import com.honeyspace.ui.common.tips.TaskbarTips;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class a implements View.OnTouchListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6495e;

    public /* synthetic */ a(int i6) {
        this.f6495e = i6;
    }

    @Override // android.view.View.OnTouchListener
    public final boolean onTouch(View view, MotionEvent motionEvent) {
        switch (this.f6495e) {
            case 0:
                return BindingAdapters.setMultiselectBtnTouchListener$lambda$13(view, motionEvent);
            case 1:
                return BindingAdapters.setMultiselectBtnTouchListener$lambda$14(view, motionEvent);
            case 2:
                return TaskbarRecentTips.tipsContainer$lambda$4$lambda$3(view, motionEvent);
            default:
                return TaskbarTips._init_$lambda$1(view, motionEvent);
        }
    }
}
