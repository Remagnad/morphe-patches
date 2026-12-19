package af;

import android.content.Context;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f409a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f410b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f411c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f412d;

    public b(Context context, int i6, int i10, boolean z2) {
        k.m(context, "context");
        this.f409a = context;
        this.f410b = z2 ? a(R.fraction.task_switcher_container_width_tablet_landscape, i6) : a(R.fraction.task_switcher_container_width_tablet_portrait, i6);
        a(R.fraction.task_switcher_container_height_tablet, i10);
        this.f411c = a(R.fraction.task_thumbnail_width_tablet, i6);
        this.f412d = a(R.fraction.task_thumbnail_height_tablet, i10);
    }

    public final int a(int i6, int i10) {
        return (int) this.f409a.getResources().getFraction(i6, i10, 1);
    }
}
