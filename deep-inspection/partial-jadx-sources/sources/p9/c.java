package p9;

import android.content.Context;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public abstract class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f19907a;

    public c(Context context) {
        k.m(context, "context");
        this.f19907a = context;
    }

    public abstract int a();

    public final int b(int i6) {
        return (int) this.f19907a.getResources().getFraction(R.fraction.search_bar_padding_start_end_ratio, i6, 1);
    }

    public final int c(int i6) {
        return (int) this.f19907a.getResources().getDimension(i6);
    }
}
