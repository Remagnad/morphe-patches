package com.android.thememanager.activity.detail.theme;

import android.content.Intent;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.viewpager.widget.ViewPager;
import com.android.thememanager.R;
import com.android.thememanager.basemodule.model.DataGroup;
import com.android.thememanager.basemodule.model.v9.TrackInfo;
import com.android.thememanager.basemodule.resource.model.Resource;
import com.android.thememanager.basemodule.utils.e4;
import com.android.thememanager.util.f1;
import com.miui.miapm.block.core.LifeCycleRecorder;
import com.miui.miapm.block.core.MethodRecorder;
import com.miui.miapm.record.EventRecorder;
import java.util.ArrayList;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes6.dex */
public class OnlineThemeDetailActivity extends com.android.thememanager.basemodule.ui.b implements w.j, com.android.thememanager.detail.v.i {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final String f52962h = "OnlineThemeDetailAct";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String f52963i = "position";

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    private static final String f52964j = "page_ids";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private b f52965a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private ViewPager f52966b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f52967c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private ArrayList<OnlinePageVM> f52968d = new ArrayList<>();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f52969e = true;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f52970f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private String f52971g = "";

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    class a implements ViewPager.j {
        a() {
        }

        @Override // androidx.viewpager.widget.ViewPager.j
        public void a(int state) {
            MethodRecorder.i(26411);
            MethodRecorder.o(26411);
        }

        @Override // androidx.viewpager.widget.ViewPager.j
        public void b(int position) {
            MethodRecorder.i(26410);
            OnlineThemeDetailActivity.this.f52967c = position;
            MethodRecorder.o(26410);
        }

        @Override // androidx.viewpager.widget.ViewPager.j
        public void c(int position, float positionOffset, int positionOffsetPixels) {
            MethodRecorder.i(26409);
            MethodRecorder.o(26409);
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    private class b extends androidx.fragment.app.o0 {

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        private Fragment f52973l;

        b(FragmentManager fm) {
            super(fm, 1);
        }

        @Override // androidx.fragment.app.o0
        public Fragment a(int position) {
            MethodRecorder.i(26526);
            OnlinePageVM onlinePageVM = (OnlinePageVM) OnlineThemeDetailActivity.this.f52968d.get(position);
            if (position == 1) {
                b0 b0VarQ2 = b0.q2(onlinePageVM);
                MethodRecorder.o(26526);
                return b0VarQ2;
            }
            Fragment fragmentE4 = OnlineThemeDetailActivity.this.J0() ? w.e4(onlinePageVM) : com.android.thememanager.detail.v.N3(onlinePageVM);
            MethodRecorder.o(26526);
            return fragmentE4;
        }

        public Fragment b() {
            MethodRecorder.i(26528);
            Fragment fragment = this.f52973l;
            MethodRecorder.o(26528);
            return fragment;
        }

        @Override // androidx.viewpager.widget.a
        public int getCount() {
            MethodRecorder.i(26529);
            int size = OnlineThemeDetailActivity.this.f52968d.size();
            MethodRecorder.o(26529);
            return size;
        }

        @Override // androidx.fragment.app.o0, androidx.viewpager.widget.a
        public void setPrimaryItem(ViewGroup container, int position, Object object) {
            MethodRecorder.i(26527);
            if (b() != object) {
                this.f52973l = (Fragment) object;
            }
            super.setPrimaryItem(container, position, object);
            MethodRecorder.o(26527);
        }
    }

    private String C0(Intent intent) {
        MethodRecorder.i(26431);
        String stringExtra = intent.getStringExtra(l3.c.JF);
        MethodRecorder.o(26431);
        return stringExtra;
    }

    private Resource D0() {
        MethodRecorder.i(26430);
        int intExtra = getIntent().getIntExtra(l3.c.LF, 0);
        int intExtra2 = getIntent().getIntExtra(l3.c.MF, 0);
        DataGroup dataGroup = (DataGroup) com.android.thememanager.basemodule.utils.o0.e(com.android.thememanager.basemodule.controller.a.e().l(), intExtra);
        if (!com.android.thememanager.basemodule.utils.o0.o(dataGroup) && dataGroup.get(0) == 0) {
            dataGroup.remove(0);
            intExtra2--;
        }
        Resource resource = (Resource) com.android.thememanager.basemodule.utils.o0.e(dataGroup, intExtra2);
        MethodRecorder.o(26430);
        return resource;
    }

    private void G0(Bundle savedInstanceState) {
        String strC0;
        Resource resourceD0;
        Resource resourceD1;
        MethodRecorder.i(26429);
        if (savedInstanceState != null) {
            this.f52968d = savedInstanceState.getParcelableArrayList(f52964j);
        } else {
            TrackInfo trackInfoCreate = TrackInfo.create();
            int intExtra = getIntent().getIntExtra(l3.c.nG, 0);
            trackInfoCreate.subjectId = getIntent().getStringExtra("subject_uuid");
            trackInfoCreate.bannerId = getIntent().getStringExtra("banner_id");
            trackInfoCreate.pushId = getIntent().getStringExtra(l3.c.RH);
            String stringExtra = getIntent().getStringExtra(l3.c.yH);
            trackInfoCreate.trackId = stringExtra;
            this.f52971g = stringExtra;
            String stringExtra2 = getIntent().getStringExtra(l3.c.dI);
            String stringExtra3 = getIntent().getStringExtra(l3.c.eI);
            int intExtra2 = getIntent().getIntExtra(l3.c.fI, 1000);
            if (1 == intExtra && J0()) {
                resourceD0 = D0();
                if (resourceD0 != null) {
                    strC0 = resourceD0.getOnlineId();
                    trackInfoCreate.isFree = e4.G(resourceD0.getProductPrice()) ? "1" : "2";
                    trackInfoCreate.discount = e4.s(resourceD0.getProductPrice(), resourceD0.getDisPer());
                    trackInfoCreate.isPremium = Boolean.valueOf(e4.L(resourceD0.getTags()));
                } else {
                    strC0 = "";
                }
            } else {
                strC0 = C0(getIntent());
                if (TextUtils.isEmpty(strC0) && (resourceD1 = D0()) != null) {
                    strC0 = resourceD1.getOnlineId();
                }
                resourceD0 = null;
            }
            String str = strC0;
            boolean booleanExtra = getIntent().getBooleanExtra(l3.c.RF, false);
            getIntent().removeExtra(l3.c.RF);
            OnlinePageVM onlinePageVM = new OnlinePageVM(str, trackInfoCreate, stringExtra2, resourceD0 != null, intExtra2, stringExtra3);
            onlinePageVM.g(resourceD0);
            onlinePageVM.e(booleanExtra);
            this.f52968d.add(onlinePageVM);
        }
        if (com.android.thememanager.basemodule.utils.o0.o(this.f52968d)) {
            finish();
            MethodRecorder.o(26429);
        } else {
            this.f52969e = this.f52968d.size() == 1;
            this.f52965a.notifyDataSetChanged();
            MethodRecorder.o(26429);
        }
    }

    private void I0() {
        MethodRecorder.i(26428);
        this.f52966b = (ViewPager) findViewById(R.id.vp_theme_detail);
        if (e4.O()) {
            this.f52966b.setRotationY(180.0f);
        }
        b bVar = new b(getSupportFragmentManager());
        this.f52965a = bVar;
        this.f52966b.setAdapter(bVar);
        this.f52966b.c(new a());
        MethodRecorder.o(26428);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean J0() {
        MethodRecorder.i(26432);
        boolean zEquals = TextUtils.equals("theme", this.mResContext.getResourceCode());
        MethodRecorder.o(26432);
        return zEquals;
    }

    public String E0() {
        MethodRecorder.i(26440);
        String str = this.f52971g;
        MethodRecorder.o(26440);
        return str;
    }

    @Override // com.android.thememanager.activity.detail.theme.w.j, com.android.thememanager.detail.v.i
    public void c(OnlinePageVM onlinePageVM, String v9PageId) {
        MethodRecorder.i(26435);
        if (this.f52969e) {
            this.f52969e = false;
            if (J0()) {
                this.f52968d.add(onlinePageVM);
                this.f52965a.notifyDataSetChanged();
            }
        }
        MethodRecorder.o(26435);
    }

    @Override // com.android.thememanager.basemodule.ui.b
    public String getClickSource() {
        MethodRecorder.i(26439);
        if (this.f52967c > 0) {
            MethodRecorder.o(26439);
            return "rcd_home";
        }
        String clickSource = super.getClickSource();
        MethodRecorder.o(26439);
        return clickSource;
    }

    @Override // com.android.thememanager.basemodule.ui.b
    protected int getContentViewResId() {
        MethodRecorder.i(26426);
        MethodRecorder.o(26426);
        return R.layout.activity_theme_detail;
    }

    @Override // com.android.thememanager.basemodule.ui.b
    public boolean isCheckPermission() {
        MethodRecorder.i(26434);
        if (this.f52968d.isEmpty()) {
            MethodRecorder.o(26434);
            return true;
        }
        boolean z10 = !this.f52968d.get(0).d();
        MethodRecorder.o(26434);
        return z10;
    }

    @Override // com.android.thememanager.basemodule.ui.b
    public boolean isOnlinePage() {
        MethodRecorder.i(26437);
        MethodRecorder.o(26437);
        return true;
    }

    @Override // com.android.thememanager.basemodule.ui.b, androidx.activity.l, android.app.Activity
    public void onBackPressed() {
        Fragment fragmentB;
        MethodRecorder.i(26436);
        if (isFinishing() || isDestroyed()) {
            MethodRecorder.o(26436);
            return;
        }
        b bVar = this.f52965a;
        if (bVar != null && (fragmentB = bVar.b()) != null && ((com.android.thememanager.basemodule.ui.c) fragmentB).onBackPressed()) {
            MethodRecorder.o(26436);
            return;
        }
        if (com.android.thememanager.ad.Interstitial.b.c().h(this, this.mResContext.getResourceCode())) {
            MethodRecorder.o(26436);
            return;
        }
        if (!l3.f.b.f177620u.equals(getClickSource()) || !J0()) {
            super.onBackPressed();
            MethodRecorder.o(26436);
        } else {
            startHomePage();
            finish();
            MethodRecorder.o(26436);
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.android.thememanager.basemodule.ui.b, miuix.appcompat.app.AppCompatActivity, androidx.fragment.app.q, androidx.activity.l, androidx.core.app.m, android.app.Activity
    public void onCreate(Bundle savedInstanceState) {
        EventRecorder.a(2, "com/android/thememanager/activity/detail/theme/OnlineThemeDetailActivity", "onCreate");
        MethodRecorder.i(26427);
        LifeCycleRecorder.onTraceBegin(2, "com/android/thememanager/activity/detail/theme/OnlineThemeDetailActivity", "onCreate");
        f1.c(this);
        com.android.thememanager.util.r0.b(getIntent());
        super.onCreate(savedInstanceState);
        initResourceContextOnce();
        I0();
        G0(savedInstanceState);
        com.android.thememanager.ad.Interstitial.b.c().e(this.mResContext.getResourceCode());
        com.android.thememanager.ad.Interstitial.b.c().d(this.mResContext.getResourceCode());
        LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/activity/detail/theme/OnlineThemeDetailActivity", "onCreate");
        MethodRecorder.o(26427);
    }

    @Override // com.android.thememanager.basemodule.ui.b, miuix.appcompat.app.AppCompatActivity, androidx.fragment.app.q, android.app.Activity
    protected void onDestroy() {
        EventRecorder.a(2, "com/android/thememanager/activity/detail/theme/OnlineThemeDetailActivity", "onDestroy");
        MethodRecorder.i(26438);
        LifeCycleRecorder.onTraceBegin(2, "com/android/thememanager/activity/detail/theme/OnlineThemeDetailActivity", "onDestroy");
        com.android.thememanager.ad.Interstitial.b.c().k(this.mResContext.getResourceCode());
        super.onDestroy();
        this.f52965a = null;
        try {
            com.bumptech.glide.c.e(this).c();
        } catch (Exception unused) {
        }
        LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/activity/detail/theme/OnlineThemeDetailActivity", "onDestroy");
        MethodRecorder.o(26438);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.android.thememanager.basemodule.ui.b, miuix.appcompat.app.AppCompatActivity, androidx.activity.l, androidx.core.app.m, android.app.Activity
    public void onSaveInstanceState(Bundle outState) {
        MethodRecorder.i(26433);
        super.onSaveInstanceState(outState);
        outState.putParcelableArrayList(f52964j, this.f52968d);
        MethodRecorder.o(26433);
    }
}
