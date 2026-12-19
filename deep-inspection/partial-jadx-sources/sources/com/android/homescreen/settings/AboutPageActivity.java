package com.android.homescreen.settings;

import android.content.ActivityNotFoundException;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.LauncherApps;
import android.content.res.Configuration;
import android.graphics.PorterDuff;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.UserHandle;
import android.util.Log;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatButton;
import androidx.appcompat.widget.Toolbar;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import com.android.homescreen.settings.AboutPageActivity;
import com.android.homescreen.settings.OpenSourceLicenseActivity;
import com.google.android.material.appbar.AppBarLayout;
import com.google.android.material.appbar.CollapsingToolbarLayout;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.stub.ExtukManager;
import com.honeyspace.common.stub.SamsungAccountManager;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.util.PackageUtils;
import com.honeyspace.ui.common.util.SystemUIControlUtils;
import com.sec.android.app.launcher.R;
import f.b;
import gi.k;
import java.util.Arrays;
import java.util.concurrent.TimeUnit;
import k.e;
import mm.j;
import q4.d;
import q4.d1;
import q4.e1;
import q4.i;
import t5.f;
import y1.a;

/* JADX INFO: loaded from: classes.dex */
public final class AboutPageActivity extends i {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final /* synthetic */ int f4757q = 0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public a f4760m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Configuration f4761n;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public e1 f4763p;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f4758k = "AboutPageActivity";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final j f4759l = k.G(new d(this, 1));

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final cl.i f4762o = new cl.i();

