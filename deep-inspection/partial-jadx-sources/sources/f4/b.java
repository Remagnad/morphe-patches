package f4;

import androidx.appcompat.widget.b3;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public String f10308a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f10309b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f10310c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f10311d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f10312e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public float f10313f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f10314g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f10315h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f10316i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public float f10317j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f10318k;

    public b(String str, String str2, float f10, int i6, int i10, float f11, float f12, int i11, int i12, float f13, boolean z2) {
        this.f10308a = str;
        this.f10309b = str2;
        this.f10310c = f10;
        this.f10311d = i6;
        this.f10312e = i10;
        this.f10313f = f11;
        this.f10314g = f12;
        this.f10315h = i11;
        this.f10316i = i12;
        this.f10317j = f13;
        this.f10318k = z2;
    }

    public final int hashCode() {
        int iG = ((b3.g(this.f10311d) + (((int) (i4.e.f(this.f10309b, this.f10308a.hashCode() * 31, 31) + this.f10310c)) * 31)) * 31) + this.f10312e;
        long jFloatToRawIntBits = Float.floatToRawIntBits(this.f10313f);
        return (((iG * 31) + ((int) (jFloatToRawIntBits ^ (jFloatToRawIntBits >>> 32)))) * 31) + this.f10315h;
    }

    public b() {
    }
}
