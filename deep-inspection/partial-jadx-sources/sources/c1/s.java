package c1;

import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public abstract class s {
    public static int a(TextView textView) {
        return textView.getAutoSizeMaxTextSize();
    }

    public static int b(TextView textView) {
        return textView.getAutoSizeMinTextSize();
    }

    public static int c(TextView textView) {
        return textView.getAutoSizeStepGranularity();
    }

    public static int[] d(TextView textView) {
        return textView.getAutoSizeTextAvailableSizes();
    }

    public static int e(TextView textView) {
        return textView.getAutoSizeTextType();
    }

    public static void f(TextView textView, int i6, int i10, int i11, int i12) {
        textView.setAutoSizeTextTypeUniformWithConfiguration(i6, i10, i11, i12);
    }

    public static void g(TextView textView, int[] iArr, int i6) {
        textView.setAutoSizeTextTypeUniformWithPresetSizes(iArr, i6);
    }

    public static void h(TextView textView, int i6) {
        textView.setAutoSizeTextTypeWithDefaults(i6);
    }
}
