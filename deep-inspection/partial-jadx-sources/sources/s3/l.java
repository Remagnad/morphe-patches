package s3;

import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.VectorDrawable;

/* JADX INFO: loaded from: classes.dex */
public final class l extends Drawable.ConstantState {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Drawable.ConstantState f21992a;

    public l(Drawable.ConstantState constantState) {
        this.f21992a = constantState;
    }

    @Override // android.graphics.drawable.Drawable.ConstantState
    public final boolean canApplyTheme() {
        return this.f21992a.canApplyTheme();
    }

    @Override // android.graphics.drawable.Drawable.ConstantState
    public int getChangingConfigurations() {
        return this.f21992a.getChangingConfigurations();
    }

    @Override // android.graphics.drawable.Drawable.ConstantState
    public final Drawable newDrawable() {
        m mVar = new m();
        mVar.f21936e = (VectorDrawable) this.f21992a.newDrawable();
        return mVar;
    }

    @Override // android.graphics.drawable.Drawable.ConstantState
    public final Drawable newDrawable(Resources resources) {
        m mVar = new m();
        mVar.f21936e = (VectorDrawable) this.f21992a.newDrawable(resources);
        return mVar;
    }

    @Override // android.graphics.drawable.Drawable.ConstantState
    public final Drawable newDrawable(Resources resources, Resources.Theme theme) {
        m mVar = new m();
        mVar.f21936e = (VectorDrawable) this.f21992a.newDrawable(resources, theme);
        return mVar;
    }
}
