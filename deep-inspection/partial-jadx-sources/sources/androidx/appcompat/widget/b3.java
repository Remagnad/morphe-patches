package androidx.appcompat.widget;

import android.net.Uri;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public abstract /* synthetic */ class b3 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int[] f980a = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28};

    public static /* synthetic */ int a(int i6) {
        if (i6 == 1) {
            return R.color.sesl_search_view_background_hint_text_color_light;
        }
        if (i6 == 2) {
            return R.color.sesl_search_view_hint_text_color;
        }
        if (i6 == 3) {
            return R.color.sesl_search_view_background_hint_text_color_dark;
        }
        if (i6 == 4) {
            return R.color.sesl_search_view_hint_text_color_dark;
        }
        throw null;
    }

    public static /* synthetic */ int b(int i6) {
        if (i6 == 1) {
            return R.color.sesl_search_view_background_icon_color_light;
        }
        if (i6 == 2) {
            return R.color.sesl_search_view_icon_color;
        }
        if (i6 == 3) {
            return R.color.sesl_search_view_background_icon_color_dark;
        }
        if (i6 == 4) {
            return R.color.sesl_search_view_icon_color_dark;
        }
        throw null;
    }

    public static /* synthetic */ int c(int i6) {
        if (i6 == 1) {
            return R.color.sesl_search_view_background_text_color_light;
        }
        if (i6 == 2) {
            return R.color.sesl_search_view_text_color;
        }
        if (i6 == 3) {
            return R.color.sesl_search_view_background_text_color_dark;
        }
        if (i6 == 4) {
            return R.color.sesl_search_view_text_color_dark;
        }
        throw null;
    }

    public static String d(String str, int i6, String str2) {
        return str + i6 + str2;
    }

    public static String e(String str, Uri uri) {
        return str + uri;
    }

    public static StringBuilder f(String str, int i6, String str2) {
        StringBuilder sb2 = new StringBuilder(str);
        sb2.append(i6);
        sb2.append(str2);
        return sb2;
    }

    public static /* synthetic */ int g(int i6) {
        if (i6 != 0) {
            return i6 - 1;
        }
        throw null;
    }

    public static /* synthetic */ String h(int i6) {
        if (i6 == 1) {
            return "LIGHT_WITH_BACKGROUND";
        }
        if (i6 == 2) {
            return "LIGHT_WITHOUT_BACKGROUND";
        }
        if (i6 == 3) {
            return "DARK_WITH_BACKGROUND";
        }
        return i6 == 4 ? "DARK_WITHOUT_BACKGROUND" : "null";
    }

    public static /* synthetic */ int[] i(int i6) {
        int[] iArr = new int[i6];
        System.arraycopy(f980a, 0, iArr, 0, i6);
        return iArr;
    }
}
