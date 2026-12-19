package hk;

import android.content.Context;
import android.content.res.Configuration;
import android.provider.Settings;
import android.util.Log;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class f {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static volatile f f13875d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Context f13876a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Context f13877b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f13878c = 1.0f;

    public static f b() {
        if (f13875d == null) {
            synchronized (f.class) {
                if (f13875d == null) {
                    f13875d = new f();
                }
            }
        }
        return f13875d;
    }

    public final Context a() {
        Context context = this.f13877b;
        return context == null ? this.f13876a : context;
    }

    public final void c(Context context) {
        this.f13876a = context;
        if (xj.a.f25724j) {
            Configuration configuration = new Configuration(this.f13876a.getResources().getConfiguration());
            if (y.j(context)) {
                configuration.smallestScreenWidthDp = l1.b.a().f16645b;
                this.f13878c = this.f13876a.getResources().getConfiguration().smallestScreenWidthDp / l1.b.a().f16645b;
            } else {
                configuration.smallestScreenWidthDp = l1.b.a().f16644a;
                float f10 = this.f13876a.getResources().getConfiguration().smallestScreenWidthDp / l1.b.a().f16644a;
                this.f13878c = f10;
                this.f13878c = f10 * xj.a.f25732r;
            }
            Context contextCreateConfigurationContext = this.f13876a.createConfigurationContext(configuration);
            this.f13877b = contextCreateConfigurationContext;
            contextCreateConfigurationContext.setTheme(R.style.SettingsTheme);
            int iC = j.c(this.f13877b) - j.f(this.f13877b);
            int iB = ((context.getResources().getConfiguration().orientation == 1 || y.j(context)) ? j.b(this.f13877b) : j.e(this.f13877b)) - j.f(this.f13877b);
            Settings.Global.putInt(context.getContentResolver(), "edge_panel_height", iB);
            Settings.Global.putInt(context.getContentResolver(), "edge_panel_scaled_height", (int) (iB * this.f13878c));
            Settings.Global.putInt(context.getContentResolver(), "edge_panel_width", iC);
            Settings.Global.putInt(context.getContentResolver(), "edge_panel_scaled_width", (int) (iC * this.f13878c));
        } else {
            Settings.Global.putInt(context.getContentResolver(), "edge_panel_height", context.getResources().getDimensionPixelSize(R.dimen.default_edge_height));
            Settings.Global.putInt(context.getContentResolver(), "edge_panel_width", this.f13876a.getResources().getDimensionPixelSize(R.dimen.default_wide_edge_width));
            Context context2 = this.f13876a;
            Context contextCreateConfigurationContext2 = context2.createConfigurationContext(context2.getResources().getConfiguration());
            this.f13877b = contextCreateConfigurationContext2;
            contextCreateConfigurationContext2.setTheme(R.style.SettingsTheme);
        }
        Log.i("Edge.CocktailContextUtils", "Device SW - " + this.f13876a.getResources().getConfiguration().smallestScreenWidthDp + ", Cover SW - " + l1.b.a().f16645b + ", SW - " + l1.b.a().f16644a);
    }
}
