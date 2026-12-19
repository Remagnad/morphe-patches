package nb;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import androidx.databinding.DataBindingUtil;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import androidx.lifecycle.ViewModelLazy;
import androidx.recyclerview.widget.r;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.AppShortcutBadge;
import com.honeyspace.ui.common.iconview.AppShortcutBadgeCreator;
import com.honeyspace.ui.common.iconview.IconSupplier;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.tips.TaskbarTips;
import com.honeyspace.ui.honeypots.history.presentation.HistoryRecyclerView;
import com.honeyspace.ui.honeypots.history.presentation.LinearLayoutManagerWrapper;
import com.honeyspace.ui.honeypots.history.viewmodel.HistoryViewModel;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.jvm.internal.a0;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends HoneyPot {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySharedData f18158e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneySystemSource f18159h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f18160i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public HistoryRecyclerView f18161j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public f f18162k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ViewModelLazy f18163l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ob.b f18164m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final r f18165n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final h f18166o;

    @Inject
    public TaskbarTips taskbarTips;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    @Inject
    public l(Context context, HoneySharedData honeySharedData, HoneySystemSource honeySystemSource) {
        super(context, null, 2, 0 == true ? 1 : 0);
        gi.k.m(context, "context");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(honeySystemSource, "honeySystemSource");
        this.f18158e = honeySharedData;
        this.f18159h = honeySystemSource;
        this.f18160i = "HistoryPot";
        k kVar = new k(this);
        this.f18163l = new ViewModelLazy(a0.a(HistoryViewModel.class), new r9.l(this, 7), kVar, null, 8, null);
        this.f18165n = new r();
        this.f18166o = new h(this, context);
    }

    public final HistoryViewModel a() {
        return (HistoryViewModel) this.f18163l.getValue();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void changeState(HoneyState honeyState, float f10) {
        gi.k.m(honeyState, "honeyState");
        if (gi.k.d(honeyState, HomeScreen.Edit.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.WidgetList.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.Grid.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.OpenFolder.INSTANCE)) {
            HistoryRecyclerView historyRecyclerView = this.f18161j;
            if (historyRecyclerView == null) {
                gi.k.Z("recyclerView");
                throw null;
            }
            if (!(historyRecyclerView.getAlpha() == 0.0f)) {
                HistoryRecyclerView historyRecyclerView2 = this.f18161j;
                if (historyRecyclerView2 == null) {
                    gi.k.Z("recyclerView");
                    throw null;
                }
                historyRecyclerView2.setAlpha(1.0f - (f10 * 1.0f));
            }
        } else {
            HistoryRecyclerView historyRecyclerView3 = this.f18161j;
            if (historyRecyclerView3 == null) {
                gi.k.Z("recyclerView");
                throw null;
            }
            if (!(historyRecyclerView3.getAlpha() == 1.0f)) {
                HistoryRecyclerView historyRecyclerView4 = this.f18161j;
                if (historyRecyclerView4 == null) {
                    gi.k.Z("recyclerView");
                    throw null;
                }
                historyRecyclerView4.setAlpha(f10 * 1.0f);
            }
        }
        HistoryRecyclerView historyRecyclerView5 = this.f18161j;
        if (historyRecyclerView5 != null) {
            historyRecyclerView5.setVisibility(historyRecyclerView5.getAlpha() == 0.0f ? 8 : 0);
        } else {
            gi.k.Z("recyclerView");
            throw null;
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View createView() {
        this.f18164m = new ob.b();
        kb.a aVar = (kb.a) DataBindingUtil.inflate(getLayoutInflater(), R.layout.history_pot_view, null, false);
        f fVar = new f(this, a().f6866y, a().w, a().f6863u, this.f18166o, this.f18159h);
        aVar.f16434e.setAdapter(fVar);
        getContext();
        LinearLayoutManagerWrapper linearLayoutManagerWrapper = new LinearLayoutManagerWrapper();
        HistoryRecyclerView historyRecyclerView = aVar.f16434e;
        historyRecyclerView.setLayoutManager(linearLayoutManagerWrapper);
        historyRecyclerView.setFocusable(0);
        this.f18161j = historyRecyclerView;
        historyRecyclerView.setItemViewCacheSize(5);
        this.f18162k = fVar;
        aVar.setLifecycleOwner(this);
        a().f6861s.observe(this, new com.honeyspace.ui.common.d(4, new a2.c(22, this, aVar)));
        FlowKt.launchIn(FlowKt.onEach(a().G, new j(this, fVar, null)), getHoneyPotScope());
        View root = aVar.getRoot();
        gi.k.l(root, "root");
        return root;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f18160i;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.ui.common.entity.HoneyUIComponent, com.honeyspace.sdk.Honey
    public final void onDestroy() {
        a().f6861s.removeObservers(this);
        super.onDestroy();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void refresh(int i6) {
        HistoryViewModel historyViewModelA = a();
        if (i6 == 1) {
            historyViewModelA.f6860r.setValue(new pb.g("Update"));
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(historyViewModelA), null, null, new pb.k(historyViewModelA, null), 3, null);
        } else {
            historyViewModelA.getClass();
        }
        List<Honey> honeys = getHoneys();
        ArrayList arrayList = new ArrayList();
        for (Object obj : honeys) {
            if (obj instanceof HoneyPot) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((HoneyPot) it.next()).refresh(i6);
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void updateData(HoneyData honeyData) {
        Honey honey;
        View view;
        MutableLiveData<x0.h> supplier;
        View view2;
        gi.k.m(honeyData, "honeyData");
        List<Object> data = honeyData.getData();
        if (data != null) {
            Object obj = data.get(0);
            gi.k.k(obj, "null cannot be cast to non-null type kotlin.Int");
            int iIntValue = ((Integer) obj).intValue();
            Object obj2 = data.get(1);
            gi.k.k(obj2, "null cannot be cast to non-null type kotlin.Int");
            int iIntValue2 = ((Integer) obj2).intValue();
            LogTagBuildersKt.info(this, "updateData iconSize = " + iIntValue + ", itemWidth = " + iIntValue2);
            MutableLiveData mutableLiveData = a().f6866y;
            a().getClass();
            mutableLiveData.setValue(new IconStyle(iIntValue, true, 0, 0, 0, 0, 0.0f, false, 0.0f, 0.0f, 0.0f, 0, null, false, false, 32764, null));
            if (((Number) a().w.getValue()).intValue() != iIntValue2) {
                a().w.setValue(Integer.valueOf(iIntValue2));
                f fVar = this.f18162k;
                if (fVar == null) {
                    gi.k.Z("historyAdapter");
                    throw null;
                }
                Iterator it = fVar.f18144o.iterator();
                while (it.hasNext()) {
                    Honey honey2 = ((b) it.next()).f18126h;
                    ViewGroup.LayoutParams layoutParams = (honey2 == null || (view2 = honey2.getView()) == null) ? null : view2.getLayoutParams();
                    if (layoutParams != null) {
                        layoutParams.width = ((Number) fVar.f18139j.getValue()).intValue();
                    }
                }
            }
            if (a().b() == 0) {
                HistoryViewModel.e(a(), 0L, null, 3);
            }
            f fVar2 = this.f18162k;
            if (fVar2 == null) {
                gi.k.Z("historyAdapter");
                throw null;
            }
            for (b bVar : fVar2.f18144o) {
                IconItem iconItem = bVar.f18125e;
                if (iconItem instanceof AppItem) {
                    AppShortcutBadgeCreator appShortcutBadgeCreator = AppShortcutBadgeCreator.INSTANCE;
                    Context context = fVar2.f18137h.getContext();
                    IconItem iconItem2 = bVar.f18125e;
                    gi.k.k(iconItem2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                    AppShortcutBadge appShortcutBadgeCreate = appShortcutBadgeCreator.create(context, ((AppItem) iconItem2).getComponent());
                    if (appShortcutBadgeCreate != null && (honey = bVar.f18126h) != null && (view = honey.getView()) != null && (view instanceof IconView)) {
                        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(view), null, null, new d(fVar2, bVar, appShortcutBadgeCreate, iIntValue, null), 3, null);
                    }
                } else {
                    x0.h value = (iconItem == null || (supplier = iconItem.getSupplier()) == null) ? null : supplier.getValue();
                    IconSupplier iconSupplier = value instanceof IconSupplier ? (IconSupplier) value : null;
                    if (iconSupplier != null) {
                        iconSupplier.updateIconSize(iIntValue);
                    }
                }
            }
        }
        super.updateData(honeyData);
    }
}
