package p9;

import android.content.Context;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class a extends c {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f19905b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(int i6, Context context, int i10, int i11) {
        super(context);
        if (i11 != 1) {
            k.m(context, "context");
            this.f19905b = c(R.dimen.search_bar_padding_horizontal);
        } else {
            k.m(context, "context");
            super(context);
            this.f19905b = context.getResources().getConfiguration().orientation == 2 ? Integer.max((i6 - c(R.dimen.search_bar_width_tablet_landscape)) / 2, 0) : b(i6);
        }
    }

    @Override // p9.c
    public final int a() {
        return this.f19905b;
    }
}
