package el;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Rect;
import android.provider.Settings;
import android.util.DisplayMetrics;
import android.util.Log;
import android.util.SparseIntArray;
import android.view.DisplayCutout;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.view.inputmethod.InputMethodManager;
import android.widget.FrameLayout;
import android.widget.RelativeLayout;
import com.honeyspace.gesture.datasource.DisplaySource;
import com.samsung.app.honeyspace.edge.ui.panelcontainer.CocktailBarPanelContainer;
import com.samsung.app.honeyspace.edge.ui.view.CocktailBarIndicatorView;
import com.samsung.app.honeyspace.edge.ui.view.CocktailSettingView;
import com.sec.android.app.launcher.R;
import hk.f;
import hk.j;
import hk.p;
import hk.x;
import hk.y;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends FrameLayout {

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final boolean f9867y = hi.a.P0();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public CocktailBarPanelContainer f9868e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public View f9869h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public View f9870i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public View f9871j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public CocktailSettingView f9872k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public CocktailBarIndicatorView f9873l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ViewGroup f9874m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public View f9875n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public View f9876o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f9877p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public a f9878q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f9879r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f9880s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public DisplayMetrics f9881t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f9882u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public float f9883v;
    public int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final Rect f9884x;

    public b(Context context, int i6) {
        super(context);
        this.f9879r = 2;
        this.f9880s = 0;
        this.w = 0;
        Rect rect = new Rect();
        this.f9884x = rect;
        removeAllViews();
        View viewInflate = LayoutInflater.from(f.b().a()).inflate(R.layout.cocktail_trigger_container, this);
        this.f9874m = (ViewGroup) viewInflate.findViewById(R.id.trigger_scale_root);
        this.f9868e = (CocktailBarPanelContainer) viewInflate.findViewById(R.id.panel_container);
        this.f9869h = viewInflate.findViewById(R.id.panel_description_container);
        this.f9871j = viewInflate.findViewById(R.id.trigger_layout_container);
        this.f9870i = viewInflate.findViewById(R.id.trigger_layout);
        this.f9872k = (CocktailSettingView) viewInflate.findViewById(R.id.global_edge_setting_layout);
        this.f9873l = (CocktailBarIndicatorView) viewInflate.findViewById(R.id.edge_panel_index_view);
        this.f9875n = viewInflate.findViewById(R.id.blur_screenshot);
        this.f9876o = viewInflate.findViewById(R.id.out_touch_region_view);
        hi.a.X0(1, this.f9870i);
        d();
        this.f9871j.setDefaultFocusHighlightEnabled(false);
        setClickable(false);
        setSoundEffectsEnabled(false);
        Rect rect2 = p.f13903a;
        if (!rect.equals(rect2)) {
            rect.set(rect2);
        }
        setContainerGravityState(i6);
        c(i6);
        this.f9877p = i6;
        if (xj.a.f25724j) {
            f(context.getResources().getConfiguration().orientation, false);
        } else {
            g();
        }
    }

    public static int a(Context context) {
        return (context.getResources().getDimensionPixelSize(R.dimen.panel_index_view_margin_top) + context.getResources().getDimensionPixelSize(R.dimen.panel_index_view_height)) - (j.f(context) / 2);
    }

    private int getContainerHeight() {
        Context contextA = f.b().a();
        return (int) (((this.f9880s == 1 ? j.b(contextA) : j.e(contextA)) + a(contextA)) * this.f9883v);
    }

    private int getMaxTopInset() {
        return Math.max(this.f9884x.top, y.f(getContext()));
    }

    private int getPanelStartY() {
        return getMaxTopInset() + getScaledViewTranslationY() + ((int) ((j.f(getContext()) / 2.0f) * this.f9883v));
    }

    private int getProperPanelHeight() {
        Context contextA = f.b().a();
        int iA = a(contextA);
        int iB = this.f9880s == 1 ? j.b(contextA) : j.e(contextA);
        float f10 = this.f9883v;
        float f11 = (iB + iA) * f10;
        int i6 = this.f9882u;
        if (f11 <= i6) {
            return iB;
        }
        int i10 = (int) ((i6 - ((int) (iA * f10))) / f10);
        int iF = i10 - j.f(contextA);
        Settings.Global.putInt(contextA.getContentResolver(), "edge_panel_height", iF);
        Settings.Global.putInt(contextA.getContentResolver(), "edge_panel_scaled_height", (int) (iF * this.f9883v));
        return i10;
    }

    private int getScaledViewTranslationY() {
        int containerHeight = getContainerHeight();
        int i6 = this.f9882u;
        if (containerHeight >= i6) {
            return 0;
        }
        return (i6 - containerHeight) / 2;
    }

    private int getSideNavigationBarHeight() {
        int iC = hi.a.C(getContext(), WindowInsets.Type.navigationBars(), 3);
        return iC == 0 ? hi.a.C(getContext(), WindowInsets.Type.navigationBars(), 1) : iC;
    }

    private void setLandscapeContainerHeight(int i6) {
        Context contextA = f.b().a();
        ((FrameLayout.LayoutParams) this.f9874m.getLayoutParams()).height = j.f(contextA) + (j.l() ? contextA.getResources().getDimensionPixelSize(R.dimen.trigger_layout_height_land_top_main) : contextA.getResources().getDimensionPixelSize(R.dimen.trigger_layout_height_land));
        e(i6, j.c(contextA), 0);
    }

    private void setLandscapePanelProfile(int i6) {
        Context contextA = f.b().a();
        x.a().f13923d = (int) ((j.c(contextA) - j.f(getContext())) * this.f9883v);
        x.a().f13922c = (int) ((i6 - j.f(getContext())) * this.f9883v);
        x.a().f13920a = b(contextA);
        x.a().f13921b = getPanelStartY();
    }

    private void setPortraitContainerHeight(int i6) {
        Context contextA = f.b().a();
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) this.f9874m.getLayoutParams();
        layoutParams.height = j.a(contextA);
        this.f9874m.setLayoutParams(layoutParams);
        e(i6, j.c(contextA), 0);
    }

    private void setPortraitPanelProfile(int i6) {
        Context contextA = f.b().a();
        x.a().f13923d = (int) ((j.c(contextA) - j.f(getContext())) * this.f9883v);
        x.a().f13922c = (int) ((i6 - j.f(getContext())) * this.f9883v);
        x.a().f13920a = b(contextA);
        x.a().f13921b = getPanelStartY();
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void addChildrenForAccessibility(ArrayList arrayList) {
        arrayList.add(this.f9871j);
        arrayList.add(this.f9868e);
        arrayList.add(this.f9869h);
        arrayList.add(this.f9872k);
        arrayList.add(this.f9873l);
    }

    public final int b(Context context) {
        if (this.f9877p != 1) {
            return (int) (((j.f(getContext()) / 2.0f) + j.g(getContext())) * this.f9883v);
        }
        return this.f9881t.widthPixels - ((int) (((j.g(getContext()) + j.c(context)) - (j.f(getContext()) / 2.0f)) * this.f9883v));
    }

    public final void c(int i6) {
        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) this.f9870i.getLayoutParams();
        if (i6 == 0) {
            this.f9870i.setRotation(180.0f);
            layoutParams.removeRule(11);
            layoutParams.addRule(9);
        } else {
            this.f9870i.setRotation(0.0f);
            layoutParams.removeRule(9);
            layoutParams.addRule(11);
        }
        this.f9870i.setLayoutParams(layoutParams);
    }

    public final void d() {
        this.f9872k.setContentDescription(getResources().getString(R.string.edge_setting_icon_tool_tip) + " " + getResources().getString(R.string.tts_button));
        this.f9871j.setContentDescription(getResources().getString(R.string.edge_panels_tool_tip));
        this.f9870i.setContentDescription(getResources().getString(R.string.edge_panels_tool_tip));
    }

    public final void e(int i6, int i10, int i11) {
        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) this.f9869h.getLayoutParams();
        layoutParams.setMargins(0, i11, 0, 0);
        layoutParams.height = i6;
        this.f9869h.setLayoutParams(layoutParams);
        RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) this.f9868e.getLayoutParams();
        layoutParams2.setMargins(0, i11, 0, 0);
        layoutParams2.height = i6;
        this.f9868e.setLayoutParams(layoutParams2);
        RelativeLayout.LayoutParams layoutParams3 = (RelativeLayout.LayoutParams) this.f9873l.getLayoutParams();
        layoutParams3.topMargin = getContext().getResources().getDimensionPixelSize(R.dimen.panel_index_view_margin_top) - (j.f(getContext()) / 2);
        layoutParams3.width = i10;
        this.f9873l.setLayoutParams(layoutParams3);
    }

    public final void f(int i6, boolean z2) {
        if (this.f9880s != i6 || z2) {
            this.f9880s = i6;
            int iMax = Math.max(y.e(getContext()), y.g(getContext()));
            int i10 = this.w;
            if (i10 != 0) {
                iMax = i10;
            }
            this.w = iMax;
            DisplayMetrics displayMetricsJ = hi.a.J(getContext());
            this.f9881t = displayMetricsJ;
            this.f9882u = ((displayMetricsJ.heightPixels - this.w) - getMaxTopInset()) - this.f9884x.bottom;
            this.f9883v = f.b().f13878c;
            this.f9874m.setTranslationX(0.0f);
            this.f9874m.setTranslationY(0.0f);
            this.f9874m.setPivotX(0.0f);
            this.f9874m.setPivotY(0.0f);
            this.f9874m.setScaleX(1.0f);
            this.f9874m.setScaleY(1.0f);
            FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) this.f9875n.getLayoutParams();
            layoutParams.height = this.f9881t.heightPixels;
            this.f9875n.setLayoutParams(layoutParams);
            FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) this.f9874m.getLayoutParams();
            layoutParams2.topMargin = 0;
            this.f9874m.setLayoutParams(layoutParams2);
            if (this.f9880s == 1) {
                int properPanelHeight = getProperPanelHeight();
                setPortraitContainerHeight(properPanelHeight);
                h();
                this.f9874m.setTranslationY(getMaxTopInset() + getScaledViewTranslationY());
                setPortraitPanelProfile(properPanelHeight);
                return;
            }
            if (y.j(getContext())) {
                return;
            }
            int properPanelHeight2 = getProperPanelHeight();
            setLandscapeContainerHeight(properPanelHeight2);
            h();
            this.f9874m.setTranslationY(getMaxTopInset() + getScaledViewTranslationY());
            setLandscapePanelProfile(properPanelHeight2);
        }
    }

    public final void g() {
        int i6;
        int i10;
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) this.f9874m.getLayoutParams();
        layoutParams.height = -1;
        this.f9874m.setLayoutParams(layoutParams);
        DisplayMetrics displayMetricsJ = hi.a.J(getContext());
        this.f9881t = displayMetricsJ;
        int i11 = displayMetricsJ.widthPixels;
        int i12 = displayMetricsJ.heightPixels;
        boolean z2 = i11 > i12;
        int i13 = z2 ? i11 : i12;
        if (z2) {
            i11 = i12;
        }
        if (z2) {
            Rect rect = p.f13903a;
            i6 = rect.left;
            if (i6 == 0) {
                i6 = rect.right;
            }
        } else {
            i6 = p.f13903a.top;
        }
        int iMax = Math.max(y.f(getContext()), i6);
        int iB = j.b(getContext());
        int iF = j.f(getContext());
        int iA = a(getContext());
        int iE = y.e(getContext());
        int i14 = (((i13 - iB) - iA) - iMax) - iE;
        int i15 = (i14 + iA) / 2;
        if (i15 < iA) {
            i15 = (i15 * 2) - iA;
        }
        boolean z3 = i14 < 0;
        if (z3) {
            iB = (iMax > iE ? i13 - (iMax * 2) : (i13 - iMax) - iE) - iA;
        }
        if (z3) {
            i10 = p.f13903a.top == 0 ? iMax : 0;
            Settings.Global.putInt(getContext().getContentResolver(), "edge_panel_height", iB - iF);
        } else {
            i10 = i15;
        }
        e(iB, j.c(getContext()), i10);
        int dimensionPixelSize = getResources().getDimensionPixelSize(R.dimen.default_wide_edge_width);
        int i16 = iB - iF;
        int i17 = z3 ? (iF / 2) + iMax : i15 + iMax + (iF / 2);
        x.a().f13920a = this.f9877p == 1 ? i11 - ((j.g(getContext()) + j.c(getContext())) - (iF / 2)) : j.g(getContext()) + (iF / 2);
        x.a().f13921b = i17;
        x.a().f13923d = dimensionPixelSize;
        x.a().f13922c = i16;
        if (f9867y) {
            StringBuilder sbS = android.support.v4.media.e.s("dh : ", i13, ", dw : ", i11, ", co : ");
            i4.e.u(sbS, iMax, ", ss : ", iF, ", rh : ");
            i4.e.u(sbS, i14, ", pt : ", i15, ", ih : ");
            i4.e.u(sbS, iA, ", nh ", iE, ", cut : ");
            sbS.append(z3);
            sbS.append(", ah : ");
            sbS.append(iB);
            Log.i("Edge.CocktailBarTriggerContainerView", sbS.toString());
        }
    }

    public CocktailBarPanelContainer getPanelContainerView() {
        return this.f9868e;
    }

    public final void h() {
        boolean z2;
        int i6 = this.f9877p;
        boolean z3 = true;
        if (i6 == 1) {
            Context context = getContext();
            SparseIntArray sparseIntArray = y.f13924a;
            if (!xj.a.f25735u) {
                try {
                    z2 = context.getApplicationContext().getResources().getBoolean(Resources.getSystem().getIdentifier(DisplaySource.CONFIG_NAVBAR_CAN_MOVE, "bool", "android"));
                } catch (Resources.NotFoundException unused) {
                    z2 = true;
                }
                if (z2) {
                    z3 = false;
                }
            }
            if (z3) {
                this.f9874m.setPivotX(this.f9881t.widthPixels);
            } else {
                this.f9874m.setPivotX(this.f9881t.widthPixels - getSideNavigationBarHeight());
            }
        } else if (i6 == 0) {
            this.f9874m.setPivotX(0.0f);
        }
        this.f9874m.setPivotY(0.0f);
        this.f9874m.setScaleX(this.f9883v);
        this.f9874m.setScaleY(this.f9883v);
    }

    public final void i() {
        this.f9878q.k0();
        ViewGroup.LayoutParams layoutParams = this.f9868e.getLayoutParams();
        layoutParams.width = j.g(getContext()) + j.c(f.b().a());
        this.f9868e.setLayoutParams(layoutParams);
    }

    @Override // android.view.View
    public final WindowInsets onApplyWindowInsets(WindowInsets windowInsets) {
        DisplayCutout displayCutout = windowInsets.getDisplayCutout();
        if (displayCutout != null) {
            if (xj.a.f25724j) {
                Rect rect = this.f9884x;
                if ((rect.left == displayCutout.getSafeInsetLeft() && rect.top == displayCutout.getSafeInsetTop() && rect.right == displayCutout.getSafeInsetRight() && rect.bottom == displayCutout.getSafeInsetBottom()) ? false : true) {
                    rect.left = displayCutout.getSafeInsetLeft();
                    rect.top = displayCutout.getSafeInsetTop();
                    rect.right = displayCutout.getSafeInsetRight();
                    rect.bottom = displayCutout.getSafeInsetBottom();
                    f(this.f9880s, true);
                    p.a(getContext());
                    i();
                }
            } else {
                this.f9874m.setPadding(0, displayCutout.getSafeInsetTop(), 0, 0);
            }
        }
        if (xj.a.f25724j && windowInsets.getSystemWindowInsetBottom() != 0 && this.w != windowInsets.getSystemWindowInsetBottom()) {
            this.w = windowInsets.getSystemWindowInsetBottom();
            f(this.f9880s, true);
        }
        ((ViewGroup.MarginLayoutParams) this.f9874m.getLayoutParams()).bottomMargin = windowInsets.getSystemWindowInsetBottom();
        return windowInsets.replaceSystemWindowInsets(0, 0, 0, 0);
    }

    @Override // android.view.View
    public final void onWindowFocusChanged(boolean z2) {
        super.onWindowFocusChanged(z2);
        if (z2 && this.f9879r == 1) {
            hi.a.E0((InputMethodManager) getContext().getSystemService("input_method"));
        }
    }

    public void setContainerGravityState(int i6) {
        int i10;
        int i11;
        if (this.f9878q != null) {
            StringBuilder sb2 = new StringBuilder("setContainerGravityState: ");
            switch (this.f9878q.f9865l) {
                case 0:
                    i10 = 0;
                    break;
                default:
                    i10 = 1;
                    break;
            }
            sb2.append(i10);
            sb2.append(" --> ");
            sb2.append(i6);
            Log.i("Edge.CocktailBarTriggerContainerView", sb2.toString());
            a aVar = this.f9878q;
            int i12 = aVar.f9865l;
            switch (i12) {
                case 0:
                    i11 = 0;
                    break;
                default:
                    i11 = 1;
                    break;
            }
            if (i11 != i6) {
                b bVar = aVar.f9866m;
                switch (i12) {
                    case 0:
                        ((RelativeLayout.LayoutParams) bVar.f9868e.getLayoutParams()).removeRule(9);
                        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) bVar.f9872k.getLayoutParams();
                        layoutParams.removeRule(9);
                        layoutParams.leftMargin = 0;
                        bVar.f9872k.setLayoutParams(layoutParams);
                        RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) bVar.f9873l.getLayoutParams();
                        layoutParams2.removeRule(9);
                        bVar.f9873l.setLayoutParams(layoutParams2);
                        FrameLayout.LayoutParams layoutParams3 = (FrameLayout.LayoutParams) bVar.f9876o.getLayoutParams();
                        layoutParams3.leftMargin = 0;
                        bVar.f9876o.setLayoutParams(layoutParams3);
                        break;
                    default:
                        ((RelativeLayout.LayoutParams) bVar.f9868e.getLayoutParams()).removeRule(11);
                        RelativeLayout.LayoutParams layoutParams4 = (RelativeLayout.LayoutParams) bVar.f9872k.getLayoutParams();
                        layoutParams4.removeRule(11);
                        layoutParams4.rightMargin = 0;
                        bVar.f9872k.setLayoutParams(layoutParams4);
                        RelativeLayout.LayoutParams layoutParams5 = (RelativeLayout.LayoutParams) bVar.f9873l.getLayoutParams();
                        layoutParams5.removeRule(11);
                        bVar.f9873l.setLayoutParams(layoutParams5);
                        FrameLayout.LayoutParams layoutParams6 = (FrameLayout.LayoutParams) bVar.f9876o.getLayoutParams();
                        layoutParams6.rightMargin = 0;
                        bVar.f9876o.setLayoutParams(layoutParams6);
                        break;
                }
            } else {
                return;
            }
        }
        if (i6 == 0) {
            this.f9878q = new a(this);
            this.f9877p = 0;
        } else {
            this.f9878q = new a(this, (Object) null);
            this.f9877p = 1;
        }
        this.f9878q.k0();
        if (xj.a.f25724j) {
            f(getResources().getConfiguration().orientation, true);
        } else {
            g();
        }
    }

    public void setUiState(int i6) {
        this.f9879r = i6;
    }
}
