package j8;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.LauncherApps;
import android.content.pm.PackageManager;
import android.os.Process;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.common.minusonepage.MinusOnePageUtils;
import com.samsung.android.feature.SemFloatingFeature;
import dagger.hilt.android.EntryPointAccessors;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import org.xmlpull.v1.XmlPullParser;

/* JADX INFO: loaded from: classes.dex */
public final class z0 implements LogTag {

    @Inject
    public CommonSettingsDataSource commonSettingsDataSource;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f15134e;

    @Inject
    public GlobalSettingsDataSource globalSettingsDataSource;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f15135h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CoroutineScope f15136i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public String f15137j;

    public z0(Context context, DisplayType displayType) {
        gi.k.m(context, "context");
        this.f15134e = context;
        this.f15135h = "SettingRestoreParser";
        this.f15136i = CoroutineScopeKt.CoroutineScope(Dispatchers.getIO());
        this.f15137j = "";
        EntryPointAccessors entryPointAccessors = EntryPointAccessors.INSTANCE;
        Context applicationContext = context.getApplicationContext();
        gi.k.l(applicationContext, "context.applicationContext");
        gl.t tVar = (gl.t) ((a1) EntryPointAccessors.fromApplication(applicationContext, a1.class));
        this.globalSettingsDataSource = (GlobalSettingsDataSource) tVar.f12522r.get();
        this.commonSettingsDataSource = (CommonSettingsDataSource) tVar.f12542x.get();
    }

