package com.android.homescreen.settings;

import android.content.ComponentName;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatRadioButton;
import androidx.appcompat.widget.SeslSwitchBar;
import androidx.appcompat.widget.Toolbar;
import androidx.lifecycle.LifecycleOwnerKt;
import cl.i;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.ui.common.minusonepage.MinusOnePageUtils;
import com.honeyspace.ui.common.minusonepage.ResourceData;
import com.honeyspace.ui.common.util.PackageUtils;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.AndroidEntryPoint;
import f.b;
import gi.k;
import java.util.ArrayList;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.flow.FlowKt;
import mm.f;
import nm.u;
import q4.b0;
import q4.c0;
import q4.e0;
import q4.f0;
import q4.t;
import uh.a;
import w8.h;

/* JADX INFO: loaded from: classes.dex */
@AndroidEntryPoint
public final class MinusOnePageSettingActivity extends t implements View.OnClickListener, LogTag {

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final /* synthetic */ int f4798u = 0;

    @Inject
    public CoroutineDispatcher ioDispatcher;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f4799m;

    @Inject
    public MinusOnePageUtils minusOnePageUtils;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public h f4800n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public LinearLayout f4801o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final i f4802p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f4803q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final ArrayList f4804r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final ArrayList f4805s;

    @Inject
    public SALogging saLogging;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f4806t;

    public MinusOnePageSettingActivity() {
        super(3);
        this.f4799m = "MinusOnePageSettingActivity";
        this.f4802p = new i();
        this.f4804r = new ArrayList();
        this.f4805s = new ArrayList();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f4799m;
    }

