package zi;

import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.FrameLayout;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.sec.android.app.launcher.R;
import gi.k;
import gi.m;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends a {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final /* synthetic */ int f26399p = 0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final GlobalSettingsDataSource f26400m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final m f26401n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final FrameLayout f26402o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(Context context, boolean z2, GlobalSettingsDataSource globalSettingsDataSource, m mVar) {
        super(context, R.style.FolderDialog, z2);
        k.m(context, "context");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        k.m(mVar, "client");
        this.f26400m = globalSettingsDataSource;
        this.f26401n = mVar;
        this.f26402o = new FrameLayout(context);
    }

    @Override // zi.a
    public final void a(View view) {
        View decorView;
        char c3;
        setContentView(view);
        Window window = getWindow();
        if (window == null || (decorView = window.getDecorView()) == null) {
            return;
        }
        Integer num = (Integer) this.f26400m.get(GlobalSettingKeys.INSTANCE.getREDUCE_TRANSPARENCY_ENABLED()).getValue();
        boolean z2 = num != null && num.intValue() == 1;
        if (ki.d.f16558g) {
            c3 = 1;
        } else {
            c3 = ki.d.f16559h ? (char) 2 : (char) 3;
        }
        if ((c3 == 3 || z2) ? false : true) {
            FrameLayout frameLayout = this.f26402o;
            hi.a.e1(frameLayout);
            frameLayout.setZ(-1.0f);
            ViewExtensionKt.addView(decorView, frameLayout, new ViewGroup.LayoutParams(-1, -1));
            return;
        }
        FrameLayout frameLayout2 = new FrameLayout(decorView.getContext());
        frameLayout2.setBackgroundColor(frameLayout2.getContext().getColor(z2 ? R.color.edge_folder_dim_color_reduce_transparency : R.color.edge_folder_dim_color_no_blur));
        frameLayout2.setZ(-1.0f);
        ViewExtensionKt.addView(decorView, frameLayout2, new ViewGroup.LayoutParams(-1, -1));
    }

    @Override // android.app.Dialog, android.content.DialogInterface
    public final void dismiss() {
        View decorView;
        super.dismiss();
        Window window = getWindow();
        if (window != null && (decorView = window.getDecorView()) != null) {
            ViewExtensionKt.removeView(decorView, this.f26402o);
            hi.a.z0(decorView);
        }
        new Handler(Looper.getMainLooper()).postDelayed(new com.honeyspace.ui.common.widget.a(21, this), 300L);
    }

    @Override // zi.a, android.app.Dialog
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
    }

    @Override // android.app.Dialog
    public final void show() {
        super.show();
        m mVar = this.f26401n;
        mVar.getClass();
        LogTagBuildersKt.info(mVar, "hidePanelView");
        mVar.a("hidePanelView");
    }
}
