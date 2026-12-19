package u4;

import android.content.Context;
import android.os.Bundle;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceComponentEntryPoint;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.PostPositionDataSource;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.ExternalMethodEventSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.qualifiers.ApplicationContext;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class n implements q, LogTag {

    @Inject
    public CommonSettingsDataSource commonSettingsSource;

    @Inject
    public DeviceStatusSource deviceStatusSource;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f23623e;

    @Inject
    public ExternalMethodEventSource eventSource;

    @Inject
    public HoneyGeneratedComponentManager<HoneySpaceComponent> generatedComponentManager;

    @Inject
    public GlobalSettingsDataSource globalSettingsDataSource;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineScope f23624h;

    @Inject
    public HoneySystemSource honeySystemSource;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final q8.g f23625i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f23626j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final mm.j f23627k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public HoneyDataSource f23628l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public HoneySpaceInfo f23629m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public PreferenceDataSource f23630n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public CoverSyncHelper f23631o;

    @Inject
    public PostPositionDataSource postPositionDataSource;

    @Inject
    public n(@ApplicationContext Context context, CoroutineScope coroutineScope, q8.g gVar) {
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "applicationScope");
        gi.k.m(gVar, "honeySpaceComponentManager");
        this.f23623e = context;
        this.f23624h = coroutineScope;
        this.f23625i = gVar;
        this.f23626j = "ExternalMethodItem";
        this.f23627k = gi.k.G(new m(this));
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:177:0x02db  */
    public final p a(String str, String str2, Bundle bundle) {
        p i1Var;
        gi.k.m(str, "methodName");
        if (this.generatedComponentManager == null) {
            LogTagBuildersKt.info(this, "Refs item is not isInitialized.");
            return new i1(this, bundle);
        }
        switch (str) {
            case "add_widget":
                i1Var = new j(this, bundle);
                break;
            case "get_hotseat_item_count":
                i1Var = new f0(this, bundle);
                break;
            case "get_vcf_file":
                i1Var = new q0(this, bundle);
                break;
            case "get_home_mode":
                i1Var = new d0(this, str2, bundle);
                break;
            case "get_folder_cell_dimension":
                i1Var = new y(this, bundle);
                break;
            case "get_supplement_service_page_visibility":
                i1Var = new n0(this, bundle);
                break;
            case "add_post_position_item":
                i1Var = new g(this, bundle);
                break;
            case "get_database_status":
                i1Var = new w(this, bundle);
                break;
            case "get_apps_item_info":
                i1Var = new r(this, bundle);
                break;
            case "get_home_item_info":
                i1Var = new b0(this, bundle);
                break;
            case "get_hotseat_maxitem_count":
                i1Var = new i0(this, bundle);
                break;
            case "get_plugin_version":
                i1Var = new j0(this, str2, bundle);
                break;
            case "get_hotseat_item":
                i1Var = new h0(this, bundle);
                break;
            case "delete_post_position_item":
                i1Var = new l(this, bundle);
                break;
            case "add_icon_to_home":
                i1Var = new f(this, bundle);
                break;
            case "get_home_cell_dimension":
                i1Var = new a0(this, bundle);
                break;
            case "remove_shortcut":
                i1Var = new d1(this, bundle);
                break;
            case "write_default_layout_xml":
                i1Var = new k1(this, str2, bundle);
                break;
            case "get_widget_info":
                i1Var = new s0(this, bundle);
                break;
            case "put_restore_file":
                i1Var = new y0(this, bundle);
                break;
            case "remove_page_from_home":
                i1Var = new c1(this, bundle);
                break;
            case "get_home_occupancy":
                i1Var = new e0(this, bundle);
                break;
            case "get_supplement_service_page_contents":
                i1Var = new m0(this, bundle);
                break;
            case "put_SRM_restore_file":
                i1Var = new z0(this, bundle);
                break;
            case "get_SRM_restore_file":
                i1Var = new l0(this, bundle);
                break;
            case "add_hotseat_item":
                i1Var = new d(this, bundle);
                break;
            case "remove_hotseat_item":
                i1Var = new a1(this, bundle);
                break;
            case "home_layout_lock":
                i1Var = new u0(this, bundle);
                break;
            case "set_supplement_service_page_visibility":
                i1Var = new g1(this, bundle);
                break;
            case "get_home_only_item_info":
                i1Var = new c0(this, bundle);
                break;
            case "make_empty_position":
                i1Var = new x0(this, bundle);
                break;
            case "get_full_sync_state":
                i1Var = new z(this, bundle);
                break;
            case "get_apps_sort_type":
                i1Var = new u(this, bundle);
                break;
            case "get_rotation_state":
                i1Var = new k0(this, bundle);
                break;
            case "remove_widget":
                i1Var = new e1(this, bundle);
                break;
            case "get_apps_cell_dimension":
                i1Var = new t(this, bundle);
                break;
            case "add_folder":
                i1Var = new b(this, bundle);
                break;
            case "switch_home_mode":
                i1Var = new h1(this, bundle);
                break;
            case "get_apps_button_state":
                i1Var = new s(this, bundle);
                break;
            case "add_shortcut":
                i1Var = new i(this, bundle);
                break;
            case "get_backup_file":
                i1Var = new v(this, bundle);
                break;
            case "appWidgetReset":
                i1Var = new k(this, str2, bundle);
                break;
            default:
                i1Var = new i1(this, bundle);
                break;
        }
        if (!(i1Var instanceof i1) && this.generatedComponentManager != null) {
            this.f23629m = ((gl.q) ((q4.a0) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(e(), 0, 1, null), q4.a0.class))).f12337a;
            this.f23630n = ((gl.q) ((q4.l0) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(e(), 0, 1, null), q4.l0.class))).f12349d;
            this.f23628l = ((gl.q) ((w0) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(e(), 0, 1, null), w0.class))).getHoneyDataSource();
            this.f23631o = ((HoneySpaceComponentEntryPoint) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(e(), 0, 1, null), HoneySpaceComponentEntryPoint.class)).getCoverSyncHelper();
            HoneySpaceInfo honeySpaceInfo = this.f23629m;
            if (honeySpaceInfo == null) {
                gi.k.Z("spaceInfo");
                throw null;
            }
            LogTagBuildersKt.info(this, "updateRefsItemsByEntryPoints. " + honeySpaceInfo);
        }
        return i1Var;
    }

    public final Context b() {
        return this.f23623e;
    }

    public final CoverSyncHelper c() {
        CoverSyncHelper coverSyncHelper = this.f23631o;
        if (coverSyncHelper != null) {
            return coverSyncHelper;
        }
        gi.k.Z("coverSyncHelper");
        throw null;
    }

    public final ExternalMethodEventSource d() {
        ExternalMethodEventSource externalMethodEventSource = this.eventSource;
        if (externalMethodEventSource != null) {
            return externalMethodEventSource;
        }
        gi.k.Z("eventSource");
        throw null;
    }

    public final HoneyGeneratedComponentManager e() {
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager = this.generatedComponentManager;
        if (honeyGeneratedComponentManager != null) {
            return honeyGeneratedComponentManager;
        }
        gi.k.Z("generatedComponentManager");
        throw null;
    }

    public final HoneyDataSource f() {
        HoneyDataSource honeyDataSource = this.f23628l;
        if (honeyDataSource != null) {
            return honeyDataSource;
        }
        gi.k.Z("honeyDataSource");
        throw null;
    }

    public final HoneySpaceInfo g() {
        HoneySpaceInfo honeySpaceInfo = this.f23629m;
        if (honeySpaceInfo != null) {
            return honeySpaceInfo;
        }
        gi.k.Z("spaceInfo");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f23626j;
    }

    public final PreferenceDataSource h() {
        PreferenceDataSource preferenceDataSource = this.f23630n;
        if (preferenceDataSource != null) {
            return preferenceDataSource;
        }
        gi.k.Z("settingsData");
        throw null;
    }
}
