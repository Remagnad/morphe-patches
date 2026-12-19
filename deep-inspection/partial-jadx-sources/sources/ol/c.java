package ol;

import android.content.Context;
import android.view.Display;
import android.view.View;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.PanelWindow;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.ui.common.entity.HoneyPot;
import gi.k;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class c implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CoroutineScope f19501e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final y8.b f19502h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final GlobalSettingsDataSource f19503i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f19504j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public d f19505k;

    @Inject
    public c(CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, y8.b bVar, x8.d dVar, GlobalSettingsDataSource globalSettingsDataSource) {
        k.m(coroutineScope, "applicationScope");
        k.m(coroutineDispatcher, "mainDispatcher");
        k.m(bVar, "oneUiSpaceAccessor");
        k.m(dVar, "togglePanel");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        this.f19501e = coroutineScope;
        this.f19502h = bVar;
        this.f19503i = globalSettingsDataSource;
        this.f19504j = "MoreTaskEventHandler";
        FlowKt.launchIn(FlowKt.flowOn(FlowKt.onEach(dVar, new b(this, null)), coroutineDispatcher), coroutineScope);
    }

    public final void a(View view, HoneyPot honeyPot) {
        LogTagBuildersKt.info(this, "[NDEX] createPanel - isNewDex(" + c() + ")");
        Context context = view.getContext();
        Display display = context.getDisplay();
        if (display == null) {
            throw new IllegalStateException("Required value was null.".toString());
        }
        Context contextCreateWindowContext = context.createWindowContext(display, PanelWindow.DEFAULT_TYPE, null);
        k.l(contextCreateWindowContext, "context.createWindowCont…       null\n            )");
        d dVar = new d(contextCreateWindowContext, this.f19502h, honeyPot);
        dVar.f19509j = view;
        dVar.create();
        dVar.attach();
        this.f19505k = dVar;
    }

    public final void b() {
        LogTagBuildersKt.info(this, "[NDEX] destroyPanel - isNewDex(" + c() + ")");
        d dVar = this.f19505k;
        if (dVar != null) {
            dVar.destroy();
        }
        this.f19505k = null;
    }

    public final boolean c() {
        Integer num = (Integer) this.f19503i.get(GlobalSettingKeys.INSTANCE.getSYSTEM_SETTINGS_NEW_DEX()).getValue();
        return num != null && num.intValue() == 1;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f19504j;
    }
}
