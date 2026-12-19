package j8;

import android.content.Context;
import android.graphics.Point;
import android.util.SparseBooleanArray;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceType;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import dagger.hilt.android.EntryPointAccessors;
import java.util.List;
import java.util.Map;
import javax.inject.Inject;
import javax.inject.Provider;
import kotlinx.coroutines.flow.StateFlow;
import org.xmlpull.v1.XmlSerializer;

/* JADX INFO: loaded from: classes.dex */
public final class p0 implements LogTag {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final List f15059l = uh.a.P("Rows", "Columns", "PageCount", "ScreenIndex");

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final List f15060m = uh.a.P("Rows_homeOnly", "Columns_homeOnly", "PageCount_homeOnly", "ScreenIndex_homeOnly");

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final List f15061n = uh.a.P("", "", "PageCount_easy", "ScreenIndex_easy");

    @Inject
    public CommonSettingsDataSource commonSettingsDataSource;

    @Inject
    public Map<String, Provider<PreferenceDataSource>> dataSources;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f15062e;

    @Inject
    public HoneyGeneratedComponentManager<HoneySpaceComponent> generatedComponentManager;

    @Inject
    public GlobalSettingsDataSource globalSettingsDataSource;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final XmlSerializer f15063h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f15064i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final SparseBooleanArray f15065j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final mm.j f15066k;

    public p0(Context context, XmlSerializer xmlSerializer) {
        gi.k.m(context, "context");
        this.f15062e = context;
        this.f15063h = xmlSerializer;
        this.f15064i = "SettingBackup";
        this.f15065j = new SparseBooleanArray(2);
        this.f15066k = gi.k.G(new o0(this));
        EntryPointAccessors entryPointAccessors = EntryPointAccessors.INSTANCE;
        Context applicationContext = context.getApplicationContext();
        gi.k.l(applicationContext, "context.applicationContext");
        gl.t tVar = (gl.t) ((q0) EntryPointAccessors.fromApplication(applicationContext, q0.class));
        this.generatedComponentManager = (HoneyGeneratedComponentManager) tVar.f12537v.get();
        this.commonSettingsDataSource = (CommonSettingsDataSource) tVar.f12542x.get();
        this.globalSettingsDataSource = (GlobalSettingsDataSource) tVar.f12522r.get();
        this.dataSources = tVar.l0();
    }

    public final void a(HoneySpaceType honeySpaceType, DisplayType displayType, boolean z2, boolean z3) {
        int iIntValue;
        int iIntValue2;
        gi.k.m(honeySpaceType, SALogging.Constants.Detail.KEY_TYPE);
        gi.k.m(displayType, "displayType");
        if (honeySpaceType != HoneySpaceType.ONE_UI_HOME_SPACE) {
            return;
        }
        LogTagBuildersKt.info(this, "--backupApplistSettings--");
        Map<String, Provider<PreferenceDataSource>> map = this.dataSources;
        if (map == null) {
            gi.k.Z("dataSources");
            throw null;
        }
        Provider<PreferenceDataSource> provider = map.get(HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME);
        if (provider == null) {
            throw new IllegalArgumentException("Required value was null.".toString());
        }
        PreferenceDataSource preferenceDataSource = provider.get();
        String value = preferenceDataSource.getApplistSortType().getValue();
        DisplayType displayType2 = DisplayType.COVER;
        if (displayType == displayType2 || (z2 && !z3)) {
            StateFlow<Integer> applistCellXForCover = preferenceDataSource.getApplistCellXForCover();
            if (applistCellXForCover == null) {
                applistCellXForCover = preferenceDataSource.getApplistCellX();
            }
            iIntValue = applistCellXForCover.getValue().intValue();
        } else {
            iIntValue = preferenceDataSource.getApplistCellX().getValue().intValue();
        }
        if (displayType == displayType2 || (z2 && !z3)) {
            StateFlow<Integer> applistCellYForCover = preferenceDataSource.getApplistCellYForCover();
            iIntValue2 = (applistCellYForCover != null ? applistCellYForCover.getValue() : preferenceDataSource.getApplistCellY().getValue()).intValue();
        } else {
            iIntValue2 = preferenceDataSource.getApplistCellY().getValue().intValue();
        }
        e("viewType_appOrder".concat(z3 ? "_full_sync_backup" : ""), gi.k.d(value, PreferenceDataSource.SortType.CUSTOM_GRID.name()) ? BnrUtils.APPS_VIEW_TYPE_CUSTOM : BnrUtils.APPS_VIEW_TYPE_ALPHABETIC);
        e("Rows_appOrder".concat(z3 ? "_full_sync_backup" : ""), String.valueOf(iIntValue2));
        e("Columns_appOrder".concat(z3 ? "_full_sync_backup" : ""), String.valueOf(iIntValue));
        this.f15063h.text(ParserConstants.NEW_LINE);
        StringBuilder sb2 = new StringBuilder("backupApplistLayout : sortType-");
        sb2.append(value);
        sb2.append(", col-");
        i4.e.u(sb2, iIntValue, ", row-", iIntValue2, ", coverMainSync-");
        sb2.append(z2);
        sb2.append(", fullSyncPostFix -");
        sb2.append(z3);
        LogTagBuildersKt.info(this, sb2.toString());
    }

