package com.android.thememanager.activity.detail.theme;

import android.content.Intent;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.l0;
import androidx.viewpager.widget.ViewPager;
import com.android.thememanager.R;
import com.android.thememanager.basemodule.model.DataGroup;
import com.android.thememanager.basemodule.model.v9.TrackInfo;
import com.android.thememanager.basemodule.resource.model.Resource;
import com.android.thememanager.basemodule.ui.BaseActivity;
import com.android.thememanager.basemodule.ui.BaseFragment;
import com.android.thememanager.basemodule.utils.d3;
import com.android.thememanager.basemodule.utils.r2;
import com.android.thememanager.detail.OnlineFontAndOldThemeDetailFragment;
import com.android.thememanager.util.ThemeIntentFlattenUtils;
import com.android.thememanager.util.z0;
import com.miui.miapm.block.core.LifeCycleRecorder;
import com.miui.miapm.block.core.MethodRecorder;
import com.miui.miapm.record.EventRecorder;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public class OnlineThemeDetailActivity extends BaseActivity implements OnlineThemeDetailFragment.h, OnlineFontAndOldThemeDetailFragment.i {

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private static final String f35537v = "OnlineThemeDetailAct";

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private static final String f35538w = "position";

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private static final String f35539x = "page_ids";

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private b f35540o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private ViewPager f35541p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private int f35542q = 0;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private ArrayList<OnlinePageVM> f35543r = new ArrayList<>();

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private boolean f35544s = true;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private boolean f35545t = false;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    private String f35546u = "";

    class a implements ViewPager.i {
        a() {
        }

        @Override // androidx.viewpager.widget.ViewPager.i
        public void a(int i10) {
            MethodRecorder.i(15187);
            MethodRecorder.o(15187);
        }

        @Override // androidx.viewpager.widget.ViewPager.i
        public void b(int i10) {
            MethodRecorder.i(15186);
            OnlineThemeDetailActivity.this.f35542q = i10;
            MethodRecorder.o(15186);
        }

        @Override // androidx.viewpager.widget.ViewPager.i
        public void c(int i10, float f10, int i11) {
            MethodRecorder.i(15185);
            MethodRecorder.o(15185);
        }
    }

    private class b extends l0 {

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        private Fragment f35548l;

        b(FragmentManager fragmentManager) {
            super(fragmentManager, 1);
        }

        @Override // androidx.fragment.app.l0
        public Fragment a(int i10) {
            MethodRecorder.i(15089);
            OnlinePageVM onlinePageVM = (OnlinePageVM) OnlineThemeDetailActivity.this.f35543r.get(i10);
            if (i10 == 1) {
                OnlineThemeDetailRecommendFragment onlineThemeDetailRecommendFragmentN2 = OnlineThemeDetailRecommendFragment.n2(onlinePageVM);
                MethodRecorder.o(15089);
                return onlineThemeDetailRecommendFragmentN2;
            }
            Fragment fragmentV3 = OnlineThemeDetailActivity.this.K1() ? OnlineThemeDetailFragment.V3(onlinePageVM) : OnlineFontAndOldThemeDetailFragment.N3(onlinePageVM);
            MethodRecorder.o(15089);
            return fragmentV3;
        }

        public Fragment b() {
            MethodRecorder.i(15091);
            Fragment fragment = this.f35548l;
            MethodRecorder.o(15091);
            return fragment;
        }

        @Override // androidx.viewpager.widget.a
        public int getCount() {
            MethodRecorder.i(15092);
            int size = OnlineThemeDetailActivity.this.f35543r.size();
            MethodRecorder.o(15092);
            return size;
        }

        @Override // androidx.fragment.app.l0, androidx.viewpager.widget.a
        public void setPrimaryItem(ViewGroup viewGroup, int i10, Object obj) {
            MethodRecorder.i(15090);
            if (b() != obj) {
                this.f35548l = (Fragment) obj;
            }
            super.setPrimaryItem(viewGroup, i10, obj);
            MethodRecorder.o(15090);
        }
    }

    private String F1(Intent intent) {
        MethodRecorder.i(15070);
        String stringExtra = intent.getStringExtra(a3.c.f167j0);
        MethodRecorder.o(15070);
        return stringExtra;
    }

    private Resource G1() {
        MethodRecorder.i(15069);
        int intExtra = getIntent().getIntExtra(a3.c.f177m0, 0);
        int intExtra2 = getIntent().getIntExtra(a3.c.f181n0, 0);
        DataGroup dataGroup = (DataGroup) com.android.thememanager.basemodule.utils.z.e(com.android.thememanager.basemodule.controller.a.d().j(), intExtra);
        if (!com.android.thememanager.basemodule.utils.z.o(dataGroup) && dataGroup.get(0) == 0) {
            dataGroup.remove(0);
            intExtra2--;
        }
        Resource resource = (Resource) com.android.thememanager.basemodule.utils.z.e(dataGroup, intExtra2);
        MethodRecorder.o(15069);
        return resource;
    }

    private void I1(Bundle bundle) {
        String str;
        Resource resourceG1;
        Resource resourceG2;
        String onlineId;
        MethodRecorder.i(15068);
        if (bundle != null) {
            this.f35543r = bundle.getParcelableArrayList(f35539x);
        } else {
            TrackInfo trackInfoCreate = TrackInfo.create();
            int intExtra = getIntent().getIntExtra(a3.c.O0, 0);
            trackInfoCreate.subjectId = getIntent().getStringExtra("subject_uuid");
            trackInfoCreate.bannerId = getIntent().getStringExtra("banner_id");
            trackInfoCreate.pushId = getIntent().getStringExtra(a3.c.f199r2);
            String stringExtra = getIntent().getStringExtra(a3.c.Z1);
            trackInfoCreate.trackId = stringExtra;
            this.f35546u = stringExtra;
            String stringExtra2 = getIntent().getStringExtra(a3.c.F2);
            String stringExtra3 = getIntent().getStringExtra(a3.c.G2);
            int intExtra2 = getIntent().getIntExtra(a3.c.H2, 1000);
            if (1 == intExtra && K1()) {
                resourceG1 = G1();
                if (resourceG1 != null) {
                    onlineId = resourceG1.getOnlineId();
                    trackInfoCreate.isFree = d3.F(resourceG1.getProductPrice()) ? "1" : "2";
                    trackInfoCreate.discount = d3.r(resourceG1.getProductPrice(), resourceG1.getDisPer());
                    trackInfoCreate.isPremium = Boolean.valueOf(d3.J(resourceG1.getTags()));
                } else {
                    onlineId = "";
                }
                str = onlineId;
            } else {
                String strF1 = F1(getIntent());
                if (TextUtils.isEmpty(strF1) && (resourceG2 = G1()) != null) {
                    strF1 = resourceG2.getOnlineId();
                }
                str = strF1;
                resourceG1 = null;
            }
            boolean booleanExtra = getIntent().getBooleanExtra(a3.c.f201s0, false);
            getIntent().removeExtra(a3.c.f201s0);
            OnlinePageVM onlinePageVM = new OnlinePageVM(str, trackInfoCreate, stringExtra2, resourceG1 != null, intExtra2, stringExtra3);
            onlinePageVM.w(resourceG1);
            onlinePageVM.t(booleanExtra);
            this.f35543r.add(onlinePageVM);
        }
        if (com.android.thememanager.basemodule.utils.z.o(this.f35543r)) {
            finish();
            MethodRecorder.o(15068);
        } else {
            this.f35544s = this.f35543r.size() == 1;
            this.f35540o.notifyDataSetChanged();
            MethodRecorder.o(15068);
        }
    }

    private void J1() {
        MethodRecorder.i(15067);
        this.f35541p = (ViewPager) findViewById(R.id.vp_theme_detail);
        if (d3.M()) {
            this.f35541p.setRotationY(180.0f);
        }
        b bVar = new b(getSupportFragmentManager());
        this.f35540o = bVar;
        this.f35541p.setAdapter(bVar);
        this.f35541p.c(new a());
        r2.A0(this.f35541p);
        MethodRecorder.o(15067);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean K1() {
        MethodRecorder.i(15071);
        boolean zEquals = TextUtils.equals("theme", this.f41159f.getResourceCode());
        MethodRecorder.o(15071);
        return zEquals;
    }

    public String H1() {
        MethodRecorder.i(15079);
        String str = this.f35546u;
        MethodRecorder.o(15079);
        return str;
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity
    public String X0() {
        MethodRecorder.i(15078);
        if (this.f35542q > 0) {
            MethodRecorder.o(15078);
            return "rcd_home";
        }
        String strX0 = super.X0();
        MethodRecorder.o(15078);
        return strX0;
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity
    protected int Y0() {
        MethodRecorder.i(15065);
        MethodRecorder.o(15065);
        return R.layout.activity_theme_detail;
    }

    @Override // com.android.thememanager.activity.detail.theme.OnlineThemeDetailFragment.h, com.android.thememanager.detail.OnlineFontAndOldThemeDetailFragment.i
    public void e(OnlinePageVM onlinePageVM, String str) {
        MethodRecorder.i(15074);
        if (this.f35544s) {
            this.f35544s = false;
            if (K1()) {
                this.f35543r.add(onlinePageVM);
                this.f35540o.notifyDataSetChanged();
            }
        }
        MethodRecorder.o(15074);
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity, androidx.activity.ComponentActivity, android.app.Activity
    public void onBackPressed() {
        Fragment fragmentB;
        MethodRecorder.i(15075);
        if (isFinishing() || isDestroyed()) {
            MethodRecorder.o(15075);
            return;
        }
        b bVar = this.f35540o;
        if (bVar != null && (fragmentB = bVar.b()) != null && ((BaseFragment) fragmentB).onBackPressed()) {
            MethodRecorder.o(15075);
            return;
        }
        if (com.android.thememanager.ad.Interstitial.b.c().h(this, this.f41159f.getResourceCode())) {
            MethodRecorder.o(15075);
            return;
        }
        if (!a3.f.b.f520v.equals(X0()) || !K1()) {
            super.onBackPressed();
            MethodRecorder.o(15075);
        } else {
            B1();
            finish();
            MethodRecorder.o(15075);
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.android.thememanager.basemodule.ui.BaseActivity, miuix.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        EventRecorder.a(2, "com/android/thememanager/activity/detail/theme/OnlineThemeDetailActivity", "onCreate");
        MethodRecorder.i(15066);
        LifeCycleRecorder.onTraceBegin(2, "com/android/thememanager/activity/detail/theme/OnlineThemeDetailActivity", "onCreate");
        z0.c(this);
        ThemeIntentFlattenUtils.b(getIntent());
        super.onCreate(bundle);
        o1();
        J1();
        I1(bundle);
        com.android.thememanager.ad.Interstitial.b.c().e(this.f41159f.getResourceCode());
        com.android.thememanager.ad.Interstitial.b.c().d(this.f41159f.getResourceCode());
        LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/activity/detail/theme/OnlineThemeDetailActivity", "onCreate");
        MethodRecorder.o(15066);
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity, miuix.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        EventRecorder.a(2, "com/android/thememanager/activity/detail/theme/OnlineThemeDetailActivity", "onDestroy");
        MethodRecorder.i(15077);
        LifeCycleRecorder.onTraceBegin(2, "com/android/thememanager/activity/detail/theme/OnlineThemeDetailActivity", "onDestroy");
        com.android.thememanager.ad.Interstitial.b.c().k(this.f41159f.getResourceCode());
        super.onDestroy();
        this.f35540o = null;
        LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/activity/detail/theme/OnlineThemeDetailActivity", "onDestroy");
        MethodRecorder.o(15077);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.android.thememanager.basemodule.ui.BaseActivity, miuix.appcompat.app.AppCompatActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onSaveInstanceState(Bundle bundle) {
        MethodRecorder.i(15072);
        super.onSaveInstanceState(bundle);
        bundle.putParcelableArrayList(f35539x, this.f35543r);
        MethodRecorder.o(15072);
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity
    public boolean p1() {
        MethodRecorder.i(15073);
        if (this.f35543r.isEmpty()) {
            MethodRecorder.o(15073);
            return true;
        }
        boolean z10 = !this.f35543r.get(0).s();
        MethodRecorder.o(15073);
        return z10;
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity
    public boolean s1() {
        MethodRecorder.i(15076);
        MethodRecorder.o(15076);
        return true;
    }
}
