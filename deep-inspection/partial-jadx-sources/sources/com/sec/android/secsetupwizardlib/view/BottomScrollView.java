package com.sec.android.secsetupwizardlib.view;

import android.content.Context;
import android.util.AttributeSet;
import android.widget.ScrollView;
import em.a;

/* JADX INFO: loaded from: classes2.dex */
public class BottomScrollView extends ScrollView {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f8204e;

    public BottomScrollView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f8204e = false;
    }

    public a getOnBottomReachedListener() {
        return null;
    }

    @Override // android.view.View
    public final void onScrollChanged(int i6, int i10, int i11, int i12) {
        if (isAttachedToWindow()) {
            if (getChildAt(getChildCount() - 1).getBottom() <= getScrollY() + getHeight()) {
                this.f8204e = true;
            }
            boolean z2 = this.f8204e;
        }
        super.onScrollChanged(i6, i10, i11, i12);
    }

    public void setOnBottomReachedListener(a aVar) {
    }
}