    /* JADX WARN: Code duplicated, block: B:38:0x01b5 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:39:0x01b7  */
    public final void k(boolean z2) {
        final int i6 = 0;
        View viewInflate = getLayoutInflater().inflate(R.layout.about_page_layout, (ViewGroup) null, false);
        int i10 = R.id.about_page_contents;
        View viewK = f.k(R.id.about_page_contents, viewInflate);
        if (viewK != null) {
            int i11 = jl.a.f15707t;
            jl.a aVar = (jl.a) ViewDataBinding.bind(DataBindingUtil.getDefaultComponent(), viewK, R.layout.about_page_contents);
            CoordinatorLayout coordinatorLayout = (CoordinatorLayout) viewInflate;
            AppBarLayout appBarLayout = (AppBarLayout) f.k(R.id.app_bar, viewInflate);
            CollapsingToolbarLayout collapsingToolbarLayout = (CollapsingToolbarLayout) f.k(R.id.collapsing_app_bar, viewInflate);
            Toolbar toolbar = (Toolbar) f.k(R.id.toolbar, viewInflate);
            if (toolbar != null) {
                this.f4760m = new a(coordinatorLayout, aVar, coordinatorLayout, appBarLayout, collapsingToolbarLayout, toolbar);
                l(aVar.f15708e, R.dimen.about_page_app_name_size);
                l(aVar.f15709h, R.dimen.about_page_version_text_size);
                TextView textView = aVar.f15713l;
                l(textView, R.dimen.about_page_version_text_size);
                Button button = aVar.f15710i;
                l(button, R.dimen.about_page_button_text_size);
                aVar.c(Boolean.valueOf(ModelFeature.Companion.isTabletModel()));
                String string = getString(R.string.about_version);
                k.l(string, "getString(R.string.about_version)");
                final int i12 = 1;
                PackageUtils packageUtils = PackageUtils.INSTANCE;
                Context baseContext = getBaseContext();
                k.l(baseContext, "baseContext");
                String packageName = getPackageName();
                k.l(packageName, ParserConstants.ATTR_PACKAGE_NAME);
                String str = String.format(string, Arrays.copyOf(new Object[]{packageUtils.getVersionName(baseContext, packageName)}, 1));
                k.l(str, "format(format, *args)");
                textView.setText(str);
                final int i13 = 2;
                if (getResources().getConfiguration().orientation == 2) {
                    SystemUIControlUtils systemUIControlUtils = SystemUIControlUtils.INSTANCE;
                    Window window = getWindow();
                    k.l(window, "window");
                    systemUIControlUtils.hideStatusBar(window);
                } else {
                    SystemUIControlUtils systemUIControlUtils2 = SystemUIControlUtils.INSTANCE;
                    Window window2 = getWindow();
                    k.l(window2, "window");
                    systemUIControlUtils2.showStatusBar(window2);
                }
                AppCompatButton appCompatButton = aVar.f15718q;
                l(appCompatButton, R.dimen.about_page_button_text_size);
                appCompatButton.setOnClickListener(new View.OnClickListener(this) { // from class: q4.a

                    /* JADX INFO: renamed from: h, reason: collision with root package name */
                    public final /* synthetic */ AboutPageActivity f20498h;

                    {
                        this.f20498h = this;
                    }

                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        int i14 = i6;
                        AboutPageActivity aboutPageActivity = this.f20498h;
                        switch (i14) {
                            case 0:
                                int i15 = AboutPageActivity.f4757q;
                                gi.k.m(aboutPageActivity, "this$0");
                                Context applicationContext = aboutPageActivity.getApplicationContext();
                                gi.k.l(applicationContext, "applicationContext");
                                Intent intent = new Intent();
                                intent.setClassName("com.sec.android.app.samsungapps", "com.sec.android.app.samsungapps.Main");
                                intent.putExtra("directcall", true);
                                intent.putExtra("CallerType", 1);
                                intent.putExtra("GUID", aboutPageActivity.getPackageName());
                                intent.addFlags(335544352);
                                if (intent.resolveActivity(applicationContext.getPackageManager()) != null) {
                                    try {
                                        applicationContext.startActivity(intent);
                                    } catch (ActivityNotFoundException e3) {
                                        Log.e(aboutPageActivity.f4758k, e3.toString());
                                        return;
                                    }
                                }
                                break;
                            case 1:
                                int i16 = AboutPageActivity.f4757q;
                                gi.k.m(aboutPageActivity, "this$0");
                                aboutPageActivity.m();
                                break;
                            default:
                                int i17 = AboutPageActivity.f4757q;
                                gi.k.m(aboutPageActivity, "this$0");
                                Intent intent2 = new Intent(aboutPageActivity.getApplicationContext(), (Class<?>) OpenSourceLicenseActivity.class);
                                intent2.addFlags(536870912);
                                aboutPageActivity.startActivity(intent2);
                                break;
                        }
                    }
                });
                AppCompatButton appCompatButton2 = aVar.f15719r;
                l(appCompatButton2, R.dimen.about_page_button_text_size);
                appCompatButton2.setOnClickListener(new View.OnClickListener(this) { // from class: q4.a

                    /* JADX INFO: renamed from: h, reason: collision with root package name */
                    public final /* synthetic */ AboutPageActivity f20498h;

                    {
                        this.f20498h = this;
                    }

                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        int i14 = i12;
                        AboutPageActivity aboutPageActivity = this.f20498h;
                        switch (i14) {
                            case 0:
                                int i15 = AboutPageActivity.f4757q;
                                gi.k.m(aboutPageActivity, "this$0");
                                Context applicationContext = aboutPageActivity.getApplicationContext();
                                gi.k.l(applicationContext, "applicationContext");
                                Intent intent = new Intent();
                                intent.setClassName("com.sec.android.app.samsungapps", "com.sec.android.app.samsungapps.Main");
                                intent.putExtra("directcall", true);
                                intent.putExtra("CallerType", 1);
                                intent.putExtra("GUID", aboutPageActivity.getPackageName());
                                intent.addFlags(335544352);
                                if (intent.resolveActivity(applicationContext.getPackageManager()) != null) {
                                    try {
                                        applicationContext.startActivity(intent);
                                    } catch (ActivityNotFoundException e3) {
                                        Log.e(aboutPageActivity.f4758k, e3.toString());
                                        return;
                                    }
                                }
                                break;
                            case 1:
                                int i16 = AboutPageActivity.f4757q;
                                gi.k.m(aboutPageActivity, "this$0");
                                aboutPageActivity.m();
                                break;
                            default:
                                int i17 = AboutPageActivity.f4757q;
                                gi.k.m(aboutPageActivity, "this$0");
                                Intent intent2 = new Intent(aboutPageActivity.getApplicationContext(), (Class<?>) OpenSourceLicenseActivity.class);
                                intent2.addFlags(536870912);
                                aboutPageActivity.startActivity(intent2);
                                break;
                        }
                    }
                });
                button.setOnClickListener(new View.OnClickListener(this) { // from class: q4.a

                    /* JADX INFO: renamed from: h, reason: collision with root package name */
                    public final /* synthetic */ AboutPageActivity f20498h;

                    {
                        this.f20498h = this;
                    }

                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        int i14 = i13;
                        AboutPageActivity aboutPageActivity = this.f20498h;
                        switch (i14) {
                            case 0:
                                int i15 = AboutPageActivity.f4757q;
                                gi.k.m(aboutPageActivity, "this$0");
                                Context applicationContext = aboutPageActivity.getApplicationContext();
                                gi.k.l(applicationContext, "applicationContext");
                                Intent intent = new Intent();
                                intent.setClassName("com.sec.android.app.samsungapps", "com.sec.android.app.samsungapps.Main");
                                intent.putExtra("directcall", true);
                                intent.putExtra("CallerType", 1);
                                intent.putExtra("GUID", aboutPageActivity.getPackageName());
                                intent.addFlags(335544352);
                                if (intent.resolveActivity(applicationContext.getPackageManager()) != null) {
                                    try {
                                        applicationContext.startActivity(intent);
                                    } catch (ActivityNotFoundException e3) {
                                        Log.e(aboutPageActivity.f4758k, e3.toString());
                                        return;
                                    }
                                }
                                break;
                            case 1:
                                int i16 = AboutPageActivity.f4757q;
                                gi.k.m(aboutPageActivity, "this$0");
                                aboutPageActivity.m();
                                break;
                            default:
                                int i17 = AboutPageActivity.f4757q;
                                gi.k.m(aboutPageActivity, "this$0");
                                Intent intent2 = new Intent(aboutPageActivity.getApplicationContext(), (Class<?>) OpenSourceLicenseActivity.class);
                                intent2.addFlags(536870912);
                                aboutPageActivity.startActivity(intent2);
                                break;
                        }
                    }
                });
                a aVar2 = this.f4760m;
                if (aVar2 == null) {
                    k.Z("binding");
                    throw null;
                }
                setSupportActionBar((Toolbar) aVar2.f25915f);
                b supportActionBar = getSupportActionBar();
                if (supportActionBar != null) {
                    supportActionBar.n(true);
                    supportActionBar.r(false);
                    ColorDrawable colorDrawable = new ColorDrawable(getResources().getColor(R.color.home_settings_action_bar_color, null));
                    supportActionBar.l(colorDrawable);
                    supportActionBar.t(colorDrawable);
                }
                a aVar3 = this.f4760m;
                if (aVar3 == null) {
                    k.Z("binding");
                    throw null;
                }
                ((CoordinatorLayout) aVar3.f25912c).getViewTreeObserver().addOnGlobalLayoutListener(new e(4, this));
                LinearLayout linearLayout = aVar.f15712k;
                if (linearLayout != null) {
                    this.f4762o.getClass();
                    cl.i.a(this, linearLayout);
                }
                a aVar4 = this.f4760m;
                if (aVar4 == null) {
                    k.Z("binding");
                    throw null;
                }
                setContentView((CoordinatorLayout) aVar4.f25910a);
                j jVar = this.f4759l;
                Object value = jVar.getValue();
                k.l(value, "<get-sharedPrefs>(...)");
                int i14 = ((SharedPreferences) value).getInt("com.sec.android.app.launcher.update_result_code.pref", -1);
                Log.i(this.f4758k, android.support.v4.media.e.l("Restored samsung Apps access result code : ", i14));
                if (z2) {
                    if (packageUtils.isAppEnabled(this, "com.sec.android.app.samsungapps")) {
                        long jCurrentTimeMillis = System.currentTimeMillis();
                        Object value2 = jVar.getValue();
                        k.l(value2, "<get-sharedPrefs>(...)");
                        long j10 = ((SharedPreferences) value2).getLong("com.sec.android.app.launcher.update.pref", -1L);
                        if (!(j10 > jCurrentTimeMillis || j10 == -1 || jCurrentTimeMillis - j10 > TimeUnit.DAYS.toMillis(1L))) {
                            i6 = i14 != 1 ? 1 : 0;
                        }
                    } else if (i14 != 1) {
                    }
                    if (i6 != 0) {
                        m();
                        return;
                    }
                }
                n(Integer.valueOf(i14));
                return;
            }
            i10 = R.id.toolbar;
        }
        throw new NullPointerException("Missing required view with ID: ".concat(viewInflate.getResources().getResourceName(i10)));
    }

    public final void l(TextView textView, int i6) {
        if (textView != null) {
            float dimension = i6 != -1 ? getResources().getDimension(i6) : textView.getTextSize();
            float f10 = getResources().getConfiguration().fontScale;
            float f11 = dimension / f10;
            if (f10 > 1.3f) {
                textView.setTextSize(0, f11 * 1.3f);
            }
        }
    }

    public final void m() {
        if (this.f4763p == null) {
            Context baseContext = getBaseContext();
            k.l(baseContext, "baseContext");
            this.f4763p = new e1(baseContext);
        }
        e1 e1Var = this.f4763p;
        if (e1Var != null) {
            d dVar = new d(this, 0);
            Log.i(e1Var.f20525b, "startCheckUpdateAvailable");
            e1Var.f20530g = dVar;
            if (e1Var.f20529f == null) {
                e1Var.f20529f = new d1(e1Var, 0);
            }
            SamsungAccountManager samsungAccountManager = e1Var.f20526c;
            if (samsungAccountManager != null) {
                samsungAccountManager.setListener(e1Var.f20529f);
                samsungAccountManager.bindService(e1Var.f20524a);
            }
        }
    }

    public final void n(Integer num) {
        a aVar = this.f4760m;
        if (aVar == null) {
            k.Z("binding");
            throw null;
        }
        jl.a aVar2 = (jl.a) aVar.f25911b;
        aVar2.f15717p.setVisibility(8);
        boolean z2 = true;
        if ((num == null || num.intValue() != 1) && (num == null || num.intValue() != 0)) {
            z2 = false;
        }
        AppCompatButton appCompatButton = aVar2.f15719r;
        TextView textView = aVar2.f15709h;
        AppCompatButton appCompatButton2 = aVar2.f15718q;
        if (z2) {
            textView.setText(getString(R.string.about_already_installed));
            appCompatButton2.setVisibility(8);
            appCompatButton.setVisibility(8);
        } else if (num != null && num.intValue() == 2) {
            textView.setText(getString(R.string.about_new_version_exist));
            appCompatButton2.setText(getString(R.string.about_update));
            appCompatButton2.setVisibility(0);
            appCompatButton.setVisibility(8);
        } else {
            a aVar3 = this.f4760m;
            if (aVar3 == null) {
                k.Z("binding");
                throw null;
            }
            jl.a aVar4 = (jl.a) aVar3.f25911b;
            aVar4.f15709h.setText(getString(R.string.about_check_again_later));
            String string = getString(R.string.about_retry);
            AppCompatButton appCompatButton3 = aVar4.f15719r;
            appCompatButton3.setText(string);
            appCompatButton3.setVisibility(0);
            aVar4.f15718q.setVisibility(8);
        }
        Object value = this.f4759l.getValue();
        k.l(value, "<get-sharedPrefs>(...)");
        SharedPreferences.Editor editorEdit = ((SharedPreferences) value).edit();
        if (editorEdit != null) {
            editorEdit.putLong("com.sec.android.app.launcher.update.pref", System.currentTimeMillis());
            editorEdit.putInt("com.sec.android.app.launcher.update_result_code.pref", num != null ? num.intValue() : 0);
            editorEdit.apply();
        }
    }

    @Override // androidx.appcompat.app.a, androidx.activity.i, android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        k.m(configuration, "newConfig");
        super.onConfigurationChanged(configuration);
        Configuration configuration2 = this.f4761n;
        if (configuration2 == null) {
            k.Z("oldConfig");
            throw null;
        }
        if (configuration2.orientation != configuration.orientation) {
            k(false);
        }
        Configuration configuration3 = this.f4761n;
        if (configuration3 != null) {
            configuration3.setTo(configuration);
        } else {
            k.Z("oldConfig");
            throw null;
        }
    }

    @Override // q4.i, androidx.fragment.app.d0, androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        int color = getColor(R.color.about_page_bg_color);
        getWindow().setStatusBarColor(color);
        getWindow().getDecorView().setBackgroundColor(color);
        setTitle(R.string.about_home_screen);
        k(true);
        this.f4761n = new Configuration(getResources().getConfiguration());
        super.onCreate(bundle);
    }

    @Override // android.app.Activity
    public final boolean onCreateOptionsMenu(Menu menu) {
        if (menu == null) {
            return true;
        }
        getMenuInflater().inflate(R.menu.about_page_menu, menu);
        Drawable icon = menu.findItem(R.id.about_page_menu_action_app_info).getIcon();
        if (icon == null) {
            return true;
        }
        icon.mutate();
        icon.setColorFilter(getColor(R.color.about_page_app_info_icon_color), PorterDuff.Mode.SRC_ATOP);
        return true;
    }

    @Override // androidx.appcompat.app.a, androidx.fragment.app.d0, android.app.Activity
    public final void onDestroy() {
        super.onDestroy();
        e1 e1Var = this.f4763p;
        if (e1Var != null) {
            Log.i(e1Var.f20525b, "unbindService");
            SamsungAccountManager samsungAccountManager = e1Var.f20526c;
            Context context = e1Var.f20524a;
            if (samsungAccountManager != null) {
                samsungAccountManager.unbindService(context);
            }
            ExtukManager extukManager = e1Var.f20527d;
            if (extukManager != null) {
                extukManager.unbindService(context);
            }
            e1Var.f20526c = null;
            e1Var.f20527d = null;
            e1Var.f20528e = null;
            e1Var.f20529f = null;
            e1Var.f20530g = null;
        }
        this.f4763p = null;
    }

    @Override // q4.i, android.app.Activity
    public final boolean onOptionsItemSelected(MenuItem menuItem) {
        k.m(menuItem, ParserConstants.TAG_ITEM);
        int itemId = menuItem.getItemId();
        if (itemId == 16908332) {
            finish();
        } else {
            if (itemId != R.id.about_page_menu_action_app_info) {
                return super.onOptionsItemSelected(menuItem);
            }
            Object systemService = getApplicationContext().getSystemService("launcherapps");
            k.k(systemService, "null cannot be cast to non-null type android.content.pm.LauncherApps");
            ((LauncherApps) systemService).startAppDetailsActivity(new ComponentName(getPackageName(), getApplicationInfo().className), UserHandle.semOf(UserHandle.semGetMyUserId()), null, null);
        }
        return true;
    }
}
