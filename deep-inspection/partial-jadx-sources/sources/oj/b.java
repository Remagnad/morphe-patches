package oj;

import android.app.Dialog;
import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.util.DisplayMetrics;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.Switch;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.samsung.app.honeyspace.edge.appsedge.common.ui.TabStrip;
import com.sec.android.app.launcher.R;
import java.util.WeakHashMap;
import y0.g0;
import y0.y0;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends Dialog {

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final /* synthetic */ int f19416t = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f19417e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final GlobalSettingsDataSource f19418h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public LinearLayout f19419i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public LinearLayout f19420j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public LinearLayout f19421k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public LinearLayout f19422l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public RadioButton f19423m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public RadioButton f19424n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Switch f19425o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Switch f19426p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public TabStrip f19427q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public TabStrip f19428r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final e2.a f19429s;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(Context context, GlobalSettingsDataSource globalSettingsDataSource) {
        super(context);
        gi.k.m(context, "context");
        this.f19417e = context;
        this.f19418h = globalSettingsDataSource;
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setLayoutParams(new LinearLayout.LayoutParams(-1, -1));
        LayoutInflater.from(context).inflate(R.layout.apps_edge_settings_dialog, linearLayout);
        this.f19420j = (LinearLayout) linearLayout.findViewById(R.id.open_in_split_view_container);
        this.f19421k = (LinearLayout) linearLayout.findViewById(R.id.touch_and_hold_layout);
        this.f19422l = (LinearLayout) linearLayout.findViewById(R.id.tap_layout);
        this.f19423m = (RadioButton) linearLayout.findViewById(R.id.touch_and_hold);
        this.f19424n = (RadioButton) linearLayout.findViewById(R.id.tap);
        this.f19427q = (TabStrip) linearLayout.findViewById(R.id.split_view_divider);
        this.f19425o = (Switch) linearLayout.findViewById(R.id.apps_edge_setting_recent_option);
        this.f19428r = (TabStrip) linearLayout.findViewById(R.id.show_recent_divider);
        this.f19426p = (Switch) linearLayout.findViewById(R.id.apps_edge_setting_label_option);
        this.f19419i = linearLayout;
        b(getWindow());
        this.f19429s = new e2.a(28, this);
    }

    public final void a(Switch r10, boolean z2) {
        Context context = this.f19417e;
        String string = z2 ? context.getString(R.string.settings_switch_on) : context.getString(R.string.settings_switch_off);
        WeakHashMap weakHashMap = y0.f25901a;
        new g0(R.id.tag_state_description, 64, 30, 2).c(r10, string);
    }

    public final void b(Window window) {
        if (window == null) {
            return;
        }
        WindowManager.LayoutParams attributes = window.getAttributes();
        LinearLayout linearLayout = this.f19419i;
        if (linearLayout != null) {
            View viewFindViewById = linearLayout.findViewById(R.id.dialog_container);
            Resources resources = viewFindViewById.getResources();
            gi.k.l(resources, "container.resources");
            DisplayMetrics displayMetrics = new DisplayMetrics();
            Context context = this.f19417e;
            Object systemService = context.getSystemService("window");
            gi.k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
            ((WindowManager) systemService).getDefaultDisplay().getMetrics(displayMetrics);
            ViewGroup.LayoutParams layoutParams = viewFindViewById.getLayoutParams();
            boolean z2 = ki.c.f16551a;
            if (ki.b.c()) {
                attributes.gravity = 8388659;
                int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.settings_dialog_layout_width);
                int dimensionPixelSize2 = resources.getDimensionPixelSize(R.dimen.settings_dialog_layout_margin);
                int i6 = displayMetrics.widthPixels - dimensionPixelSize2;
                if (dimensionPixelSize <= i6) {
                    i6 = dimensionPixelSize;
                }
                layoutParams.width = i6;
                Resources resources2 = context.getResources();
                gi.k.l(resources2, "context.resources");
                Configuration configuration = resources2.getConfiguration();
                gi.k.l(configuration, "resources.configuration");
                if (!(configuration.getLayoutDirection() == 1)) {
                    dimensionPixelSize2 = (displayMetrics.widthPixels - dimensionPixelSize) - dimensionPixelSize2;
                }
                attributes.x = dimensionPixelSize2;
                attributes.y = resources.getDimensionPixelSize(R.dimen.settings_dialog_layout_margin);
            } else {
                layoutParams.width = (int) context.getResources().getFraction(R.fraction.settings_dialog_width, displayMetrics.widthPixels, 1);
            }
            viewFindViewById.setLayoutParams(layoutParams);
            window.setAttributes(attributes);
        }
    }
}