    public final void b(PreferenceDataSource preferenceDataSource, DisplayType displayType, String str) {
        Point value;
        StateFlow<Point> folderGridForCover;
        if (displayType != DisplayType.COVER || (folderGridForCover = preferenceDataSource.getFolderGridForCover()) == null || (value = folderGridForCover.getValue()) == null) {
            value = preferenceDataSource.getFolderGrid().getValue();
        }
        int i6 = value.x;
        int i10 = value.y;
        StringBuilder sbU = android.support.v4.media.e.u("backupFolderGrid : ", str, ", ", i6, "X");
        sbU.append(i10);
        LogTagBuildersKt.info(this, sbU.toString());
        this.f15063h.text(ParserConstants.NEW_LINE);
        e(str, value.x + "X" + value.y);
    }

    public final void c(PreferenceDataSource preferenceDataSource, List list, int i6, DisplayType displayType, boolean z2, boolean z3) {
        int iIntValue;
        int iIntValue2;
        Integer value;
        DisplayType displayType2 = DisplayType.COVER;
        if (displayType == displayType2 || (z2 && !z3)) {
            StateFlow<Integer> workspaceCellXForCover = preferenceDataSource.getWorkspaceCellXForCover();
            if (workspaceCellXForCover == null) {
                workspaceCellXForCover = preferenceDataSource.getWorkspaceCellX();
            }
            iIntValue = workspaceCellXForCover.getValue().intValue();
        } else {
            iIntValue = preferenceDataSource.getWorkspaceCellX().getValue().intValue();
        }
        if (displayType == displayType2 || (z2 && !z3)) {
            StateFlow<Integer> workspaceCellYForCover = preferenceDataSource.getWorkspaceCellYForCover();
            if (workspaceCellYForCover == null) {
                workspaceCellYForCover = preferenceDataSource.getWorkspaceCellY();
            }
            iIntValue2 = workspaceCellYForCover.getValue().intValue();
        } else {
            iIntValue2 = preferenceDataSource.getWorkspaceCellY().getValue().intValue();
        }
        if (displayType == displayType2 || (z2 && !z3)) {
            StateFlow<Integer> defaultCoverHomePage = preferenceDataSource.getDefaultCoverHomePage();
            value = defaultCoverHomePage != null ? defaultCoverHomePage.getValue() : null;
        } else {
            value = preferenceDataSource.getDefaultHomePage().getValue();
        }
        XmlSerializer xmlSerializer = this.f15063h;
        xmlSerializer.text(ParserConstants.NEW_LINE);
        e(list.get(0) + (z3 ? "_full_sync_backup" : ""), String.valueOf(iIntValue2));
        e(list.get(1) + (z3 ? "_full_sync_backup" : ""), String.valueOf(iIntValue));
        e(list.get(2) + (z3 ? "_full_sync_backup" : ""), String.valueOf(i6));
        e(list.get(3) + (z3 ? "_full_sync_backup" : ""), String.valueOf(value));
        xmlSerializer.text(ParserConstants.NEW_LINE);
        StringBuilder sb2 = new StringBuilder("backupHomeLayout : col-");
        i4.e.u(sb2, iIntValue, ", row-", iIntValue2, ", default-");
        sb2.append(value);
        sb2.append(", coverMainSync-");
        sb2.append(z2);
        sb2.append(", fullSyncPostFix-");
        sb2.append(z3);
        LogTagBuildersKt.info(this, sb2.toString());
    }

    public final CommonSettingsDataSource d() {
        CommonSettingsDataSource commonSettingsDataSource = this.commonSettingsDataSource;
        if (commonSettingsDataSource != null) {
            return commonSettingsDataSource;
        }
        gi.k.Z("commonSettingsDataSource");
        throw null;
    }

    public final void e(String str, String str2) {
        if (str.length() == 0) {
            return;
        }
        XmlSerializer xmlSerializer = this.f15063h;
        xmlSerializer.text(ParserConstants.NEW_LINE);
        xmlSerializer.startTag(null, str);
        xmlSerializer.text(str2);
        xmlSerializer.endTag(null, str);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f15064i;
    }
}
