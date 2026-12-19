package com.honeyspace.ui.honeypots.overlayapps.presentation;

import android.content.Context;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class OverlayAppsContainer extends FrameLayout implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f7043e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public View f7044h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public a f7045i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public OverlayAppsContainer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        k.m(context, "context");
        this.f7043e = "OverlayAppsContainer";
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        k.m(motionEvent, "event");
        View view = this.f7044h;
        if (view != null && motionEvent.getAction() == 0) {
            int[] iArr = new int[2];
            view.getLocationInWindow(iArr);
            int i6 = iArr[0];
            if (!new Rect(i6, iArr[1], view.getWidth() + i6, view.getHeight() + iArr[1]).contains((int) motionEvent.getX(), (int) motionEvent.getY())) {
                LogTagBuildersKt.info(this, "touch outside close");
                a aVar = this.f7045i;
                if (aVar != null) {
                    aVar.mo181invoke();
                }
                return true;
            }
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    public final View getChild() {
        return this.f7044h;
    }

    public final a getClose() {
        return this.f7045i;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f7043e;
    }

    public final void setChild(View view) {
        this.f7044h = view;
    }

    public final void setClose(a aVar) {
        this.f7045i = aVar;
    }
}
