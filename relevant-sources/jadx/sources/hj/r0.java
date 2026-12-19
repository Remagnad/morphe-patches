package hj;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.lifecycle.MutableLiveData;
import androidx.recyclerview.widget.t2;
import androidx.recyclerview.widget.w0;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.LiveIconSupplier;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class r0 extends w0 implements LogTag {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneyPot f13797h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final MutableLiveData f13798i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final StateFlow f13799j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f13800k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final HoneySystemSource f13801l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f13802m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ni.a f13803n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public um.c f13804o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r0(HoneyPot honeyPot, MutableLiveData mutableLiveData, StateFlow stateFlow, boolean z2, HoneySystemSource honeySystemSource) {
        super(new nb.a(4));
        gi.k.m(honeyPot, "honeyPot");
        gi.k.m(mutableLiveData, "iconStyle");
        gi.k.m(stateFlow, "itemLayout");
        gi.k.m(honeySystemSource, "honeySystemSource");
        this.f13797h = honeyPot;
        this.f13798i = mutableLiveData;
        this.f13799j = stateFlow;
        this.f13800k = z2;
        this.f13801l = honeySystemSource;
        this.f13802m = "AppsEdge.RecentAdapter";
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f13802m;
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(t2 t2Var, int i6) {
        View view;
        p0 p0Var = (p0) t2Var;
        gi.k.m(p0Var, "holder");
        LogTagBuildersKt.debug(this, "onBindViewHolder : pos=" + i6);
        StateFlow stateFlow = this.f13799j;
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, ((ni.b) stateFlow.getValue()).f18218b);
        AppsEdgeItem appsEdgeItem = (AppsEdgeItem) this.f3493e.f3232f.get(i6);
        p0Var.f13788i.setTag(appsEdgeItem);
        String type = appsEdgeItem.getType();
        ItemType itemType = ItemType.PAIR_APPS;
        boolean zD = gi.k.d(type, itemType.getValue());
        View view2 = null;
        MutableLiveData<IconStyle> mutableLiveData = this.f13798i;
        boolean z2 = this.f13800k;
        View view3 = p0Var.f13786e;
        if (zD) {
            IconItem item = appsEdgeItem.getItem();
            gi.k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PairAppsItem");
            PairAppsItem pairAppsItem = (PairAppsItem) item;
            pairAppsItem.setStyle(mutableLiveData);
            Honey honeyCreateHoney$default = HoneyPot.createHoney$default(this.f13797h, null, HoneyType.APPICON.getType(), 0, uh.a.Q(itemType.getValue(), pairAppsItem), 5, null);
            if (honeyCreateHoney$default != null) {
                p0Var.f13787h = honeyCreateHoney$default;
                view = honeyCreateHoney$default.getView();
                if (view != null) {
                    view.setAlpha(z2 ? 1.0f : 0.3f);
                    BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(view3), null, null, new q0(pairAppsItem, this, null), 3, null);
                    view2 = view;
                }
            }
        } else {
            IconItem item2 = appsEdgeItem.getItem();
            gi.k.k(item2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            AppItem appItem = (AppItem) item2;
            IconItem item3 = appsEdgeItem.getItem();
            item3.setStyle(mutableLiveData);
            Honey honeyCreateHoney$default2 = HoneyPot.createHoney$default(this.f13797h, null, HoneyType.APPICON.getType(), 0, uh.a.P(ItemType.APP.getValue(), item3), 5, null);
            if (honeyCreateHoney$default2 != null) {
                p0Var.f13787h = honeyCreateHoney$default2;
                view = honeyCreateHoney$default2.getView();
                if (view != null) {
                    LiveIconSupplier.Companion.attach(appItem, view);
                    view.setAlpha(z2 ? 1.0f : 0.3f);
                    view2 = view;
                }
            }
        }
        if (view2 != null) {
            layoutParams.height = ((ni.b) stateFlow.getValue()).f18218b;
            view2.setTag(appsEdgeItem);
            if (z2) {
                view2.setOnClickListener(new e2.a(27, this));
                view2.setOnLongClickListener(new t9.i(8, this, p0Var));
            }
            ViewExtensionKt.removeAllViews(view3);
            ViewExtensionKt.addView(view3, view2, layoutParams);
            um.c cVar = this.f13804o;
            if (cVar != null) {
                cVar.invoke(appsEdgeItem);
            }
        }
    }

    @Override // androidx.recyclerview.widget.k1
    public final t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        gi.k.m(viewGroup, "parent");
        LogTagBuildersKt.debug(this, "onCreateViewHolder : viewType=" + i6);
        View viewInflate = LayoutInflater.from(this.f13797h.getContext()).inflate(R.layout.apps_edge_item, (ViewGroup) null);
        gi.k.l(viewInflate, "view");
        return new p0(viewInflate);
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onViewRecycled(t2 t2Var) {
        p0 p0Var = (p0) t2Var;
        gi.k.m(p0Var, "holder");
        Object tag = p0Var.f13788i.getTag();
        LogTagBuildersKt.debug(this, "onViewRecycled : item=" + (tag instanceof AppsEdgeItem ? (AppsEdgeItem) tag : null));
        super.onViewRecycled(p0Var);
        Honey honey = p0Var.f13787h;
        if (honey != null) {
            HoneyPot.removeHoney$default(this.f13797h, honey, false, 2, null);
        }
    }
}
