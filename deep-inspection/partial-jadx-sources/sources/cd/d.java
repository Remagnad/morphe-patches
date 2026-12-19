package cd;

import android.content.Context;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f4522e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f4523f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f4524g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f4525h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f4526i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f4527j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f4528k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f4529l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f4530m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f4531n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(Context context, int i6, int i10, boolean z2, int i11) {
        super(context, z2);
        this.f4522e = i11;
        if (i11 != 1) {
            k.m(context, "context");
            int iB = b(R.fraction.stacked_widget_edit_horizontal_padding, i6);
            this.f4523f = iB;
            this.f4524g = b(R.fraction.stacked_widget_edit_content_top, i10);
            this.f4525h = b(R.fraction.stacked_widget_edit_content_height, i10);
            this.f4526i = i6 - (iB * 2);
            this.f4527j = b(R.fraction.stacked_widget_edit_option_top, i10);
            b(R.fraction.stacked_widget_edit_option_height, i10);
            this.f4528k = b(R.fraction.stacked_widget_edit_indicator_top, i10);
            this.f4529l = a(R.dimen.stacked_widget_edit_child_spacing);
            this.f4530m = a(R.dimen.stacked_widget_indicator_size);
            this.f4531n = a(R.dimen.stacked_widget_indicator_bottom);
            return;
        }
        k.m(context, "context");
        super(context, z2);
        int iB2 = b(R.fraction.stacked_widget_edit_horizontal_padding_tablet, i6);
        this.f4523f = iB2;
        this.f4524g = b(R.fraction.stacked_widget_edit_content_top, i10);
        this.f4525h = b(R.fraction.stacked_widget_edit_content_height, i10);
        this.f4526i = i6 - (iB2 * 2);
        this.f4527j = b(R.fraction.stacked_widget_edit_option_top, i10);
        b(R.fraction.stacked_widget_edit_option_height, i10);
        this.f4528k = b(R.fraction.stacked_widget_edit_indicator_top, i10);
        this.f4529l = a(R.dimen.stacked_widget_edit_child_spacing);
        this.f4530m = a(R.dimen.stacked_widget_indicator_size);
        this.f4531n = a(R.dimen.stacked_widget_indicator_bottom);
    }
}
