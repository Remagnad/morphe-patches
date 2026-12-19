package p3;

import android.content.res.ColorStateList;
import android.graphics.drawable.Animatable2;
import android.graphics.drawable.AnimatedVectorDrawable;
import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes.dex */
public final class d extends Animatable2.AnimationCallback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f19602a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f19603b;

    public /* synthetic */ d(int i6, Object obj) {
        this.f19602a = i6;
        this.f19603b = obj;
    }

    @Override // android.graphics.drawable.Animatable2.AnimationCallback
    public final void onAnimationEnd(Drawable drawable) {
        int i6 = this.f19602a;
        Object obj = this.f19603b;
        switch (i6) {
            case 0:
                f fVar = (f) obj;
                fVar.getClass();
                ((AnimatedVectorDrawable) fVar.f19622l).start();
                fVar.invalidateSelf();
                break;
            default:
                ColorStateList colorStateList = ((l6.a) obj).f16726b.f16738u;
                if (colorStateList != null) {
                    s0.b.h(drawable, colorStateList);
                }
                break;
        }
    }

    @Override // android.graphics.drawable.Animatable2.AnimationCallback
    public final void onAnimationStart(Drawable drawable) {
        switch (this.f19602a) {
            case 1:
                l6.c cVar = ((l6.a) this.f19603b).f16726b;
                ColorStateList colorStateList = cVar.f16738u;
                if (colorStateList != null) {
                    s0.b.g(drawable, colorStateList.getColorForState(cVar.f16741y, colorStateList.getDefaultColor()));
                }
                break;
            default:
                super.onAnimationStart(drawable);
                break;
        }
    }
}