    public final void k(boolean z2) {
        LinearLayout linearLayout = this.f4801o;
        if (linearLayout == null) {
            k.Z("selector");
            throw null;
        }
        int childCount = linearLayout.getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = linearLayout.getChildAt(i6);
            k.l(childAt, "getChildAt(index)");
            ViewGroup viewGroup = (ViewGroup) childAt;
            viewGroup.setClickable(z2);
            int childCount2 = viewGroup.getChildCount();
            for (int i10 = 0; i10 < childCount2; i10++) {
                View childAt2 = viewGroup.getChildAt(i10);
                k.l(childAt2, "getChildAt(index)");
                childAt2.setEnabled(z2);
                if (childAt2 instanceof ImageView) {
                    ((ImageView) childAt2).getDrawable().setAlpha(z2 ? ScoverState.TYPE_NFC_SMART_COVER : 102);
                }
            }
        }
    }

    public final void l(String str) {
        int i6 = 0;
        for (Object obj : this.f4805s) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                a.k0();
                throw null;
            }
            AppCompatRadioButton appCompatRadioButton = (AppCompatRadioButton) this.f4804r.get(i6);
            String packageName = ((c0) obj).f20511a.getPackageName();
            k.l(packageName, "componentName.packageName");
            boolean zD = k.d(packageName, str);
            if (zD) {
                this.f4806t = i6;
            }
            appCompatRadioButton.setChecked(zD);
            i6 = i10;
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        ArrayList arrayList = this.f4804r;
        ((AppCompatRadioButton) arrayList.get(this.f4806t)).setChecked(false);
        Object tag = view != null ? view.getTag() : null;
        k.k(tag, "null cannot be cast to non-null type kotlin.Int");
        int iIntValue = ((Integer) tag).intValue();
        this.f4806t = iIntValue;
        ((AppCompatRadioButton) arrayList.get(iIntValue)).setChecked(true);
        int i6 = this.f4806t;
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new f0(this, i6, null), 3, null);
        SharedPreferences.Editor editorEdit = getSharedPreferences("com.sec.android.app.launcher.prefs", 0).edit();
        ArrayList arrayList2 = this.f4805s;
        editorEdit.putString(MinusOnePageUtils.MINUS_ONE_PAGE_CHANGED_APP_PREF_KEY, ((c0) arrayList2.get(i6)).f20511a.getPackageName()).apply();
        SALogging sALogging = this.saLogging;
        if (sALogging == null) {
            k.Z("saLogging");
            throw null;
        }
        Context applicationContext = getApplicationContext();
        k.l(applicationContext, "applicationContext");
        Object obj = arrayList2.get(this.f4806t);
        k.l(obj, "appDataList[checkedIndex]");
        String packageName = ((c0) obj).f20511a.getPackageName();
        k.l(packageName, "componentName.packageName");
        SALogging.insertEventLog$default(sALogging, applicationContext, SALogging.Constants.Screen.HOME_PAGE_EDIT, SALogging.Constants.Event.EDIT_MINUS_ONE_PAGE_CONTENTS, 0L, k.d(packageName, "com.google.android.googlequicksearchbox") ? "1" : "2", u.v0(new f(SALogging.Constants.Detail.KEY_LOCATION, "2")), 8, null);
    }

    @Override // androidx.appcompat.app.a, androidx.activity.i, android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        k.m(configuration, "newConfig");
        h hVar = this.f4800n;
        if (hVar == null) {
            k.Z("binding");
            throw null;
        }
        ScrollView scrollView = (ScrollView) hVar.f24855i;
        k.l(scrollView, "binding.minusOnePageSettingScrollview");
        this.f4802p.getClass();
        i.a(this, scrollView);
        super.onConfigurationChanged(configuration);
    }

    @Override // q4.i, androidx.fragment.app.d0, androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.f4803q = i().getMediaPage().getValue().booleanValue();
        ArrayList arrayList = this.f4805s;
        arrayList.clear();
        MinusOnePageUtils minusOnePageUtils = this.minusOnePageUtils;
        if (minusOnePageUtils == null) {
            k.Z("minusOnePageUtils");
            throw null;
        }
        for (ResourceData resourceData : minusOnePageUtils.getResourceData().getValue()) {
            arrayList.add(new c0(resourceData.getComponentName(), resourceData.getAppName()));
            LogTagBuildersKt.info(this, "initAppData - " + resourceData.getComponentName() + ", " + resourceData.getAppName());
        }
        h hVarF = h.f(getLayoutInflater());
        this.f4800n = hVarF;
        Toolbar toolbar = (Toolbar) hVarF.f24858l;
        setTitle(R.string.media_page_title);
        setSupportActionBar(toolbar);
        b supportActionBar = getSupportActionBar();
        if (supportActionBar != null) {
            supportActionBar.n(true);
        }
        ((SeslSwitchBar) hVarF.f24857k).setChecked(this.f4803q);
        ((SeslSwitchBar) hVarF.f24857k).a(new b0(this, 0));
        LinearLayout linearLayout = (LinearLayout) hVarF.f24856j;
        k.l(linearLayout, "it");
        this.f4801o = linearLayout;
        linearLayout.semSetRoundedCorners(15);
        linearLayout.semSetRoundedCornerColor(15, getColor(R.color.home_settings_sec_widget_round_and_bgcolor));
        ArrayList arrayList2 = this.f4804r;
        arrayList2.clear();
        int size = arrayList.size();
        for (int i6 = 0; i6 < size; i6++) {
            LogTagBuildersKt.info(this, "addSelectorItem");
            View viewInflate = getLayoutInflater().inflate(R.layout.minus_one_page_setting_selector_item, (ViewGroup) null, false);
            int i10 = R.id.select_item_icon;
            ImageView imageView = (ImageView) t5.f.k(R.id.select_item_icon, viewInflate);
            if (imageView != null) {
                LinearLayout linearLayout2 = (LinearLayout) viewInflate;
                i10 = R.id.select_item_radio;
                AppCompatRadioButton appCompatRadioButton = (AppCompatRadioButton) t5.f.k(R.id.select_item_radio, viewInflate);
                if (appCompatRadioButton != null) {
                    i10 = R.id.select_item_text;
                    TextView textView = (TextView) t5.f.k(R.id.select_item_text, viewInflate);
                    if (textView != null) {
                        h hVar = new h(linearLayout2, imageView, linearLayout2, appCompatRadioButton, textView, 11, 0);
                        Object obj = arrayList.get(i6);
                        k.l(obj, "appDataList[index]");
                        c0 c0Var = (c0) obj;
                        TextView textView2 = (TextView) hVar.f24858l;
                        ComponentName componentName = c0Var.f20511a;
                        textView2.setText(c0Var.f20512b);
                        arrayList2.add((AppCompatRadioButton) hVar.f24857k);
                        try {
                            Drawable applicationIcon = getPackageManager().getApplicationIcon(componentName.getPackageName());
                            k.l(applicationIcon, "packageManager\n         …omponentName.packageName)");
                            ((ImageView) hVar.f24855i).setImageDrawable(applicationIcon);
                        } catch (PackageManager.NameNotFoundException e3) {
                            LogTagBuildersKt.errorInfo(this, e3.toString());
                        }
                        PackageUtils packageUtils = PackageUtils.INSTANCE;
                        Context applicationContext = getApplicationContext();
                        k.l(applicationContext, "applicationContext");
                        String packageName = componentName.getPackageName();
                        k.l(packageName, "data.componentName.packageName");
                        if (packageUtils.isAppEnabled(applicationContext, packageName)) {
                            ((LinearLayout) hVar.f24856j).setEnabled(true);
                            ((LinearLayout) hVar.f24856j).setAlpha(1.0f);
                        } else {
                            ((LinearLayout) hVar.f24856j).setEnabled(false);
                            ((LinearLayout) hVar.f24856j).setAlpha(0.3f);
                        }
                        ((LinearLayout) hVar.f24856j).setTag(Integer.valueOf(i6));
                        ((LinearLayout) hVar.f24856j).setOnClickListener(this);
                        LinearLayout linearLayout3 = this.f4801o;
                        if (linearLayout3 == null) {
                            k.Z("selector");
                            throw null;
                        }
                        linearLayout3.addView((LinearLayout) hVar.f24856j);
                        if (i6 != size - 1) {
                            View viewInflate2 = getLayoutInflater().inflate(R.layout.minus_one_page_setting_selector_divider, (ViewGroup) null, false);
                            if (viewInflate2 == null) {
                                throw new NullPointerException("rootView");
                            }
                            LinearLayout linearLayout4 = (LinearLayout) viewInflate2;
                            LinearLayout linearLayout5 = this.f4801o;
                            if (linearLayout5 == null) {
                                k.Z("selector");
                                throw null;
                            }
                            linearLayout5.addView(linearLayout4);
                        }
                    }
                }
            }
            throw new NullPointerException("Missing required view with ID: ".concat(viewInflate.getResources().getResourceName(i10)));
        }
        k(this.f4803q);
        FlowKt.launchIn(FlowKt.onEach(i().getMediaPageContents(), new e0(this, null)), LifecycleOwnerKt.getLifecycleScope(this));
        h hVar2 = this.f4800n;
        if (hVar2 == null) {
            k.Z("binding");
            throw null;
        }
        ScrollView scrollView = (ScrollView) hVar2.f24855i;
        k.l(scrollView, "binding.minusOnePageSettingScrollview");
        this.f4802p.getClass();
        i.a(this, scrollView);
        h hVar3 = this.f4800n;
        if (hVar3 == null) {
            k.Z("binding");
            throw null;
        }
        setContentView(hVar3.d());
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public final void onResume() {
        super.onResume();
        l(i().getMediaPageContents().getValue());
    }
}
