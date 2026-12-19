package androidx.appcompat.widget;

import android.view.animation.Animation;
import android.view.animation.Transformation;

/* JADX INFO: loaded from: classes.dex */
public final class g4 extends Animation {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float f1051e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final float f1052h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ SwitchCompat f1053i;

    public g4(SwitchCompat switchCompat, float f10, float f11) {
        this.f1053i = switchCompat;
        this.f1051e = f10;
        this.f1052h = f11 - f10;
    }

    @Override // android.view.animation.Animation
    public final void applyTransformation(float f10, Transformation transformation) {
        this.f1053i.setThumbPosition((this.f1052h * f10) + this.f1051e);
    }
}
