package p3;

import android.graphics.drawable.Drawable;
import android.view.animation.Animation;
import android.view.animation.Transformation;

/* JADX INFO: loaded from: classes.dex */
public final class h extends Animation {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19625e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n f19626h;

    public /* synthetic */ h(n nVar, int i6) {
        this.f19625e = i6;
        this.f19626h = nVar;
    }

    @Override // android.view.animation.Animation
    public final void applyTransformation(float f10, Transformation transformation) {
        int i6 = this.f19625e;
        n nVar = this.f19626h;
        switch (i6) {
            case 0:
                nVar.setAnimationProgress(f10);
                break;
            case 1:
                float f11 = nVar.D;
                float f12 = ((((-f11) * f10) + f11) * 0.8f) + 0.2f;
                a aVar = nVar.B;
                float f13 = nVar.E;
                aVar.setAlpha(((-f13) * f10) + f13);
                Drawable background = nVar.B.getBackground();
                float f14 = nVar.E;
                background.setAlpha((int) ((((-f14) * f10) + f14) * 255.0f));
                nVar.setAnimationProgress(f12);
                if (f10 == 1.0f) {
                    nVar.I.stop();
                }
                break;
            case 2:
                nVar.getClass();
                nVar.setTargetOffsetTopAndBottom((((int) (((nVar.G - Math.abs(nVar.F)) + 0) * f10)) + 0) - nVar.B.getTop());
                break;
            default:
                nVar.setTargetOffsetTopAndBottom((((int) ((nVar.F + 0) * f10)) + 0) - nVar.B.getTop());
                break;
        }
    }
}
