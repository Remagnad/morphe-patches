package com.android.thememanager.activity;

import android.R;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.text.TextUtils;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.n0;
import com.android.thememanager.activity.detail.theme.OnlineThemeDetailActivity;
import com.android.thememanager.basemodule.model.DataGroup;
import com.android.thememanager.basemodule.model.ResourceContext;
import com.android.thememanager.basemodule.resource.model.Resource;
import com.android.thememanager.basemodule.ui.BaseActivity;
import com.android.thememanager.basemodule.ui.BaseFragment;
import com.android.thememanager.basemodule.utils.z1;
import com.android.thememanager.theme.card.ImmersiveCardActivity;
import com.android.thememanager.util.ThemeIntentFlattenUtils;
import com.android.thememanager.util.l0;
import com.android.thememanager.util.w0;
import com.android.thememanager.util.z0;
import com.android.thememanager.view.ResourceOperationView;
import com.miui.miapm.block.core.LifeCycleRecorder;
import com.miui.miapm.block.core.MethodRecorder;
import com.miui.miapm.record.EventRecorder;
import java.util.ArrayList;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes2.dex */
public class ThemeDetailActivity extends BaseActivity implements com.android.thememanager.basemodule.resource.constants.e {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    protected ThemeIntentFlattenUtils.LaunchSource f35494o = ThemeIntentFlattenUtils.LaunchSource.FROM_UNKOWN;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    protected com.android.thememanager.basemodule.controller.r f35495p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private b f35496q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    protected com.android.thememanager.util.h f35497r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    protected BaseFragment f35498s;

    static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f35499a;

