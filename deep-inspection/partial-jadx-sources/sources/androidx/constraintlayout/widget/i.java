package androidx.constraintlayout.widget;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int[] f1543a = new int[10];

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int[] f1544b = new int[10];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f1545c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int[] f1546d = new int[10];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float[] f1547e = new float[10];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f1548f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int[] f1549g = new int[5];

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String[] f1550h = new String[5];

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f1551i = 0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int[] f1552j = new int[4];

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean[] f1553k = new boolean[4];

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f1554l = 0;

    public final void a(float f10, int i6) {
        int i10 = this.f1548f;
        int[] iArr = this.f1546d;
        if (i10 >= iArr.length) {
            this.f1546d = Arrays.copyOf(iArr, iArr.length * 2);
            float[] fArr = this.f1547e;
            this.f1547e = Arrays.copyOf(fArr, fArr.length * 2);
        }
        int[] iArr2 = this.f1546d;
        int i11 = this.f1548f;
        iArr2[i11] = i6;
        float[] fArr2 = this.f1547e;
        this.f1548f = i11 + 1;
        fArr2[i11] = f10;
    }

    public final void b(int i6, int i10) {
        int i11 = this.f1545c;
        int[] iArr = this.f1543a;
        if (i11 >= iArr.length) {
            this.f1543a = Arrays.copyOf(iArr, iArr.length * 2);
            int[] iArr2 = this.f1544b;
            this.f1544b = Arrays.copyOf(iArr2, iArr2.length * 2);
        }
        int[] iArr3 = this.f1543a;
        int i12 = this.f1545c;
        iArr3[i12] = i6;
        int[] iArr4 = this.f1544b;
        this.f1545c = i12 + 1;
        iArr4[i12] = i10;
    }

    public final void c(int i6, String str) {
        int i10 = this.f1551i;
        int[] iArr = this.f1549g;
        if (i10 >= iArr.length) {
            this.f1549g = Arrays.copyOf(iArr, iArr.length * 2);
            String[] strArr = this.f1550h;
            this.f1550h = (String[]) Arrays.copyOf(strArr, strArr.length * 2);
        }
        int[] iArr2 = this.f1549g;
        int i11 = this.f1551i;
        iArr2[i11] = i6;
        String[] strArr2 = this.f1550h;
        this.f1551i = i11 + 1;
        strArr2[i11] = str;
    }

    public final void d(int i6, boolean z2) {
        int i10 = this.f1554l;
        int[] iArr = this.f1552j;
        if (i10 >= iArr.length) {
            this.f1552j = Arrays.copyOf(iArr, iArr.length * 2);
            boolean[] zArr = this.f1553k;
            this.f1553k = Arrays.copyOf(zArr, zArr.length * 2);
        }
        int[] iArr2 = this.f1552j;
        int i11 = this.f1554l;
        iArr2[i11] = i6;
        boolean[] zArr2 = this.f1553k;
        this.f1554l = i11 + 1;
        zArr2[i11] = z2;
    }
}
