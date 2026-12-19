package ff;

import android.content.Context;
import android.graphics.Insets;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.util.TaskbarUtil;
import gi.k;
import javax.inject.Inject;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f11215a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f11216b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final TaskbarUtil f11217c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final j f11218d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Insets f11219e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f11220f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f11221g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f11222h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final a f11223i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f11224j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final j f11225k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final j f11226l;

    @Inject
    public d(Context context, boolean z2, TaskbarUtil taskbarUtil) {
        k.m(context, "context");
        k.m(taskbarUtil, "taskbarUtil");
        this.f11215a = context;
        this.f11216b = z2;
        this.f11217c = taskbarUtil;
        this.f11218d = k.G(new c(this, 1));
        this.f11219e = a().getInsets();
        int i6 = a().getBaseScreenSize().y;
        this.f11220f = i6;
        int i10 = a().getBaseScreenSize().x;
        this.f11221g = i10;
        this.f11222h = a().isLandscape();
        int i11 = 0;
        boolean z3 = context.getResources().getConfiguration().semDisplayDeviceType == 0;
        ModelFeature.Companion companion = ModelFeature.Companion;
        int i12 = 2;
        this.f11223i = companion.isTabletModel() ? new a(i10, context, i6, 2) : (companion.isFoldModel() && z3) ? new a(i10, context, i6, 0) : new a(i10, context, i6, 1);
        this.f11224j = Integer.max(a().getInsetsIgnoreCutout().left, a().getInsetsIgnoreCutout().right);
        this.f11225k = k.G(new c(this, i12));
        this.f11226l = k.G(new c(this, i11));
    }

    public final WindowBounds a() {
        return (WindowBounds) this.f11218d.getValue();
    }
}