        static {
            int[] iArr = new int[ThemeIntentFlattenUtils.LaunchSource.valuesCustom().length];
            f35499a = iArr;
            try {
                iArr[ThemeIntentFlattenUtils.LaunchSource.FROM_EXTERNAL_LOCAL_URI.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f35499a[ThemeIntentFlattenUtils.LaunchSource.FROM_EXTERNAL_ONLINE_URI.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f35499a[ThemeIntentFlattenUtils.LaunchSource.FROM_EXCHANGE_ACTION.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    protected interface b {
        void G0(boolean z10);

        void a0();

        boolean s0();
    }

    protected interface c {
        boolean a(ThemeDetailActivity themeDetailActivity);
    }

    private Resource D1(Intent intent) {
        MethodRecorder.i(15201);
        Resource resource = new Resource();
        Uri data = intent.getData();
        String stringExtra = null;
        if (data != null) {
            ThemeIntentFlattenUtils.LaunchSource launchSource = this.f35494o;
            if (launchSource == ThemeIntentFlattenUtils.LaunchSource.FROM_EXTERNAL_ONLINE_URI) {
                Matcher matcher = Pattern.compile(a3.e.M7).matcher(data.getPath());
                matcher.find();
                try {
                    stringExtra = matcher.group();
                } catch (IllegalStateException unused) {
                }
            } else if (launchSource == ThemeIntentFlattenUtils.LaunchSource.FROM_INTERNAL_LOCAL_JUMP_TO_ONLINE) {
                stringExtra = data.getFragment();
            }
        } else if (intent.hasExtra(a3.c.f167j0)) {
            stringExtra = intent.getStringExtra(a3.c.f167j0);
        }
        resource.setOnlineId(stringExtra);
        MethodRecorder.o(15201);
        return resource;
    }

    private void H1(Intent intent) {
        Resource resourceD1;
        MethodRecorder.i(15200);
        Intent intent2 = getIntent();
        if (J1()) {
            resourceD1 = this.f35495p.a().f(intent2.getData().getFragment());
            if (resourceD1 != null) {
                ArrayList arrayList = new ArrayList();
                DataGroup dataGroup = new DataGroup();
                dataGroup.add(resourceD1);
                arrayList.add(dataGroup);
                com.android.thememanager.basemodule.controller.a.d().p(arrayList);
                intent.putExtra(a3.c.f177m0, 0);
                intent.putExtra(a3.c.f181n0, 0);
                intent.putExtra(a3.c.O0, 1);
            }
        } else if (com.android.thememanager.basemodule.resource.e.f40967m.equals(intent2.getAction()) || intent2.hasExtra(a3.c.f167j0)) {
            resourceD1 = D1(intent2);
        } else {
            int intExtra = intent2.getIntExtra(a3.c.f177m0, 0);
            resourceD1 = (Resource) com.android.thememanager.basemodule.utils.z.e((DataGroup) com.android.thememanager.basemodule.utils.z.e(com.android.thememanager.basemodule.controller.a.d().j(), intExtra), intent2.getIntExtra(a3.c.f181n0, 0));
        }
        if (resourceD1 != null) {
            intent.putExtra(a3.c.f167j0, resourceD1.getOnlineId());
        }
        MethodRecorder.o(15200);
    }

    private boolean J1() {
        MethodRecorder.i(15213);
        boolean z10 = this.f35494o == ThemeIntentFlattenUtils.LaunchSource.FROM_EXTERNAL_LOCAL_URI && TextUtils.equals("theme", this.f41159f.getResourceCode());
        MethodRecorder.o(15213);
        return z10;
    }

    private boolean N1(Intent intent) {
        MethodRecorder.i(15202);
        if (intent == null || !intent.hasExtra(a3.c.K2)) {
            MethodRecorder.o(15202);
            return false;
        }
        boolean booleanExtra = intent.getBooleanExtra(a3.c.K2, false);
        MethodRecorder.o(15202);
        return booleanExtra;
    }

    private boolean O1() {
        MethodRecorder.i(15203);
        if (getIntent().getComponent() != null && getIntent().getComponent().getClassName().equals(WallpaperDetailActivity.class.getName())) {
            MethodRecorder.o(15203);
            return false;
        }
        if (K1()) {
            MethodRecorder.o(15203);
            return true;
        }
        MethodRecorder.o(15203);
        return false;
    }

    protected void C1() {
        MethodRecorder.i(15199);
        MethodRecorder.o(15199);
    }

    public ThemeIntentFlattenUtils.LaunchSource E1() {
        MethodRecorder.i(15207);
        ThemeIntentFlattenUtils.LaunchSource launchSource = this.f35494o;
        MethodRecorder.o(15207);
        return launchSource;
    }

    protected BaseFragment F1() {
        MethodRecorder.i(15211);
        LocalResourceDetailFragment localResourceDetailFragment = new LocalResourceDetailFragment();
        MethodRecorder.o(15211);
        return localResourceDetailFragment;
    }

    protected w0 G1(ResourceContext resourceContext, l0 l0Var) {
        MethodRecorder.i(15214);
        w0 w0Var = new w0(this, resourceContext, l0Var);
        MethodRecorder.o(15214);
        return w0Var;
    }

    protected boolean I1() {
        MethodRecorder.i(15206);
        ThemeIntentFlattenUtils.LaunchSource launchSourceA = ThemeIntentFlattenUtils.a(getIntent());
        this.f35494o = launchSourceA;
        boolean z10 = (launchSourceA == null || launchSourceA == ThemeIntentFlattenUtils.LaunchSource.FROM_UNKOWN) ? false : true;
        if (z10) {
            String resourceCode = this.f41159f.getResourceCode();
            if (this.f35494o == ThemeIntentFlattenUtils.LaunchSource.FROM_EXTERNAL_LOCAL_URI && !"theme".equals(resourceCode) && !com.android.thememanager.basemodule.resource.a.g(resourceCode) && !"miwallpaper".equals(resourceCode)) {
                L1("theme");
            }
            z1.N(this, resourceCode);
        }
        MethodRecorder.o(15206);
        return z10;
    }

    protected boolean K1() {
        MethodRecorder.i(15212);
        boolean z10 = this.f35494o.isOnlineResourceSet() || J1();
        MethodRecorder.o(15212);
        return z10;
    }

    public void L1(String str) {
        MethodRecorder.i(15215);
        this.f41159f = com.android.thememanager.basemodule.controller.a.d().f().e(str);
        this.f35495p = com.android.thememanager.basemodule.controller.a.d().f().l(this.f41159f);
        b bVar = this.f35496q;
        if (bVar != null) {
            bVar.a0();
        }
        MethodRecorder.o(15215);
    }

    protected void M1(ResourceOperationView resourceOperationView, Resource resource) {
        MethodRecorder.i(15218);
        if ("alarmscreen".equals(this.f41159f.getResourceCode())) {
            if (this.f35497r == null) {
                this.f35497r = new com.android.thememanager.util.h(this);
            }
            this.f35497r.q();
            this.f35497r.i(resourceOperationView.j(), resource, this.f41159f);
        }
        MethodRecorder.o(15218);
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity
    protected String U0() {
        MethodRecorder.i(15216);
        String stringExtra = getIntent().getStringExtra(a3.c.f204t0);
        if (TextUtils.isEmpty(stringExtra)) {
            int i10 = a.f35499a[E1().ordinal()];
            if (i10 == 1) {
                stringExtra = com.android.thememanager.basemodule.analysis.a.Qg;
            } else if (i10 == 2) {
                stringExtra = com.android.thememanager.basemodule.analysis.a.Rg;
            } else if (i10 == 3) {
                stringExtra = com.android.thememanager.basemodule.analysis.a.Wg;
            }
            if (TextUtils.isEmpty(stringExtra)) {
                stringExtra = super.U0();
            }
            if (TextUtils.isEmpty(stringExtra)) {
                stringExtra = "unknown";
            }
        }
        MethodRecorder.o(15216);
        return stringExtra;
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity
    protected int Y0() {
        MethodRecorder.i(15208);
        MethodRecorder.o(15208);
        return 0;
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity
    public String h1() {
        MethodRecorder.i(15205);
        MethodRecorder.o(15205);
        return com.android.thememanager.basemodule.analysis.a.wh;
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity, androidx.activity.ComponentActivity, android.app.Activity
    public void onBackPressed() {
        MethodRecorder.i(15209);
        b bVar = this.f35496q;
        if (bVar != null && !bVar.s0()) {
            super.onBackPressed();
        }
        MethodRecorder.o(15209);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.android.thememanager.basemodule.ui.BaseActivity, miuix.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        EventRecorder.a(2, "com/android/thememanager/activity/ThemeDetailActivity", "onCreate");
        MethodRecorder.i(15198);
        LifeCycleRecorder.onTraceBegin(2, "com/android/thememanager/activity/ThemeDetailActivity", "onCreate");
        z0.c(this);
        ThemeIntentFlattenUtils.b(getIntent());
        C1();
        requestExtraWindowFeature(9);
        o1();
        this.f35495p = com.android.thememanager.basemodule.controller.a.d().f().l(this.f41159f);
        if (!I1()) {
            finish();
        }
        super.onCreate(bundle);
        Intent intent = getIntent();
        if (N1(intent)) {
            Intent intent2 = new Intent(this, (Class<?>) ImmersiveCardActivity.class);
            Uri data = intent.getData();
            if (data != null) {
                String queryParameter = data.getQueryParameter(a3.h.f587xd);
                if (!TextUtils.isEmpty(queryParameter)) {
                    intent2.putExtra(a3.c.H2, Integer.valueOf(queryParameter));
                }
            }
            startActivity(intent2);
            finish();
            LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/activity/ThemeDetailActivity", "onCreate");
            MethodRecorder.o(15198);
            return;
        }
        if (O1()) {
            Intent intent3 = new Intent(getIntent());
            intent3.setClass(this, OnlineThemeDetailActivity.class);
            H1(intent3);
            startActivity(intent3);
            finish();
            LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/activity/ThemeDetailActivity", "onCreate");
            MethodRecorder.o(15198);
            return;
        }
        FragmentManager supportFragmentManager = getSupportFragmentManager();
        Fragment fragmentS0 = supportFragmentManager.s0("DetailFragment");
        Object obj = fragmentS0;
        if (fragmentS0 == null) {
            BaseFragment baseFragmentF1 = F1();
            n0 n0VarU = supportFragmentManager.u();
            n0VarU.D(R.id.content, baseFragmentF1, "DetailFragment");
            n0VarU.q();
            obj = baseFragmentF1;
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append("fragment show : ");
        sb2.append(obj != null ? obj.getClass() : null);
        l7.a.r(sb2.toString());
        BaseFragment baseFragment = (BaseFragment) obj;
        this.f35498s = baseFragment;
        this.f35496q = (b) obj;
        if (getIntent().hasExtra(a3.c.f151f0)) {
            Bundle bundle2 = new Bundle();
            bundle2.putInt(a3.c.f151f0, getIntent().getIntExtra(a3.c.f151f0, 1));
            baseFragment.O1(bundle2);
        }
        LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/activity/ThemeDetailActivity", "onCreate");
        MethodRecorder.o(15198);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        EventRecorder.a(2, "com/android/thememanager/activity/ThemeDetailActivity", "onPause");
        MethodRecorder.i(15217);
        LifeCycleRecorder.onTraceBegin(2, "com/android/thememanager/activity/ThemeDetailActivity", "onPause");
        super.onPause();
        com.android.thememanager.util.h hVar = this.f35497r;
        if (hVar != null) {
            hVar.q();
        }
        LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/activity/ThemeDetailActivity", "onPause");
        MethodRecorder.o(15217);
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z10) {
        MethodRecorder.i(15204);
        super.onWindowFocusChanged(z10);
        b bVar = this.f35496q;
        if (bVar != null) {
            bVar.G0(z10);
        }
        MethodRecorder.o(15204);
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity
    public boolean p1() {
        MethodRecorder.i(15220);
        MethodRecorder.o(15220);
        return false;
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity
    protected boolean r1() {
        MethodRecorder.i(15219);
        MethodRecorder.o(15219);
        return false;
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity
    public boolean s1() {
        MethodRecorder.i(15210);
        MethodRecorder.o(15210);
        return false;
    }
}
