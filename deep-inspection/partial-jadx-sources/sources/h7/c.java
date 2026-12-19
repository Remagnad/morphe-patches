package h7;

import android.content.Context;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Bundle;
import android.util.Log;
import android.util.TypedValue;
import com.honeyspace.gesture.usecase.TopTaskUseCase;
import java.util.EnumMap;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static Bundle f12786c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static Bundle f12787d = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static Bundle f12788e = null;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static Bundle f12789f = null;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static c f12790g = null;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static b f12791h = null;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static int f12792i = 0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static int f12793j = 1;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static int f12794k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static int f12795l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static String f12796m;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Bundle f12797a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final EnumMap f12798b;

    public c(Context context) {
        this.f12797a = null;
        EnumMap enumMap = new EnumMap(a.class);
        this.f12798b = enumMap;
        Bundle bundle = this.f12797a;
        if (bundle == null || bundle.isEmpty()) {
            try {
                this.f12797a = context.getContentResolver().call(d(context), "getOverlayConfig", (String) null, (Bundle) null);
                enumMap.clear();
                StringBuilder sb2 = new StringBuilder("PartnerConfigsBundle=");
                Bundle bundle2 = this.f12797a;
                sb2.append(bundle2 != null ? Integer.valueOf(bundle2.size()) : "(null)");
                Log.i("c", sb2.toString());
            } catch (IllegalArgumentException | SecurityException unused) {
                Log.w("c", "Fail to get config from suw provider");
            }
        }
        if (n(context)) {
            Log.w("c", "isSetupWizardDayNightEnabled() is true");
            if (f12791h != null) {
                try {
                    context.getContentResolver().unregisterContentObserver(f12791h);
                    f12791h = null;
                } catch (IllegalArgumentException | NullPointerException | SecurityException e3) {
                    Log.w("c", "Failed to unregister content observer: " + e3);
                }
            }
            Uri uriD = d(context);
            try {
                f12791h = new b();
                context.getContentResolver().registerContentObserver(uriD, true, f12791h);
            } catch (IllegalArgumentException | NullPointerException | SecurityException e10) {
                Log.w("c", "Failed to register content observer for " + uriD + ": " + e10);
            }
        }
    }

    public static synchronized c a(Context context) {
        if (!o(context)) {
            f12790g = new c(context);
        }
        return f12790g;
    }

    public static Uri d(Context context) {
        boolean z2;
        if (f12796m == null) {
            try {
                context.getPackageManager().getApplicationInfo(TopTaskUseCase.GOOGLE_SETUP_WIZARD_PACKAGE_NAME, 128);
                z2 = true;
            } catch (PackageManager.NameNotFoundException unused) {
                z2 = false;
            }
            f12796m = z2 ? "com.google.android.setupwizard.partner" : "com.sec.android.app.SecSetupWizard.partner";
            Log.w("c", "getContentUri() mAuthority=" + f12796m);
        }
        return new Uri.Builder().scheme("content").authority(f12796m).build();
    }

    public static TypedValue k(Resources resources, int i6) {
        TypedValue typedValue = new TypedValue();
        resources.getValue(i6, typedValue, true);
        if (typedValue.type == 5) {
            return typedValue;
        }
        throw new Resources.NotFoundException("Resource ID #0x" + Integer.toHexString(i6) + " type #0x" + Integer.toHexString(typedValue.type) + " is not valid");
    }

    public static boolean n(Context context) {
        if (f12786c == null) {
            try {
                f12786c = context.getContentResolver().call(d(context), "isSuwDayNightEnabled", (String) null, (Bundle) null);
            } catch (IllegalArgumentException | SecurityException unused) {
                Log.w("c", "SetupWizard DayNight supporting status unknown; return as false.");
                f12786c = null;
                return false;
            }
        }
        if ("com.sec.android.app.SecSetupWizard.partner".equalsIgnoreCase(f12796m)) {
            Bundle bundle = f12786c;
            return bundle != null && bundle.containsKey("isSuwDayNightEnabled");
        }
        Bundle bundle2 = f12786c;
        return bundle2 != null && bundle2.getBoolean("isSuwDayNightEnabled", false);
    }

    public static boolean o(Context context) {
        Configuration configuration = context.getResources().getConfiguration();
        if (f12790g == null) {
            f12792i = configuration.uiMode & 48;
            f12793j = configuration.orientation;
            f12795l = configuration.screenWidthDp;
            f12794k = configuration.screenHeightDp;
            return false;
        }
        if (!(n(context) && (configuration.uiMode & 48) != f12792i) && configuration.orientation == f12793j && configuration.screenWidthDp == f12795l && configuration.screenHeightDp == f12794k) {
            return true;
        }
        f12792i = configuration.uiMode & 48;
        f12793j = configuration.orientation;
        f12794k = configuration.screenHeightDp;
        f12795l = configuration.screenWidthDp;
        synchronized (c.class) {
            f12790g = null;
            f12786c = null;
            f12787d = null;
            f12788e = null;
            f12789f = null;
        }
        return false;
    }

    public static boolean p(Context context) {
        if (f12787d == null) {
            try {
                f12787d = context.getContentResolver().call(d(context), "isExtendedPartnerConfigEnabled", (String) null, (Bundle) null);
            } catch (IllegalArgumentException | SecurityException unused) {
                Log.w("c", "SetupWizard extended partner configs supporting status unknown; return as false.");
                f12787d = null;
                return false;
            }
        }
        Bundle bundle = f12787d;
        return bundle != null && bundle.getBoolean("isExtendedPartnerConfigEnabled", false);
    }

    public final boolean b(Context context, a aVar, boolean z2) {
        if (aVar.f12785h != 2) {
            throw new IllegalArgumentException("Not a bool resource");
        }
        EnumMap enumMap = this.f12798b;
        if (enumMap.containsKey(aVar)) {
            return ((Boolean) enumMap.get(aVar)).booleanValue();
        }
        try {
            d dVarI = i(context, aVar.f12784e);
            z2 = dVarI.f12802d.getBoolean(dVarI.f12801c);
            enumMap.put(aVar, Boolean.valueOf(z2));
            return z2;
        } catch (Resources.NotFoundException | NullPointerException unused) {
            return z2;
        }
    }

    public final int c(Context context, a aVar) {
        if (aVar.f12785h != 3) {
            throw new IllegalArgumentException("Not a color resource");
        }
        EnumMap enumMap = this.f12798b;
        if (enumMap.containsKey(aVar)) {
            return ((Integer) enumMap.get(aVar)).intValue();
        }
        int color = 0;
        try {
            d dVarI = i(context, aVar.f12784e);
            Resources resources = dVarI.f12802d;
            int i6 = dVarI.f12801c;
            TypedValue typedValue = new TypedValue();
            resources.getValue(i6, typedValue, true);
            if (typedValue.type == 1 && typedValue.data == 0) {
                return 0;
            }
            color = resources.getColor(i6, null);
            enumMap.put(aVar, Integer.valueOf(color));
            return color;
        } catch (NullPointerException unused) {
            return color;
        }
    }

    public final float e(Context context, a aVar, float f10) {
        if (aVar.f12785h != 6) {
            throw new IllegalArgumentException("Not a dimension resource");
        }
        EnumMap enumMap = this.f12798b;
        if (enumMap.containsKey(aVar)) {
            return ((TypedValue) enumMap.get(aVar)).getDimension(context.getResources().getDisplayMetrics());
        }
        try {
            d dVarI = i(context, aVar.f12784e);
            Resources resources = dVarI.f12802d;
            int i6 = dVarI.f12801c;
            f10 = resources.getDimension(i6);
            enumMap.put(aVar, k(resources, i6));
            return ((TypedValue) enumMap.get(aVar)).getDimension(context.getResources().getDisplayMetrics());
        } catch (Resources.NotFoundException | NullPointerException unused) {
            return f10;
        }
    }

    public final Drawable f(Context context, a aVar) {
        if (aVar.f12785h != 4) {
            throw new IllegalArgumentException("Not a drawable resource");
        }
        EnumMap enumMap = this.f12798b;
        if (enumMap.containsKey(aVar)) {
            return (Drawable) enumMap.get(aVar);
        }
        Drawable drawable = null;
        try {
            d dVarI = i(context, aVar.f12784e);
            Resources resources = dVarI.f12802d;
            int i6 = dVarI.f12801c;
            TypedValue typedValue = new TypedValue();
            resources.getValue(i6, typedValue, true);
            if (typedValue.type == 1 && typedValue.data == 0) {
                return null;
            }
            drawable = resources.getDrawable(i6, null);
            enumMap.put(aVar, drawable);
            return drawable;
        } catch (Resources.NotFoundException | NullPointerException unused) {
            return drawable;
        }
    }

    public final float g(Context context, a aVar) {
        if (aVar.f12785h != 7) {
            throw new IllegalArgumentException("Not a fraction resource");
        }
        EnumMap enumMap = this.f12798b;
        if (enumMap.containsKey(aVar)) {
            return ((Float) enumMap.get(aVar)).floatValue();
        }
        try {
            d dVarI = i(context, aVar.f12784e);
            float fraction = dVarI.f12802d.getFraction(dVarI.f12801c, 1, 1);
            try {
                enumMap.put(aVar, Float.valueOf(fraction));
                return fraction;
            } catch (Resources.NotFoundException | NullPointerException unused) {
                return fraction;
            }
        } catch (Resources.NotFoundException | NullPointerException unused2) {
            return 0.0f;
        }
    }

    public final int h(Context context, a aVar) {
        if (aVar.f12785h != 1) {
            throw new IllegalArgumentException("Not a integer resource");
        }
        EnumMap enumMap = this.f12798b;
        if (enumMap.containsKey(aVar)) {
            return ((Integer) enumMap.get(aVar)).intValue();
        }
        try {
            d dVarI = i(context, aVar.f12784e);
            int integer = dVarI.f12802d.getInteger(dVarI.f12801c);
            try {
                enumMap.put(aVar, Integer.valueOf(integer));
                return integer;
            } catch (Resources.NotFoundException | NullPointerException unused) {
                return integer;
            }
        } catch (Resources.NotFoundException | NullPointerException unused2) {
            return 0;
        }
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0054  */
    public final d i(Context context, String str) {
        boolean z2;
        Bundle bundle;
        Bundle bundle2 = this.f12797a.getBundle(str);
        Bundle bundle3 = this.f12797a.getBundle("fallbackConfig");
        if (bundle3 != null) {
            bundle2.putBundle("fallbackConfig", bundle3.getBundle(str));
        }
        d dVarA = d.a(bundle2, context);
        Bundle bundle4 = f12788e;
        if (bundle4 == null || bundle4.isEmpty()) {
            try {
                Bundle bundleCall = context.getContentResolver().call(d(context), "IsMaterialYouStyleEnabled", (String) null, (Bundle) null);
                f12788e = bundleCall;
                if (bundleCall != null) {
                    bundleCall.isEmpty();
                }
                bundle = f12788e;
                if (bundle == null && bundle.getBoolean("IsMaterialYouStyleEnabled", false)) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            } catch (IllegalArgumentException | SecurityException unused) {
                Log.w("c", "SetupWizard Material You configs supporting status unknown; return as false.");
                f12788e = null;
            }
        } else {
            bundle = f12788e;
            if (bundle == null) {
                z2 = false;
            } else {
                z2 = false;
            }
        }
        if (z2) {
            try {
                String str2 = dVarA.f12799a;
                Resources resources = dVarA.f12802d;
                if (TopTaskUseCase.GOOGLE_SETUP_WIZARD_PACKAGE_NAME.equals(str2)) {
                    String resourceTypeName = resources.getResourceTypeName(dVarA.f12801c);
                    String strConcat = dVarA.f12800b.concat("_material_you");
                    int identifier = resources.getIdentifier(strConcat, resourceTypeName, str2);
                    if (identifier != 0) {
                        Log.i("c", "use material you resource:" + strConcat);
                        dVarA = new d(str2, strConcat, identifier, resources);
                    }
                }
            } catch (Resources.NotFoundException unused2) {
            }
        }
        Resources resources2 = dVarA.f12802d;
        Configuration configuration = resources2.getConfiguration();
        if (!n(context)) {
            int i6 = configuration.uiMode;
            if ((i6 & 48) == 32) {
                configuration.uiMode = (i6 & (-49)) | 16;
                resources2.updateConfiguration(configuration, resources2.getDisplayMetrics());
            }
        }
        return dVarA;
    }

    public final String j(Context context, a aVar) {
        if (aVar.f12785h != 5) {
            throw new IllegalArgumentException("Not a string resource");
        }
        EnumMap enumMap = this.f12798b;
        if (enumMap.containsKey(aVar)) {
            return (String) enumMap.get(aVar);
        }
        try {
            d dVarI = i(context, aVar.f12784e);
            String string = dVarI.f12802d.getString(dVarI.f12801c);
            try {
                enumMap.put(aVar, string);
                return string;
            } catch (NullPointerException unused) {
                return string;
            }
        } catch (NullPointerException unused2) {
            return null;
        }
    }

    public final boolean l() {
        Bundle bundle = this.f12797a;
        return (bundle == null || bundle.isEmpty()) ? false : true;
    }

    public final boolean m(a aVar) {
        return l() && this.f12797a.containsKey(aVar.f12784e);
    }
}
