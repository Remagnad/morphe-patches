package com.android.launcher3;

import android.content.ContentResolver;
import android.content.Context;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.net.Uri;
import android.os.Binder;
import android.os.Bundle;
import android.os.Process;
import android.os.UserHandle;
import android.util.Xml;
import com.android.homescreen.settings.HomeScreenSettingsActivity;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneyGeneratedComponentManagerEntryPoint;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.util.PackageUtils;
import com.samsung.android.knox.SemEnterpriseDeviceManager;
import com.sec.android.app.launcher.R;
import com.sec.android.app.launcher.plugins.monetize.Monetize;
import dagger.hilt.EntryPoints;
import gi.k;
import gl.q;
import java.util.Locale;
import k9.c;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import mm.j;
import q4.a0;
import t4.h;
import t4.i;

/* JADX INFO: loaded from: classes.dex */
public final class SearchIndexProvider extends yh.a implements LogTag {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final String f4822r = HomeScreenSettingsActivity.class.getName();

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final Uri f4823s = Uri.parse("content://com.sec.android.app.launcher.settings/spaceChanged");

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f4824l = "SearchIndexProvider";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Uri f4825m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final j f4826n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final j f4827o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final j f4828p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final j f4829q;

    public SearchIndexProvider() {
        Uri uri = Uri.parse("content://com.samsung.android.settings.intelligence.search.provider.SettingSearchProvider");
        k.l(uri, "parse(\"content://$SETTING_SEARCH_PROVIDER_URL\")");
        this.f4825m = uri;
        this.f4826n = k.G(new h(this, 2));
        this.f4827o = k.G(new h(this, 0));
        this.f4828p = k.G(new h(this, 3));
        this.f4829q = k.G(new h(this, 1));
    }

