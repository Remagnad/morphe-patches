package com.google.android.material.internal;

import android.R;
import android.content.Context;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.View;
import android.widget.Checkable;
import androidx.appcompat.widget.AppCompatImageButton;
import com.android.systemui.shared.launcher.ViewCompat;
import r6.b;
import s2.a0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public class CheckableImageButton extends AppCompatImageButton implements Checkable {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final int[] f5221m = {R.attr.state_checked};

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f5222j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f5223k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f5224l;

    public CheckableImageButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, com.sec.android.app.launcher.R.attr.imageButtonStyle);
        this.f5223k = true;
        this.f5224l = true;
        y0.j(this, new a0(4, this));
    }

    @Override // android.widget.Checkable
    public final boolean isChecked() {
        return this.f5222j;
    }

    @Override // android.widget.ImageView, android.view.View
    public final int[] onCreateDrawableState(int i6) {
        return this.f5222j ? View.mergeDrawableStates(super.onCreateDrawableState(i6 + 1), f5221m) : super.onCreateDrawableState(i6);
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof b)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        b bVar = (b) parcelable;
        super.onRestoreInstanceState(bVar.f10140e);
        setChecked(bVar.f21242i);
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        b bVar = new b(super.onSaveInstanceState());
        bVar.f21242i = this.f5222j;
        return bVar;
    }

    public void setCheckable(boolean z2) {
        if (this.f5223k != z2) {
            this.f5223k = z2;
            sendAccessibilityEvent(0);
        }
    }

    @Override // android.widget.Checkable
    public void setChecked(boolean z2) {
        if (!this.f5223k || this.f5222j == z2) {
            return;
        }
        this.f5222j = z2;
        refreshDrawableState();
        sendAccessibilityEvent(ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION);
    }

    public void setPressable(boolean z2) {
        this.f5224l = z2;
    }

    @Override // android.view.View
    public void setPressed(boolean z2) {
        if (this.f5224l) {
            super.setPressed(z2);
        }
    }

    @Override // android.widget.Checkable
    public final void toggle() {
        setChecked(!this.f5222j);
    }
}
