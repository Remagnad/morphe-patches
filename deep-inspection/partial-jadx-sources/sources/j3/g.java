package j3;

import android.graphics.Color;
import android.graphics.PointF;
import com.samsung.android.sdk.cover.ScoverState;
import java.util.ArrayList;
import java.util.Arrays;
import k4.h0;

/* JADX INFO: loaded from: classes.dex */
public final class g implements h0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14730e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f14731h;

    public g(int i6) {
        this.f14730e = 1;
        this.f14731h = i6;
    }

    public final int a() {
        switch (this.f14730e) {
            case 0:
                break;
            default:
                break;
        }
        return this.f14731h;
    }

    public final void b(int i6) {
        switch (this.f14730e) {
            case 0:
                this.f14731h = i6;
                break;
            default:
                this.f14731h = i6;
                break;
        }
    }

    /* JADX WARN: Code duplicated, block: B:38:0x00d1  */
    @Override // k4.h0
    public final Object c(l4.b bVar, float f10) {
        int i6;
        boolean z2;
        int iArgb;
        float f11;
        int iArgb2;
        float f12;
        int i10;
        ArrayList arrayList = new ArrayList();
        int i11 = 1;
        boolean z3 = bVar.f0() == 1;
        if (z3) {
            bVar.N();
        }
        while (bVar.a0()) {
            arrayList.add(Float.valueOf((float) bVar.c0()));
        }
        int i12 = 4;
        int i13 = 2;
        if (arrayList.size() == 4 && ((Float) arrayList.get(0)).floatValue() == 1.0f) {
            arrayList.set(0, Float.valueOf(0.0f));
            arrayList.add(Float.valueOf(1.0f));
            arrayList.add((Float) arrayList.get(1));
            arrayList.add((Float) arrayList.get(2));
            arrayList.add((Float) arrayList.get(3));
            this.f14731h = 2;
        }
        if (z3) {
            bVar.Y();
        }
        if (this.f14731h == -1) {
            this.f14731h = arrayList.size() / 4;
        }
        int i14 = this.f14731h;
        float[] fArr = new float[i14];
        int[] iArr = new int[i14];
        int i15 = 0;
        int i16 = 0;
        int i17 = 0;
        while (true) {
            i6 = this.f14731h * i12;
            if (i15 >= i6) {
                break;
            }
            int i18 = i15 / 4;
            double dFloatValue = ((Float) arrayList.get(i15)).floatValue();
            int i19 = i15 % 4;
            if (i19 != 0) {
                if (i19 == i11) {
                    i16 = (int) (dFloatValue * 255.0d);
                } else if (i19 == 2) {
                    i17 = (int) (dFloatValue * 255.0d);
                } else if (i19 == 3) {
                    iArr[i18] = Color.argb(ScoverState.TYPE_NFC_SMART_COVER, i16, i17, (int) (dFloatValue * 255.0d));
                }
            } else if (i18 > 0) {
                float f13 = (float) dFloatValue;
                if (fArr[i18 - 1] >= f13) {
                    fArr[i18] = f13 + 0.01f;
                } else {
                    fArr[i18] = (float) dFloatValue;
                }
            } else {
                fArr[i18] = (float) dFloatValue;
            }
            i15++;
            i11 = 1;
            i12 = 4;
        }
        h4.c cVar = new h4.c(fArr, iArr);
        if (arrayList.size() <= i6) {
            return cVar;
        }
        int size = (arrayList.size() - i6) / 2;
        float[] fArr2 = new float[size];
        float[] fArr3 = new float[size];
        int i20 = 0;
        while (i6 < arrayList.size()) {
            if (i6 % 2 == 0) {
                fArr2[i20] = ((Float) arrayList.get(i6)).floatValue();
            } else {
                fArr3[i20] = ((Float) arrayList.get(i6)).floatValue();
                i20++;
            }
            i6++;
        }
        float[] fArrCopyOf = cVar.f12656a;
        if (fArrCopyOf.length == 0) {
            fArrCopyOf = fArr2;
        } else if (size != 0) {
            int length = fArrCopyOf.length + size;
            float[] fArr4 = new float[length];
            int i21 = 0;
            int i22 = 0;
            int i23 = 0;
            for (int i24 = 0; i24 < length; i24++) {
                float f14 = i22 < fArrCopyOf.length ? fArrCopyOf[i22] : Float.NaN;
                float f15 = i23 < size ? fArr2[i23] : Float.NaN;
                if (Float.isNaN(f15) || f14 < f15) {
                    fArr4[i24] = f14;
                    i22++;
                } else if (Float.isNaN(f14) || f15 < f14) {
                    fArr4[i24] = f15;
                    i23++;
                } else {
                    fArr4[i24] = f14;
                    i22++;
                    i23++;
                    i21++;
                }
            }
            fArrCopyOf = i21 == 0 ? fArr4 : Arrays.copyOf(fArr4, length - i21);
        }
        int length2 = fArrCopyOf.length;
        int[] iArr2 = new int[length2];
        int i25 = 0;
        while (i25 < length2) {
            float f16 = fArrCopyOf[i25];
            int iBinarySearch = Arrays.binarySearch(fArr, f16);
            int iBinarySearch2 = Arrays.binarySearch(fArr2, f16);
            int[] iArr3 = cVar.f12657b;
            if (iBinarySearch < 0 || iBinarySearch2 > 0) {
                if (iBinarySearch2 < 0) {
                    iBinarySearch2 = -(iBinarySearch2 + 1);
                }
                float f17 = fArr3[iBinarySearch2];
                if (iArr3.length < 2 || f16 == fArr[0]) {
                    z2 = false;
                    iArgb = iArr3[0];
                } else {
                    int i26 = 1;
                    while (true) {
                        if (i26 >= i14) {
                            throw new IllegalArgumentException("Unreachable code.");
                        }
                        f11 = fArr[i26];
                        if (f11 >= f16 || i26 == i14 - 1) {
                            break;
                        }
                        i26++;
                    }
                    int i27 = i26 - 1;
                    float f18 = fArr[i27];
                    float f19 = (f16 - f18) / (f11 - f18);
                    int i28 = iArr3[i26];
                    int i29 = iArr3[i27];
                    int iRed = Color.red(i29);
                    int iRed2 = Color.red(i28);
                    PointF pointF = m4.e.f17428a;
                    int i30 = (int) (((iRed2 - iRed) * f19) + iRed);
                    int iGreen = Color.green(i29);
                    int iGreen2 = (int) (((Color.green(i28) - iGreen) * f19) + iGreen);
                    int iBlue = Color.blue(i29);
                    iArgb = Color.argb((int) (f17 * 255.0f), i30, iGreen2, (int) ((f19 * (Color.blue(i28) - iBlue)) + iBlue));
                    z2 = false;
                }
                iArr2[i25] = iArgb;
            } else {
                int i31 = iArr3[iBinarySearch];
                if (size < i13 || f16 <= fArr2[0]) {
                    iArgb2 = Color.argb((int) (fArr3[0] * 255.0f), Color.red(i31), Color.green(i31), Color.blue(i31));
                } else {
                    int i32 = 1;
                    while (true) {
                        if (i32 >= size) {
                            throw new IllegalArgumentException("Unreachable code.");
                        }
                        f12 = fArr2[i32];
                        if (f12 >= f16 || i32 == size - 1) {
                            break;
                        }
                        i32++;
                    }
                    if (f12 <= f16) {
                        i10 = (int) (fArr3[i32] * 255.0f);
                    } else {
                        int i33 = i32 - 1;
                        float f20 = fArr2[i33];
                        float f21 = (f16 - f20) / (f12 - f20);
                        float f22 = fArr3[i33];
                        float f23 = fArr3[i32];
                        PointF pointF2 = m4.e.f17428a;
                        i10 = (int) ((((f23 - f22) * f21) + f22) * 255.0f);
                    }
                    iArgb2 = Color.argb(i10, Color.red(i31), Color.green(i31), Color.blue(i31));
                }
                iArr2[i25] = iArgb2;
                cVar = cVar;
                i14 = i14;
                z2 = false;
            }
            i25++;
            i14 = i14;
            i13 = 2;
            cVar = cVar;
        }
        return new h4.c(fArrCopyOf, iArr2);
    }

    public g(int i6, int i10) {
        this.f14730e = i6;
        if (i6 != 2) {
            this.f14731h = 2;
        } else {
            this.f14731h = 3;
        }
    }
}
