package mc;

import androidx.appcompat.widget.b3;
import com.honeyspace.sdk.database.field.DisplayType;

/* JADX INFO: loaded from: classes2.dex */
public abstract /* synthetic */ class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f17734a;

    static {
        int[] iArr = new int[DisplayType.values().length];
        try {
            iArr[DisplayType.MAIN.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[DisplayType.COVER.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        f17734a = iArr;
        int[] iArr2 = new int[b3.i(3).length];
        try {
            iArr2[0] = 1;
        } catch (NoSuchFieldError unused3) {
        }
        try {
            iArr2[1] = 2;
        } catch (NoSuchFieldError unused4) {
        }
        try {
            iArr2[2] = 3;
        } catch (NoSuchFieldError unused5) {
        }
    }
}
