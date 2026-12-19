package com.google.android.setupdesign.view;

import android.R;
import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.Checkable;
import android.widget.LinearLayout;

/* JADX INFO: loaded from: classes.dex */
public class CheckableLinearLayout extends LinearLayout implements Checkable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f5474e;

    public CheckableLinearLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f5474e = false;
        setFocusable(true);
    }

    @Override // android.widget.Checkable
    public final boolean isChecked() {
        return this.f5474e;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final int[] onCreateDrawableState(int i6) {
        return this.f5474e ? View.mergeDrawableStates(super.onCreateDrawableState(i6 + 1), new int[]{R.attr.state_checked}) : super.onCreateDrawableState(i6);
    }

    @Override // android.widget.Checkable
    public void setChecked(boolean z2) {
        this.f5474e = z2;
        refreshDrawableState();
    }

    @Override // android.widget.Checkable
    public final void toggle() {
        setChecked(!isChecked());
    }
}
