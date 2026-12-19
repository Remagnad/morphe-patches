package androidx.appcompat.widget;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class s4 implements f1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Toolbar f1291a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f1292b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public View f1293c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Drawable f1294d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Drawable f1295e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Drawable f1296f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f1297g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public CharSequence f1298h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public CharSequence f1299i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public CharSequence f1300j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Window.Callback f1301k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f1302l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public n f1303m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f1304n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Drawable f1305o;

    public s4(Toolbar toolbar, boolean z2) {
        Drawable drawable;
        this.f1304n = 0;
        this.f1291a = toolbar;
        this.f1298h = toolbar.getTitle();
        this.f1299i = toolbar.getSubtitle();
        this.f1297g = this.f1298h != null;
        this.f1296f = toolbar.getNavigationIcon();
        x2 x2VarM = x2.m(toolbar.getContext(), null, d.a.f8205a, R.attr.actionBarStyle);
        int i6 = 15;
        this.f1305o = x2VarM.e(15);
        if (z2) {
            CharSequence charSequenceK = x2VarM.k(27);
            if (!TextUtils.isEmpty(charSequenceK)) {
                this.f1297g = true;
                this.f1298h = charSequenceK;
                if ((this.f1292b & 8) != 0) {
                    toolbar.setTitle(charSequenceK);
                    if (this.f1297g) {
                        y0.y0.k(toolbar.getRootView(), charSequenceK);
                    }
                }
            }
            CharSequence charSequenceK2 = x2VarM.k(25);
            if (!TextUtils.isEmpty(charSequenceK2)) {
                this.f1299i = charSequenceK2;
                if ((this.f1292b & 8) != 0) {
                    toolbar.setSubtitle(charSequenceK2);
                }
            }
            Drawable drawableE = x2VarM.e(20);
            if (drawableE != null) {
                this.f1295e = drawableE;
                d();
            }
            Drawable drawableE2 = x2VarM.e(17);
            if (drawableE2 != null) {
                this.f1294d = drawableE2;
                d();
            }
            if (this.f1296f == null && (drawable = this.f1305o) != null) {
                this.f1296f = drawable;
                if ((this.f1292b & 4) != 0) {
                    toolbar.setNavigationIcon(drawable);
                } else {
                    toolbar.setNavigationIcon((Drawable) null);
                }
            }
            c(x2VarM.h(10, 0));
            int i10 = x2VarM.i(9, 0);
            if (i10 != 0) {
                View viewInflate = LayoutInflater.from(toolbar.getContext()).inflate(i10, (ViewGroup) toolbar, false);
                View view = this.f1293c;
                if (view != null && (this.f1292b & 16) != 0) {
                    toolbar.removeView(view);
                }
                this.f1293c = viewInflate;
                if (viewInflate != null && (this.f1292b & 16) != 0) {
                    toolbar.addView(viewInflate);
                }
                c(this.f1292b | 16);
            }
            int layoutDimension = x2VarM.f1357b.getLayoutDimension(13, 0);
            if (layoutDimension > 0) {
                ViewGroup.LayoutParams layoutParams = toolbar.getLayoutParams();
                layoutParams.height = layoutDimension;
                toolbar.setLayoutParams(layoutParams);
            }
            int iC = x2VarM.c(7, -1);
            int iC2 = x2VarM.c(3, -1);
            if (iC >= 0 || iC2 >= 0) {
                int iMax = Math.max(iC, 0);
                int iMax2 = Math.max(iC2, 0);
                if (toolbar.f939z == null) {
                    toolbar.f939z = new j2();
                }
                toolbar.f939z.a(iMax, iMax2);
            }
            int i11 = x2VarM.i(28, 0);
            if (i11 != 0) {
                Context context = toolbar.getContext();
                toolbar.f932r = i11;
                AppCompatTextView appCompatTextView = toolbar.f922h;
                if (appCompatTextView != null) {
                    appCompatTextView.setTextAppearance(context, i11);
                }
            }
            int i12 = x2VarM.i(26, 0);
            if (i12 != 0) {
                Context context2 = toolbar.getContext();
                toolbar.f933s = i12;
                AppCompatTextView appCompatTextView2 = toolbar.f923i;
                if (appCompatTextView2 != null) {
                    appCompatTextView2.setTextAppearance(context2, i12);
                }
            }
            int i13 = x2VarM.i(22, 0);
            if (i13 != 0) {
                toolbar.setPopupTheme(i13);
            }
        } else {
            if (toolbar.getNavigationIcon() != null) {
                this.f1305o = toolbar.getNavigationIcon();
            } else {
                i6 = 11;
            }
            this.f1292b = i6;
        }
        x2VarM.n();
        if (R.string.sesl_action_bar_up_description != this.f1304n) {
            this.f1304n = R.string.sesl_action_bar_up_description;
            if (TextUtils.isEmpty(toolbar.getNavigationContentDescription())) {
                int i14 = this.f1304n;
                String string = i14 != 0 ? a().getString(i14) : null;
                this.f1300j = string;
                if ((this.f1292b & 4) != 0) {
                    if (TextUtils.isEmpty(string)) {
                        toolbar.setNavigationContentDescription(this.f1304n);
                    } else {
                        toolbar.setNavigationContentDescription(this.f1300j);
                    }
                }
            }
        }
        this.f1300j = toolbar.getNavigationContentDescription();
        toolbar.setNavigationOnClickListener(new d(this));
    }

    public final Context a() {
        return this.f1291a.getContext();
    }

    /* JADX WARN: Code duplicated, block: B:15:0x001e  */
    public final boolean b() {
        boolean z2;
        ActionMenuView actionMenuView = this.f1291a.f919e;
        if (actionMenuView == null) {
            return false;
        }
        n nVar = actionMenuView.f777z;
        if (nVar == null) {
            z2 = false;
        } else {
            if (nVar.A != null || nVar.j()) {
                z2 = true;
            } else {
                z2 = false;
            }
        }
        return z2;
    }

    public final void c(int i6) {
        View view;
        int i10 = this.f1292b ^ i6;
        this.f1292b = i6;
        if (i10 != 0) {
            int i11 = i10 & 4;
            Toolbar toolbar = this.f1291a;
            if (i11 != 0) {
                if ((i6 & 4) != 0 && (i6 & 4) != 0) {
                    if (TextUtils.isEmpty(this.f1300j)) {
                        toolbar.setNavigationContentDescription(this.f1304n);
                    } else {
                        toolbar.setNavigationContentDescription(this.f1300j);
                    }
                }
                if ((this.f1292b & 4) != 0) {
                    Drawable drawable = this.f1296f;
                    if (drawable == null) {
                        drawable = this.f1305o;
                    }
                    toolbar.setNavigationIcon(drawable);
                } else {
                    toolbar.setNavigationIcon((Drawable) null);
                }
            }
            if ((i10 & 3) != 0) {
                d();
            }
            if ((i10 & 8) != 0) {
                if ((i6 & 8) != 0) {
                    toolbar.setTitle(this.f1298h);
                    toolbar.setSubtitle(this.f1299i);
                } else {
                    toolbar.setTitle((CharSequence) null);
                    toolbar.setSubtitle((CharSequence) null);
                }
            }
            if ((i10 & 16) == 0 || (view = this.f1293c) == null) {
                return;
            }
            if ((i6 & 16) != 0) {
                toolbar.addView(view);
            } else {
                toolbar.removeView(view);
            }
        }
    }

    public final void d() {
        Drawable drawable;
        int i6 = this.f1292b;
        if ((i6 & 2) == 0) {
            drawable = null;
        } else if ((i6 & 1) == 0 || (drawable = this.f1295e) == null) {
            drawable = this.f1294d;
        }
        this.f1291a.setLogo(drawable);
    }
}
