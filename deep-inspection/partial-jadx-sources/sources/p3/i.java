package p3;

import android.view.animation.Animation;
import android.view.animation.Transformation;
import com.samsung.android.sdk.cover.ScoverState;

/* JADX INFO: loaded from: classes.dex */
public final class i extends Animation {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19627e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f19628h = ScoverState.TYPE_NFC_SMART_COVER;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ n f19629i;

    public i(n nVar, int i6) {
        this.f19629i = nVar;
        this.f19627e = i6;
    }

    @Override // android.view.animation.Animation
    public final void applyTransformation(float f10, Transformation transformation) {
        f fVar = this.f19629i.I;
        int i6 = this.f19627e;
        fVar.setAlpha((int) (((this.f19628h - i6) * f10) + i6));
    }
}
