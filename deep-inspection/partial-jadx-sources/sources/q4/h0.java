package q4;

import android.content.Context;
import android.view.Display;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneyGeneratedComponentManagerEntryPoint;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceComponentEntryPoint;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.ui.common.taskChangerLayout.RecentStylerEntryPoint;
import com.sec.android.app.launcher.R;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes.dex */
public final class h0 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20539e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Context f20540h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ h0(Context context, int i6) {
        super(0);
        this.f20539e = i6;
        this.f20540h = context;
    }

    public final DeviceStatusSource a() {
        int i6 = this.f20539e;
        Context context = this.f20540h;
        switch (i6) {
            case 17:
                break;
            case 18:
            default:
                break;
            case 19:
                break;
        }
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getDeviceStatusSource();
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final WindowBounds mo181invoke() {
        int i6 = this.f20539e;
        Context context = this.f20540h;
        switch (i6) {
            case 10:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(context);
            case 11:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(ContextExtensionKt.getHomeContext(context));
            case 12:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(context);
            case 13:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(context);
            case 14:
            case 15:
            case 16:
            case 17:
            case 19:
            default:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(context);
            case 18:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(context);
            case 20:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(context);
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        int i6 = this.f20539e;
        Context context = this.f20540h;
        switch (i6) {
            case 2:
                return Integer.valueOf(context.getResources().getDimensionPixelOffset(R.dimen.main_ui_swipe_min_distance_y));
            default:
                return Integer.valueOf(context.getResources().getDimensionPixelOffset(R.dimen.main_ui_swipe_min_distance_to_hide_sip_y));
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final GlobalSettingsDataSource mo181invoke() {
        int i6 = this.f20539e;
        Context context = this.f20540h;
        switch (i6) {
            case 4:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getGlobalSettingsDataSource();
            case 5:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getGlobalSettingsDataSource();
            case 6:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getGlobalSettingsDataSource();
            case 7:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getGlobalSettingsDataSource();
            case 8:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getGlobalSettingsDataSource();
            case 23:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getGlobalSettingsDataSource();
            case 24:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getGlobalSettingsDataSource();
            default:
                return ((SingletonEntryPoint) EntryPoints.get(context, SingletonEntryPoint.class)).getGlobalSettingsDataSource();
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f20539e;
        Context context = this.f20540h;
        switch (i6) {
            case 0:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getOpenThemeDataSource();
            case 1:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getShortcutDataSource();
            case 2:
                return mo181invoke();
            case 3:
                return mo181invoke();
            case 4:
                return mo181invoke();
            case 5:
                return mo181invoke();
            case 6:
                return mo181invoke();
            case 7:
                return mo181invoke();
            case 8:
                return mo181invoke();
            case 9:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getBackgroundUtils();
            case 10:
                return mo181invoke();
            case 11:
                return mo181invoke();
            case 12:
                return mo181invoke();
            case 13:
                return mo181invoke();
            case 14:
                return mo181invoke();
            case 15:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getAccessibilityUtils();
            case 16:
                return mo181invoke();
            case 17:
                return a();
            case 18:
                return mo181invoke();
            case 19:
                return a();
            case 20:
                return mo181invoke();
            case 21:
                return a();
            case 22:
                return mo181invoke();
            case 23:
                return mo181invoke();
            case 24:
                return mo181invoke();
            case 25:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getCommonSettingsDataSource();
            case 26:
                return mo181invoke();
            case 27:
                HoneyGeneratedComponentManager<HoneySpaceComponent> honeySpaceComponent = ((HoneyGeneratedComponentManagerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), HoneyGeneratedComponentManagerEntryPoint.class)).getHoneySpaceComponent();
                Display display = context.getDisplay();
                return ((HoneySpaceComponentEntryPoint) EntryPoints.get(honeySpaceComponent.generatedComponent(display != null ? display.getDisplayId() : 0), HoneySpaceComponentEntryPoint.class)).getPreferenceDataSource();
            case 28:
                return mo181invoke();
            default:
                return ((RecentStylerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), RecentStylerEntryPoint.class)).getRecentStyler();
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final SALogging mo181invoke() {
        int i6 = this.f20539e;
        Context context = this.f20540h;
        switch (i6) {
            case 14:
                break;
            case 15:
            default:
                break;
            case 16:
                break;
        }
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getSALoggingHelper();
    }
}
