package j8;

import com.honeyspace.common.di.HoneySpaceType;
import com.honeyspace.sdk.database.field.ItemType;

/* JADX INFO: loaded from: classes.dex */
public abstract /* synthetic */ class b0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f14895a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final /* synthetic */ int[] f14896b;

    static {
        int[] iArr = new int[HoneySpaceType.values().length];
        try {
            iArr[HoneySpaceType.ONE_UI_HOME_SPACE.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr[HoneySpaceType.HOME_ONLY_SPACE.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        try {
            iArr[HoneySpaceType.EASY_SPACE.ordinal()] = 3;
        } catch (NoSuchFieldError unused3) {
        }
        f14895a = iArr;
        int[] iArr2 = new int[ItemType.values().length];
        try {
            iArr2[ItemType.APP.ordinal()] = 1;
        } catch (NoSuchFieldError unused4) {
        }
        try {
            iArr2[ItemType.SHORTCUT.ordinal()] = 2;
        } catch (NoSuchFieldError unused5) {
        }
        try {
            iArr2[ItemType.DEEP_SHORTCUT.ordinal()] = 3;
        } catch (NoSuchFieldError unused6) {
        }
        try {
            iArr2[ItemType.PAIR_APPS.ordinal()] = 4;
        } catch (NoSuchFieldError unused7) {
        }
        try {
            iArr2[ItemType.WIDGET.ordinal()] = 5;
        } catch (NoSuchFieldError unused8) {
        }
        try {
            iArr2[ItemType.STACKED_WIDGET.ordinal()] = 6;
        } catch (NoSuchFieldError unused9) {
        }
        try {
            iArr2[ItemType.FOLDER.ordinal()] = 7;
        } catch (NoSuchFieldError unused10) {
        }
        f14896b = iArr2;
    }
}
