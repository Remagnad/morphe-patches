package pa;

import android.content.Context;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f19917e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f19918f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f19919g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f19920h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f19921i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f19922j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f19923k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(int i6, Context context, int i10, int i11) {
        super(context, i10);
        if (i11 != 1) {
            k.m(context, "context");
            this.f19918f = j(R.fraction.search_bar_padding_start_end_ratio, i6);
            this.f19922j = j(R.fraction.clean_up_button_container_height_ratio, i10);
            this.f19923k = j(R.fraction.clean_up_button_top_padding_ratio, i10);
            return;
        }
        k.m(context, "context");
        super(context, i10);
        this.f19917e = j(R.fraction.search_bar_padding_top_ratio, i10);
        this.f19918f = (int) this.f19924a.getResources().getDimension(R.dimen.search_bar_padding_horizontal);
        this.f19919g = j(R.fraction.search_bar_icon_padding_top_ratio, i10);
        this.f19920h = j(R.fraction.search_bar_icon_padding_end_ratio, i6);
        this.f19921i = j(R.fraction.search_bar_gap_between_more_and_search_buttons_ratio, i10);
        this.f19922j = j(R.fraction.clean_up_button_container_height_ratio, i10);
        this.f19923k = j(R.fraction.clean_up_button_top_padding_ratio, i10);
    }

    @Override // pa.c
    public final int a() {
        return this.f19922j;
    }

    @Override // pa.c
    public final int b() {
        return this.f19923k;
    }

    @Override // pa.c
    public final int e() {
        return this.f19921i;
    }

    @Override // pa.c
    public final int f() {
        return this.f19920h;
    }

    @Override // pa.c
    public final int g() {
        return this.f19919g;
    }

    @Override // pa.c
    public final int h() {
        return this.f19918f;
    }

    @Override // pa.c
    public final int i() {
        return this.f19917e;
    }
}
