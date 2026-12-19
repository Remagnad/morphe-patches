package com.google.android.setupdesign.view;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.x1;
import k7.b;

/* JADX INFO: loaded from: classes.dex */
public class HeaderRecyclerView extends RecyclerView {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public View f5477e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f5478h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f5479i;

    public HeaderRecyclerView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f5479i = false;
        if (isInEditMode()) {
            return;
        }
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, b.f16173e, 0, 0);
        this.f5478h = typedArrayObtainStyledAttributes.getResourceId(0, 0);
        typedArrayObtainStyledAttributes.recycle();
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.ViewGroup, android.view.View
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        View viewFindFocus;
        boolean z2 = false;
        if (this.f5479i && keyEvent.getAction() == 1) {
            this.f5479i = false;
            z2 = true;
        } else if (keyEvent.getAction() == 0) {
            int keyCode = keyEvent.getKeyCode();
            if (keyCode == 19) {
                View viewFindFocus2 = findFocus();
                if (viewFindFocus2 != null) {
                    int[] iArr = new int[2];
                    int[] iArr2 = new int[2];
                    viewFindFocus2.getLocationInWindow(iArr);
                    getLocationInWindow(iArr2);
                    int i6 = iArr[1] - iArr2[1];
                    if (i6 < 0) {
                        smoothScrollBy(0, Math.max((int) (getMeasuredHeight() * (-0.7f)), i6));
                        z2 = true;
                    }
                }
            } else if (keyCode == 20 && (viewFindFocus = findFocus()) != null) {
                int[] iArr3 = new int[2];
                int[] iArr4 = new int[2];
                viewFindFocus.getLocationInWindow(iArr3);
                getLocationInWindow(iArr4);
                int measuredHeight = (viewFindFocus.getMeasuredHeight() + iArr3[1]) - (getMeasuredHeight() + iArr4[1]);
                if (measuredHeight > 0) {
                    smoothScrollBy(0, Math.min((int) (getMeasuredHeight() * 0.7f), measuredHeight));
                    z2 = true;
                }
            }
            this.f5479i = z2;
        }
        if (z2) {
            return true;
        }
        return super.dispatchKeyEvent(keyEvent);
    }

    public View getHeader() {
        return this.f5477e;
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(accessibilityEvent);
        int i6 = this.f5477e != null ? 1 : 0;
        accessibilityEvent.setItemCount(accessibilityEvent.getItemCount() - i6);
        accessibilityEvent.setFromIndex(Math.max(accessibilityEvent.getFromIndex() - i6, 0));
        accessibilityEvent.setToIndex(Math.max(accessibilityEvent.getToIndex() - i6, 0));
    }

    @Override // androidx.recyclerview.widget.RecyclerView
    public void setAdapter(k1 k1Var) {
        if (this.f5477e != null && k1Var != null) {
            o7.b bVar = new o7.b(k1Var);
            bVar.f18602h = this.f5477e;
            k1Var = bVar;
        }
        super.setAdapter(k1Var);
    }

    public void setHeader(View view) {
        this.f5477e = view;
    }

    @Override // androidx.recyclerview.widget.RecyclerView
    public void setLayoutManager(x1 x1Var) {
        super.setLayoutManager(x1Var);
        if (x1Var == null || this.f5477e != null || this.f5478h == 0) {
            return;
        }
        this.f5477e = LayoutInflater.from(getContext()).inflate(this.f5478h, (ViewGroup) this, false);
    }
}
