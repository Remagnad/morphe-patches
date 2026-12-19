package pa;

import android.content.Context;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f19924a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f19925b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f19926c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f19927d;

    public c(Context context, int i6) {
        k.m(context, "context");
        this.f19924a = context;
        this.f19925b = j(R.fraction.drag_guide_view_top_panel_height_ratio, i6);
        this.f19926c = j(R.fraction.drag_guide_view_top_panel_text_top_margin_ratio, i6);
        this.f19927d = j(R.fraction.drag_guide_view_bottom_panel_height_ratio, i6);
    }

    public abstract int a();

    public abstract int b();

    public int c() {
        return this.f19925b;
    }

    public int d() {
        return this.f19926c;
    }

    public abstract int e();

    public abstract int f();

    public abstract int g();

    public abstract int h();

    public abstract int i();

    public final int j(int i6, int i10) {
        return (int) this.f19924a.getResources().getFraction(i6, i10, 1);
    }
}
