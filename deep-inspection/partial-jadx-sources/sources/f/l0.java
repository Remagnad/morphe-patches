package f;

import android.R;
import android.app.Activity;
import android.app.Dialog;
import android.app.UiModeManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.location.LocationManager;
import android.media.AudioManager;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.AndroidRuntimeException;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import android.view.KeyCharacterMap;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ListAdapter;
import android.widget.PopupWindow;
import android.widget.TextView;
import android.window.OnBackInvokedCallback;
import android.window.OnBackInvokedDispatcher;
import androidx.appcompat.view.menu.ExpandedMenuView;
import androidx.appcompat.widget.ActionBarContextView;
import androidx.appcompat.widget.ActionBarOverlayLayout;
import androidx.appcompat.widget.ActionMenuView;
import androidx.appcompat.widget.AppCompatButton;
import androidx.appcompat.widget.AppCompatCheckBox;
import androidx.appcompat.widget.AppCompatImageButton;
import androidx.appcompat.widget.AppCompatImageView;
import androidx.appcompat.widget.AppCompatRadioButton;
import androidx.appcompat.widget.AppCompatSpinner;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.appcompat.widget.ContentFrameLayout;
import androidx.appcompat.widget.Toolbar;
import androidx.appcompat.widget.ViewStubCompat;
import androidx.appcompat.widget.e1;
import androidx.appcompat.widget.s4;
import androidx.appcompat.widget.w4;
import androidx.appcompat.widget.y4;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwner;
import com.android.systemui.plugins.subscreen.PluginSubScreen;
import com.honeyspace.transition.data.AppTransitionParams;
import java.lang.ref.WeakReference;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.WeakHashMap;
import y0.j1;
import y0.y1;

/* JADX INFO: loaded from: classes.dex */
public final class l0 extends w implements k.j, LayoutInflater.Factory2 {

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public static final androidx.collection.k f10026o0 = new androidx.collection.k();

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public static final int[] f10027p0 = {R.attr.windowBackground};

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public static final boolean f10028q0 = !"robolectric".equals(Build.FINGERPRINT);

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public static final boolean f10029r0 = true;
    public j.c A;
    public ActionBarContextView B;
    public PopupWindow C;
    public x D;
    public boolean F;
    public ViewGroup G;
    public TextView H;
    public View I;
    public boolean J;
    public boolean K;
    public boolean L;
    public boolean M;
    public boolean N;
    public boolean O;
    public boolean P;
    public boolean Q;
    public k0[] R;
    public k0 S;
    public boolean T;
    public boolean U;
    public boolean V;
    public boolean W;
    public Configuration X;
    public final int Y;
    public int Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public int f10030a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public boolean f10031b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public g0 f10032c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public g0 f10033d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public boolean f10034e0;
    public int f0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public boolean f10036h0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public Rect f10037i0;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public Rect f10038j0;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public p0 f10039k0;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public OnBackInvokedDispatcher f10040l0;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public OnBackInvokedCallback f10041m0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final Object f10043p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final Context f10044q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public Window f10045r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public f0 f10046s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final s f10047t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public b f10048u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public j.k f10049v;
    public CharSequence w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public e1 f10050x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public y f10051y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public z f10052z;
    public j1 E = null;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public final x f10035g0 = new x(this, 0);

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public boolean f10042n0 = false;

    public l0(Context context, Window window, s sVar, Object obj) {
        androidx.appcompat.app.a aVar = null;
        this.Y = -100;
        this.f10044q = context;
        this.f10047t = sVar;
        this.f10043p = obj;
        if (obj instanceof Dialog) {
            while (context != null) {
                if (!(context instanceof androidx.appcompat.app.a)) {
                    if (!(context instanceof ContextWrapper)) {
                        break;
                    } else {
                        context = ((ContextWrapper) context).getBaseContext();
                    }
                } else {
                    aVar = (androidx.appcompat.app.a) context;
                    break;
                }
            }
            if (aVar != null) {
                this.Y = ((l0) aVar.getDelegate()).Y;
            }
        }
        if (this.Y == -100) {
            androidx.collection.k kVar = f10026o0;
            Integer num = (Integer) kVar.get(this.f10043p.getClass().getName());
            if (num != null) {
                this.Y = num.intValue();
                kVar.remove(this.f10043p.getClass().getName());
            }
        }
        if (window != null) {
            s(window);
        }
        androidx.appcompat.widget.v.c();
    }

    public static Configuration w(Context context, int i6, Configuration configuration, boolean z2) {
        int i10;
        if (i6 == 1) {
            i10 = 16;
        } else if (i6 != 2) {
            i10 = z2 ? 0 : context.getApplicationContext().getResources().getConfiguration().uiMode & 48;
        } else {
            i10 = 32;
        }
        Configuration configuration2 = new Configuration();
        configuration2.fontScale = 0.0f;
        if (configuration != null) {
            configuration2.setTo(configuration);
        }
        configuration2.uiMode = i10 | (configuration2.uiMode & (-49));
        return configuration2;
    }

    public final void A() {
        if (this.f10045r == null) {
            Object obj = this.f10043p;
            if (obj instanceof Activity) {
                s(((Activity) obj).getWindow());
            }
        }
        if (this.f10045r == null) {
            throw new IllegalStateException("We have not been given a Window");
        }
    }

    public final i0 B(Context context) {
        if (this.f10032c0 == null) {
            if (fe.g.f11183k == null) {
                Context applicationContext = context.getApplicationContext();
                fe.g.f11183k = new fe.g(applicationContext, (LocationManager) applicationContext.getSystemService("location"));
            }
            this.f10032c0 = new g0(this, fe.g.f11183k);
        }
        return this.f10032c0;
    }

    public final k0 C(int i6) {
        k0[] k0VarArr = this.R;
        if (k0VarArr == null || k0VarArr.length <= i6) {
            k0[] k0VarArr2 = new k0[i6 + 1];
            if (k0VarArr != null) {
                System.arraycopy(k0VarArr, 0, k0VarArr2, 0, k0VarArr.length);
            }
            this.R = k0VarArr2;
            k0VarArr = k0VarArr2;
        }
        k0 k0Var = k0VarArr[i6];
        if (k0Var != null) {
            return k0Var;
        }
        k0 k0Var2 = new k0(i6);
        k0VarArr[i6] = k0Var2;
        return k0Var2;
    }

    public final Window.Callback D() {
        return this.f10045r.getCallback();
    }

    public final void E() {
        z();
        if (this.L && this.f10048u == null) {
            Object obj = this.f10043p;
            if (obj instanceof Activity) {
                this.f10048u = new c1((Activity) obj, this.M);
            } else if (obj instanceof Dialog) {
                this.f10048u = new c1((Dialog) obj);
            }
            b bVar = this.f10048u;
            if (bVar != null) {
                bVar.m(this.f10036h0);
            }
        }
    }

    public final int F(Context context, int i6) {
        if (i6 == -100) {
            return -1;
        }
        if (i6 != -1) {
            if (i6 == 0) {
                if (((UiModeManager) context.getApplicationContext().getSystemService("uimode")).getNightMode() == 0) {
                    return -1;
                }
                return B(context).f();
            }
            if (i6 != 1 && i6 != 2) {
                if (i6 != 3) {
                    throw new IllegalStateException("Unknown value set for night mode. Please use one of the MODE_NIGHT values from AppCompatDelegate.");
                }
                if (this.f10033d0 == null) {
                    this.f10033d0 = new g0(this, context);
                }
                return this.f10033d0.f();
            }
        }
        return i6;
    }

    public final boolean G() {
        boolean z2 = this.T;
        this.T = false;
        k0 k0VarC = C(0);
        if (k0VarC.f10020m) {
            if (!z2) {
                v(k0VarC, true);
            }
            return true;
        }
        j.c cVar = this.A;
        if (cVar != null) {
            cVar.a();
            return true;
        }
        E();
        b bVar = this.f10048u;
        return bVar != null && bVar.b();
    }

