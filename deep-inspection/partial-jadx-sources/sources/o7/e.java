package o7;

import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;

/* JADX INFO: loaded from: classes.dex */
public final class e extends LayerDrawable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ColorStateList f18603e;

    public e(Drawable drawable) {
        super(new Drawable[]{drawable});
        this.f18603e = null;
    }

    public static e a(Drawable drawable) {
        return drawable instanceof e ? (e) drawable : new e(drawable.mutate());
    }

    @Override // android.graphics.drawable.LayerDrawable, android.graphics.drawable.Drawable
    public final boolean isStateful() {
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean setState(int[] iArr) {
        boolean z2;
        boolean state = super.setState(iArr);
        ColorStateList colorStateList = this.f18603e;
        if (colorStateList != null) {
            setColorFilter(colorStateList.getColorForState(getState(), 0), PorterDuff.Mode.SRC_IN);
            z2 = true;
        } else {
            z2 = false;
        }
        return state || z2;
    }
}
