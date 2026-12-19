package com.honeyspace.ui.honeypots.overlayapps.presentation;

import android.content.Context;
import android.util.AttributeSet;
import android.widget.FrameLayout;
import com.honeyspace.common.log.LogTag;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class OverlayAppsContainerView extends FrameLayout implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f7046e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public OverlayAppsContainerView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f7046e = "AllAppsContainerView";
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f7046e;
    }
}
