package r0;

import android.graphics.Color;
import com.samsung.android.sdk.cover.ScoverState;

/* JADX INFO: loaded from: classes.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final ThreadLocal f21079a = new ThreadLocal();

    public static int a(double d3, double d5, double d10) {
        ThreadLocal threadLocal = f21079a;
        double[] dArr = (double[]) threadLocal.get();
        if (dArr == null) {
            dArr = new double[3];
            threadLocal.set(dArr);
        }
        double d11 = (d3 + 16.0d) / 116.0d;
        double d12 = (d5 / 500.0d) + d11;
        double d13 = d11 - (d10 / 200.0d);
        double dPow = Math.pow(d12, 3.0d);
        if (dPow <= 0.008856d) {
            dPow = ((d12 * 116.0d) - 16.0d) / 903.3d;
        }
        double dPow2 = d3 > 7.9996247999999985d ? Math.pow(d11, 3.0d) : d3 / 903.3d;
        double dPow3 = Math.pow(d13, 3.0d);
        if (dPow3 <= 0.008856d) {
            dPow3 = ((d13 * 116.0d) - 16.0d) / 903.3d;
        }
        double d14 = 95.047d * dPow;
        dArr[0] = d14;
        double d15 = dPow2 * 100.0d;
        dArr[1] = d15;
        double d16 = 108.883d * dPow3;
        dArr[2] = d16;
        return c(d14, d15, d16);
    }

    public static void b(int i6, int i10, int i11, double[] dArr) {
        if (dArr.length != 3) {
            throw new IllegalArgumentException("outXyz must have a length of 3.");
        }
        double d3 = ((double) i6) / 255.0d;
        double dPow = d3 < 0.04045d ? d3 / 12.92d : Math.pow((d3 + 0.055d) / 1.055d, 2.4d);
        double d5 = ((double) i10) / 255.0d;
        double dPow2 = d5 < 0.04045d ? d5 / 12.92d : Math.pow((d5 + 0.055d) / 1.055d, 2.4d);
        double d10 = ((double) i11) / 255.0d;
        double dPow3 = d10 < 0.04045d ? d10 / 12.92d : Math.pow((d10 + 0.055d) / 1.055d, 2.4d);
        dArr[0] = ((0.1805d * dPow3) + (0.3576d * dPow2) + (0.4124d * dPow)) * 100.0d;
        dArr[1] = ((0.0722d * dPow3) + (0.7152d * dPow2) + (0.2126d * dPow)) * 100.0d;
        dArr[2] = ((dPow3 * 0.9505d) + (dPow2 * 0.1192d) + (dPow * 0.0193d)) * 100.0d;
    }

    public static int c(double d3, double d5, double d10) {
        double d11 = (((-0.4986d) * d10) + (((-1.5372d) * d5) + (3.2406d * d3))) / 100.0d;
        double d12 = ((0.0415d * d10) + ((1.8758d * d5) + ((-0.9689d) * d3))) / 100.0d;
        double d13 = ((1.057d * d10) + (((-0.204d) * d5) + (0.0557d * d3))) / 100.0d;
        double dPow = d11 > 0.0031308d ? (Math.pow(d11, 0.4166666666666667d) * 1.055d) - 0.055d : d11 * 12.92d;
        double dPow2 = d12 > 0.0031308d ? (Math.pow(d12, 0.4166666666666667d) * 1.055d) - 0.055d : d12 * 12.92d;
        double dPow3 = d13 > 0.0031308d ? (Math.pow(d13, 0.4166666666666667d) * 1.055d) - 0.055d : d13 * 12.92d;
        int iRound = (int) Math.round(dPow * 255.0d);
        int iMin = iRound < 0 ? 0 : Math.min(iRound, ScoverState.TYPE_NFC_SMART_COVER);
        int iRound2 = (int) Math.round(dPow2 * 255.0d);
        int iMin2 = iRound2 < 0 ? 0 : Math.min(iRound2, ScoverState.TYPE_NFC_SMART_COVER);
        int iRound3 = (int) Math.round(dPow3 * 255.0d);
        return Color.rgb(iMin, iMin2, iRound3 >= 0 ? Math.min(iRound3, ScoverState.TYPE_NFC_SMART_COVER) : 0);
    }

    public static int d(float f10, int i6, int i10) {
        float f11 = 1.0f - f10;
        return Color.argb((int) ((Color.alpha(i10) * f10) + (Color.alpha(i6) * f11)), (int) ((Color.red(i10) * f10) + (Color.red(i6) * f11)), (int) ((Color.green(i10) * f10) + (Color.green(i6) * f11)), (int) ((Color.blue(i10) * f10) + (Color.blue(i6) * f11)));
    }

    public static double e(int i6, int i10) {
        if (Color.alpha(i10) != 255) {
            throw new IllegalArgumentException("background can not be translucent: #" + Integer.toHexString(i10));
        }
        if (Color.alpha(i6) < 255) {
            i6 = h(i6, i10);
        }
        double dF = f(i6) + 0.05d;
        double dF2 = f(i10) + 0.05d;
        return Math.max(dF, dF2) / Math.min(dF, dF2);
    }

    public static double f(int i6) {
        ThreadLocal threadLocal = f21079a;
        double[] dArr = (double[]) threadLocal.get();
        if (dArr == null) {
            dArr = new double[3];
            threadLocal.set(dArr);
        }
        b(Color.red(i6), Color.green(i6), Color.blue(i6), dArr);
        return dArr[1] / 100.0d;
    }

    public static void g(double[] dArr, int i6) {
        b(Color.red(i6), Color.green(i6), Color.blue(i6), dArr);
        double d3 = dArr[0];
        double d5 = dArr[1];
        double d10 = dArr[2];
        if (dArr.length != 3) {
            throw new IllegalArgumentException("outLab must have a length of 3.");
        }
        double dI = i(d3 / 95.047d);
        double dI2 = i(d5 / 100.0d);
        double dI3 = i(d10 / 108.883d);
        dArr[0] = Math.max(0.0d, (116.0d * dI2) - 16.0d);
        dArr[1] = (dI - dI2) * 500.0d;
        dArr[2] = (dI2 - dI3) * 200.0d;
    }

    public static int h(int i6, int i10) {
        int i11;
        int i12;
        int iAlpha = Color.alpha(i10);
        int iAlpha2 = Color.alpha(i6);
        int i13 = 255 - iAlpha2;
        int i14 = 255 - (((255 - iAlpha) * i13) / ScoverState.TYPE_NFC_SMART_COVER);
        int iRed = Color.red(i6);
        int iRed2 = Color.red(i10);
        int i15 = 0;
        if (i14 == 0) {
            i11 = 0;
        } else {
            i11 = (((iRed2 * iAlpha) * i13) + ((iRed * ScoverState.TYPE_NFC_SMART_COVER) * iAlpha2)) / (i14 * ScoverState.TYPE_NFC_SMART_COVER);
        }
        int iGreen = Color.green(i6);
        int iGreen2 = Color.green(i10);
        if (i14 == 0) {
            i12 = 0;
        } else {
            i12 = (((iGreen2 * iAlpha) * i13) + ((iGreen * ScoverState.TYPE_NFC_SMART_COVER) * iAlpha2)) / (i14 * ScoverState.TYPE_NFC_SMART_COVER);
        }
        int iBlue = Color.blue(i6);
        int iBlue2 = Color.blue(i10);
        if (i14 != 0) {
            i15 = (((iBlue2 * iAlpha) * i13) + ((iBlue * ScoverState.TYPE_NFC_SMART_COVER) * iAlpha2)) / (i14 * ScoverState.TYPE_NFC_SMART_COVER);
        }
        return Color.argb(i14, i11, i12, i15);
    }

    public static double i(double d3) {
        return d3 > 0.008856d ? Math.pow(d3, 0.3333333333333333d) : ((d3 * 903.3d) + 16.0d) / 116.0d;
    }

    public static int j(int i6, int i10) {
        if (i10 < 0 || i10 > 255) {
            throw new IllegalArgumentException("alpha must be between 0 and 255.");
        }
        return (i6 & 16777215) | (i10 << 24);
    }
}
