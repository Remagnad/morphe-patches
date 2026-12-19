package q6;

import android.animation.ValueAnimator;
import android.graphics.Matrix;
import com.google.android.material.floatingactionbutton.FloatingActionButton;

/* JADX INFO: loaded from: classes.dex */
public final class g implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ float f20657e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ float f20658h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ float f20659i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ float f20660j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ float f20661k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ float f20662l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ float f20663m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ Matrix f20664n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ j f20665o;

    public g(j jVar, float f10, float f11, float f12, float f13, float f14, float f15, float f16, Matrix matrix) {
        this.f20665o = jVar;
        this.f20657e = f10;
        this.f20658h = f11;
        this.f20659i = f12;
        this.f20660j = f13;
        this.f20661k = f14;
        this.f20662l = f15;
        this.f20663m = f16;
        this.f20664n = matrix;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        float fFloatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        j jVar = this.f20665o;
        jVar.f20691s.setAlpha(e6.a.a(this.f20657e, this.f20658h, 0.0f, 0.2f, fFloatValue));
        FloatingActionButton floatingActionButton = jVar.f20691s;
        float f10 = this.f20660j;
        float f11 = this.f20659i;
        floatingActionButton.setScaleX(((f10 - f11) * fFloatValue) + f11);
        FloatingActionButton floatingActionButton2 = jVar.f20691s;
        float f12 = this.f20661k;
        floatingActionButton2.setScaleY(((f10 - f12) * fFloatValue) + f12);
        float f13 = this.f20663m;
        float f14 = this.f20662l;
        jVar.f20688p = com.honeyspace.ui.common.parser.a.c(f13, f14, fFloatValue, f14);
        float fC = com.honeyspace.ui.common.parser.a.c(f13, f14, fFloatValue, f14);
        Matrix matrix = this.f20664n;
        jVar.a(matrix, fC);
        jVar.f20691s.setImageMatrix(matrix);
    }
}
