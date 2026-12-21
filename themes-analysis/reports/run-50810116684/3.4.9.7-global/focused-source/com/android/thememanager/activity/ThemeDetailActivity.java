package com.android.thememanager.activity;

import android.R;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.text.TextUtils;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.q0;
import com.android.thememanager.activity.detail.theme.OnlineThemeDetailActivity;
import com.android.thememanager.basemodule.model.DataGroup;
import com.android.thememanager.basemodule.model.ResourceContext;
import com.android.thememanager.basemodule.resource.model.Resource;
import com.android.thememanager.basemodule.utils.o0;
import com.android.thememanager.basemodule.utils.w2;
import com.android.thememanager.theme.card.ImmersiveCardActivity;
import com.android.thememanager.util.c1;
import com.android.thememanager.util.f1;
import com.android.thememanager.util.p0;
import com.android.thememanager.util.r0;
import com.android.thememanager.view.ResourceOperationView;
import com.miui.miapm.block.core.LifeCycleRecorder;
import com.miui.miapm.block.core.MethodRecorder;
import com.miui.miapm.record.EventRecorder;
import java.util.ArrayList;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes6.dex */
public class ThemeDetailActivity extends com.android.thememanager.basemodule.ui.b implements com.android.thememanager.basemodule.resource.constants.e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected r0.a f52820a = r0.a.FROM_UNKOWN;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected com.android.thememanager.basemodule.controller.v f52821b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private b f52822c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected com.android.thememanager.util.h f52823d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected com.android.thememanager.basemodule.ui.c f52824e;

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f52825a;

        static {
            int[] iArr = new int[r0.a.valuesCustom().length];
            f52825a = iArr;
            try {
                iArr[r0.a.FROM_EXTERNAL_LOCAL_URI.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f52825a[r0.a.FROM_EXTERNAL_ONLINE_URI.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f52825a[r0.a.FROM_EXCHANGE_ACTION.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    protected interface b {
        void M(boolean hasFocus);

        void v();

        boolean w0();
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    protected interface c {
        boolean a(ThemeDetailActivity activity);
    }

    private Resource A0(Intent intent) {
        MethodRecorder.i(26601);
        Resource resource = new Resource();
        Uri data = intent.getData();
        String stringExtra = null;
        if (data != null) {
            r0.a aVar = this.f52820a;
            if (aVar == r0.a.FROM_EXTERNAL_ONLINE_URI) {
                Matcher matcher = Pattern.compile(l3.e.JN).matcher(data.getPath());
                matcher.find();
                try {
                    stringExtra = matcher.group();
                } catch (IllegalStateException unused) {
                }
            } else if (aVar == r0.a.FROM_INTERNAL_LOCAL_JUMP_TO_ONLINE) {
                stringExtra = data.getFragment();
            }
        } else if (intent.hasExtra(l3.c.JF)) {
            stringExtra = intent.getStringExtra(l3.c.JF);
        }
        resource.setOnlineId(stringExtra);
        MethodRecorder.o(26601);
        return resource;
    }

    private void E0(Intent newIntent) {
        Resource resourceA0;
        MethodRecorder.i(26600);
        Intent intent = getIntent();
        if (I0()) {
            resourceA0 = this.f52821b.a().f(intent.getData().getFragment());
            if (resourceA0 != null) {
                ArrayList arrayList = new ArrayList();
                DataGroup dataGroup = new DataGroup();
                dataGroup.add(resourceA0);
                arrayList.add(dataGroup);
                com.android.thememanager.basemodule.controller.a.e().r(arrayList);
                newIntent.putExtra(l3.c.LF, 0);
                newIntent.putExtra(l3.c.MF, 0);
                newIntent.putExtra(l3.c.nG, 1);
            }
        } else if (com.android.thememanager.basemodule.resource.f.f59367m.equals(intent.getAction()) || intent.hasExtra(l3.c.JF)) {
            resourceA0 = A0(intent);
        } else {
            int intExtra = intent.getIntExtra(l3.c.LF, 0);
            resourceA0 = (Resource) o0.e((DataGroup) o0.e(com.android.thememanager.basemodule.controller.a.e().l(), intExtra), intent.getIntExtra(l3.c.MF, 0));
        }
        if (resourceA0 != null) {
            newIntent.putExtra(l3.c.JF, resourceA0.getOnlineId());
        }
        MethodRecorder.o(26600);
    }

    private boolean I0() {
        MethodRecorder.i(26613);
        boolean z10 = this.f52820a == r0.a.FROM_EXTERNAL_LOCAL_URI && TextUtils.equals("theme", this.mResContext.getResourceCode());
        MethodRecorder.o(26613);
        return z10;
    }

    private boolean M0(Intent intent) {
        MethodRecorder.i(26602);
        if (intent == null || !intent.hasExtra(l3.c.iI)) {
            MethodRecorder.o(26602);
            return false;
        }
        boolean booleanExtra = intent.getBooleanExtra(l3.c.iI, false);
        MethodRecorder.o(26602);
        return booleanExtra;
    }

    private boolean N0() {
        MethodRecorder.i(26603);
        if (getIntent().getComponent() != null && getIntent().getComponent().getClassName().equals(WallpaperDetailActivity.class.getName())) {
            MethodRecorder.o(26603);
            return false;
        }
        if (J0()) {
            MethodRecorder.o(26603);
            return true;
        }
        MethodRecorder.o(26603);
        return false;
    }

    public r0.a B0() {
        MethodRecorder.i(26607);
        r0.a aVar = this.f52820a;
        MethodRecorder.o(26607);
        return aVar;
    }

    protected com.android.thememanager.basemodule.ui.c C0() {
        MethodRecorder.i(26611);
        s sVar = new s();
        MethodRecorder.o(26611);
        return sVar;
    }

    protected c1 D0(ResourceContext resContext, p0 notifyCallback) {
        MethodRecorder.i(26614);
        c1 c1Var = new c1(this, resContext, notifyCallback);
        MethodRecorder.o(26614);
        return c1Var;
    }

    protected boolean G0() {
        MethodRecorder.i(26606);
        r0.a aVarA = r0.a(getIntent());
        this.f52820a = aVarA;
        boolean z10 = (aVarA == null || aVarA == r0.a.FROM_UNKOWN) ? false : true;
        if (z10) {
            String resourceCode = this.mResContext.getResourceCode();
            if (this.f52820a == r0.a.FROM_EXTERNAL_LOCAL_URI && !"theme".equals(resourceCode) && !com.android.thememanager.basemodule.resource.a.g(resourceCode) && !"miwallpaper".equals(resourceCode)) {
                K0("theme");
            }
            w2.O(this, resourceCode);
        }
        MethodRecorder.o(26606);
        return z10;
    }

    protected boolean J0() {
        MethodRecorder.i(26612);
        boolean z10 = this.f52820a.isOnlineResourceSet() || I0();
        MethodRecorder.o(26612);
        return z10;
    }

    public void K0(String newCode) {
        MethodRecorder.i(26615);
        this.mResContext = com.android.thememanager.basemodule.controller.a.e().g().e(newCode);
        this.f52821b = com.android.thememanager.basemodule.controller.a.e().g().l(this.mResContext);
        b bVar = this.f52822c;
        if (bVar != null) {
            bVar.v();
        }
        MethodRecorder.o(26615);
    }

    protected void L0(ResourceOperationView opView, Resource res) {
        MethodRecorder.i(26618);
        if ("alarmscreen".equals(this.mResContext.getResourceCode())) {
            if (this.f52823d == null) {
                this.f52823d = new com.android.thememanager.util.h(this);
            }
            this.f52823d.q();
            this.f52823d.i(opView.j(), res, this.mResContext);
        }
        MethodRecorder.o(26618);
    }

    @Override // com.android.thememanager.basemodule.ui.b
    protected String computeEntryType() {
        MethodRecorder.i(26616);
        String stringExtra = getIntent().getStringExtra(l3.c.SF);
        if (TextUtils.isEmpty(stringExtra)) {
            int i10 = a.f52825a[B0().ordinal()];
            if (i10 == 1) {
                stringExtra = com.android.thememanager.basemodule.analysis.a.Sq;
            } else if (i10 == 2) {
                stringExtra = com.android.thememanager.basemodule.analysis.a.Tq;
            } else if (i10 == 3) {
                stringExtra = com.android.thememanager.basemodule.analysis.a.Yq;
            }
            if (TextUtils.isEmpty(stringExtra)) {
                stringExtra = super.computeEntryType();
            }
            if (TextUtils.isEmpty(stringExtra)) {
                stringExtra = "unknown";
            }
        }
        MethodRecorder.o(26616);
        return stringExtra;
    }

    @Override // com.android.thememanager.basemodule.ui.b
    protected int getContentViewResId() {
        MethodRecorder.i(26608);
        MethodRecorder.o(26608);
        return 0;
    }

    @Override // com.android.thememanager.basemodule.ui.b
    public String getPageTrackId() {
        MethodRecorder.i(26605);
        MethodRecorder.o(26605);
        return com.android.thememanager.basemodule.analysis.a.Br;
    }

    @Override // com.android.thememanager.basemodule.ui.b
    public boolean isCheckPermission() {
        MethodRecorder.i(26620);
        MethodRecorder.o(26620);
        return false;
    }

    @Override // com.android.thememanager.basemodule.ui.b
    protected boolean isNeedDisableTouchEvent() {
        MethodRecorder.i(26619);
        MethodRecorder.o(26619);
        return false;
    }

    @Override // com.android.thememanager.basemodule.ui.b
    public boolean isOnlinePage() {
        MethodRecorder.i(26610);
        MethodRecorder.o(26610);
        return false;
    }

    @Override // com.android.thememanager.basemodule.ui.b, androidx.activity.l, android.app.Activity
    public void onBackPressed() {
        MethodRecorder.i(26609);
        b bVar = this.f52822c;
        if (bVar != null && !bVar.w0()) {
            super.onBackPressed();
        }
        MethodRecorder.o(26609);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.android.thememanager.basemodule.ui.b, miuix.appcompat.app.AppCompatActivity, androidx.fragment.app.q, androidx.activity.l, androidx.core.app.m, android.app.Activity
    public void onCreate(Bundle bundle) {
        EventRecorder.a(2, "com/android/thememanager/activity/ThemeDetailActivity", "onCreate");
        MethodRecorder.i(26598);
        LifeCycleRecorder.onTraceBegin(2, "com/android/thememanager/activity/ThemeDetailActivity", "onCreate");
        f1.c(this);
        r0.b(getIntent());
        z0();
        requestExtraWindowFeature(9);
        initResourceContextOnce();
        this.f52821b = com.android.thememanager.basemodule.controller.a.e().g().l(this.mResContext);
        if (!G0()) {
            finish();
        }
        super.onCreate(bundle);
        Intent intent = getIntent();
        if (M0(intent)) {
            Intent intent2 = new Intent(this, (Class<?>) ImmersiveCardActivity.class);
            Uri data = intent.getData();
            if (data != null) {
                String queryParameter = data.getQueryParameter(l3.h.eU);
                if (!TextUtils.isEmpty(queryParameter)) {
                    intent2.putExtra(l3.c.fI, Integer.valueOf(queryParameter));
                }
            }
            startActivity(intent2);
            finish();
            LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/activity/ThemeDetailActivity", "onCreate");
            MethodRecorder.o(26598);
            return;
        }
        if (N0()) {
            Intent intent3 = new Intent(getIntent());
            intent3.setClass(this, OnlineThemeDetailActivity.class);
            E0(intent3);
            startActivity(intent3);
            finish();
            LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/activity/ThemeDetailActivity", "onCreate");
            MethodRecorder.o(26598);
            return;
        }
        FragmentManager supportFragmentManager = getSupportFragmentManager();
        Fragment fragmentS0 = supportFragmentManager.s0("DetailFragment");
        Object obj = fragmentS0;
        if (fragmentS0 == null) {
            com.android.thememanager.basemodule.ui.c cVarC0 = C0();
            q0 q0VarU = supportFragmentManager.u();
            q0VarU.z(R.id.content, cVarC0, "DetailFragment");
            q0VarU.m();
            obj = cVarC0;
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append("fragment show : ");
        sb2.append(obj != null ? obj.getClass() : null);
        z8.a.r(sb2.toString());
        com.android.thememanager.basemodule.ui.c cVar = (com.android.thememanager.basemodule.ui.c) obj;
        this.f52824e = cVar;
        this.f52822c = (b) obj;
        if (getIntent().hasExtra(l3.c.FF)) {
            Bundle bundle2 = new Bundle();
            bundle2.putInt(l3.c.FF, getIntent().getIntExtra(l3.c.FF, 1));
            cVar.O1(bundle2);
        }
        LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/activity/ThemeDetailActivity", "onCreate");
        MethodRecorder.o(26598);
    }

    @Override // androidx.fragment.app.q, android.app.Activity
    protected void onPause() {
        EventRecorder.a(2, "com/android/thememanager/activity/ThemeDetailActivity", "onPause");
        MethodRecorder.i(26617);
        LifeCycleRecorder.onTraceBegin(2, "com/android/thememanager/activity/ThemeDetailActivity", "onPause");
        super.onPause();
        com.android.thememanager.util.h hVar = this.f52823d;
        if (hVar != null) {
            hVar.q();
        }
        LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/activity/ThemeDetailActivity", "onPause");
        MethodRecorder.o(26617);
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean hasFocus) {
        MethodRecorder.i(26604);
        super.onWindowFocusChanged(hasFocus);
        b bVar = this.f52822c;
        if (bVar != null) {
            bVar.M(hasFocus);
        }
        MethodRecorder.o(26604);
    }

    protected void z0() {
        MethodRecorder.i(26599);
        MethodRecorder.o(26599);
    }
}
