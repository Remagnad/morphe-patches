package oc;

import android.R;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Rect;
import android.view.SemBlurInfo;
import android.view.WindowManager;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.BackgroundUtils;

/* JADX INFO: loaded from: classes2.dex */
public final class g implements f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f18882a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final BackgroundUtils f18883b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final lc.a f18884c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f18885d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f18886e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final mm.j f18887f;

    public g(Context context, BackgroundUtils backgroundUtils, lc.a aVar, int i6, boolean z2) {
        gi.k.m(context, "context");
        gi.k.m(backgroundUtils, "backgroundUtils");
        this.f18882a = context;
        this.f18883b = backgroundUtils;
        this.f18884c = aVar;
        this.f18885d = i6;
        this.f18886e = z2;
        this.f18887f = gi.k.G(new hc.c(8, this));
    }

    @Override // oc.f
    public final void a() {
        if (this.f18886e) {
            return;
        }
        int i6 = this.f18885d;
        BackgroundUtils backgroundUtils = this.f18883b;
        Object systemService = this.f18882a.getSystemService("window");
        gi.k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        int displayId = ((WindowManager) systemService).getDefaultDisplay().getDisplayId();
        Rect rect = new Rect();
        mm.j jVar = this.f18887f;
        Bitmap bitmapTakeScreenshot = backgroundUtils.takeScreenshot(displayId, i6, true, rect, ((WindowBounds) jVar.getValue()).getWidth(), ((WindowBounds) jVar.getValue()).getHeight(), false, 0, true);
        if (bitmapTakeScreenshot != null) {
            SemBlurInfo.Builder builder = new SemBlurInfo.Builder(1);
            builder.setBitmap(bitmapTakeScreenshot);
            this.f18884c.f16826e.semSetBlurInfo(builder.build());
        }
    }

    @Override // oc.f
    public final void b() {
        boolean z2 = this.f18886e;
        lc.a aVar = this.f18884c;
        if (z2) {
            aVar.f16828i.setVisibility(8);
            return;
        }
        aVar.f16826e.semSetBlurInfo(null);
        aVar.f16826e.setVisibility(8);
        aVar.f16828i.setVisibility(8);
    }

    @Override // oc.f
    public final void c() {
        boolean z2 = this.f18886e;
        lc.a aVar = this.f18884c;
        if (z2) {
            aVar.f16828i.setVisibility(0);
            return;
        }
        aVar.f16826e.setBackgroundColor(this.f18882a.getColor(R.color.transparent));
        aVar.f16826e.setVisibility(0);
        aVar.f16828i.setVisibility(0);
    }
}
