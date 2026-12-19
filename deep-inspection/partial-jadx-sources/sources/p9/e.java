package p9;

import android.content.Context;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public class e extends c {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f19912b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(Context context, int i6, int i10) {
        super(context);
        k.m(context, "context");
        this.f19912b = context.getResources().getConfiguration().orientation == 2 ? b(i6) : c(R.dimen.search_bar_padding_horizontal);
    }

    @Override // p9.c
    public int a() {
        return this.f19912b;
    }
}
