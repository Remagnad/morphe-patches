package r0;

import android.graphics.Path;
import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public char f21086a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float[] f21087b;

    public f(char c3, float[] fArr) {
        this.f21086a = c3;
        this.f21087b = fArr;
    }

    public static void a(Path path, float f10, float f11, float f12, float f13, float f14, float f15, float f16, boolean z2, boolean z3) {
        double d3;
        double d5;
        double radians = Math.toRadians(f16);
        double dCos = Math.cos(radians);
        double dSin = Math.sin(radians);
        double d10 = f10;
        double d11 = f11;
        double d12 = (d11 * dSin) + (d10 * dCos);
        double d13 = d10;
        double d14 = f14;
        double d15 = d12 / d14;
        double d16 = f15;
        double d17 = ((d11 * dCos) + (((double) (-f10)) * dSin)) / d16;
        double d18 = d11;
        double d19 = f13;
        double d20 = ((d19 * dSin) + (((double) f12) * dCos)) / d14;
        double d21 = ((d19 * dCos) + (((double) (-f12)) * dSin)) / d16;
        double d22 = d15 - d20;
        double d23 = d17 - d21;
        double d24 = (d15 + d20) / 2.0d;
        double d25 = (d17 + d21) / 2.0d;
        double d26 = (d23 * d23) + (d22 * d22);
        if (d26 == 0.0d) {
            Log.w("PathParser", " Points are coincident");
            return;
        }
        double d27 = (1.0d / d26) - 0.25d;
        if (d27 < 0.0d) {
            Log.w("PathParser", "Points are too far apart " + d26);
            float fSqrt = (float) (Math.sqrt(d26) / 1.99999d);
            a(path, f10, f11, f12, f13, f14 * fSqrt, f15 * fSqrt, f16, z2, z3);
            return;
        }
        double dSqrt = Math.sqrt(d27);
        double d28 = d22 * dSqrt;
        double d29 = dSqrt * d23;
        if (z2 == z3) {
            d3 = d24 - d29;
            d5 = d25 + d28;
        } else {
            d3 = d24 + d29;
            d5 = d25 - d28;
        }
        double dAtan2 = Math.atan2(d17 - d5, d15 - d3);
        double dAtan3 = Math.atan2(d21 - d5, d20 - d3) - dAtan2;
        if (z3 != (dAtan3 >= 0.0d)) {
            dAtan3 = dAtan3 > 0.0d ? dAtan3 - 6.283185307179586d : dAtan3 + 6.283185307179586d;
        }
        double d30 = d3 * d14;
        double d31 = d5 * d16;
        double d32 = (d30 * dCos) - (d31 * dSin);
        double d33 = (d31 * dCos) + (d30 * dSin);
        int iCeil = (int) Math.ceil(Math.abs((dAtan3 * 4.0d) / 3.141592653589793d));
        double dCos2 = Math.cos(radians);
        double dSin2 = Math.sin(radians);
        double dCos3 = Math.cos(dAtan2);
        double dSin3 = Math.sin(dAtan2);
        double d34 = -d14;
        double d35 = d34 * dCos2;
        double d36 = d16 * dSin2;
        double d37 = (d35 * dSin3) - (d36 * dCos3);
        double d38 = d34 * dSin2;
        double d39 = d16 * dCos2;
        double d40 = (dCos3 * d39) + (dSin3 * d38);
        double d41 = d39;
        double d42 = dAtan3 / ((double) iCeil);
        int i6 = 0;
        while (i6 < iCeil) {
            double d43 = dAtan2 + d42;
            double dSin4 = Math.sin(d43);
            double dCos4 = Math.cos(d43);
            double d44 = d42;
            double d45 = (((d14 * dCos2) * dCos4) + d32) - (d36 * dSin4);
            double d46 = d41;
            double d47 = d32;
            double d48 = (d46 * dSin4) + (d14 * dSin2 * dCos4) + d33;
            double d49 = (d35 * dSin4) - (d36 * dCos4);
            double d50 = (dCos4 * d46) + (dSin4 * d38);
            double d51 = d43 - dAtan2;
            double dTan = Math.tan(d51 / 2.0d);
            double dSqrt2 = ((Math.sqrt(((dTan * 3.0d) * dTan) + 4.0d) - 1.0d) * Math.sin(d51)) / 3.0d;
            path.rLineTo(0.0f, 0.0f);
            path.cubicTo((float) ((d37 * dSqrt2) + d13), (float) ((d40 * dSqrt2) + d18), (float) (d45 - (dSqrt2 * d49)), (float) (d48 - (dSqrt2 * d50)), (float) d45, (float) d48);
            i6++;
            dAtan2 = d43;
            d38 = d38;
            dCos2 = dCos2;
            iCeil = iCeil;
            d40 = d50;
            d14 = d14;
            d37 = d49;
            d13 = d45;
            d18 = d48;
            d32 = d47;
            d42 = d44;
            d41 = d46;
        }
    }

    public static void b(f[] fVarArr, Path path) {
        int i6;
        int i10;
        float f10;
        float f11;
        float f12;
        float f13;
        float f14;
        float f15;
        float f16;
        float f17;
        float f18;
        float f19;
        float f20;
        float f21;
        float f22;
        float f23;
        float f24;
        float f25;
        float f26;
        float f27;
        float f28;
        float f29;
        int i11 = 6;
        float[] fArr = new float[6];
        char c3 = 'm';
        int i12 = 0;
        char c7 = 'm';
        int i13 = 0;
        while (i13 < fVarArr.length) {
            f fVar = fVarArr[i13];
            char c10 = fVar.f21086a;
            float f30 = fArr[i12];
            float f31 = fArr[1];
            float f32 = fArr[2];
            float f33 = fArr[3];
            float f34 = fArr[4];
            float f35 = fArr[5];
            switch (c10) {
                case 'A':
                case 'a':
                    i6 = 7;
                    break;
                case 'C':
                case 'c':
                    i6 = i11;
                    break;
                case 'H':
                case 'V':
                case 'h':
                case 'v':
                    i6 = 1;
                    break;
                case 'Q':
                case 'S':
                case 'q':
                case 's':
                    i6 = 4;
                    break;
                case 'Z':
                case 'z':
                    path.close();
                    path.moveTo(f34, f35);
                    f30 = f34;
                    f32 = f30;
                    f31 = f35;
                    f33 = f31;
                default:
                    i6 = 2;
                    break;
            }
            float f36 = f34;
            float f37 = f35;
            float f38 = f30;
            float f39 = f31;
            int i14 = i12;
            while (true) {
                float[] fArr2 = fVar.f21087b;
                if (i14 < fArr2.length) {
                    if (c10 != 'A') {
                        if (c10 != 'C') {
                            if (c10 == 'H') {
                                i10 = i14;
                                c10 = c10;
                                fVar = fVar;
                                i13 = i13;
                                int i15 = i10 + 0;
                                path.lineTo(fArr2[i15], f39);
                                f38 = fArr2[i15];
                            } else if (c10 == 'Q') {
                                i10 = i14;
                                int i16 = i10 + 0;
                                int i17 = i10 + 1;
                                int i18 = i10 + 2;
                                int i19 = i10 + 3;
                                path.quadTo(fArr2[i16], fArr2[i17], fArr2[i18], fArr2[i19]);
                                f10 = fArr2[i16];
                                f11 = fArr2[i17];
                                f38 = fArr2[i18];
                                f39 = fArr2[i19];
                            } else if (c10 == 'V') {
                                i10 = i14;
                                c10 = c10;
                                fVar = fVar;
                                i13 = i13;
                                int i20 = i10 + 0;
                                path.lineTo(f38, fArr2[i20]);
                                f39 = fArr2[i20];
                            } else if (c10 != 'a') {
                                if (c10 != 'c') {
                                    if (c10 == 'h') {
                                        i10 = i14;
                                        int i21 = i10 + 0;
                                        path.rLineTo(fArr2[i21], 0.0f);
                                        f38 += fArr2[i21];
                                    } else if (c10 != 'q') {
                                        if (c10 != 'v') {
                                            if (c10 != 'L') {
                                                if (c10 == 'M') {
                                                    i10 = i14;
                                                    f20 = fArr2[i10 + 0];
                                                    f21 = fArr2[i10 + 1];
                                                    if (i10 > 0) {
                                                        path.lineTo(f20, f21);
                                                    } else {
                                                        path.moveTo(f20, f21);
                                                        f36 = f20;
                                                        f37 = f21;
                                                    }
                                                } else if (c10 == 'S') {
                                                    i10 = i14;
                                                    float f40 = f39;
                                                    float f41 = f38;
                                                    if (c7 == 'c' || c7 == 's' || c7 == 'C' || c7 == 'S') {
                                                        f22 = (f40 * 2.0f) - f33;
                                                        f23 = (f41 * 2.0f) - f32;
                                                    } else {
                                                        f23 = f41;
                                                        f22 = f40;
                                                    }
                                                    int i22 = i10 + 0;
                                                    int i23 = i10 + 1;
                                                    int i24 = i10 + 2;
                                                    int i25 = i10 + 3;
                                                    path.cubicTo(f23, f22, fArr2[i22], fArr2[i23], fArr2[i24], fArr2[i25]);
                                                    float f42 = fArr2[i22];
                                                    float f43 = fArr2[i23];
                                                    f18 = fArr2[i24];
                                                    f17 = fArr2[i25];
                                                    f32 = f42;
                                                    f33 = f43;
                                                    f38 = f18;
                                                    f39 = f17;
                                                } else if (c10 == 'T') {
                                                    i10 = i14;
                                                    float f44 = f39;
                                                    float f45 = f38;
                                                    if (c7 == 'q' || c7 == 't' || c7 == 'Q' || c7 == 'T') {
                                                        f24 = (f45 * 2.0f) - f32;
                                                        f25 = (f44 * 2.0f) - f33;
                                                    } else {
                                                        f24 = f45;
                                                        f25 = f44;
                                                    }
                                                    int i26 = i10 + 0;
                                                    int i27 = i10 + 1;
                                                    path.quadTo(f24, f25, fArr2[i26], fArr2[i27]);
                                                    f33 = f25;
                                                    f32 = f24;
                                                    c10 = c10;
                                                    fVar = fVar;
                                                    i13 = i13;
                                                    f38 = fArr2[i26];
                                                    f39 = fArr2[i27];
                                                } else if (c10 == 'l') {
                                                    i10 = i14;
                                                    int i28 = i10 + 0;
                                                    float f46 = fArr2[i28];
                                                    int i29 = i10 + 1;
                                                    path.rLineTo(f46, fArr2[i29]);
                                                    f38 += fArr2[i28];
                                                    f19 = fArr2[i29];
                                                } else if (c10 == c3) {
                                                    i10 = i14;
                                                    float f47 = fArr2[i10 + 0];
                                                    f38 += f47;
                                                    float f48 = fArr2[i10 + 1];
                                                    f39 += f48;
                                                    if (i10 > 0) {
                                                        path.rLineTo(f47, f48);
                                                    } else {
                                                        path.rMoveTo(f47, f48);
                                                        f37 = f39;
                                                        f36 = f38;
                                                    }
                                                } else if (c10 != 's') {
                                                    if (c10 == 't') {
                                                        if (c7 == 'q' || c7 == 't' || c7 == 'Q' || c7 == 'T') {
                                                            f28 = f38 - f32;
                                                            f29 = f39 - f33;
                                                        } else {
                                                            f29 = 0.0f;
                                                            f28 = 0.0f;
                                                        }
                                                        int i30 = i14 + 0;
                                                        int i31 = i14 + 1;
                                                        path.rQuadTo(f28, f29, fArr2[i30], fArr2[i31]);
                                                        float f49 = f28 + f38;
                                                        float f50 = f29 + f39;
                                                        f38 += fArr2[i30];
                                                        f39 += fArr2[i31];
                                                        f33 = f50;
                                                        f32 = f49;
                                                    }
                                                    i10 = i14;
                                                } else {
                                                    if (c7 == 'c' || c7 == 's' || c7 == 'C' || c7 == 'S') {
                                                        float f51 = f38 - f32;
                                                        f26 = f39 - f33;
                                                        f27 = f51;
                                                    } else {
                                                        f26 = 0.0f;
                                                        f27 = 0.0f;
                                                    }
                                                    int i32 = i14 + 0;
                                                    int i33 = i14 + 1;
                                                    int i34 = i14 + 2;
                                                    int i35 = i14 + 3;
                                                    i10 = i14;
                                                    f12 = f39;
                                                    float f52 = f38;
                                                    path.rCubicTo(f27, f26, fArr2[i32], fArr2[i33], fArr2[i34], fArr2[i35]);
                                                    f13 = fArr2[i32] + f52;
                                                    f14 = fArr2[i33] + f12;
                                                    f15 = f52 + fArr2[i34];
                                                    f16 = fArr2[i35];
                                                }
                                                f38 = f36;
                                                f39 = f37;
                                            } else {
                                                i10 = i14;
                                                int i36 = i10 + 0;
                                                int i37 = i10 + 1;
                                                path.lineTo(fArr2[i36], fArr2[i37]);
                                                f20 = fArr2[i36];
                                                f21 = fArr2[i37];
                                            }
                                            f38 = f20;
                                            f39 = f21;
                                        } else {
                                            i10 = i14;
                                            int i38 = i10 + 0;
                                            path.rLineTo(0.0f, fArr2[i38]);
                                            f19 = fArr2[i38];
                                        }
                                        f39 += f19;
                                    } else {
                                        i10 = i14;
                                        f12 = f39;
                                        float f53 = f38;
                                        int i39 = i10 + 0;
                                        float f54 = fArr2[i39];
                                        int i40 = i10 + 1;
                                        int i41 = i10 + 2;
                                        int i42 = i10 + 3;
                                        path.rQuadTo(f54, fArr2[i40], fArr2[i41], fArr2[i42]);
                                        f13 = fArr2[i39] + f53;
                                        f14 = fArr2[i40] + f12;
                                        float f55 = f53 + fArr2[i41];
                                        float f56 = fArr2[i42];
                                        f15 = f55;
                                        f16 = f56;
                                    }
                                    c10 = c10;
                                    fVar = fVar;
                                    i13 = i13;
                                } else {
                                    i10 = i14;
                                    f12 = f39;
                                    float f57 = f38;
                                    int i43 = i10 + 2;
                                    int i44 = i10 + 3;
                                    int i45 = i10 + 4;
                                    int i46 = i10 + 5;
                                    path.rCubicTo(fArr2[i10 + 0], fArr2[i10 + 1], fArr2[i43], fArr2[i44], fArr2[i45], fArr2[i46]);
                                    f13 = fArr2[i43] + f57;
                                    f14 = fArr2[i44] + f12;
                                    f15 = f57 + fArr2[i45];
                                    f16 = fArr2[i46];
                                }
                                f17 = f12 + f16;
                                f32 = f13;
                                f33 = f14;
                                f18 = f15;
                                f38 = f18;
                                f39 = f17;
                                c10 = c10;
                                fVar = fVar;
                                i13 = i13;
                            } else {
                                i10 = i14;
                                float f58 = f39;
                                float f59 = f38;
                                int i47 = i10 + 5;
                                int i48 = i10 + 6;
                                a(path, f59, f58, fArr2[i47] + f59, fArr2[i48] + f58, fArr2[i10 + 0], fArr2[i10 + 1], fArr2[i10 + 2], fArr2[i10 + 3] != 0.0f, fArr2[i10 + 4] != 0.0f);
                                f38 = f59 + fArr2[i47];
                                f39 = f58 + fArr2[i48];
                            }
                            i14 = i10 + i6;
                            fVar = fVar;
                            c7 = c10;
                            c10 = c7;
                            i13 = i13;
                            c3 = 'm';
                            i12 = 0;
                        } else {
                            i10 = i14;
                            int i49 = i10 + 2;
                            int i50 = i10 + 3;
                            int i51 = i10 + 4;
                            int i52 = i10 + 5;
                            path.cubicTo(fArr2[i10 + 0], fArr2[i10 + 1], fArr2[i49], fArr2[i50], fArr2[i51], fArr2[i52]);
                            float f60 = fArr2[i51];
                            float f61 = fArr2[i52];
                            f10 = fArr2[i49];
                            f38 = f60;
                            f39 = f61;
                            f11 = fArr2[i50];
                        }
                        f32 = f10;
                        f33 = f11;
                        i14 = i10 + i6;
                        fVar = fVar;
                        c7 = c10;
                        c10 = c7;
                        i13 = i13;
                        c3 = 'm';
                        i12 = 0;
                    } else {
                        i10 = i14;
                        int i53 = i10 + 5;
                        int i54 = i10 + 6;
                        a(path, f38, f39, fArr2[i53], fArr2[i54], fArr2[i10 + 0], fArr2[i10 + 1], fArr2[i10 + 2], fArr2[i10 + 3] != 0.0f, fArr2[i10 + 4] != 0.0f);
                        f38 = fArr2[i53];
                        f39 = fArr2[i54];
                    }
                    f33 = f39;
                    f32 = f38;
                    i14 = i10 + i6;
                    fVar = fVar;
                    c7 = c10;
                    c10 = c7;
                    i13 = i13;
                    c3 = 'm';
                    i12 = 0;
                }
            }
            int i55 = i13;
            int i56 = i12;
            fArr[i56] = f38;
            fArr[1] = f39;
            fArr[2] = f32;
            fArr[3] = f33;
            fArr[4] = f36;
            fArr[5] = f37;
            i13 = i55 + 1;
            i11 = 6;
            c3 = 'm';
            i12 = i56;
            c7 = fVarArr[i55].f21086a;
        }
    }

    public f(f fVar) {
        this.f21086a = fVar.f21086a;
        float[] fArr = fVar.f21087b;
        this.f21087b = tm.a.o(fArr, fArr.length);
    }
}
