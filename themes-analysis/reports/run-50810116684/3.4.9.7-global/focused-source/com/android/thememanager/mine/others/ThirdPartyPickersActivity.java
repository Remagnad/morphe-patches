package com.android.thememanager.mine.others;

import android.R;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.view.Window;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.q0;
import com.android.thememanager.basemodule.router.app.ActivityTrimService;
import com.android.thememanager.basemodule.utils.b1;
import com.android.thememanager.basemodule.utils.o;
import com.miui.miapm.block.core.LifeCycleRecorder;
import com.miui.miapm.block.core.MethodRecorder;
import com.miui.miapm.record.EventRecorder;
import miui.app.constants.ThemeManagerConstants;
import miuix.appcompat.app.AppCompatActivity;
import miuix.appcompat.app.r1;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes8.dex */
public class ThirdPartyPickersActivity extends AppCompatActivity implements ThemeManagerConstants {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f71519b = "extra_resource_code";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String f71520c = "extra_is_from_settings";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final String f71521d = "extra_requeset_code";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final String f71522e = "extra_resolve_info_list";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private boolean f71523a;

    private void setImmersiveMode() {
        MethodRecorder.i(12283);
        if (Build.VERSION.SDK_INT < 35) {
            MethodRecorder.o(12283);
        } else {
            r1.a(this);
            MethodRecorder.o(12283);
        }
    }

    @Override // miuix.appcompat.app.AppCompatActivity, android.app.Activity
    public void finish() {
        MethodRecorder.i(12282);
        super.finish();
        if (!this.f71523a && !b1.w()) {
            overridePendingTransition(R.anim.fade_in, com.android.thememanager.mine.c.a.D1);
        }
        ((ActivityTrimService) com.alibaba.android.arouter.launcher.a.j().p(ActivityTrimService.class)).Z(true);
        MethodRecorder.o(12282);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // miuix.appcompat.app.AppCompatActivity, androidx.fragment.app.q, androidx.activity.l, androidx.core.app.m, android.app.Activity
    public void onCreate(Bundle bundle) {
        Window window;
        EventRecorder.a(2, "com/android/thememanager/mine/others/ThirdPartyPickersActivity", "onCreate");
        MethodRecorder.i(12280);
        LifeCycleRecorder.onTraceBegin(2, "com/android/thememanager/mine/others/ThirdPartyPickersActivity", "onCreate");
        setImmersiveMode();
        if (com.android.thememanager.basemodule.utils.device.a.u0()) {
            setTheme(com.android.thememanager.mine.c.t.Ld);
            if (Build.VERSION.SDK_INT >= 35 && (window = getWindow()) != null) {
                window.setNavigationBarColor(getResources().getColor(h3.b.f.MV));
            }
        }
        ((ActivityTrimService) com.alibaba.android.arouter.launcher.a.j().p(ActivityTrimService.class)).Z(false);
        super.onCreate(bundle);
        Intent intent = getIntent();
        this.f71523a = intent.getBooleanExtra(f71520c, false);
        String stringExtra = intent.getStringExtra(f71519b);
        if (stringExtra == null) {
            finish();
            LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/mine/others/ThirdPartyPickersActivity", "onCreate");
            MethodRecorder.o(12280);
            return;
        }
        if (stringExtra.equals("ringtone")) {
            getAppCompatActionBar().y0(com.android.thememanager.mine.c.s.FF);
            getAppCompatActionBar().d3(false);
        } else {
            int iN = o.n(stringExtra);
            if (iN != 0) {
                getAppCompatActionBar().z0(getString(com.android.thememanager.mine.c.s.dN, getString(iN)));
                getAppCompatActionBar().d3(false);
            }
        }
        FragmentManager supportFragmentManager = getSupportFragmentManager();
        q0 q0VarU = supportFragmentManager.u();
        if (supportFragmentManager.r0(R.id.content) == null) {
            q0VarU.y(R.id.content, new d());
        }
        q0VarU.n();
        LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/mine/others/ThirdPartyPickersActivity", "onCreate");
        MethodRecorder.o(12280);
    }

    @Override // androidx.fragment.app.q, android.app.Activity
    protected void onResume() {
        EventRecorder.a(2, "com/android/thememanager/mine/others/ThirdPartyPickersActivity", "onResume");
        MethodRecorder.i(12281);
        LifeCycleRecorder.onTraceBegin(2, "com/android/thememanager/mine/others/ThirdPartyPickersActivity", "onResume");
        super.onResume();
        setImmersiveMode();
        LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/mine/others/ThirdPartyPickersActivity", "onResume");
        MethodRecorder.o(12281);
    }
}
