package r1;

import android.view.ViewGroup;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f21098i;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public float f21090a = -1.0f;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public float f21091b = -1.0f;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f21092c = -1.0f;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f21093d = -1.0f;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f21094e = -1.0f;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public float f21095f = -1.0f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f21096g = -1.0f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f21097h = -1.0f;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final c f21099j = new c();

    public final void a(ViewGroup.LayoutParams layoutParams, int i6, int i10) {
        int i11 = layoutParams.width;
        c cVar = this.f21099j;
        ((ViewGroup.MarginLayoutParams) cVar).width = i11;
        int i12 = layoutParams.height;
        ((ViewGroup.MarginLayoutParams) cVar).height = i12;
        boolean z2 = false;
        boolean z3 = (cVar.f21101b || i11 == 0) && this.f21090a < 0.0f;
        if ((cVar.f21100a || i12 == 0) && this.f21091b < 0.0f) {
            z2 = true;
        }
        float f10 = this.f21090a;
        if (f10 >= 0.0f) {
            layoutParams.width = Math.round(i6 * f10);
        }
        float f11 = this.f21091b;
        if (f11 >= 0.0f) {
            layoutParams.height = Math.round(i10 * f11);
        }
        float f12 = this.f21098i;
        if (f12 >= 0.0f) {
            if (z3) {
                layoutParams.width = Math.round(layoutParams.height * f12);
                cVar.f21101b = true;
            }
            if (z2) {
                layoutParams.height = Math.round(layoutParams.width / this.f21098i);
                cVar.f21100a = true;
            }
        }
    }

    public final String toString() {
        return String.format("PercentLayoutInformation width: %f height %f, margins (%f, %f,  %f, %f, %f, %f)", Float.valueOf(this.f21090a), Float.valueOf(this.f21091b), Float.valueOf(this.f21092c), Float.valueOf(this.f21093d), Float.valueOf(this.f21094e), Float.valueOf(this.f21095f), Float.valueOf(this.f21096g), Float.valueOf(this.f21097h));
    }
}
