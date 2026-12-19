package ci;

import android.R;
import android.app.Dialog;
import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.provider.Settings;
import android.util.DisplayMetrics;
import android.view.Display;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.view.animation.Animation;
import android.view.animation.AnimationSet;
import android.view.animation.AnimationUtils;
import android.view.animation.TranslateAnimation;
import android.widget.FrameLayout;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.reflection.WindowManagerLayoutParamReflection;
import gi.k;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends Dialog implements LogTag {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final /* synthetic */ int f4608l = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f4609e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Drawable f4610h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f4611i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f4612j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final j f4613k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(int i6, Context context, Drawable drawable) {
        super(context, R.style.Theme.Translucent.NoTitleBar.Fullscreen);
        k.m(drawable, ParserConstants.ATTR_ICON);
        this.f4609e = context;
        this.f4610h = drawable;
        this.f4611i = i6;
        this.f4612j = "AppsEdge.AddPairItemDialog";
        this.f4613k = k.G(new gf.a(11, this));
    }

    public final View a() {
        Object value = this.f4613k.getValue();
        k.l(value, "<get-view>(...)");
        return (View) value;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f4612j;
    }

    @Override // android.app.Dialog
    public final void onCreate(Bundle bundle) {
        int identifier;
        setContentView(com.sec.android.app.launcher.R.layout.add_pair_item_layout);
        Window window = getWindow();
        int i6 = 0;
        if (window != null) {
            window.setType(new WindowManagerLayoutParamReflection().getTypeEdgeOverlay());
            window.setLayout(-1, -1);
            window.addFlags(536);
            window.getAttributes().windowAnimations = 0;
            window.getAttributes().setTitle("AddPairItemDialog");
            window.getDecorView().setSystemUiVisibility(1024);
            window.getDecorView().setOnApplyWindowInsetsListener(new a(i6));
        }
        a().measure(0, 0);
        int measuredHeight = a().getMeasuredHeight() / 2;
        Context context = this.f4609e;
        float f10 = Settings.System.getFloat(context.getContentResolver(), "edge_handler_position_percent", context.getResources().getFraction(com.sec.android.app.launcher.R.fraction.setting_handle_default_position_percent, 100, 1));
        ViewGroup.LayoutParams layoutParams = findViewById(com.sec.android.app.launcher.R.id.root_view).getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
        layoutParams2.width = (int) (a().getMeasuredWidth() * 1.05f);
        ViewGroup.LayoutParams layoutParams3 = a().getLayoutParams();
        k.k(layoutParams3, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams4 = (FrameLayout.LayoutParams) layoutParams3;
        layoutParams4.width = -2;
        Object systemService = context.getSystemService("window");
        k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        Display defaultDisplay = ((WindowManager) systemService).getDefaultDisplay();
        k.l(defaultDisplay, "wm.defaultDisplay");
        DisplayMetrics displayMetrics = new DisplayMetrics();
        defaultDisplay.getRealMetrics(displayMetrics);
        int i10 = displayMetrics.heightPixels;
        Resources resources = context.getResources();
        k.l(resources, "context.getResources()");
        int identifier2 = resources.getIdentifier("config_showNavigationBar", "bool", "android");
        int dimensionPixelSize = (identifier2 <= 0 || !resources.getBoolean(identifier2) || (identifier = resources.getIdentifier("navigation_bar_height", "dimen", "android")) <= 0) ? 0 : resources.getDimensionPixelSize(identifier);
        if (dimensionPixelSize <= 0) {
            dimensionPixelSize = context.getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.setting_handle_bottom_margin);
        }
        int iK = ((zl.b.K(context) + context.getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_action_bar_height_with_padding)) + ((int) (((((i10 - dimensionPixelSize) - (zl.b.K(context) + context.getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_action_bar_height_with_padding))) - context.getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.settings_handle_bottom_margin)) * f10) / 100.0f))) - measuredHeight;
        boolean z2 = ki.c.f16551a;
        layoutParams4.topMargin = iK - (ki.b.c() ? 0 : zl.b.K(context));
        Resources resources2 = context.getResources();
        k.l(resources2, "context.resources");
        Configuration configuration = resources2.getConfiguration();
        k.l(configuration, "resources.configuration");
        i6 = configuration.getLayoutDirection() == 1 ? 1 : 0;
        int i11 = this.f4611i;
        if (!(i11 == 1 && i6 == 0) && (i6 == 0 || i11 == 1)) {
            layoutParams2.gravity = 8388611;
            layoutParams4.gravity = 8388613;
        } else {
            layoutParams2.gravity = 8388613;
            layoutParams4.gravity = 8388611;
        }
        a().setLayoutParams(layoutParams4);
        super.onCreate(bundle);
    }

    @Override // android.app.Dialog
    public final void show() {
        super.show();
        int measuredWidth = (int) (a().getMeasuredWidth() * 1.05f * (this.f4611i != 1 ? -1 : 1));
        AnimationSet animationSet = new AnimationSet(false);
        TranslateAnimation translateAnimation = new TranslateAnimation(0.0f, measuredWidth, 0.0f, 0.0f);
        translateAnimation.setDuration(500L);
        translateAnimation.setStartOffset(600L);
        translateAnimation.setAnimationListener(new p3.g(this, 3));
        Animation animationLoadAnimation = AnimationUtils.loadAnimation(getContext(), com.sec.android.app.launcher.R.anim.add_to_app_pair);
        animationSet.addAnimation(translateAnimation);
        animationSet.addAnimation(animationLoadAnimation);
        a().startAnimation(animationSet);
    }
}
