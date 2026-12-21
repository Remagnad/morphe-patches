package com.android.thememanager.mine.others;

import android.R;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.view.Window;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.n0;
import com.android.thememanager.basemodule.router.app.ActivityTrimService;
import com.android.thememanager.basemodule.utils.e;
import com.android.thememanager.basemodule.utils.k0;
import com.miui.miapm.block.core.LifeCycleRecorder;
import com.miui.miapm.block.core.MethodRecorder;
import com.miui.miapm.record.EventRecorder;
import miui.app.constants.ThemeManagerConstants;
import miuix.appcompat.app.AppCompatActivity;

/* JADX INFO: loaded from: classes4.dex */
public class ThirdPartyPickersActivity extends AppCompatActivity implements ThemeManagerConstants {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f51744b = "extra_resource_code";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String f51745c = "extra_is_from_settings";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final String f51746d = "extra_requeset_code";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final String f51747e = "extra_resolve_info_list";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private boolean f51748a;

    @Override // miuix.appcompat.app.AppCompatActivity, android.app.Activity
    public void finish() {
        MethodRecorder.i(9971);
        super.finish();
        if (!this.f51748a && !k0.u()) {
            overridePendingTransition(R.anim.fade_in, com.android.thememanager.mine.c.a.B1);
        }
        ((ActivityTrimService) com.alibaba.android.arouter.launcher.a.j().p(ActivityTrimService.class)).T(true);
        MethodRecorder.o(9971);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // miuix.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        Window window;
        EventRecorder.a(2, "com/android/thememanager/mine/others/ThirdPartyPickersActivity", "onCreate");
        MethodRecorder.i(9970);
        LifeCycleRecorder.onTraceBegin(2, "com/android/thememanager/mine/others/ThirdPartyPickersActivity", "onCreate");
        if (com.android.thememanager.basemodule.utils.device.a.m0()) {
            setTheme(com.android.thememanager.mine.c.t.Nc);
            if (Build.VERSION.SDK_INT >= 35 && (window = getWindow()) != null) {
                window.setNavigationBarColor(getResources().getColor(w2.b.f.OP));
            }
        }
        ((ActivityTrimService) com.alibaba.android.arouter.launcher.a.j().p(ActivityTrimService.class)).T(false);
        super.onCreate(bundle);
        Intent intent = getIntent();
        this.f51748a = intent.getBooleanExtra(f51745c, false);
        String stringExtra = intent.getStringExtra(f51744b);
        if (stringExtra == null) {
            finish();
            LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/mine/others/ThirdPartyPickersActivity", "onCreate");
            MethodRecorder.o(9970);
            return;
        }
        if (stringExtra.equals("ringtone")) {
            getAppCompatActionBar().y0(com.android.thememanager.mine.c.s.Oy);
            getAppCompatActionBar().k2(false);
        } else {
            int iN = e.n(stringExtra);
            if (iN != 0) {
                getAppCompatActionBar().z0(getString(com.android.thememanager.mine.c.s.jF, getString(iN)));
                getAppCompatActionBar().k2(false);
            }
        }
        FragmentManager supportFragmentManager = getSupportFragmentManager();
        n0 n0VarU = supportFragmentManager.u();
        if (supportFragmentManager.r0(R.id.content) == null) {
            n0VarU.C(R.id.content, new ThirdPartyPickersFragment());
        }
        n0VarU.r();
        LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/mine/others/ThirdPartyPickersActivity", "onCreate");
        MethodRecorder.o(9970);
    }
}