    @Override // yh.a, android.content.ContentProvider
    public final Bundle call(String str, String str2, Bundle bundle) {
        ContentResolver contentResolver;
        k.m(str, "method");
        if (Binder.getCallingUid() == Process.myUid() && k.d("requestSettingItemSearchIndexing", str)) {
            Context context = getContext();
            if (((context == null || (contentResolver = context.getContentResolver()) == null) ? null : contentResolver.acquireContentProviderClient(this.f4825m)) != null) {
                n();
            }
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:38:0x012e  */
    /* JADX WARN: Code duplicated, block: B:58:0x0182  */
    /* JADX WARN: Code duplicated, block: B:77:0x01ca  */
    @Override // yh.a
    public final MatrixCursor f() {
        Integer num;
        Integer num2;
        boolean z2;
        if (getContext() == null) {
            return null;
        }
        Context context = getContext();
        k.j(context);
        HoneySpaceInfo honeySpaceInfo = ((q) ((a0) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(((HoneyGeneratedComponentManagerEntryPoint) EntryPoints.get(context.getApplicationContext(), HoneyGeneratedComponentManagerEntryPoint.class)).getHoneySpaceComponent(), 0, 1, null), a0.class))).f12337a;
        LogTagBuildersKt.info(this, "queryNonIndexableKeys " + honeySpaceInfo);
        j jVar = this.f4826n;
        GlobalSettingsDataSource globalSettingsDataSource = (GlobalSettingsDataSource) jVar.getValue();
        GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
        Integer num3 = (Integer) globalSettingsDataSource.get(globalSettingKeys.getULTRA_POWER_SAVING_MODE()).getValue();
        if ((num3 != null && num3.intValue() == 1) || (((num = (Integer) ((GlobalSettingsDataSource) jVar.getValue()).get(globalSettingKeys.getEMERGENCY_MODE()).getValue()) != null && num.intValue() == 1) || ((num2 = (Integer) ((GlobalSettingsDataSource) jVar.getValue()).get(globalSettingKeys.getMINIMAL_BATTERY_USE()).getValue()) != null && num2.intValue() == 1))) {
            return m();
        }
        if (honeySpaceInfo.isDexSpace()) {
            return m();
        }
        boolean zIsEasySpace = honeySpaceInfo.isEasySpace();
        boolean zIsHomeOnlySpace = honeySpaceInfo.isHomeOnlySpace();
        boolean zIsTabletModel = ModelFeature.Companion.isTabletModel();
        boolean zIsCoverState$default = DeviceStatusSource.DefaultImpls.isCoverState$default((DeviceStatusSource) this.f4829q.getValue(), false, 1, null);
        MatrixCursor matrixCursor = new MatrixCursor(uh.a.f24100s);
        if (zIsEasySpace) {
            matrixCursor.addRow(new String[]{"pref_home_screen_grid"});
            matrixCursor.addRow(new String[]{"pref_apps_screen_grid"});
            matrixCursor.addRow(new String[]{"pref_home_screen_mode"});
        } else if (zIsHomeOnlySpace) {
            matrixCursor.addRow(new String[]{CommonSettingsDataSource.Constants.KEY_ADD_ICON_TO_HOME});
            matrixCursor.addRow(new String[]{"pref_apps_screen_grid"});
            matrixCursor.addRow(new String[]{PreferenceDataSource.Constants.KEY_APPS_BUTTON_SETTING});
        }
        if (!zIsHomeOnlySpace) {
            matrixCursor.addRow(new String[]{CommonSettingsDataSource.Constants.KEY_QUICK_ACCESS_FINDER});
        }
        if (zIsHomeOnlySpace || zIsEasySpace || !Rune.Companion.getAPPS_SUPPORT_DISCOVER_TAB()) {
            matrixCursor.addRow(new String[]{CommonSettingsDataSource.Constants.KEY_DISCOVER_ENABLED});
        } else {
            PackageUtils packageUtils = PackageUtils.INSTANCE;
            Context contextRequireContext = requireContext();
            k.l(contextRequireContext, "requireContext()");
            if (!packageUtils.isPluginPackageExist(contextRequireContext, Monetize.ACTION)) {
                matrixCursor.addRow(new String[]{CommonSettingsDataSource.Constants.KEY_DISCOVER_ENABLED});
            }
        }
        matrixCursor.addRow(new String[]{"pref_developer_options"});
        SemEnterpriseDeviceManager semEnterpriseDeviceManager = SemEnterpriseDeviceManager.getInstance(getContext());
        Bundle applicationRestrictions = semEnterpriseDeviceManager != null ? semEnterpriseDeviceManager.getApplicationRestrictions("com.android.settings") : null;
        if (applicationRestrictions == null || applicationRestrictions.isEmpty() || !applicationRestrictions.containsKey("notification_badging")) {
            z2 = false;
        } else {
            Bundle bundle = applicationRestrictions.getBundle("notification_badging");
            if (!(bundle != null ? bundle.getBoolean("hide") : false)) {
                Bundle bundle2 = applicationRestrictions.getBundle("notification_badging");
                if (!(bundle2 != null ? bundle2.getBoolean("grayout") : false)) {
                    z2 = false;
                }
            }
            z2 = true;
        }
        if (z2) {
            matrixCursor.addRow(new String[]{CommonSettingsDataSource.Constants.KEY_APP_ICON_BADGES});
        }
        if (zIsEasySpace || zIsCoverState$default || zIsTabletModel) {
            matrixCursor.addRow(new String[]{PreferenceDataSource.Constants.KEY_FOLDER_GRID});
        }
        if (zIsTabletModel || zIsCoverState$default) {
            matrixCursor.addRow(new String[]{CommonSettingsDataSource.Constants.KEY_SUPPORT_LANDSCAPE_MODE});
        }
        Rune.Companion companion = Rune.Companion;
        if (!companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            matrixCursor.addRow(new String[]{CommonSettingsDataSource.Constants.KEY_COVER_MAIN_SYNC});
        }
        if (companion.getSUPPORT_CHINA_MODEL()) {
            matrixCursor.addRow(new String[]{CommonSettingsDataSource.Constants.KEY_MEDIA_PAGE});
        } else {
            if (UserHandle.semGetCallingUserId() != 0) {
                matrixCursor.addRow(new String[]{CommonSettingsDataSource.Constants.KEY_MEDIA_PAGE});
            }
        }
        if (!PackageUtils.INSTANCE.isSamsungMembersEnabled(getContext())) {
            matrixCursor.addRow(new String[]{"pref_contact_us"});
        }
        return matrixCursor;
    }

    @Override // yh.a
    public final Cursor g() {
        return null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f4824l;
    }

    @Override // yh.a
    public final Cursor i() {
        LogTagBuildersKt.info(this, "queryXmlResources");
        MatrixCursor matrixCursor = new MatrixCursor(uh.a.f24097p);
        Object[] objArr = new Object[7];
        objArr[1] = Integer.valueOf(R.xml.settings_preferences);
        String str = f4822r;
        objArr[2] = str;
        objArr[3] = Integer.valueOf(R.drawable.ic_launcher_home);
        objArr[4] = "com.sec.android.intent.action.SEC_APPLICATION_SETTINGS";
        Context context = getContext();
        objArr[5] = context != null ? context.getPackageName() : null;
        objArr[6] = str;
        matrixCursor.addRow(objArr);
        return matrixCursor;
    }

    @Override // yh.a
    public final String j() {
        String string = Locale.getDefault().toString();
        k.l(string, "getDefault().toString()");
        return string;
    }

    public final MatrixCursor m() {
        MatrixCursor matrixCursor = new MatrixCursor(uh.a.f24100s);
        try {
            Context context = getContext();
            if (context != null) {
                XmlResourceParser xml = context.getResources().getXml(R.xml.settings_preferences);
                try {
                    int depth = xml.getDepth();
                    int[] iArr = {android.R.attr.key};
                    while (true) {
                        int next = xml.next();
                        if ((next == 3 && xml.getDepth() <= depth) || next == 1) {
                            break;
                        }
                        if (next == 2) {
                            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(Xml.asAttributeSet(xml), iArr);
                            k.l(typedArrayObtainStyledAttributes, "obtainStyledAttributes(\n…                        )");
                            matrixCursor.addRow(new String[]{typedArrayObtainStyledAttributes.getString(0)});
                            typedArrayObtainStyledAttributes.recycle();
                        }
                    }
                    uh.a.j(xml, null);
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        uh.a.j(xml, th2);
                        throw th3;
                    }
                }
            }
            c.l(matrixCursor, null);
            return matrixCursor;
        } catch (Exception unused) {
            c.l(matrixCursor, null);
            return null;
        } catch (Throwable th4) {
            try {
                throw th4;
            } catch (Throwable th5) {
                c.l(matrixCursor, th4);
                throw th5;
            }
        }
    }

    public final void n() {
        Object objN;
        ContentResolver contentResolver;
        try {
            Bundle bundle = new Bundle();
            bundle.putString("indexingType", "nonIndexableKeys");
            Context context = getContext();
            k.j(context);
            bundle.putString("authority", context.getPackageName() + ".searchindexprovider");
            Context context2 = getContext();
            objN = null;
            if (context2 != null && (contentResolver = context2.getContentResolver()) != null) {
                objN = contentResolver.call(this.f4825m, "requestIndexing", (String) null, bundle);
            }
        } catch (Throwable th2) {
            objN = uh.a.n(th2);
        }
        Throwable thA = mm.h.a(objN);
        if (thA != null) {
            LogTagBuildersKt.errorInfo(this, "Error while requestIndexing to search provider " + thA);
        }
    }

    @Override // android.content.ContentProvider
    public final boolean onCreate() {
        BuildersKt__Builders_commonKt.launch$default((CoroutineScope) this.f4827o.getValue(), null, null, new i(this, null), 3, null);
        return true;
    }
}