    public final CommonSettingsDataSource a() {
        CommonSettingsDataSource commonSettingsDataSource = this.commonSettingsDataSource;
        if (commonSettingsDataSource != null) {
            return commonSettingsDataSource;
        }
        gi.k.Z("commonSettingsDataSource");
        throw null;
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public final void b(XmlPullParser xmlPullParser, boolean z2) {
        String name = xmlPullParser.getName();
        if (name != null) {
            int iHashCode = name.hashCode();
            int i6 = 1;
            Context context = this.f15134e;
            switch (iHashCode) {
                case -2079312945:
                    if (name.equals("lock_layout_setting") && xmlPullParser.next() == 4) {
                        boolean z3 = Boolean.parseBoolean(xmlPullParser.getText());
                        LogTagBuildersKt.info(this, "restore lockScreenLayoutSetting : " + z3);
                        BuildersKt__Builders_commonKt.launch$default(this.f15136i, null, null, new u0(this, z3, null), 3, null);
                        return;
                    }
                    return;
                case -1961821587:
                    if (name.equals("screenContent")) {
                        c(xmlPullParser, z2);
                        return;
                    }
                    return;
                case -1901998375:
                    if (name.equals("cover_main_sync") && Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() && xmlPullParser.next() == 4) {
                        boolean z9 = Boolean.parseBoolean(xmlPullParser.getText());
                        LogTagBuildersKt.info(this, "restore coverMainSync : " + z9);
                        BuildersKt__Builders_commonKt.launch$default(this.f15136i, null, null, new t0(this, z9, null), 3, null);
                        return;
                    }
                    return;
                case -1831641407:
                    if (name.equals("notification_panel_setting") && xmlPullParser.next() == 4) {
                        boolean z10 = Boolean.parseBoolean(xmlPullParser.getText());
                        LogTagBuildersKt.info(this, "restore notiPanelSetting : " + z10);
                        BuildersKt__Builders_commonKt.launch$default(this.f15136i, null, null, new v0(this, z10, null), 3, null);
                        return;
                    }
                    return;
                case -1244334600:
                    if (name.equals("from_iOS")) {
                        c(xmlPullParser, z2);
                        return;
                    }
                    return;
                case 363025934:
                    if (name.equals("suggested_apps") && xmlPullParser.next() == 4) {
                        boolean z11 = Boolean.parseBoolean(xmlPullParser.getText());
                        LogTagBuildersKt.info(this, "restore SuggestedApps : " + z11);
                        context.getSharedPreferences(BnrUtils.RECENTS_SHARED_PREF_KEY, 0).edit().putBoolean(PreferenceDataSource.Constants.KEY_SUGGESTED_APPS, z11).apply();
                        return;
                    }
                    return;
                case 686768471:
                    if (name.equals("zeroPage") && xmlPullParser.next() == 4) {
                        boolean z12 = Boolean.parseBoolean(xmlPullParser.getText());
                        String str = MinusOnePageUtils.BIXBYHOME_PACKAGE_NAME;
                        if (!z12 || !gi.k.d(MinusOnePageUtils.BIXBYHOME_PACKAGE_NAME, this.f15137j) || !((LauncherApps) context.getSystemService(LauncherApps.class)).isPackageEnabled(this.f15137j, Process.myUserHandle())) {
                            String string = SemFloatingFeature.getInstance().getString("SEC_FLOATING_FEATURE_LAUNCHER_CONFIG_ZERO_PAGE_PACKAGE_NAMES");
                            gi.k.l(string, "getInstance()\n          …ZERO_PAGE_PACKAGE_NAMES\")");
                            if (dn.n.h0(string, "com.google.android.googlequicksearchbox", false)) {
                                try {
                                    context.getPackageManager().getPackageInfo("com.google.android.googlequicksearchbox", 0);
                                } catch (PackageManager.NameNotFoundException unused) {
                                    i6 = 0;
                                }
                                if (i6 != 0) {
                                    str = "com.google.android.googlequicksearchbox";
                                }
                            }
                            break;
                        }
                        BuildersKt__Builders_commonKt.launch$default(this.f15136i, null, null, new y0(this, str, null), 3, null);
                        return;
                    }
                    return;
                case 775586744:
                    if (name.equals("restore_max_size_grid") && xmlPullParser.next() == 4) {
                        boolean z13 = Boolean.parseBoolean(xmlPullParser.getText());
                        LogTagBuildersKt.info(this, "restore needToRestoreDefaultGrid-" + z13);
                        BnrUtils.INSTANCE.setRestoredDefaultGrid(z13);
                        return;
                    }
                    return;
                case 844748620:
                    if (name.equals("add_icon_to_home_setting") && xmlPullParser.next() == 4) {
                        boolean z14 = Boolean.parseBoolean(xmlPullParser.getText());
                        LogTagBuildersKt.info(this, "restore addIconToHomeFinderSetting : " + z14);
                        BuildersKt__Builders_commonKt.launch$default(this.f15136i, null, null, new r0(this, z14, null), 3, null);
                        return;
                    }
                    return;
                case 958086287:
                    if (name.equals("quick_access_finder") && xmlPullParser.next() == 4) {
                        boolean z15 = Boolean.parseBoolean(xmlPullParser.getText());
                        LogTagBuildersKt.info(this, "restore quickAccessFinderSetting : " + z15);
                        BuildersKt__Builders_commonKt.launch$default(this.f15136i, null, null, new x0(this, z15, null), 3, null);
                        return;
                    }
                    return;
                case 1303830578:
                    if (name.equals("minusOnePageChangedApp") && xmlPullParser.next() == 4) {
                        String text = xmlPullParser.getText();
                        gi.k.l(text, "parser.text");
                        this.f15137j = text;
                        LogTagBuildersKt.info(this, "restore zeroPageContent : ".concat(text));
                        return;
                    }
                    return;
                case 1614435717:
                    if (name.equals("only_portrait_mode_setting") && !Rune.Companion.getSUPPORT_TABLET_TYPE() && xmlPullParser.next() == 4) {
                        boolean z16 = Boolean.parseBoolean(xmlPullParser.getText());
                        LogTagBuildersKt.info(this, "restore portOnlySetting : " + z16);
                        BuildersKt__Builders_commonKt.launch$default(this.f15136i, null, null, new w0(this, z16, null), 3, null);
                        return;
                    }
                    return;
                case 1859375420:
                    if (name.equals("badge_on_off_setting") && xmlPullParser.next() == 4) {
                        int i10 = Integer.parseInt(xmlPullParser.getText());
                        LogTagBuildersKt.info(this, "restore badgeSetting : " + i10);
                        kotlin.jvm.internal.x xVar = new kotlin.jvm.internal.x();
                        xVar.f16617e = 1;
                        if (i10 != -2) {
                            if (i10 == -1) {
                                xVar.f16617e = 0;
                            } else if (i10 == 0) {
                                xVar.f16617e = 1;
                            } else if (i10 == 1) {
                                xVar.f16617e = 1;
                            }
                            i6 = 0;
                        } else {
                            xVar.f16617e = 0;
                        }
                        GlobalSettingsDataSource globalSettingsDataSource = this.globalSettingsDataSource;
                        if (globalSettingsDataSource == null) {
                            gi.k.Z("globalSettingsDataSource");
                            throw null;
                        }
                        GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
                        globalSettingsDataSource.put(globalSettingKeys.getBADGE_ENABLE(), Integer.valueOf(xVar.f16617e));
                        GlobalSettingsDataSource globalSettingsDataSource2 = this.globalSettingsDataSource;
                        if (globalSettingsDataSource2 == null) {
                            gi.k.Z("globalSettingsDataSource");
                            throw null;
                        }
                        globalSettingsDataSource2.put(globalSettingKeys.getBADGE_TYPE(), Integer.valueOf(i6));
                        BuildersKt__Builders_commonKt.launch$default(this.f15136i, null, null, new s0(this, xVar, null), 3, null);
                        return;
                    }
                    return;
                default:
                    return;
            }
        }
    }

    public final void c(XmlPullParser xmlPullParser, boolean z2) {
        if (!z2) {
            if (xmlPullParser.next() != 4) {
                return;
            }
            boolean z3 = Boolean.parseBoolean(xmlPullParser.getText());
            LogTagBuildersKt.info(this, "restore homeMode : isHomeOnly-" + z3);
            BnrUtils.INSTANCE.setRestoredSpace(z3);
            return;
        }
        SharedPreferences sharedPreferences = this.f15134e.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0);
        if (sharedPreferences.contains(BnrUtils.IOS_HOME_MODE_KEY)) {
            boolean z9 = sharedPreferences.getBoolean(BnrUtils.IOS_HOME_MODE_KEY, false);
            LogTagBuildersKt.info(this, "restore homeMode from ios : " + z9);
            BnrUtils.INSTANCE.setRestoredSpace(z9);
            sharedPreferences.edit().remove(BnrUtils.IOS_HOME_MODE_KEY).apply();
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f15135h;
    }
}
