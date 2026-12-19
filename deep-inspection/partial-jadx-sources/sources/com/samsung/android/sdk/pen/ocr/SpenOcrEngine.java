package com.samsung.android.sdk.pen.ocr;

import android.util.Log;

/* JADX INFO: loaded from: classes2.dex */
public abstract class SpenOcrEngine {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final boolean f7669a;

    static {
        try {
            System.loadLibrary("SDKRecognitionOCR.spenocr.samsung");
            f7669a = true;
        } catch (UnsatisfiedLinkError e3) {
            f7669a = false;
            Log.e("SpenOcrEngine", "SOCR is not supported: " + e3.getLocalizedMessage());
        }
    }
}
