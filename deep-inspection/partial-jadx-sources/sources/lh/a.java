package lh;

import android.util.JsonToken;

/* JADX INFO: loaded from: classes2.dex */
public abstract /* synthetic */ class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f17099a;

    static {
        int[] iArr = new int[JsonToken.values().length];
        f17099a = iArr;
        try {
            iArr[JsonToken.STRING.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            f17099a[JsonToken.NUMBER.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        try {
            f17099a[JsonToken.BEGIN_OBJECT.ordinal()] = 3;
        } catch (NoSuchFieldError unused3) {
        }
        try {
            f17099a[JsonToken.END_ARRAY.ordinal()] = 4;
        } catch (NoSuchFieldError unused4) {
        }
        try {
            f17099a[JsonToken.NAME.ordinal()] = 5;
        } catch (NoSuchFieldError unused5) {
        }
        try {
            f17099a[JsonToken.BOOLEAN.ordinal()] = 6;
        } catch (NoSuchFieldError unused6) {
        }
        try {
            f17099a[JsonToken.NULL.ordinal()] = 7;
        } catch (NoSuchFieldError unused7) {
        }
        try {
            f17099a[JsonToken.BEGIN_ARRAY.ordinal()] = 8;
        } catch (NoSuchFieldError unused8) {
        }
        try {
            f17099a[JsonToken.END_OBJECT.ordinal()] = 9;
        } catch (NoSuchFieldError unused9) {
        }
    }
}