    /* JADX WARN: Code duplicated, block: B:100:0x018a  */
    /* JADX WARN: Code duplicated, block: B:103:0x01a0  */
    /* JADX WARN: Code duplicated, block: B:106:0x01b6  */
    /* JADX WARN: Code duplicated, block: B:110:0x01de  */
    /* JADX WARN: Code duplicated, block: B:114:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:83:0x015d  */
    /* JADX WARN: Code duplicated, block: B:86:0x0162  */
    /* JADX WARN: Code duplicated, block: B:89:0x0167  */
    /* JADX WARN: Code duplicated, block: B:91:0x016d  */
    /* JADX WARN: Code duplicated, block: B:95:0x017e  */
    /* JADX WARN: Code duplicated, block: B:98:0x0182  */
    public final void H(k0 k0Var, KeyEvent keyEvent) {
        boolean z2;
        boolean z3;
        ViewGroup.LayoutParams layoutParams;
        ViewParent parent;
        k.h hVar;
        int i6;
        ViewGroup.LayoutParams layoutParams2;
        if (k0Var.f10020m || this.W) {
            return;
        }
        Context context = this.f10044q;
        int i10 = k0Var.f10008a;
        if (i10 == 0) {
            if ((context.getResources().getConfiguration().screenLayout & 15) == 4) {
                return;
            }
        }
        Window.Callback callbackD = D();
        if (callbackD != null && !callbackD.onMenuOpened(i10, k0Var.f10015h)) {
            v(k0Var, true);
            return;
        }
        WindowManager windowManager = (WindowManager) context.getSystemService("window");
        if (windowManager != null && J(k0Var, keyEvent)) {
            j0 j0Var = k0Var.f10012e;
            if (j0Var != null && !k0Var.f10021n) {
                View view = k0Var.f10014g;
                if (view != null && (layoutParams2 = view.getLayoutParams()) != null && layoutParams2.width == -1) {
                    i6 = -1;
                }
                k0Var.f10019l = false;
                WindowManager.LayoutParams layoutParams3 = new WindowManager.LayoutParams(i6, -2, 0, 0, PluginSubScreen.BIOMETRIC_TYPE_FINGERPRINT, 8519680, -3);
                layoutParams3.gravity = k0Var.f10010c;
                layoutParams3.windowAnimations = k0Var.f10011d;
                windowManager.addView(k0Var.f10012e, layoutParams3);
                k0Var.f10020m = true;
                if (i10 == 0) {
                    L();
                }
            }
            if (j0Var == null) {
                E();
                b bVar = this.f10048u;
                Context contextE = bVar != null ? bVar.e() : null;
                if (contextE != null) {
                    context = contextE;
                }
                TypedValue typedValue = new TypedValue();
                Resources.Theme themeNewTheme = context.getResources().newTheme();
                themeNewTheme.setTo(context.getTheme());
                themeNewTheme.resolveAttribute(com.sec.android.app.launcher.R.attr.actionBarPopupTheme, typedValue, true);
                int i11 = typedValue.resourceId;
                if (i11 != 0) {
                    themeNewTheme.applyStyle(i11, true);
                }
                themeNewTheme.resolveAttribute(com.sec.android.app.launcher.R.attr.panelMenuListTheme, typedValue, true);
                int i12 = typedValue.resourceId;
                if (i12 != 0) {
                    themeNewTheme.applyStyle(i12, true);
                } else {
                    themeNewTheme.applyStyle(2132018056, true);
                }
                j.f fVar = new j.f(context, 0);
                fVar.getTheme().setTo(themeNewTheme);
                k0Var.f10017j = fVar;
                TypedArray typedArrayObtainStyledAttributes = fVar.obtainStyledAttributes(d.a.f8214j);
                k0Var.f10009b = typedArrayObtainStyledAttributes.getResourceId(102, 0);
                k0Var.f10011d = typedArrayObtainStyledAttributes.getResourceId(8, 0);
                typedArrayObtainStyledAttributes.recycle();
                k0Var.f10012e = new j0(this, k0Var.f10017j);
                k0Var.f10010c = 81;
            } else if (k0Var.f10021n && j0Var.getChildCount() > 0) {
                k0Var.f10012e.removeAllViews();
            }
            View view2 = k0Var.f10014g;
            if (view2 == null) {
                if (k0Var.f10015h != null) {
                    if (this.f10052z == null) {
                        this.f10052z = new z(this);
                    }
                    z zVar = this.f10052z;
                    if (k0Var.f10016i == null) {
                        k.h hVar2 = new k.h(k0Var.f10017j);
                        k0Var.f10016i = hVar2;
                        hVar2.f15909k = zVar;
                        k.l lVar = k0Var.f10015h;
                        lVar.b(hVar2, lVar.f15920a);
                    }
                    k.h hVar3 = k0Var.f10016i;
                    j0 j0Var2 = k0Var.f10012e;
                    if (hVar3.f15908j == null) {
                        hVar3.f15908j = (ExpandedMenuView) hVar3.f15906h.inflate(com.sec.android.app.launcher.R.layout.abc_expanded_menu_layout, (ViewGroup) j0Var2, false);
                        if (hVar3.f15910l == null) {
                            hVar3.f15910l = new k.g(hVar3);
                        }
                        hVar3.f15908j.setAdapter((ListAdapter) hVar3.f15910l);
                        hVar3.f15908j.setOnItemClickListener(hVar3);
                    }
                    ExpandedMenuView expandedMenuView = hVar3.f15908j;
                    k0Var.f10013f = expandedMenuView;
                    if (expandedMenuView != null) {
                    }
                    if (z2) {
                        if (k0Var.f10013f != null) {
                            if (k0Var.f10014g == null) {
                                hVar = k0Var.f10016i;
                                if (hVar.f15910l == null) {
                                    hVar.f15910l = new k.g(hVar);
                                }
                                if (hVar.f15910l.getCount() <= 0) {
                                    z3 = false;
                                }
                            }
                            z3 = true;
                        } else {
                            z3 = false;
                        }
                        if (z3) {
                            layoutParams = k0Var.f10013f.getLayoutParams();
                            if (layoutParams == null) {
                                layoutParams = new ViewGroup.LayoutParams(-2, -2);
                            }
                            k0Var.f10012e.setBackgroundResource(k0Var.f10009b);
                            parent = k0Var.f10013f.getParent();
                            if (parent instanceof ViewGroup) {
                                ((ViewGroup) parent).removeView(k0Var.f10013f);
                            }
                            k0Var.f10012e.addView(k0Var.f10013f, layoutParams);
                            if (!k0Var.f10013f.hasFocus()) {
                                k0Var.f10013f.requestFocus();
                            }
                        }
                    }
                    k0Var.f10021n = true;
                    return;
                }
                z2 = false;
                if (z2) {
                    if (k0Var.f10013f != null) {
                        if (k0Var.f10014g == null) {
                            hVar = k0Var.f10016i;
                            if (hVar.f15910l == null) {
                                hVar.f15910l = new k.g(hVar);
                            }
                            if (hVar.f15910l.getCount() <= 0) {
                                z3 = false;
                            }
                        }
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                    if (z3) {
                        layoutParams = k0Var.f10013f.getLayoutParams();
                        if (layoutParams == null) {
                            layoutParams = new ViewGroup.LayoutParams(-2, -2);
                        }
                        k0Var.f10012e.setBackgroundResource(k0Var.f10009b);
                        parent = k0Var.f10013f.getParent();
                        if (parent instanceof ViewGroup) {
                            ((ViewGroup) parent).removeView(k0Var.f10013f);
                        }
                        k0Var.f10012e.addView(k0Var.f10013f, layoutParams);
                        if (!k0Var.f10013f.hasFocus()) {
                            k0Var.f10013f.requestFocus();
                        }
                    }
                }
                k0Var.f10021n = true;
                return;
            }
            k0Var.f10013f = view2;
            z2 = true;
            if (z2) {
                if (k0Var.f10013f != null) {
                    if (k0Var.f10014g == null) {
                        hVar = k0Var.f10016i;
                        if (hVar.f15910l == null) {
                            hVar.f15910l = new k.g(hVar);
                        }
                        if (hVar.f15910l.getCount() <= 0) {
                            z3 = false;
                        }
                    }
                    z3 = true;
                } else {
                    z3 = false;
                }
                if (z3) {
                    layoutParams = k0Var.f10013f.getLayoutParams();
                    if (layoutParams == null) {
                        layoutParams = new ViewGroup.LayoutParams(-2, -2);
                    }
                    k0Var.f10012e.setBackgroundResource(k0Var.f10009b);
                    parent = k0Var.f10013f.getParent();
                    if (parent instanceof ViewGroup) {
                        ((ViewGroup) parent).removeView(k0Var.f10013f);
                    }
                    k0Var.f10012e.addView(k0Var.f10013f, layoutParams);
                    if (!k0Var.f10013f.hasFocus()) {
                        k0Var.f10013f.requestFocus();
                    }
                }
            }
            k0Var.f10021n = true;
            return;
            i6 = -2;
            k0Var.f10019l = false;
            WindowManager.LayoutParams layoutParams4 = new WindowManager.LayoutParams(i6, -2, 0, 0, PluginSubScreen.BIOMETRIC_TYPE_FINGERPRINT, 8519680, -3);
            layoutParams4.gravity = k0Var.f10010c;
            layoutParams4.windowAnimations = k0Var.f10011d;
            windowManager.addView(k0Var.f10012e, layoutParams4);
            k0Var.f10020m = true;
            if (i10 == 0) {
                L();
            }
        }
    }

    public final boolean I(k0 k0Var, int i6, KeyEvent keyEvent) {
        k.l lVar;
        if (keyEvent.isSystem()) {
            return false;
        }
        if ((k0Var.f10018k || J(k0Var, keyEvent)) && (lVar = k0Var.f10015h) != null) {
            return lVar.performShortcut(i6, keyEvent, 1);
        }
        return false;
    }

    public final boolean J(k0 k0Var, KeyEvent keyEvent) {
        e1 e1Var;
        e1 e1Var2;
        Resources.Theme themeNewTheme;
        e1 e1Var3;
        e1 e1Var4;
        if (this.W) {
            return false;
        }
        if (k0Var.f10018k) {
            return true;
        }
        k0 k0Var2 = this.S;
        if (k0Var2 != null && k0Var2 != k0Var) {
            v(k0Var2, false);
        }
        Window.Callback callbackD = D();
        int i6 = k0Var.f10008a;
        if (callbackD != null) {
            k0Var.f10014g = callbackD.onCreatePanelView(i6);
        }
        boolean z2 = i6 == 0 || i6 == 108;
        if (z2 && (e1Var4 = this.f10050x) != null) {
            ActionBarOverlayLayout actionBarOverlayLayout = (ActionBarOverlayLayout) e1Var4;
            actionBarOverlayLayout.k();
            ((s4) actionBarOverlayLayout.f759k).f1302l = true;
        }
        if (k0Var.f10014g == null && (!z2 || !(this.f10048u instanceof x0))) {
            k.l lVar = k0Var.f10015h;
            if (lVar == null || k0Var.f10022o) {
                if (lVar == null) {
                    Context context = this.f10044q;
                    if ((i6 == 0 || i6 == 108) && this.f10050x != null) {
                        TypedValue typedValue = new TypedValue();
                        Resources.Theme theme = context.getTheme();
                        theme.resolveAttribute(com.sec.android.app.launcher.R.attr.actionBarTheme, typedValue, true);
                        if (typedValue.resourceId != 0) {
                            themeNewTheme = context.getResources().newTheme();
                            themeNewTheme.setTo(theme);
                            themeNewTheme.applyStyle(typedValue.resourceId, true);
                            themeNewTheme.resolveAttribute(com.sec.android.app.launcher.R.attr.actionBarWidgetTheme, typedValue, true);
                        } else {
                            theme.resolveAttribute(com.sec.android.app.launcher.R.attr.actionBarWidgetTheme, typedValue, true);
                            themeNewTheme = null;
                        }
                        if (typedValue.resourceId != 0) {
                            if (themeNewTheme == null) {
                                themeNewTheme = context.getResources().newTheme();
                                themeNewTheme.setTo(theme);
                            }
                            themeNewTheme.applyStyle(typedValue.resourceId, true);
                        }
                        if (themeNewTheme != null) {
                            j.f fVar = new j.f(context, 0);
                            fVar.getTheme().setTo(themeNewTheme);
                            context = fVar;
                        }
                    }
                    k.l lVar2 = new k.l(context);
                    lVar2.f15924e = this;
                    k.l lVar3 = k0Var.f10015h;
                    if (lVar2 != lVar3) {
                        if (lVar3 != null) {
                            lVar3.r(k0Var.f10016i);
                        }
                        k0Var.f10015h = lVar2;
                        k.h hVar = k0Var.f10016i;
                        if (hVar != null) {
                            lVar2.b(hVar, lVar2.f15920a);
                        }
                    }
                    if (k0Var.f10015h == null) {
                        return false;
                    }
                }
                if (z2 && (e1Var2 = this.f10050x) != null) {
                    if (this.f10051y == null) {
                        this.f10051y = new y(this);
                    }
                    ((ActionBarOverlayLayout) e1Var2).l(k0Var.f10015h, this.f10051y);
                }
                k0Var.f10015h.w();
                if (!callbackD.onCreatePanelMenu(i6, k0Var.f10015h)) {
                    k.l lVar4 = k0Var.f10015h;
                    if (lVar4 != null) {
                        if (lVar4 != null) {
                            lVar4.r(k0Var.f10016i);
                        }
                        k0Var.f10015h = null;
                    }
                    if (z2 && (e1Var = this.f10050x) != null) {
                        ((ActionBarOverlayLayout) e1Var).l(null, this.f10051y);
                    }
                    return false;
                }
                k0Var.f10022o = false;
            }
            k0Var.f10015h.w();
            Bundle bundle = k0Var.f10023p;
            if (bundle != null) {
                k0Var.f10015h.s(bundle);
                k0Var.f10023p = null;
            }
            if (!callbackD.onPreparePanel(0, k0Var.f10014g, k0Var.f10015h)) {
                if (z2 && (e1Var3 = this.f10050x) != null) {
                    ((ActionBarOverlayLayout) e1Var3).l(null, this.f10051y);
                }
                k0Var.f10015h.v();
                return false;
            }
            k0Var.f10015h.setQwertyMode(KeyCharacterMap.load(keyEvent != null ? keyEvent.getDeviceId() : -1).getKeyboardType() != 1);
            k0Var.f10015h.v();
        }
        k0Var.f10018k = true;
        k0Var.f10019l = false;
        this.S = k0Var;
        return true;
    }

    public final void K() {
        if (this.F) {
            throw new AndroidRuntimeException("Window feature must be requested before adding content");
        }
    }

    public final void L() {
        OnBackInvokedCallback onBackInvokedCallback;
        boolean z2 = false;
        if (this.f10040l0 != null && (C(0).f10020m || this.A != null)) {
            z2 = true;
        }
        if (z2 && this.f10041m0 == null) {
            this.f10041m0 = e0.b(this.f10040l0, this);
        } else {
            if (z2 || (onBackInvokedCallback = this.f10041m0) == null) {
                return;
            }
            e0.c(this.f10040l0, onBackInvokedCallback);
        }
    }

    public final int M(y1 y1Var, Rect rect) {
        int iD;
        boolean z2;
        boolean z3;
        int iA;
        if (y1Var != null) {
            iD = y1Var.d();
        } else {
            iD = rect != null ? rect.top : 0;
        }
        ActionBarContextView actionBarContextView = this.B;
        if (actionBarContextView == null || !(actionBarContextView.getLayoutParams() instanceof ViewGroup.MarginLayoutParams)) {
            z2 = false;
        } else {
            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) this.B.getLayoutParams();
            boolean z9 = true;
            if (this.B.isShown()) {
                if (this.f10037i0 == null) {
                    this.f10037i0 = new Rect();
                    this.f10038j0 = new Rect();
                }
                Rect rect2 = this.f10037i0;
                Rect rect3 = this.f10038j0;
                if (y1Var == null) {
                    rect2.set(rect);
                } else {
                    rect2.set(y1Var.b(), y1Var.d(), y1Var.c(), y1Var.a());
                }
                ViewGroup viewGroup = this.G;
                Method method = y4.f1383a;
                if (method != null) {
                    try {
                        method.invoke(viewGroup, rect2, rect3);
                    } catch (Exception e3) {
                        Log.d("ViewUtils", "Could not invoke computeFitSystemWindows", e3);
                    }
                }
                int i6 = rect2.top;
                int i10 = rect2.left;
                int i11 = rect2.right;
                ViewGroup viewGroup2 = this.G;
                WeakHashMap weakHashMap = y0.y0.f25901a;
                y1 y1VarA = y0.r0.a(viewGroup2);
                int iB = y1VarA == null ? 0 : y1VarA.b();
                int iC = y1VarA == null ? 0 : y1VarA.c();
                if (marginLayoutParams.topMargin == i6 && marginLayoutParams.leftMargin == i10 && marginLayoutParams.rightMargin == i11) {
                    z3 = false;
                } else {
                    marginLayoutParams.topMargin = i6;
                    marginLayoutParams.leftMargin = i10;
                    marginLayoutParams.rightMargin = i11;
                    z3 = true;
                }
                Context context = this.f10044q;
                if (i6 <= 0 || this.I != null) {
                    View view = this.I;
                    if (view != null) {
                        ViewGroup.MarginLayoutParams marginLayoutParams2 = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
                        int i12 = marginLayoutParams2.height;
                        int i13 = marginLayoutParams.topMargin;
                        if (i12 != i13 || marginLayoutParams2.leftMargin != iB || marginLayoutParams2.rightMargin != iC) {
                            marginLayoutParams2.height = i13;
                            marginLayoutParams2.leftMargin = iB;
                            marginLayoutParams2.rightMargin = iC;
                            this.I.setLayoutParams(marginLayoutParams2);
                        }
                    }
                } else {
                    View view2 = new View(context);
                    this.I = view2;
                    view2.setVisibility(8);
                    FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, marginLayoutParams.topMargin, 51);
                    layoutParams.leftMargin = iB;
                    layoutParams.rightMargin = iC;
                    this.G.addView(this.I, -1, layoutParams);
                }
                View view3 = this.I;
                z2 = view3 != null;
                if (z2 && view3.getVisibility() != 0) {
                    View view4 = this.I;
                    if ((y0.k0.g(view4) & AppTransitionParams.TransitionParams.FLAG_CROP) != 0) {
                        Object obj = n0.g.f17990a;
                        iA = o0.c.a(context, com.sec.android.app.launcher.R.color.abc_decor_view_status_guard_light);
                    } else {
                        Object obj2 = n0.g.f17990a;
                        iA = o0.c.a(context, com.sec.android.app.launcher.R.color.abc_decor_view_status_guard);
                    }
                    view4.setBackgroundColor(iA);
                }
                if (!this.N && z2 && !this.f10042n0) {
                    iD = 0;
                }
                z();
                View viewFindViewById = this.f10045r.findViewById(R.id.content);
                if (viewFindViewById instanceof ContentFrameLayout) {
                    if (viewFindViewById.getPaddingTop() != 0) {
                        marginLayoutParams.topMargin = 0;
                    }
                    if (viewFindViewById.getPaddingRight() != 0) {
                        marginLayoutParams.rightMargin = 0;
                    }
                    if (viewFindViewById.getPaddingLeft() != 0) {
                        marginLayoutParams.leftMargin = 0;
                    }
                }
                z9 = z3;
            } else if (marginLayoutParams.topMargin != 0) {
                marginLayoutParams.topMargin = 0;
                z2 = false;
            } else {
                z9 = false;
                z2 = false;
            }
            if (z9) {
                this.B.setLayoutParams(marginLayoutParams);
                View view5 = this.I;
                if (view5 != null) {
                    ViewGroup.LayoutParams layoutParams2 = view5.getLayoutParams();
                    if (layoutParams2.height != iD) {
                        layoutParams2.height = iD;
                        this.I.setLayoutParams(layoutParams2);
                    }
                }
            }
        }
        View view6 = this.I;
        if (view6 != null) {
            view6.setVisibility(z2 ? 0 : 8);
        }
        return iD;
    }

    @Override // f.w
    public final void a(View view, ViewGroup.LayoutParams layoutParams) {
        z();
        ((ViewGroup) this.G.findViewById(R.id.content)).addView(view, layoutParams);
        this.f10046s.a(this.f10045r.getCallback());
    }

    @Override // f.w
    public final void c() {
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(this.f10044q);
        if (layoutInflaterFrom.getFactory() == null) {
            layoutInflaterFrom.setFactory2(this);
        } else {
            if (layoutInflaterFrom.getFactory2() instanceof l0) {
                return;
            }
            Log.i("AppCompatDelegate", "The Activity's LayoutInflater already has a Factory installed so we can not install AppCompat's");
        }
    }

    @Override // f.w
    public final void d() {
        if (this.f10048u != null) {
            E();
            if (this.f10048u.f()) {
                return;
            }
            this.f0 |= 1;
            if (this.f10034e0) {
                return;
            }
            View decorView = this.f10045r.getDecorView();
            WeakHashMap weakHashMap = y0.y0.f25901a;
            y0.k0.m(decorView, this.f10035g0);
            this.f10034e0 = true;
        }
    }

    @Override // f.w
    public final void f() {
        String strI;
        this.U = true;
        r(false, true);
        A();
        Object obj = this.f10043p;
        if (obj instanceof Activity) {
            try {
                Activity activity = (Activity) obj;
                try {
                    strI = xn.s.I(activity, activity.getComponentName());
                } catch (PackageManager.NameNotFoundException e3) {
                    throw new IllegalArgumentException(e3);
                }
            } catch (IllegalArgumentException unused) {
                strI = null;
            }
            if (strI != null) {
                b bVar = this.f10048u;
                if (bVar == null) {
                    this.f10036h0 = true;
                } else {
                    bVar.m(true);
                }
            }
            synchronized (w.f10117n) {
                w.j(this);
                w.f10116m.add(new WeakReference(this));
            }
        }
        this.X = new Configuration(this.f10044q.getResources().getConfiguration());
        this.V = true;
    }

    /* JADX WARN: Code duplicated, block: B:22:0x004d  */
    @Override // f.w
    public final void g() {
        if (this.f10043p instanceof Activity) {
            synchronized (w.f10117n) {
                w.j(this);
            }
        }
        if (this.f10034e0) {
            this.f10045r.getDecorView().removeCallbacks(this.f10035g0);
        }
        this.W = true;
        if (this.Y != -100) {
            Object obj = this.f10043p;
            if ((obj instanceof Activity) && ((Activity) obj).isChangingConfigurations()) {
                f10026o0.put(this.f10043p.getClass().getName(), Integer.valueOf(this.Y));
            } else {
                f10026o0.remove(this.f10043p.getClass().getName());
            }
        } else {
            f10026o0.remove(this.f10043p.getClass().getName());
        }
        b bVar = this.f10048u;
        if (bVar != null) {
            bVar.h();
        }
        g0 g0Var = this.f10032c0;
        if (g0Var != null) {
            g0Var.a();
        }
        g0 g0Var2 = this.f10033d0;
        if (g0Var2 != null) {
            g0Var2.a();
        }
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0029  */
    @Override // k.j
    public final boolean h(k.l lVar, MenuItem menuItem) {
        int length;
        int i6;
        k0 k0Var;
        Window.Callback callbackD = D();
        if (callbackD != null && !this.W) {
            k.l lVarK = lVar.k();
            k0[] k0VarArr = this.R;
            if (k0VarArr != null) {
                length = k0VarArr.length;
                i6 = 0;
            } else {
                length = 0;
                i6 = 0;
            }
            while (i6 < length) {
                k0Var = k0VarArr[i6];
                if (k0Var == null || k0Var.f10015h != lVarK) {
                    i6++;
                } else if (k0Var != null) {
                    return callbackD.onMenuItemSelected(k0Var.f10008a, menuItem);
                }
            }
            k0Var = null;
            if (k0Var != null) {
                return callbackD.onMenuItemSelected(k0Var.f10008a, menuItem);
            }
        }
        return false;
    }

    @Override // f.w
    public final void i() {
        E();
        b bVar = this.f10048u;
        if (bVar != null) {
            bVar.s(false);
        }
        k0[] k0VarArr = this.R;
        int length = k0VarArr != null ? k0VarArr.length : 0;
        for (int i6 = 0; i6 < length; i6++) {
            k0 k0Var = k0VarArr[i6];
            if (k0Var != null) {
                v(k0Var, true);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0067  */
    /* JADX WARN: Code restructure failed: missing block: B:16:0x003f, code lost:
    
        if (((androidx.appcompat.widget.s4) r6.f759k).b() != false) goto L17;
     */
    @Override // k.j
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void k(k.l lVar) {
        boolean z2;
        androidx.appcompat.widget.n nVar;
        androidx.appcompat.widget.n nVar2;
        ActionMenuView actionMenuView;
        e1 e1Var = this.f10050x;
        if (e1Var != null) {
            ActionBarOverlayLayout actionBarOverlayLayout = (ActionBarOverlayLayout) e1Var;
            actionBarOverlayLayout.k();
            Toolbar toolbar = ((s4) actionBarOverlayLayout.f759k).f1291a;
            if (toolbar.getVisibility() == 0 && (actionMenuView = toolbar.f919e) != null && actionMenuView.f776y) {
                if (ViewConfiguration.get(this.f10044q).hasPermanentMenuKey()) {
                    ActionBarOverlayLayout actionBarOverlayLayout2 = (ActionBarOverlayLayout) this.f10050x;
                    actionBarOverlayLayout2.k();
                }
                Window.Callback callbackD = D();
                ActionBarOverlayLayout actionBarOverlayLayout3 = (ActionBarOverlayLayout) this.f10050x;
                actionBarOverlayLayout3.k();
                ActionMenuView actionMenuView2 = ((s4) actionBarOverlayLayout3.f759k).f1291a.f919e;
                if (actionMenuView2 == null) {
                    z2 = false;
                } else {
                    androidx.appcompat.widget.n nVar3 = actionMenuView2.f777z;
                    if (nVar3 != null && nVar3.j()) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                }
                if (z2) {
                    ActionBarOverlayLayout actionBarOverlayLayout4 = (ActionBarOverlayLayout) this.f10050x;
                    actionBarOverlayLayout4.k();
                    ActionMenuView actionMenuView3 = ((s4) actionBarOverlayLayout4.f759k).f1291a.f919e;
                    if (actionMenuView3 != null && ((nVar2 = actionMenuView3.f777z) == null || !nVar2.h())) {
                    }
                    if (this.W) {
                        return;
                    }
                    callbackD.onPanelClosed(108, C(0).f10015h);
                    return;
                }
                if (callbackD == null || this.W) {
                    return;
                }
                if (this.f10034e0 && (1 & this.f0) != 0) {
                    View decorView = this.f10045r.getDecorView();
                    x xVar = this.f10035g0;
                    decorView.removeCallbacks(xVar);
                    xVar.run();
                }
                k0 k0VarC = C(0);
                k.l lVar2 = k0VarC.f10015h;
                if (lVar2 == null || k0VarC.f10022o || !callbackD.onPreparePanel(0, k0VarC.f10014g, lVar2)) {
                    return;
                }
                callbackD.onMenuOpened(108, k0VarC.f10015h);
                ActionBarOverlayLayout actionBarOverlayLayout5 = (ActionBarOverlayLayout) this.f10050x;
                actionBarOverlayLayout5.k();
                ActionMenuView actionMenuView4 = ((s4) actionBarOverlayLayout5.f759k).f1291a.f919e;
                if (actionMenuView4 == null || (nVar = actionMenuView4.f777z) == null) {
                    return;
                }
                nVar.l();
                return;
            }
        }
        k0 k0VarC2 = C(0);
        k0VarC2.f10021n = true;
        v(k0VarC2, false);
        H(k0VarC2, null);
    }

    @Override // f.w
    public final boolean l(int i6) {
        if (i6 == 8) {
            Log.i("AppCompatDelegate", "You should now use the AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR id when requesting this feature.");
            i6 = 108;
        } else if (i6 == 9) {
            Log.i("AppCompatDelegate", "You should now use the AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR_OVERLAY id when requesting this feature.");
            i6 = 109;
        }
        if (this.P && i6 == 108) {
            return false;
        }
        if (this.L && i6 == 1) {
            this.L = false;
        }
        if (i6 == 1) {
            K();
            this.P = true;
            return true;
        }
        if (i6 == 2) {
            K();
            this.J = true;
            return true;
        }
        if (i6 == 5) {
            K();
            this.K = true;
            return true;
        }
        if (i6 == 10) {
            K();
            this.N = true;
            return true;
        }
        if (i6 == 108) {
            K();
            this.L = true;
            return true;
        }
        if (i6 != 109) {
            return this.f10045r.requestFeature(i6);
        }
        K();
        this.M = true;
        return true;
    }

    @Override // f.w
    public final void m(int i6) {
        z();
        ViewGroup viewGroup = (ViewGroup) this.G.findViewById(R.id.content);
        viewGroup.removeAllViews();
        LayoutInflater.from(this.f10044q).inflate(i6, viewGroup);
        this.f10046s.a(this.f10045r.getCallback());
    }

    @Override // f.w
    public final void n(View view) {
        z();
        ViewGroup viewGroup = (ViewGroup) this.G.findViewById(R.id.content);
        viewGroup.removeAllViews();
        viewGroup.addView(view);
        this.f10046s.a(this.f10045r.getCallback());
    }

    @Override // f.w
    public final void o(View view, ViewGroup.LayoutParams layoutParams) {
        z();
        ViewGroup viewGroup = (ViewGroup) this.G.findViewById(R.id.content);
        viewGroup.removeAllViews();
        viewGroup.addView(view, layoutParams);
        this.f10046s.a(this.f10045r.getCallback());
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // android.view.LayoutInflater.Factory2
    public final View onCreateView(View view, String str, Context context, AttributeSet attributeSet) {
        View d0Var;
        if (this.f10039k0 == null) {
            int[] iArr = d.a.f8214j;
            Context context2 = this.f10044q;
            String string = context2.obtainStyledAttributes(iArr).getString(144);
            if (string == null) {
                this.f10039k0 = new p0();
            } else {
                try {
                    this.f10039k0 = (p0) context2.getClassLoader().loadClass(string).getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
                } catch (Throwable th2) {
                    Log.i("AppCompatDelegate", "Failed to instantiate custom view inflater " + string + ". Falling back to default.", th2);
                    this.f10039k0 = new p0();
                }
            }
        }
        p0 p0Var = this.f10039k0;
        int i6 = w4.f1348a;
        p0Var.getClass();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d.a.B, 0, 0);
        byte b3 = 8;
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(8, 0);
        if (resourceId != 0) {
            Log.i("AppCompatViewInflater", "app:theme is now deprecated. Please move to using android:theme instead.");
        }
        typedArrayObtainStyledAttributes.recycle();
        Context fVar = (resourceId == 0 || ((context instanceof j.f) && ((j.f) context).f14647a == resourceId)) ? context : new j.f(context, resourceId);
        str.getClass();
        switch (str.hashCode()) {
            case -1946472170:
                b3 = !str.equals("RatingBar") ? (byte) -1 : (byte) 0;
                break;
            case -1455429095:
                b3 = !str.equals("CheckedTextView") ? (byte) -1 : (byte) 1;
                break;
            case -1346021293:
                b3 = !str.equals("MultiAutoCompleteTextView") ? (byte) -1 : (byte) 2;
                break;
            case -938935918:
                b3 = !str.equals("TextView") ? (byte) -1 : (byte) 3;
                break;
            case -937446323:
                b3 = !str.equals("ImageButton") ? (byte) -1 : (byte) 4;
                break;
            case -339785223:
                b3 = !str.equals("Spinner") ? (byte) -1 : (byte) 5;
                break;
            case 776382189:
                b3 = !str.equals("RadioButton") ? (byte) -1 : (byte) 6;
                break;
            case 799298502:
                b3 = !str.equals("ToggleButton") ? (byte) -1 : (byte) 7;
                break;
            case 1125864064:
                if (!str.equals("ImageView")) {
                    b3 = -1;
                }
                break;
            case 1413872058:
                b3 = !str.equals("AutoCompleteTextView") ? (byte) -1 : (byte) 9;
                break;
            case 1601505219:
                b3 = !str.equals("CheckBox") ? (byte) -1 : (byte) 10;
                break;
            case 1666676343:
                b3 = !str.equals("EditText") ? (byte) -1 : (byte) 11;
                break;
            case 2001146706:
                b3 = !str.equals("Button") ? (byte) -1 : (byte) 12;
                break;
            default:
                b3 = -1;
                break;
        }
        View view2 = null;
        switch (b3) {
            case 0:
                d0Var = new androidx.appcompat.widget.d0(fVar, attributeSet);
                break;
            case 1:
                d0Var = new androidx.appcompat.widget.t(fVar, attributeSet);
                break;
            case 2:
                d0Var = new androidx.appcompat.widget.a0(fVar, attributeSet);
                break;
            case 3:
                AppCompatTextView appCompatTextViewE = p0Var.e(fVar, attributeSet);
                p0Var.g(appCompatTextViewE, str);
                d0Var = appCompatTextViewE;
                break;
            case 4:
                d0Var = new AppCompatImageButton(fVar, attributeSet);
                break;
            case 5:
                d0Var = new AppCompatSpinner(fVar, attributeSet);
                break;
            case 6:
                AppCompatRadioButton appCompatRadioButtonD = p0Var.d(fVar, attributeSet);
                p0Var.g(appCompatRadioButtonD, str);
                d0Var = appCompatRadioButtonD;
                break;
            case 7:
                d0Var = new androidx.appcompat.widget.c1(fVar, attributeSet);
                break;
            case 8:
                d0Var = new AppCompatImageView(fVar, attributeSet);
                break;
            case 9:
                androidx.appcompat.widget.r rVarA = p0Var.a(fVar, attributeSet);
                p0Var.g(rVarA, str);
                d0Var = rVarA;
                break;
            case 10:
                AppCompatCheckBox appCompatCheckBoxC = p0Var.c(fVar, attributeSet);
                p0Var.g(appCompatCheckBoxC, str);
                d0Var = appCompatCheckBoxC;
                break;
            case 11:
                d0Var = new androidx.appcompat.widget.x(fVar, attributeSet);
                break;
            case 12:
                AppCompatButton appCompatButtonB = p0Var.b(fVar, attributeSet);
                p0Var.g(appCompatButtonB, str);
                d0Var = appCompatButtonB;
                break;
            default:
                d0Var = null;
                break;
        }
        if (d0Var == null && context != fVar) {
            Object[] objArr = p0Var.f10093a;
            if (str.equals("view")) {
                str = attributeSet.getAttributeValue(null, "class");
            }
            try {
                objArr[0] = fVar;
                objArr[1] = attributeSet;
                if (-1 == str.indexOf(46)) {
                    int i10 = 0;
                    while (true) {
                        String[] strArr = p0.f10091d;
                        if (i10 < 3) {
                            View viewF = p0Var.f(fVar, str, strArr[i10]);
                            if (viewF != null) {
                                objArr[0] = null;
                                objArr[1] = null;
                                view2 = viewF;
                            } else {
                                i10++;
                            }
                        } else {
                            objArr[0] = null;
                            objArr[1] = null;
                        }
                    }
                } else {
                    View viewF2 = p0Var.f(fVar, str, null);
                    objArr[0] = null;
                    objArr[1] = null;
                    view2 = viewF2;
                }
            } catch (Exception unused) {
                objArr[0] = null;
                objArr[1] = null;
            } catch (Throwable th3) {
                objArr[0] = null;
                objArr[1] = null;
                throw th3;
            }
            d0Var = view2;
        }
        if (d0Var != null) {
            Context context3 = d0Var.getContext();
            if (context3 instanceof ContextWrapper) {
                WeakHashMap weakHashMap = y0.y0.f25901a;
                if (y0.j0.a(d0Var)) {
                    TypedArray typedArrayObtainStyledAttributes2 = context3.obtainStyledAttributes(attributeSet, p0.f10090c);
                    String string2 = typedArrayObtainStyledAttributes2.getString(0);
                    if (string2 != null) {
                        d0Var.setOnClickListener(new o0(d0Var, string2));
                    }
                    typedArrayObtainStyledAttributes2.recycle();
                }
            }
        }
        return d0Var;
    }

    @Override // f.w
    public final void p(CharSequence charSequence) {
        this.w = charSequence;
        e1 e1Var = this.f10050x;
        if (e1Var != null) {
            e1Var.setWindowTitle(charSequence);
            return;
        }
        b bVar = this.f10048u;
        if (bVar != null) {
            bVar.w(charSequence);
            return;
        }
        TextView textView = this.H;
        if (textView != null) {
            textView.setText(charSequence);
        }
    }

    /* JADX WARN: Code duplicated, block: B:70:0x0189  */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // f.w
    public final j.c q(j.b bVar) {
        j.c cVarOnWindowStartingSupportActionMode;
        boolean z2;
        ViewGroup viewGroup;
        if (bVar == null) {
            throw new IllegalArgumentException("ActionMode callback can not be null.");
        }
        j.c cVar = this.A;
        if (cVar != null) {
            cVar.a();
        }
        b0 b0Var = new b0(this, bVar);
        E();
        b bVar2 = this.f10048u;
        s sVar = this.f10047t;
        if (bVar2 != null) {
            j.c cVarX = bVar2.x(b0Var);
            this.A = cVarX;
            if (cVarX != null && sVar != null) {
                sVar.onSupportActionModeStarted(cVarX);
            }
        }
        if (this.A == null) {
            j1 j1Var = this.E;
            if (j1Var != null) {
                j1Var.b();
            }
            j.c cVar2 = this.A;
            if (cVar2 != null) {
                cVar2.a();
            }
            if (sVar == null || this.W) {
                cVarOnWindowStartingSupportActionMode = null;
            } else {
                try {
                    cVarOnWindowStartingSupportActionMode = sVar.onWindowStartingSupportActionMode(b0Var);
                } catch (AbstractMethodError unused) {
                    cVarOnWindowStartingSupportActionMode = null;
                }
            }
            if (cVarOnWindowStartingSupportActionMode != null) {
                this.A = cVarOnWindowStartingSupportActionMode;
            } else {
                int i6 = 1;
                if (this.B == null) {
                    boolean z3 = this.O;
                    Context context = this.f10044q;
                    if (z3) {
                        TypedValue typedValue = new TypedValue();
                        Resources.Theme theme = context.getTheme();
                        theme.resolveAttribute(com.sec.android.app.launcher.R.attr.actionBarTheme, typedValue, true);
                        if (typedValue.resourceId != 0) {
                            Resources.Theme themeNewTheme = context.getResources().newTheme();
                            themeNewTheme.setTo(theme);
                            themeNewTheme.applyStyle(typedValue.resourceId, true);
                            j.f fVar = new j.f(context, 0);
                            fVar.getTheme().setTo(themeNewTheme);
                            context = fVar;
                        }
                        this.B = new ActionBarContextView(context, null);
                        PopupWindow popupWindow = new PopupWindow(context, (AttributeSet) null, com.sec.android.app.launcher.R.attr.actionModePopupWindowStyle);
                        this.C = popupWindow;
                        c1.o.d(popupWindow, 2);
                        this.C.setContentView(this.B);
                        this.C.setWidth(-1);
                        context.getTheme().resolveAttribute(com.sec.android.app.launcher.R.attr.actionBarSize, typedValue, true);
                        this.B.setContentHeight(TypedValue.complexToDimensionPixelSize(typedValue.data, context.getResources().getDisplayMetrics()));
                        this.C.setHeight(-2);
                        this.D = new x(this, i6);
                    } else {
                        Context context2 = this.G.getContext();
                        View viewFindViewById = this.G.findViewById(context2.getResources().getIdentifier("collapsing_toolbar", "id", context2.getPackageName()));
                        if (viewFindViewById == null) {
                            viewFindViewById = this.G.findViewById(context2.getResources().getIdentifier("sesl_toolbar_container", "id", context2.getPackageName()));
                        }
                        ViewStubCompat viewStubCompat = (viewFindViewById == null || this.N) ? (ViewStubCompat) this.G.findViewById(com.sec.android.app.launcher.R.id.action_mode_bar_stub) : (ViewStubCompat) viewFindViewById.findViewById(com.sec.android.app.launcher.R.id.action_mode_bar_stub);
                        if (viewStubCompat != null) {
                            E();
                            b bVar3 = this.f10048u;
                            Context contextE = bVar3 != null ? bVar3.e() : null;
                            if (contextE != null) {
                                context = contextE;
                            }
                            viewStubCompat.setLayoutInflater(LayoutInflater.from(context));
                            this.B = (ActionBarContextView) viewStubCompat.a();
                        }
                    }
                }
                if (this.B != null) {
                    j1 j1Var2 = this.E;
                    if (j1Var2 != null) {
                        j1Var2.b();
                    }
                    this.B.h();
                    j.g gVar = new j.g(this.B.getContext(), this.B, b0Var);
                    if (b0Var.c(gVar, gVar.f14657n)) {
                        gVar.g();
                        this.B.f(gVar);
                        this.A = gVar;
                        if (!this.F || (viewGroup = this.G) == null) {
                            z2 = false;
                        } else {
                            WeakHashMap weakHashMap = y0.y0.f25901a;
                            if (y0.n0.c(viewGroup)) {
                                z2 = true;
                            } else {
                                z2 = false;
                            }
                        }
                        if (z2) {
                            this.B.setAlpha(0.0f);
                            j1 j1VarA = y0.y0.a(this.B);
                            j1VarA.a(1.0f);
                            this.E = j1VarA;
                            j1VarA.d(new a0(i6, this));
                        } else {
                            this.B.setAlpha(1.0f);
                            this.B.setVisibility(0);
                            if (this.B.getParent() instanceof View) {
                                View view = (View) this.B.getParent();
                                WeakHashMap weakHashMap2 = y0.y0.f25901a;
                                y0.o0.c(view);
                            }
                        }
                        if (this.C != null) {
                            this.f10045r.getDecorView().post(this.D);
                        }
                    } else {
                        this.A = null;
                    }
                }
            }
            j.c cVar3 = this.A;
            if (cVar3 != null && sVar != null) {
                sVar.onSupportActionModeStarted(cVar3);
            }
            L();
            this.A = this.A;
        }
        L();
        return this.A;
    }

    /* JADX WARN: Code duplicated, block: B:56:0x0111  */
    /* JADX WARN: Multi-variable type inference failed */
    public final boolean r(boolean z2, boolean z3) {
        int i6;
        boolean z9;
        boolean z10;
        if (this.W) {
            return false;
        }
        int i10 = this.Y;
        if (i10 == -100) {
            i10 = w.f10111h;
        }
        Context context = this.f10044q;
        int iF = F(context, i10);
        Configuration configurationW = w(context, iF, null, false);
        boolean z11 = this.f10031b0;
        Object obj = this.f10043p;
        boolean z12 = true;
        if (z11 || !(obj instanceof Activity)) {
            this.f10031b0 = true;
            i6 = this.f10030a0;
        } else {
            PackageManager packageManager = context.getPackageManager();
            if (packageManager == null) {
                i6 = 0;
            } else {
                try {
                    ActivityInfo activityInfo = packageManager.getActivityInfo(new ComponentName(context, obj.getClass()), 269221888);
                    if (activityInfo != null) {
                        this.f10030a0 = activityInfo.configChanges;
                    }
                } catch (PackageManager.NameNotFoundException e3) {
                    Log.d("AppCompatDelegate", "Exception while getting ActivityInfo", e3);
                    this.f10030a0 = 0;
                }
                this.f10031b0 = true;
                i6 = this.f10030a0;
            }
        }
        Configuration configuration = this.X;
        if (configuration == null) {
            configuration = context.getResources().getConfiguration();
        }
        int i11 = configuration.uiMode & 48;
        int i12 = configurationW.uiMode & 48;
        u0.j jVarB = c0.b(configuration);
        int i13 = i11 != i12 ? AppTransitionParams.TransitionParams.FLAG_ALPHA : 0;
        if (((~i6) & i13) != 0 && z2 && this.U && (((z10 = f10028q0) || this.V) && (obj instanceof Activity))) {
            Activity activity = (Activity) obj;
            if (activity.isChild()) {
                z9 = false;
            } else {
                Object[] objArr = new Object[12];
                objArr[0] = Integer.valueOf(i11);
                objArr[1] = Integer.valueOf(i12);
                objArr[2] = jVarB;
                objArr[3] = null;
                objArr[4] = Boolean.valueOf((i6 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0);
                objArr[5] = Boolean.valueOf((i6 & 4) != 0);
                objArr[6] = Boolean.valueOf((i6 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0);
                objArr[7] = Boolean.valueOf(this.U);
                objArr[8] = Boolean.valueOf(this.V);
                objArr[9] = Boolean.valueOf(z10);
                objArr[10] = obj;
                objArr[11] = context.getApplicationContext().getResources().getConfiguration();
                Log.d("AppCompatDelegate", String.format("updateAppConfiguration attempting to recreate Activity [currentNightMode:%s, newNightMode:%s, currentLocales:%s, newLocales:%s, activityHandlingNightModeChanges:%s, activityHandlingLocalesChanges:%s, activityHandlingLayoutDirectionChanges:%s, baseContextAttached:%s, created:%s, canReturnDifferentContext:%s, host:%s], application configuration [%s]", objArr));
                Object obj2 = n0.g.f17990a;
                activity.recreate();
                z9 = true;
            }
        } else {
            z9 = false;
        }
        if (z9 || i13 == 0) {
            z12 = z9;
        } else {
            boolean z13 = (i6 & i13) == i13;
            Resources resources = context.getResources();
            Configuration configuration2 = new Configuration(resources.getConfiguration());
            configuration2.uiMode = i12 | (resources.getConfiguration().uiMode & (-49));
            resources.updateConfiguration(configuration2, null);
            int i14 = this.Z;
            if (i14 != 0) {
                context.setTheme(i14);
                context.getTheme().applyStyle(this.Z, true);
            }
            if (z13 && (obj instanceof Activity)) {
                Activity activity2 = (Activity) obj;
                if (activity2 instanceof LifecycleOwner) {
                    if (((LifecycleOwner) activity2).getLifecycle().getCurrentState().isAtLeast(Lifecycle.State.CREATED)) {
                        activity2.onConfigurationChanged(configuration2);
                    }
                } else if (this.V && !this.W) {
                    activity2.onConfigurationChanged(configuration2);
                }
            }
        }
        if (z12 && (obj instanceof androidx.appcompat.app.a)) {
            if ((i13 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0) {
                ((androidx.appcompat.app.a) obj).onNightModeChanged(iF);
            }
            if ((i13 & 4) != 0) {
                ((androidx.appcompat.app.a) obj).onLocalesChanged(null);
            }
        }
        if (i10 == 0) {
            B(context).j();
        } else {
            g0 g0Var = this.f10032c0;
            if (g0Var != null) {
                g0Var.a();
            }
        }
        if (i10 == 3) {
            if (this.f10033d0 == null) {
                this.f10033d0 = new g0(this, context);
            }
            this.f10033d0.j();
        } else {
            g0 g0Var2 = this.f10033d0;
            if (g0Var2 != null) {
                g0Var2.a();
            }
        }
        return z12;
    }

    /* JADX WARN: Code duplicated, block: B:32:0x006e  */
    public final void s(Window window) {
        Drawable drawableD;
        OnBackInvokedCallback onBackInvokedCallback;
        int resourceId;
        if (this.f10045r != null) {
            throw new IllegalStateException("AppCompat has already installed itself into the Window");
        }
        Window.Callback callback = window.getCallback();
        if (callback instanceof f0) {
            throw new IllegalStateException("AppCompat has already installed itself into the Window");
        }
        f0 f0Var = new f0(this, callback);
        this.f10046s = f0Var;
        window.setCallback(f0Var);
        int[] iArr = f10027p0;
        Context context = this.f10044q;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes((AttributeSet) null, iArr);
        if (!typedArrayObtainStyledAttributes.hasValue(0) || (resourceId = typedArrayObtainStyledAttributes.getResourceId(0, 0)) == 0) {
            drawableD = null;
        } else {
            androidx.appcompat.widget.v vVarA = androidx.appcompat.widget.v.a();
            synchronized (vVarA) {
                drawableD = vVarA.f1320a.d(context, resourceId, true);
            }
        }
        if (drawableD != null) {
            window.setBackgroundDrawable(drawableD);
        }
        typedArrayObtainStyledAttributes.recycle();
        this.f10045r = window;
        OnBackInvokedDispatcher onBackInvokedDispatcher = this.f10040l0;
        if (onBackInvokedDispatcher == null) {
            if (onBackInvokedDispatcher != null && (onBackInvokedCallback = this.f10041m0) != null) {
                e0.c(onBackInvokedDispatcher, onBackInvokedCallback);
                this.f10041m0 = null;
            }
            Object obj = this.f10043p;
            if (obj instanceof Activity) {
                Activity activity = (Activity) obj;
                if (activity.getWindow() != null) {
                    this.f10040l0 = e0.a(activity);
                } else {
                    this.f10040l0 = null;
                }
            } else {
                this.f10040l0 = null;
            }
            L();
        }
    }

    public final void t(int i6, k0 k0Var, k.l lVar) {
        if (lVar == null) {
            if (k0Var == null && i6 >= 0) {
                k0[] k0VarArr = this.R;
                if (i6 < k0VarArr.length) {
                    k0Var = k0VarArr[i6];
                }
            }
            if (k0Var != null) {
                lVar = k0Var.f10015h;
            }
        }
        if ((k0Var == null || k0Var.f10020m) && !this.W) {
            f0 f0Var = this.f10046s;
            Window.Callback callback = this.f10045r.getCallback();
            f0Var.getClass();
            try {
                f0Var.f9966k = true;
                callback.onPanelClosed(i6, lVar);
            } finally {
                f0Var.f9966k = false;
            }
        }
    }

    public final void u(k.l lVar) {
        androidx.appcompat.widget.n nVar;
        if (this.Q) {
            return;
        }
        this.Q = true;
        ActionBarOverlayLayout actionBarOverlayLayout = (ActionBarOverlayLayout) this.f10050x;
        actionBarOverlayLayout.k();
        ActionMenuView actionMenuView = ((s4) actionBarOverlayLayout.f759k).f1291a.f919e;
        if (actionMenuView != null && (nVar = actionMenuView.f777z) != null) {
            nVar.h();
            androidx.appcompat.widget.i iVar = nVar.f1186z;
            if (iVar != null && iVar.b()) {
                iVar.f15993j.dismiss();
            }
        }
        Window.Callback callbackD = D();
        if (callbackD != null && !this.W) {
            callbackD.onPanelClosed(108, lVar);
        }
        this.Q = false;
    }

    /* JADX WARN: Code duplicated, block: B:18:0x002c  */
    public final void v(k0 k0Var, boolean z2) {
        j0 j0Var;
        e1 e1Var;
        boolean z3;
        if (z2 && k0Var.f10008a == 0 && (e1Var = this.f10050x) != null) {
            ActionBarOverlayLayout actionBarOverlayLayout = (ActionBarOverlayLayout) e1Var;
            actionBarOverlayLayout.k();
            ActionMenuView actionMenuView = ((s4) actionBarOverlayLayout.f759k).f1291a.f919e;
            if (actionMenuView == null) {
                z3 = false;
            } else {
                androidx.appcompat.widget.n nVar = actionMenuView.f777z;
                if (nVar != null && nVar.j()) {
                    z3 = true;
                } else {
                    z3 = false;
                }
            }
            if (z3) {
                u(k0Var.f10015h);
                return;
            }
        }
        WindowManager windowManager = (WindowManager) this.f10044q.getSystemService("window");
        if (windowManager != null && k0Var.f10020m && (j0Var = k0Var.f10012e) != null) {
            if (j0Var.isAttachedToWindow()) {
                windowManager.removeView(k0Var.f10012e);
            }
            if (z2) {
                t(k0Var.f10008a, k0Var, null);
            }
        }
        k0Var.f10018k = false;
        k0Var.f10019l = false;
        k0Var.f10020m = false;
        k0Var.f10013f = null;
        k0Var.f10021n = true;
        if (this.S == k0Var) {
            this.S = null;
        }
        if (k0Var.f10008a == 0) {
            L();
        }
    }

    /* JADX WARN: Code duplicated, block: B:106:0x013c  */
    /* JADX WARN: Code duplicated, block: B:67:0x00cf  */
    /* JADX WARN: Code duplicated, block: B:93:0x011e  */
    public final boolean x(KeyEvent keyEvent) {
        boolean z2;
        boolean z3;
        boolean zJ;
        boolean z9;
        ActionMenuView actionMenuView;
        Object obj = this.f10043p;
        if (((obj instanceof y0.i) || (obj instanceof n0)) && this.f10045r.getDecorView() != null) {
            WeakHashMap weakHashMap = y0.y0.f25901a;
        }
        if (keyEvent.getKeyCode() == 82) {
            f0 f0Var = this.f10046s;
            Window.Callback callback = this.f10045r.getCallback();
            f0Var.getClass();
            try {
                f0Var.f9965j = true;
                boolean zDispatchKeyEvent = callback.dispatchKeyEvent(keyEvent);
                f0Var.f9965j = false;
                if (zDispatchKeyEvent) {
                    return true;
                }
            } catch (Throwable th2) {
                f0Var.f9965j = false;
                throw th2;
            }
        }
        int keyCode = keyEvent.getKeyCode();
        if (keyEvent.getAction() == 0) {
            if (keyCode == 4) {
                this.T = (keyEvent.getFlags() & 128) != 0;
            } else if (keyCode == 82) {
                if (keyEvent.getRepeatCount() != 0) {
                    return true;
                }
                k0 k0VarC = C(0);
                if (k0VarC.f10020m) {
                    return true;
                }
                J(k0VarC, keyEvent);
                return true;
            }
        } else if (keyCode != 4) {
            if (keyCode == 82) {
                if (this.A != null) {
                    return true;
                }
                k0 k0VarC2 = C(0);
                e1 e1Var = this.f10050x;
                Context context = this.f10044q;
                if (e1Var != null) {
                    ActionBarOverlayLayout actionBarOverlayLayout = (ActionBarOverlayLayout) e1Var;
                    actionBarOverlayLayout.k();
                    Toolbar toolbar = ((s4) actionBarOverlayLayout.f759k).f1291a;
                    if (!(toolbar.getVisibility() == 0 && (actionMenuView = toolbar.f919e) != null && actionMenuView.f776y) || ViewConfiguration.get(context).hasPermanentMenuKey()) {
                        z2 = k0VarC2.f10020m;
                        if (!z2 || k0VarC2.f10019l) {
                            v(k0VarC2, true);
                            z3 = z2;
                        } else {
                            if (k0VarC2.f10018k) {
                                if (k0VarC2.f10022o) {
                                    k0VarC2.f10018k = false;
                                    zJ = J(k0VarC2, keyEvent);
                                } else {
                                    zJ = true;
                                }
                                if (zJ) {
                                    H(k0VarC2, keyEvent);
                                    z3 = true;
                                }
                            }
                            z3 = false;
                        }
                    } else {
                        ActionBarOverlayLayout actionBarOverlayLayout2 = (ActionBarOverlayLayout) this.f10050x;
                        actionBarOverlayLayout2.k();
                        ActionMenuView actionMenuView2 = ((s4) actionBarOverlayLayout2.f759k).f1291a.f919e;
                        if (actionMenuView2 == null) {
                            z9 = false;
                        } else {
                            androidx.appcompat.widget.n nVar = actionMenuView2.f777z;
                            if (nVar != null && nVar.j()) {
                                z9 = true;
                            } else {
                                z9 = false;
                            }
                        }
                        if (z9) {
                            ActionBarOverlayLayout actionBarOverlayLayout3 = (ActionBarOverlayLayout) this.f10050x;
                            actionBarOverlayLayout3.k();
                            ActionMenuView actionMenuView3 = ((s4) actionBarOverlayLayout3.f759k).f1291a.f919e;
                            if (actionMenuView3 != null) {
                                androidx.appcompat.widget.n nVar2 = actionMenuView3.f777z;
                                if (nVar2 != null && nVar2.h()) {
                                    z3 = true;
                                }
                            }
                            z3 = false;
                        } else {
                            if (!this.W && J(k0VarC2, keyEvent)) {
                                ActionBarOverlayLayout actionBarOverlayLayout4 = (ActionBarOverlayLayout) this.f10050x;
                                actionBarOverlayLayout4.k();
                                ActionMenuView actionMenuView4 = ((s4) actionBarOverlayLayout4.f759k).f1291a.f919e;
                                if (actionMenuView4 != null) {
                                    androidx.appcompat.widget.n nVar3 = actionMenuView4.f777z;
                                    if (nVar3 != null && nVar3.l()) {
                                        z3 = true;
                                    }
                                }
                            }
                            z3 = false;
                        }
                    }
                } else {
                    z2 = k0VarC2.f10020m;
                    if (z2) {
                    }
                    v(k0VarC2, true);
                    z3 = z2;
                }
                if (!z3) {
                    return true;
                }
                AudioManager audioManager = (AudioManager) context.getApplicationContext().getSystemService("audio");
                if (audioManager != null) {
                    audioManager.playSoundEffect(0);
                    return true;
                }
                Log.w("AppCompatDelegate", "Couldn't get audio manager");
                return true;
            }
        } else if (G()) {
            return true;
        }
        return false;
    }

    public final void y(int i6) {
        k0 k0VarC = C(i6);
        if (k0VarC.f10015h != null) {
            Bundle bundle = new Bundle();
            k0VarC.f10015h.t(bundle);
            if (bundle.size() > 0) {
                k0VarC.f10023p = bundle;
            }
            k0VarC.f10015h.w();
            k0VarC.f10015h.clear();
        }
        k0VarC.f10022o = true;
        k0VarC.f10021n = true;
        if ((i6 == 108 || i6 == 0) && this.f10050x != null) {
            k0 k0VarC2 = C(0);
            k0VarC2.f10018k = false;
            J(k0VarC2, null);
        }
    }

    public final void z() {
        ViewGroup viewGroup;
        if (this.F) {
            return;
        }
        int[] iArr = d.a.f8214j;
        Context context = this.f10044q;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(iArr);
        if (!typedArrayObtainStyledAttributes.hasValue(145)) {
            typedArrayObtainStyledAttributes.recycle();
            Log.e("AppCompatDelegate", "createSubDecor: mContext = " + context);
            throw new IllegalStateException("You need to use a Theme.AppCompat theme (or descendant) with this activity.");
        }
        if (typedArrayObtainStyledAttributes.getBoolean(154, false)) {
            l(1);
        } else if (typedArrayObtainStyledAttributes.getBoolean(145, false)) {
            l(108);
        }
        if (typedArrayObtainStyledAttributes.getBoolean(146, false)) {
            l(109);
        }
        if (typedArrayObtainStyledAttributes.getBoolean(147, false)) {
            l(10);
        }
        this.O = typedArrayObtainStyledAttributes.getBoolean(1, false);
        if (typedArrayObtainStyledAttributes.hasValue(86)) {
            this.f10042n0 = typedArrayObtainStyledAttributes.getBoolean(86, false);
        }
        typedArrayObtainStyledAttributes.recycle();
        A();
        this.f10045r.getDecorView();
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        if (this.P) {
            viewGroup = this.N ? (ViewGroup) layoutInflaterFrom.inflate(com.sec.android.app.launcher.R.layout.sesl_screen_simple_overlay_action_mode, (ViewGroup) null) : (ViewGroup) layoutInflaterFrom.inflate(com.sec.android.app.launcher.R.layout.sesl_screen_simple, (ViewGroup) null);
        } else if (this.O) {
            viewGroup = (ViewGroup) layoutInflaterFrom.inflate(com.sec.android.app.launcher.R.layout.sesl_dialog_title, (ViewGroup) null);
            this.M = false;
            this.L = false;
        } else if (this.L) {
            TypedValue typedValue = new TypedValue();
            context.getTheme().resolveAttribute(com.sec.android.app.launcher.R.attr.actionBarTheme, typedValue, true);
            viewGroup = (ViewGroup) LayoutInflater.from(typedValue.resourceId != 0 ? new j.f(context, typedValue.resourceId) : context).inflate(com.sec.android.app.launcher.R.layout.sesl_screen_toolbar, (ViewGroup) null);
            e1 e1Var = (e1) viewGroup.findViewById(com.sec.android.app.launcher.R.id.decor_content_parent);
            this.f10050x = e1Var;
            e1Var.setWindowCallback(D());
            if (this.M) {
                ((ActionBarOverlayLayout) this.f10050x).j(109);
            }
            if (this.J) {
                ((ActionBarOverlayLayout) this.f10050x).j(2);
            }
            if (this.K) {
                ((ActionBarOverlayLayout) this.f10050x).j(5);
            }
        } else {
            viewGroup = null;
        }
        if (viewGroup == null) {
            StringBuilder sb2 = new StringBuilder("AppCompat does not support the current theme features: { windowActionBar: ");
            sb2.append(this.L);
            sb2.append(", windowActionBarOverlay: ");
            sb2.append(this.M);
            sb2.append(", android:windowIsFloating: ");
            sb2.append(this.O);
            sb2.append(", windowActionModeOverlay: ");
            sb2.append(this.N);
            sb2.append(", windowNoTitle: ");
            throw new IllegalArgumentException(com.honeyspace.ui.common.parser.a.n(sb2, this.P, " }"));
        }
        y yVar = new y(this);
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y0.q0.u(viewGroup, yVar);
        if (this.f10050x == null) {
            this.H = (TextView) viewGroup.findViewById(com.sec.android.app.launcher.R.id.title);
        }
        Method method = y4.f1383a;
        try {
            Method method2 = viewGroup.getClass().getMethod("makeOptionalFitsSystemWindows", new Class[0]);
            if (!method2.isAccessible()) {
                method2.setAccessible(true);
            }
            method2.invoke(viewGroup, new Object[0]);
        } catch (IllegalAccessException e3) {
            Log.d("ViewUtils", "Could not invoke makeOptionalFitsSystemWindows", e3);
        } catch (NoSuchMethodException unused) {
            Log.d("ViewUtils", "Could not find method makeOptionalFitsSystemWindows. Oh well...");
        } catch (InvocationTargetException e10) {
            Log.d("ViewUtils", "Could not invoke makeOptionalFitsSystemWindows", e10);
        }
        ContentFrameLayout contentFrameLayout = (ContentFrameLayout) viewGroup.findViewById(com.sec.android.app.launcher.R.id.action_bar_activity_content);
        ViewGroup viewGroup2 = (ViewGroup) this.f10045r.findViewById(R.id.content);
        if (viewGroup2 != null) {
            while (viewGroup2.getChildCount() > 0) {
                View childAt = viewGroup2.getChildAt(0);
                viewGroup2.removeViewAt(0);
                contentFrameLayout.addView(childAt);
            }
            viewGroup2.setId(-1);
            contentFrameLayout.setId(R.id.content);
            if (viewGroup2 instanceof FrameLayout) {
                ((FrameLayout) viewGroup2).setForeground(null);
            }
        }
        this.f10045r.setContentView(viewGroup);
        contentFrameLayout.setAttachListener(new y(this));
        this.G = viewGroup;
        Object obj = this.f10043p;
        CharSequence title = obj instanceof Activity ? ((Activity) obj).getTitle() : this.w;
        if (!TextUtils.isEmpty(title)) {
            e1 e1Var2 = this.f10050x;
            if (e1Var2 != null) {
                e1Var2.setWindowTitle(title);
            } else {
                b bVar = this.f10048u;
                if (bVar != null) {
                    bVar.w(title);
                } else {
                    TextView textView = this.H;
                    if (textView != null) {
                        textView.setText(title);
                    }
                }
            }
        }
        ContentFrameLayout contentFrameLayout2 = (ContentFrameLayout) this.G.findViewById(R.id.content);
        View decorView = this.f10045r.getDecorView();
        contentFrameLayout2.f816m.set(decorView.getPaddingLeft(), decorView.getPaddingTop(), decorView.getPaddingRight(), decorView.getPaddingBottom());
        WeakHashMap weakHashMap2 = y0.y0.f25901a;
        if (y0.n0.c(contentFrameLayout2)) {
            contentFrameLayout2.requestLayout();
        }
        TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(iArr);
        typedArrayObtainStyledAttributes2.getValue(152, contentFrameLayout2.getMinWidthMajor());
        typedArrayObtainStyledAttributes2.getValue(153, contentFrameLayout2.getMinWidthMinor());
        if (typedArrayObtainStyledAttributes2.hasValue(150)) {
            typedArrayObtainStyledAttributes2.getValue(150, contentFrameLayout2.getFixedWidthMajor());
        }
        if (typedArrayObtainStyledAttributes2.hasValue(151)) {
            typedArrayObtainStyledAttributes2.getValue(151, contentFrameLayout2.getFixedWidthMinor());
        }
        if (typedArrayObtainStyledAttributes2.hasValue(148)) {
            typedArrayObtainStyledAttributes2.getValue(148, contentFrameLayout2.getFixedHeightMajor());
        }
        if (typedArrayObtainStyledAttributes2.hasValue(149)) {
            typedArrayObtainStyledAttributes2.getValue(149, contentFrameLayout2.getFixedHeightMinor());
        }
        typedArrayObtainStyledAttributes2.recycle();
        contentFrameLayout2.requestLayout();
        this.F = true;
        k0 k0VarC = C(0);
        if (this.W || k0VarC.f10015h != null) {
            return;
        }
        this.f0 |= AppTransitionParams.TransitionParams.FLAG_SCALE;
        if (this.f10034e0) {
            return;
        }
        y0.k0.m(this.f10045r.getDecorView(), this.f10035g0);
        this.f10034e0 = true;
    }

    @Override // android.view.LayoutInflater.Factory
    public final View onCreateView(String str, Context context, AttributeSet attributeSet) {
        return onCreateView(null, str, context, attributeSet);
    }
}
