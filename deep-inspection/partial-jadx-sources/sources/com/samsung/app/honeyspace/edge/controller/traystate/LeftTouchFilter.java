package com.samsung.app.honeyspace.edge.controller.traystate;

import android.content.Context;
import android.view.MotionEvent;

/* JADX INFO: loaded from: classes2.dex */
public class LeftTouchFilter extends AbstractTouchFilter {
    public LeftTouchFilter(Context context, ITrayStateRequestor iTrayStateRequestor) {
        super(context, iTrayStateRequestor);
    }

    @Override // com.samsung.app.honeyspace.edge.controller.traystate.AbstractTouchFilter
    public boolean isOverDrag(float f10) {
        return f10 > 0.0f;
    }

    @Override // com.samsung.app.honeyspace.edge.controller.traystate.AbstractTouchFilter
    public boolean onFling(MotionEvent motionEvent, MotionEvent motionEvent2, float f10, float f11) {
        return Math.max(motionEvent2.getRawX() - motionEvent.getRawX(), 0.0f) > ((float) AbstractTouchFilter.CONST_X_SLOP) / 4.0f && f10 > 1000.0f && Math.abs(f11) < Math.abs(f10) * 2.0f;
    }

    @Override // com.samsung.app.honeyspace.edge.controller.traystate.AbstractTouchFilter
    public boolean onMove(MotionEvent motionEvent, boolean z2) {
        float fAbs;
        if (!isValidEvent()) {
            return z2;
        }
        float rawX = motionEvent.getRawX() - this.mStartPosition.x;
        float rawY = motionEvent.getRawY() - this.mStartPosition.y;
        float fMax = Math.max(rawX, 0.0f);
        float translationX = fMax - getTranslationX();
        if (isOverDrag(translationX)) {
            translationX *= 0.05f;
        }
        if (isOverDrag(translationX) || !this.mIsUseBaseTranslationX) {
            fAbs = 1.0f;
        } else {
            fAbs = Math.abs(this.mRequestor.getPanelContainerController().getPanelContainer().getTranslationX() + getTranslationX()) / getTranslationX();
        }
        float f10 = fAbs;
        this.mMaxProgress = Math.max(this.mMaxProgress, f10);
        progressView(motionEvent, translationX, f10);
        return isOverThreshold(z2, rawX, rawY, fMax, f10);
    }
}
