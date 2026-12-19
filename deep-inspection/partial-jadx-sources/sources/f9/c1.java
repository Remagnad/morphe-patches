package f9;

import android.app.SearchableInfo;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ProviderInfo;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.Icon;
import android.os.Bundle;
import android.provider.Telephony;
import android.util.Log;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public abstract class c1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f10464a;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public ComponentName f10469f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public String f10470g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Drawable f10471h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public SearchableInfo f10472i;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Intent f10477n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Intent f10478o;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f10465b = -1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f10466c = 1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String f10467d = "";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f10468e = "";

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f10473j = true;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public String f10474k = "";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f10475l = -1;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public uh.a f10476m = x0.f10775t;

    public c1(String str) {
        this.f10464a = str;
    }

    public final String a() {
        return this.f10468e;
    }

    public final Drawable b() {
        return this.f10471h;
    }

    public final String c() {
        return this.f10470g;
    }

    public final ComponentName d() {
        return this.f10469f;
    }

    public final String e() {
        return this.f10464a;
    }

    public final Intent f() {
        return this.f10478o;
    }

    public final String g() {
        return this.f10467d;
    }

    public final Intent h() {
        return this.f10477n;
    }

    /* JADX WARN: Code duplicated, block: B:120:0x006b A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:36:0x00a8  */
    public final boolean i(b1 b1Var) {
        int i6;
        boolean zA;
        q1 q1Var;
        String string;
        CharSequence charSequenceLoadLabel;
        gi.k.m(b1Var, "checker");
        w0 w0Var = (w0) this;
        int i10 = w0Var.f10760p;
        switch (i10) {
            case 0:
                i6 = w0Var.f10475l;
                break;
            case 1:
                i6 = w0Var.f10475l;
                break;
            case 2:
                i6 = w0Var.f10475l;
                break;
            default:
                i6 = !gi.k.d("com.samsung.android.messaging", w0Var.f10467d) ? w0Var.f10475l : w0Var.f10465b;
                break;
        }
        int i11 = this.f10465b;
        int i12 = this.f10466c;
        if (i6 == i11) {
            switch (i10) {
                case 0:
                    zA = true;
                    break;
                case 1:
                    o1 o1Var = (o1) b1Var;
                    boolean zD = gi.k.d(w0Var.f10464a, "com.sec.android.app.samsungapps/com.sec.android.app.samsungapps.SamsungAppsMainActivity");
                    p1 p1Var = o1Var.f10670a;
                    if (!zD) {
                        zA = p1Var.context.getPackageManager().getPackageInfo(w0Var.f10467d, PackageManager.PackageInfoFlags.of(1L)).applicationInfo.enabled;
                    } else {
                        ProviderInfo providerInfoResolveContentProvider = o1Var.f10670a.context.getPackageManager().resolveContentProvider(p1Var.STORE_AUTHORITY_INDIA, PackageManager.ComponentInfoFlags.of(8L));
                        if (!(providerInfoResolveContentProvider != null ? providerInfoResolveContentProvider.enabled : false)) {
                            try {
                                zA = p1Var.context.getPackageManager().getPackageInfo(w0Var.f10467d, PackageManager.PackageInfoFlags.of(1L)).applicationInfo.enabled;
                            } catch (PackageManager.NameNotFoundException unused) {
                                zA = false;
                            }
                        } else {
                            zA = false;
                        }
                    }
                    break;
                case 2:
                    zA = ((o1) b1Var).a(w0Var);
                    break;
                default:
                    o1 o1Var2 = (o1) b1Var;
                    boolean zD2 = gi.k.d("com.samsung.android.messaging", w0Var.f10467d);
                    p1 p1Var2 = o1Var2.f10670a;
                    if (!(zD2 && gi.k.d("com.google.android.apps.messaging", Telephony.Sms.getDefaultSmsPackage(p1Var2.context)))) {
                        ProviderInfo providerInfoResolveContentProvider2 = o1Var2.f10670a.context.getPackageManager().resolveContentProvider(w0Var.f10474k, PackageManager.ComponentInfoFlags.of(8L));
                        boolean z2 = providerInfoResolveContentProvider2 != null ? providerInfoResolveContentProvider2.enabled : false;
                        Log.i(p1Var2.getTAG(), "UriIsValid: authority " + w0Var.f10474k + " enable : " + z2);
                        zA = z2;
                    } else {
                        zA = false;
                    }
                    break;
            }
            this.f10475l = zA ? i12 : 0;
            if (zA && (q1Var = ((o1) b1Var).f10670a.searchableUpdater) != null) {
                uh.a aVar = this.f10476m;
                boolean z3 = aVar instanceof a1 ? true : aVar instanceof z0;
                Context context = q1Var.f10680a;
                String str = q1Var.f10681b;
                String str2 = this.f10464a;
                if (z3) {
                    long jA = en.d.a();
                    Bundle bundleA = q1Var.a(this.f10474k, q1Var.f10684e);
                    if (bundleA != null) {
                        String string2 = bundleA.getString(q1Var.f10685f);
                        if (string2 != null) {
                            this.f10470g = string2;
                        }
                        Icon icon = (Icon) bundleA.getParcelable(q1Var.f10686g, Icon.class);
                        if (icon != null) {
                            if (gi.k.d(str2, "com.android.systemui") ? true : gi.k.d(str2, WidgetSearchProvider.LAUNCHER_PACKAGE)) {
                                this.f10471h = icon.loadDrawable(context);
                            }
                        }
                        Intent intent = (Intent) bundleA.getParcelable(q1Var.f10687h, Intent.class);
                        if (intent != null) {
                            this.f10478o = intent;
                        }
                        Intent intent2 = (Intent) bundleA.getParcelable(q1Var.f10688i, Intent.class);
                        if (intent2 != null) {
                            this.f10477n = intent2;
                        }
                        String str3 = this.f10470g;
                        Drawable drawable = this.f10471h;
                        String str4 = this.f10474k;
                        StringBuilder sbM = i4.e.m("updateUriSearchable: ", str2, "_", str3, "_");
                        sbM.append(drawable);
                        sbM.append("_");
                        sbM.append(str4);
                        Log.i(str, sbM.toString());
                    }
                    Log.i(str, "update: takes " + en.a.f(en.e.a(jA)) + " for " + str2);
                } else {
                    String str5 = this.f10467d;
                    String str6 = this.f10468e;
                    try {
                        Bundle bundleA2 = q1Var.a(this.f10474k, q1Var.f10682c);
                        if (bundleA2 != null) {
                            this.f10477n = (Intent) bundleA2.getParcelable(q1Var.f10683d);
                        }
                        String str7 = this.f10470g;
                        if (str7 == null || str7.length() == 0) {
                            if (gi.k.d(str2, "WEB_SEARCH")) {
                                this.f10470g = context.getString(R.string.web_search);
                            } else {
                                PackageManager packageManager = context.getPackageManager();
                                if ((str6 == null || str6.length() == 0) || (charSequenceLoadLabel = packageManager.getActivityInfo(new ComponentName(str5, str6), 0).loadLabel(packageManager)) == null) {
                                    CharSequence applicationLabel = packageManager.getApplicationLabel(packageManager.getApplicationInfo(str5, 0));
                                    string = applicationLabel != null ? applicationLabel.toString() : null;
                                } else {
                                    string = charSequenceLoadLabel.toString();
                                }
                                this.f10470g = string;
                            }
                        }
                        if (gi.k.d(str2, "WEB_SEARCH")) {
                            this.f10471h = context.getDrawable(R.drawable.ic_web_search);
                        }
                    } catch (Exception unused2) {
                        Log.e(str, "failed to load a label and icon for " + str5);
                    }
                }
            }
            if (this.f10475l != i12) {
                return false;
            }
        } else if (i6 != i12) {
            return false;
        }
        return true;
    }

    public final void j(String str) {
        gi.k.m(str, "<set-?>");
        this.f10474k = str;
    }

    public final void k(String str) {
        this.f10468e = str;
    }

    public final void l(String str) {
        this.f10470g = str;
    }

    public final void m(boolean z2) {
        this.f10473j = z2;
    }

    public final void n(uh.a aVar) {
        this.f10476m = aVar;
    }

    public final void o(ComponentName componentName) {
        this.f10469f = componentName;
    }

    public final void p(Intent intent) {
        this.f10478o = intent;
    }

    public final void q(String str) {
        this.f10467d = str;
    }

    public final void r(Intent intent) {
        this.f10477n = intent;
    }

    public final void s(SearchableInfo searchableInfo) {
        this.f10472i = searchableInfo;
    }
}
