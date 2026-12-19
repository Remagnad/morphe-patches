package q4;

import com.android.homescreen.settings.CoverMainSyncSettingsActivity;
import com.android.homescreen.settings.HomeModeChangeActivity;
import com.android.homescreen.settings.HomeScreenSettingsActivity;
import com.android.homescreen.settings.MinusOnePageSettingActivity;
import com.honeyspace.common.di.CoroutineModule_ProvideIoDispatcherFactory;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.ui.common.minusonepage.MinusOnePageUtils;
import dagger.hilt.internal.GeneratedComponentManagerHolder;
import dagger.hilt.internal.UnsafeCasts;

/* JADX INFO: loaded from: classes.dex */
public abstract class t extends i {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f20586k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f20587l;

    public t(int i6) {
        this.f20586k = i6;
        if (i6 == 1) {
            this.f20587l = false;
            addOnContextAvailableListener(new f.r(this, 4));
            return;
        }
        if (i6 == 2) {
            this.f20587l = false;
            addOnContextAvailableListener(new f.r(this, 5));
            return;
        }
        int i10 = 3;
        if (i6 != 3) {
            this.f20587l = false;
            addOnContextAvailableListener(new f.r(this, i10));
        } else {
            this.f20587l = false;
            addOnContextAvailableListener(new f.r(this, 6));
        }
    }

    @Override // q4.r
    public final void h() {
        switch (this.f20586k) {
            case 0:
                if (!this.f20587l) {
                    this.f20587l = true;
                    q qVar = (q) ((GeneratedComponentManagerHolder) UnsafeCasts.unsafeCast(this)).generatedComponent();
                    CoverMainSyncSettingsActivity coverMainSyncSettingsActivity = (CoverMainSyncSettingsActivity) UnsafeCasts.unsafeCast(this);
                    gl.t tVar = ((gl.i) qVar).f12284a;
                    coverMainSyncSettingsActivity.commonSettingsDataSource = (CommonSettingsDataSource) tVar.f12542x.get();
                    coverMainSyncSettingsActivity.globalSettingsDataSource = (GlobalSettingsDataSource) tVar.f12522r.get();
                    coverMainSyncSettingsActivity.generatedComponentManager = (HoneyGeneratedComponentManager) tVar.f12537v.get();
                    coverMainSyncSettingsActivity.honeySpaceComponentManager = (q8.g) tVar.f12537v.get();
                    coverMainSyncSettingsActivity.saLogging = (SALogging) tVar.f12462c0.get();
                    coverMainSyncSettingsActivity.deviceStatusSource = (DeviceStatusSource) tVar.w.get();
                }
                break;
            case 1:
                if (!this.f20587l) {
                    this.f20587l = true;
                    v vVar = (v) ((GeneratedComponentManagerHolder) UnsafeCasts.unsafeCast(this)).generatedComponent();
                    HomeModeChangeActivity homeModeChangeActivity = (HomeModeChangeActivity) UnsafeCasts.unsafeCast(this);
                    gl.t tVar2 = ((gl.i) vVar).f12284a;
                    homeModeChangeActivity.commonSettingsDataSource = (CommonSettingsDataSource) tVar2.f12542x.get();
                    homeModeChangeActivity.globalSettingsDataSource = (GlobalSettingsDataSource) tVar2.f12522r.get();
                    homeModeChangeActivity.generatedComponentManager = (HoneyGeneratedComponentManager) tVar2.f12537v.get();
                    homeModeChangeActivity.deviceStatusSource = (DeviceStatusSource) tVar2.w.get();
                }
                break;
            case 2:
                if (!this.f20587l) {
                    this.f20587l = true;
                    y yVar = (y) ((GeneratedComponentManagerHolder) UnsafeCasts.unsafeCast(this)).generatedComponent();
                    HomeScreenSettingsActivity homeScreenSettingsActivity = (HomeScreenSettingsActivity) UnsafeCasts.unsafeCast(this);
                    gl.t tVar3 = ((gl.i) yVar).f12284a;
                    homeScreenSettingsActivity.commonSettingsDataSource = (CommonSettingsDataSource) tVar3.f12542x.get();
                    homeScreenSettingsActivity.globalSettingsDataSource = (GlobalSettingsDataSource) tVar3.f12522r.get();
                    homeScreenSettingsActivity.generatedComponentManager = (HoneyGeneratedComponentManager) tVar3.f12537v.get();
                    homeScreenSettingsActivity.saLogging = (SALogging) tVar3.f12462c0.get();
                }
                break;
            default:
                if (!this.f20587l) {
                    this.f20587l = true;
                    g0 g0Var = (g0) ((GeneratedComponentManagerHolder) UnsafeCasts.unsafeCast(this)).generatedComponent();
                    MinusOnePageSettingActivity minusOnePageSettingActivity = (MinusOnePageSettingActivity) UnsafeCasts.unsafeCast(this);
                    gl.t tVar4 = ((gl.i) g0Var).f12284a;
                    minusOnePageSettingActivity.commonSettingsDataSource = (CommonSettingsDataSource) tVar4.f12542x.get();
                    minusOnePageSettingActivity.globalSettingsDataSource = (GlobalSettingsDataSource) tVar4.f12522r.get();
                    minusOnePageSettingActivity.generatedComponentManager = (HoneyGeneratedComponentManager) tVar4.f12537v.get();
                    minusOnePageSettingActivity.minusOnePageUtils = (MinusOnePageUtils) tVar4.N0.get();
                    minusOnePageSettingActivity.ioDispatcher = CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(tVar4.f12461c);
                    minusOnePageSettingActivity.saLogging = (SALogging) tVar4.f12462c0.get();
                }
                break;
        }
    }
}
