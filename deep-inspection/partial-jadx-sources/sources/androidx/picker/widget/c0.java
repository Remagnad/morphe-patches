package androidx.picker.widget;

import android.graphics.Color;
import com.samsung.android.sdk.cover.ScoverState;

/* JADX INFO: loaded from: classes.dex */
public final class c0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f2528a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Integer f2529b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f2530c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final float[] f2531d;

    public c0(int i6) {
        this.f2528a = i6;
        if (i6 != 1) {
            this.f2529b = null;
            this.f2530c = ScoverState.TYPE_NFC_SMART_COVER;
            this.f2531d = new float[3];
        } else {
            this.f2529b = null;
            this.f2530c = ScoverState.TYPE_NFC_SMART_COVER;
            this.f2531d = new float[3];
        }
    }

    public final Integer a() {
        switch (this.f2528a) {
            case 0:
                break;
            default:
                break;
        }
        return this.f2529b;
    }

    public final void b(int i6) {
        int i10 = this.f2528a;
        float[] fArr = this.f2531d;
        switch (i10) {
            case 0:
                this.f2530c = i6;
                this.f2529b = Integer.valueOf(Color.HSVToColor(i6, fArr));
                break;
            default:
                this.f2530c = i6;
                this.f2529b = Integer.valueOf(Color.HSVToColor(i6, fArr));
                break;
        }
    }

    public final void c(int i6) {
        int i10 = this.f2528a;
        float[] fArr = this.f2531d;
        switch (i10) {
            case 0:
                Integer numValueOf = Integer.valueOf(i6);
                this.f2529b = numValueOf;
                this.f2530c = Color.alpha(numValueOf.intValue());
                Color.colorToHSV(this.f2529b.intValue(), fArr);
                break;
            default:
                Integer numValueOf2 = Integer.valueOf(i6);
                this.f2529b = numValueOf2;
                this.f2530c = Color.alpha(numValueOf2.intValue());
                Color.colorToHSV(this.f2529b.intValue(), fArr);
                break;
        }
    }

    public final void d(float f10) {
        float[] fArr = this.f2531d;
        fArr[2] = f10;
        this.f2529b = Integer.valueOf(Color.HSVToColor(this.f2530c, fArr));
    }
}
