package com.samsung.app.honeyspace.edge.controller.traystate;

import android.content.Context;
import android.view.MotionEvent;

/* JADX INFO: loaded from: classes2.dex */
public class RightTouchFilter extends AbstractTouchFilter {
    public RightTouchFilter(Context context, ITrayStateRequestor iTrayStateRequestor) {
        super(context, iTrayStateRequestor);
    }

    @Override // com.samsung.app.honeyspace.edge.controller.traystate.AbstractTouchFilter
    public boolean isOverDrag(float f10) {
        return f10 < 0.0f;
    }

    @Override // com.samsung.app.honeyspace.edge.controller.traystate.AbstractTouchFilter
    public boolean onFling(MotionEvent motionEvent, MotionEvent motionEvent2, float f10, float f11) {
        return Math.max(motionEvent.getRawX() - motionEvent2.getRawX(), 0.0f) > ((float) AbstractTouchFilter.CONST_X_SLOP) / 4.0f && f10 < -1000.0f && Math.abs(f11) < Math.abs(f10) * 2.0f;
    }

    @Override // com.samsung.app.honeyspace.edge.controller.traystate.AbstractTouchFilter
    public boolean onMove(MotionEvent motionEvent, boolean z2) {
        if (!isValidEvent()) {
            return z2;
        }
        float rawX = this.mStartPosition.x - motionEvent.getRawX();
        float rawY = motionEvent.getRawY() - this.mStartPosition.y;
        float fMax = Math.max(rawX, 0.0f);
        float translationX = getTranslationX() - fMax;
        if (isOverDrag(translationX)) {
            translationX *= 0.05f;
        }
        float fAbs = (isOverDrag(translationX) || !this.mIsUseBaseTranslationX) ? 1.0f : Math.abs(getTranslationX() - this.mRequestor.getPanelContainerController().getPanelContainer().getTranslationX()) / getTranslationX();
        this.mMaxProgress = Math.max(this.mMaxProgress, fAbs);
        progressView(motionEvent, translationX, fAbs);
        return isOverThreshold(z2, rawX, rawY, fMax, fAbs);
    }
}
