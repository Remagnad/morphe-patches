package ql;

import android.content.Context;
import android.view.Display;
import android.view.View;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.AlignedPanelWindow;
import com.honeyspace.common.ui.window.PanelWindow;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.honeypots.hotseat.presentation.MoreTaskRecyclerView;
import fc.i;
import gi.k;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;
import yc.g;

/* JADX INFO: loaded from: classes2.dex */
public final class c implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CoroutineScope f21027e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final y8.b f21028h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final GlobalSettingsDataSource f21029i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f21030j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public d f21031k;

    @Inject
    public c(CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, x8.d dVar, y8.b bVar, GlobalSettingsDataSource globalSettingsDataSource) {
        k.m(coroutineScope, "applicationScope");
        k.m(coroutineDispatcher, "mainDispatcher");
        k.m(dVar, "togglePanel");
        k.m(bVar, "oneUiSpaceAccessor");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        this.f21027e = coroutineScope;
        this.f21028h = bVar;
        this.f21029i = globalSettingsDataSource;
        this.f21030j = "PreviewWindowEventHandler";
        FlowKt.launchIn(FlowKt.flowOn(FlowKt.onEach(dVar, new b(this, null)), coroutineDispatcher), coroutineScope);
    }

    public static int d(View view) {
        IconItem iconItemB;
        Object tag = view.getTag();
        if (tag instanceof g) {
            iconItemB = ((g) tag).f26073n;
        } else {
            iconItemB = tag instanceof i ? ((i) tag).b() : null;
        }
        if (iconItemB instanceof AppItem) {
            return ((AppItem) iconItemB).getRunningTaskIdList().size();
        }
        return 0;
    }

    /* JADX WARN: Code duplicated, block: B:20:0x005a  */
    public final void a(View view) {
        View view2;
        boolean z2;
        LogTagBuildersKt.info(this, "[NDEX] createPanel - isNewDex(" + e() + ")");
        d dVar = this.f21031k;
        if (dVar == null || (view2 = dVar.f21034i) == null) {
            b(view);
            return;
        }
        if (view2 == null || view2.getParent() == null || view.getParent() == null) {
            z2 = true;
        } else {
            Object parent = view2.getParent();
            k.k(parent, "null cannot be cast to non-null type android.view.View");
            boolean z3 = ((View) parent) instanceof MoreTaskRecyclerView;
            Object parent2 = view.getParent();
            k.k(parent2, "null cannot be cast to non-null type android.view.View");
            if (z3 == (((View) parent2) instanceof MoreTaskRecyclerView) && d(view2) == d(view)) {
                z2 = false;
            } else {
                z2 = true;
            }
        }
        if (z2) {
            d dVar2 = this.f21031k;
            if (dVar2 != null) {
                dVar2.destroy();
            }
            b(view);
            return;
        }
        d dVar3 = this.f21031k;
        if (dVar3 != null) {
            dVar3.f21034i = view;
        }
        if (dVar3 != null) {
            dVar3.recreate();
        }
    }

    public final void b(View view) {
        Context context = view.getContext();
        Display display = context.getDisplay();
        if (display == null) {
            throw new IllegalStateException("Required value was null.".toString());
        }
        Context contextCreateWindowContext = context.createWindowContext(display, PanelWindow.DEFAULT_TYPE, null);
        k.l(contextCreateWindowContext, "context.createWindowCont…       null\n            )");
        d dVar = new d(contextCreateWindowContext, this.f21028h, view.getParent() instanceof MoreTaskRecyclerView ? AlignedPanelWindow.Align.USER_DEFINE : AlignedPanelWindow.Align.ABOVE_TASKBAR);
        dVar.f21034i = view;
        dVar.create();
        dVar.attach();
        this.f21031k = dVar;
    }

    public final void c(View view) {
        LogTagBuildersKt.info(this, "[NDEX] destroyPanel - isNewDex(" + e() + ")");
        if (view == null) {
            d dVar = this.f21031k;
            if (dVar != null) {
                dVar.destroy();
            }
            this.f21031k = null;
            return;
        }
        d dVar2 = this.f21031k;
        if (view == (dVar2 != null ? dVar2.f21034i : null)) {
            if (dVar2 != null) {
                dVar2.destroy();
            }
            this.f21031k = null;
        }
    }

    public final boolean e() {
        Integer num = (Integer) this.f21029i.get(GlobalSettingKeys.INSTANCE.getSYSTEM_SETTINGS_NEW_DEX()).getValue();
        return num != null && num.intValue() == 1;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f21030j;
    }
}
