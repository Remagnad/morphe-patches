package androidx.appcompat.widget;

import android.graphics.Canvas;
import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes.dex */
public final class k1 extends g.e {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f1125h;

    public k1(Drawable drawable) {
        super(drawable);
        this.f1125h = true;
    }

    @Override // g.e, android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        if (this.f1125h) {
            super.draw(canvas);
        }
    }

    @Override // g.e, android.graphics.drawable.Drawable
    public final void setHotspot(float f10, float f11) {
        if (this.f1125h) {
            super.setHotspot(f10, f11);
        }
    }

    @Override // g.e, android.graphics.drawable.Drawable
    public final void setHotspotBounds(int i6, int i10, int i11, int i12) {
        if (this.f1125h) {
            super.setHotspotBounds(i6, i10, i11, i12);
        }
    }

    @Override // g.e, android.graphics.drawable.Drawable
    public final boolean setState(int[] iArr) {
        if (this.f1125h) {
            return super.setState(iArr);
        }
        return false;
    }

    @Override // g.e, android.graphics.drawable.Drawable
    public final boolean setVisible(boolean z2, boolean z3) {
        if (this.f1125h) {
            return super.setVisible(z2, z3);
        }
        return false;
    }
}
