package y0;

import android.content.ClipData;
import android.content.res.Resources;
import android.graphics.Rect;
import android.net.Uri;
import android.os.Bundle;
import android.os.Parcelable;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25838a = 2;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f25839b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f25840c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f25841d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f25842e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Parcelable f25843f;

    public d(Resources resources, int i6, int i10) {
        Object nVar;
        Rect rect;
        this.f25840c = i6;
        this.f25839b = resources;
        this.f25841d = i10;
        Rect rect2 = null;
        if (i6 == 2) {
            nVar = new androidx.picker.widget.n(2);
        } else if (i6 == 3) {
            nVar = new t9.c(i10);
        } else {
            nVar = i6 == 4 ? new androidx.picker.widget.n(1) : null;
        }
        this.f25842e = nVar;
        if (i6 == 1) {
            rect2 = resources.getConfiguration().orientation == 2 ? new Rect(resources.getDimensionPixelSize(R.dimen.result_view_apps_no_padding), resources.getDimensionPixelSize(R.dimen.result_view_apps_vertical_padding), resources.getDimensionPixelSize(R.dimen.result_view_apps_no_padding), resources.getDimensionPixelSize(R.dimen.result_view_apps_vertical_padding)) : new Rect(resources.getDimensionPixelSize(R.dimen.result_view_apps_no_padding), resources.getDimensionPixelSize(R.dimen.result_view_apps_vertical_padding), resources.getDimensionPixelSize(R.dimen.result_view_apps_no_padding), resources.getDimensionPixelSize(R.dimen.result_view_apps_vertical_padding));
        } else {
            if (i6 == 3) {
                int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.result_view_grid_gallery_horizontal_padding);
                rect = new Rect(dimensionPixelSize, 0, dimensionPixelSize, resources.getDimensionPixelSize(R.dimen.result_view_grid_gallery_bottom_spacing));
            } else {
                rect = i6 == 4 ? new Rect(resources.getDimensionPixelSize(R.dimen.hot_word_grid_view_card_padding_start), 0, resources.getDimensionPixelSize(R.dimen.hot_word_grid_view_card_padding_end), 0) : rect;
            }
            rect2 = rect;
        }
        this.f25843f = rect2;
    }

    public final androidx.recyclerview.widget.u1 a() {
        return (androidx.recyclerview.widget.u1) this.f25842e;
    }

    public final Rect b() {
        return (Rect) this.f25843f;
    }

    public final String toString() {
        String strValueOf;
        String str;
        switch (this.f25838a) {
            case 1:
                StringBuilder sb2 = new StringBuilder("ContentInfoCompat{clip=");
                sb2.append(((ClipData) this.f25839b).getDescription());
                sb2.append(", source=");
                int i6 = this.f25840c;
                if (i6 == 0) {
                    strValueOf = "SOURCE_APP";
                } else if (i6 == 1) {
                    strValueOf = "SOURCE_CLIPBOARD";
                } else if (i6 == 2) {
                    strValueOf = "SOURCE_INPUT_METHOD";
                } else if (i6 == 3) {
                    strValueOf = "SOURCE_DRAG_AND_DROP";
                } else if (i6 != 4) {
                    strValueOf = i6 != 5 ? String.valueOf(i6) : "SOURCE_PROCESS_TEXT";
                } else {
                    strValueOf = "SOURCE_AUTOFILL";
                }
                sb2.append(strValueOf);
                sb2.append(", flags=");
                int i10 = this.f25841d;
                sb2.append((i10 & 1) != 0 ? "FLAG_CONVERT_TO_PLAIN_TEXT" : String.valueOf(i10));
                if (((Uri) this.f25842e) == null) {
                    str = "";
                } else {
                    str = ", hasLinkUri(" + ((Uri) this.f25842e).toString().length() + ")";
                }
                sb2.append(str);
                return com.honeyspace.ui.common.parser.a.m(sb2, ((Bundle) this.f25843f) != null ? ", hasExtras" : "", "}");
            default:
                return super.toString();
        }
    }
}
