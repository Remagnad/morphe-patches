package q4;

import android.content.Context;
import android.graphics.Point;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.common.dump.HoneySpaceInfoEntryPoint;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.qualifiers.ApplicationContext;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class k0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f20546a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final CoroutineScope f20547b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final CommonSettingsDataSource f20548c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final GlobalSettingsDataSource f20549d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final SALogging f20550e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final HoneyGeneratedComponentManager f20551f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final mm.j f20552g;

    @Inject
    public k0(@ApplicationContext Context context, CoroutineScope coroutineScope, CommonSettingsDataSource commonSettingsDataSource, GlobalSettingsDataSource globalSettingsDataSource, SALogging sALogging, HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager) {
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(commonSettingsDataSource, "commonSettingsDataSource");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        gi.k.m(sALogging, "saLogging");
        gi.k.m(honeyGeneratedComponentManager, "generatedComponentManager");
        this.f20546a = context;
        this.f20547b = coroutineScope;
        this.f20548c = commonSettingsDataSource;
        this.f20549d = globalSettingsDataSource;
        this.f20550e = sALogging;
        this.f20551f = honeyGeneratedComponentManager;
        this.f20552g = gi.k.G(new j0(this));
        FlowKt.launchIn(FlowKt.onEach(sALogging.getStatusLoggingEvent(), new i0(this, null)), coroutineScope);
    }

    public static String a(Point point) {
        if (i4.e.w(4, 5, point)) {
            return "1";
        }
        if (i4.e.w(4, 6, point)) {
            return "2";
        }
        if (i4.e.w(5, 5, point)) {
            return "3";
        }
        if (i4.e.w(5, 6, point)) {
            return "4";
        }
        if (i4.e.w(6, 6, point)) {
            return SALogging.Constants.Detail.ITEM_CLICK_HOTSEAT_FOLDER;
        }
        if (i4.e.w(6, 5, point)) {
            return SALogging.Constants.Detail.ITEM_CLICK_APP_FOLDER;
        }
        if (i4.e.w(3, 5, point)) {
            return "7";
        }
        if (i4.e.w(8, 5, point)) {
            return "8";
        }
        return i4.e.w(10, 5, point) ? "9" : "Empty";
    }

    public static String b(Point point) {
        if (i4.e.w(3, 4, point)) {
            return "1";
        }
        return i4.e.w(4, 4, point) ? "2" : "Empty";
    }

    public static String c(Point point) {
        if (i4.e.w(4, 5, point)) {
            return "1";
        }
        if (i4.e.w(4, 6, point)) {
            return "2";
        }
        if (i4.e.w(5, 5, point)) {
            return "3";
        }
        if (i4.e.w(5, 6, point)) {
            return "4";
        }
        if (i4.e.w(4, 4, point)) {
            return SALogging.Constants.Detail.ITEM_CLICK_HOTSEAT_FOLDER;
        }
        if (i4.e.w(6, 5, point)) {
            return SALogging.Constants.Detail.ITEM_CLICK_APP_FOLDER;
        }
        if (i4.e.w(3, 5, point)) {
            return "7";
        }
        if (i4.e.w(8, 5, point)) {
            return "8";
        }
        return i4.e.w(10, 5, point) ? "9" : "Empty";
    }

    public final PreferenceDataSource d() {
        return (PreferenceDataSource) this.f20552g.getValue();
    }

    public final HoneySpaceInfo e() {
        return ((HoneySpaceInfoEntryPoint) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(this.f20551f, 0, 1, null), HoneySpaceInfoEntryPoint.class)).getHoneySpaceInfo();
    }
}
