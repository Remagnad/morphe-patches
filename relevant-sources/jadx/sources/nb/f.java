package nb;

import android.os.UserHandle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.lifecycle.LiveData;
import androidx.lifecycle.MutableLiveData;
import androidx.recyclerview.widget.t2;
import androidx.recyclerview.widget.w0;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.iconview.LiveIconSupplier;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.List;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends w0 implements LogTag {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneyPot f18137h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final MutableLiveData f18138i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final StateFlow f18139j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final LiveData f18140k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final h f18141l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final HoneySystemSource f18142m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f18143n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ArrayList f18144o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f18145p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final mm.j f18146q;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(HoneyPot honeyPot, MutableLiveData mutableLiveData, MutableStateFlow mutableStateFlow, MutableLiveData mutableLiveData2, h hVar, HoneySystemSource honeySystemSource) {
        super(new a(0));
        gi.k.m(honeyPot, "honeyPot");
        gi.k.m(mutableLiveData, "iconStyle");
        gi.k.m(mutableStateFlow, "itemWidth");
        gi.k.m(mutableLiveData2, "isLoading");
        gi.k.m(hVar, "action");
        gi.k.m(honeySystemSource, "honeySystemSource");
        this.f18137h = honeyPot;
        this.f18138i = mutableLiveData;
        this.f18139j = mutableStateFlow;
        this.f18140k = mutableLiveData2;
        this.f18141l = hVar;
        this.f18142m = honeySystemSource;
        this.f18143n = "HistoryAdapter";
        this.f18144o = new ArrayList();
        this.f18145p = 2;
        this.f18146q = gi.k.G(new r9.b(17, this));
    }

    @Override // androidx.recyclerview.widget.w0, androidx.recyclerview.widget.k1
    public final int getItemCount() {
        return Math.min(this.f3493e.f3232f.size(), this.f18145p);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f18143n;
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(t2 t2Var, int i6) {
        View view;
        b bVar = (b) t2Var;
        gi.k.m(bVar, "holder");
        lb.a aVar = (lb.a) this.f3493e.f3232f.get(i6);
        IconItem iconItem = aVar.f16822e;
        bVar.f18125e = iconItem;
        boolean z2 = iconItem instanceof AppItem;
        View view2 = null;
        MutableLiveData<IconStyle> mutableLiveData = this.f18138i;
        int i10 = 1;
        if (z2) {
            gi.k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            AppItem appItem = (AppItem) iconItem;
            appItem.setStyle(mutableLiveData);
            List listP = uh.a.P(ItemType.APP.getValue(), iconItem);
            Honey honey = bVar.f18126h;
            if (honey != null) {
                honey.updateData(new HoneyData(-1, listP, null, null, 8, null));
            }
            Honey honey2 = bVar.f18126h;
            if (honey2 != null && (view = honey2.getView()) != null) {
                LiveIconSupplier.Companion.attach(appItem, view);
                view2 = view;
            }
        } else {
            gi.k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PairAppsItem");
            PairAppsItem pairAppsItem = (PairAppsItem) iconItem;
            pairAppsItem.setStyle(mutableLiveData);
            List listP2 = uh.a.P(ItemType.APP.getValue(), iconItem);
            Honey honey3 = bVar.f18126h;
            if (honey3 != null) {
                honey3.updateData(new HoneyData(-1, listP2, null, null, 8, null));
            }
            Honey honey4 = bVar.f18126h;
            if (honey4 != null && (view = honey4.getView()) != null) {
                BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(view), null, null, new e(pairAppsItem, this, null), 3, null);
                view2 = view;
            }
        }
        View view3 = view2;
        if (view3 != null) {
            IconView iconView = (IconView) view3;
            iconView.setTaskbarIcon(true);
            view3.setOnClickListener(new com.honeyspace.search.plugin.honeyboard.a(this, view3, i6, aVar, 5));
            view3.setOnLongClickListener(new com.honeyspace.ui.common.quickoption.b(this, view3, aVar, i10));
            iconView.setFocusable(false);
        }
    }

    @Override // androidx.recyclerview.widget.k1
    public final t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        gi.k.m(viewGroup, "parent");
        HoneyPot honeyPot = this.f18137h;
        View viewInflate = LayoutInflater.from(honeyPot.getContext()).inflate(R.layout.history_item, viewGroup, false);
        String packageName = viewGroup.getContext().getPackageName();
        String type = HoneyType.APPICON.getType();
        MutableLiveData mutableLiveData = new MutableLiveData(null);
        MutableLiveData mutableLiveData2 = new MutableLiveData(null);
        MutableLiveData mutableLiveData3 = new MutableLiveData(0);
        MutableLiveData mutableLiveData4 = new MutableLiveData(new IconStyle(0, false, 0, 0, 0, 0, 0.0f, false, 0.0f, 0.0f, 0.0f, 0, null, false, false, 32767, null));
        UserHandle userHandleSemOf = UserHandle.semOf(0);
        gi.k.l(userHandleSemOf, "semOf(0)");
        Honey honeyCreateHoney = honeyPot.createHoney(packageName, type, -1, uh.a.Q(ItemType.APP.getValue(), new AppItem(-1, mutableLiveData, mutableLiveData2, null, mutableLiveData3, null, mutableLiveData4, null, null, null, null, null, null, new ComponentKey("", userHandleSemOf), null, false, 0, 122792, null)));
        if (honeyCreateHoney != null) {
            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(viewGroup), null, null, new c(viewInflate, honeyCreateHoney, this, null), 3, null);
        }
        gi.k.l(viewInflate, "view");
        b bVar = new b(viewInflate);
        bVar.q(honeyCreateHoney);
        this.f18144o.add(bVar);
        return bVar;
    }
}
