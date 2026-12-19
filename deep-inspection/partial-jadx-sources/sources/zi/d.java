package zi;

import android.content.Context;
import android.view.View;
import android.widget.FrameLayout;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.sec.android.app.launcher.R;
import gi.k;
import gi.n;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends a {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Context f26405m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final boolean f26406n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public um.a f26407o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final j f26408p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final j f26409q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final FrameLayout f26410r;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(Context context, boolean z2) {
        super(context, R.style.FolderPopupDialog, z2);
        k.m(context, "context");
        this.f26405m = context;
        this.f26406n = z2;
        this.f26408p = k.G(new c(this, 0));
        this.f26409q = k.G(new c(this, 1));
        FrameLayout frameLayout = new FrameLayout(context);
        frameLayout.setBackgroundColor(frameLayout.getContext().getResources().getColor(android.R.color.transparent, null));
        this.f26410r = frameLayout;
    }

    @Override // zi.a
    public final void a(View view) {
        Integer num;
        b();
        FrameLayout frameLayout = this.f26410r;
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(this.f26397k, this.f26398l);
        layoutParams.gravity = 51;
        boolean z2 = this.f26406n;
        j jVar = this.f26409q;
        layoutParams.leftMargin = (z2 && (num = (Integer) ((GlobalSettingsDataSource) this.f26408p.getValue()).get(ki.a.f16540a).getValue()) != null && num.intValue() == 0) ? n.f12250a.x : (((WindowBounds) jVar.getValue()).getWidth() - layoutParams.width) - n.f12250a.x;
        layoutParams.topMargin = (((WindowBounds) jVar.getValue()).getHeight() - layoutParams.height) - n.f12250a.y;
        frameLayout.addView(view, layoutParams);
        frameLayout.setOnTouchListener(this.f26396j);
        setContentView(frameLayout);
    }

    @Override // android.app.Dialog
    public final void onStart() {
        super.onStart();
        um.a aVar = this.f26407o;
        if (aVar != null) {
            aVar.mo181invoke();
        }
    }
}
