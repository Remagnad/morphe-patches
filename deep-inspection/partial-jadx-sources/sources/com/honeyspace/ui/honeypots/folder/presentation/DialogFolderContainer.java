package com.honeyspace.ui.honeypots.folder.presentation;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class DialogFolderContainer extends FrameLayout implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f6781e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public a f6782h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f6783i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public bb.a f6784j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DialogFolderContainer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6781e = "ExternalFolderContainer";
    }

    public final a getDismissDialog() {
        return this.f6782h;
    }

    public final boolean getSupportRootBlur() {
        return this.f6783i;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f6781e;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.f6784j = (bb.a) DataBindingUtil.getBinding(this);
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        boolean z2 = false;
        if (motionEvent != null && motionEvent.getAction() == 0) {
            z2 = true;
        }
        if (z2) {
            LogTagBuildersKt.info(this, "touched external container");
            a aVar = this.f6782h;
            if (aVar != null) {
                aVar.mo181invoke();
            }
        }
        return super.onTouchEvent(motionEvent);
    }

    public final void setDismissDialog(a aVar) {
        this.f6782h = aVar;
    }

    public final void setSupportRootBlur(boolean z2) {
        this.f6783i = z2;
    }
}
