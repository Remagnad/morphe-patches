package vl;

import android.content.Context;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.utils.ClassicDexModeHelper;
import com.honeyspace.common.utils.DisplayHelper;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySystemSource f24583e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineScope f24584h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final GlobalSettingsDataSource f24585i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final DisplayHelper f24586j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneyGeneratedComponentManager f24587k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Context f24588l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f24589m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public c f24590n;

    @Inject
    public b(HoneySystemSource honeySystemSource, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, GlobalSettingsDataSource globalSettingsDataSource, DisplayHelper displayHelper, HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager, @ApplicationContext Context context, ClassicDexModeHelper classicDexModeHelper) {
        k.m(honeySystemSource, "systemDataSource");
        k.m(coroutineScope, "applicationScope");
        k.m(coroutineDispatcher, "mainDispatcher");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        k.m(displayHelper, "displayHelper");
        k.m(honeyGeneratedComponentManager, "generatedComponentManager");
        k.m(context, "applicationContext");
        k.m(classicDexModeHelper, "dexModeHelper");
        this.f24583e = honeySystemSource;
        this.f24584h = coroutineScope;
        this.f24585i = globalSettingsDataSource;
        this.f24586j = displayHelper;
        this.f24587k = honeyGeneratedComponentManager;
        this.f24588l = context;
        this.f24589m = "TaskSwitcherEventHandler";
        FlowKt.launchIn(FlowKt.flowOn(FlowKt.flowCombine(honeySystemSource.getOverviewEvent(), globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getSYSTEM_SETTINGS_NEW_DEX()), new a(this, null)), coroutineDispatcher), coroutineScope);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f24589m;
    }
}
