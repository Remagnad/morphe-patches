package ni;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.lifecycle.MutableLiveData;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.t2;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.iconview.LiveIconSupplier;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.sec.android.app.launcher.R;
import gi.k;
import java.util.ArrayList;
import pi.h;
import t9.i;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends k1 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final MutableLiveData f18221e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final MutableLiveData f18222h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyPot f18223i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final MutableLiveData f18224j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f18225k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList f18226l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public a f18227m;

    public d(MutableLiveData mutableLiveData, MutableLiveData mutableLiveData2, HoneyPot honeyPot, MutableLiveData mutableLiveData3) {
        k.m(mutableLiveData, "iconStyle");
        k.m(mutableLiveData2, "itemLayout");
        k.m(honeyPot, "pot");
        k.m(mutableLiveData3, "searchText");
        this.f18221e = mutableLiveData;
        this.f18222h = mutableLiveData2;
        this.f18223i = honeyPot;
        this.f18224j = mutableLiveData3;
        this.f18225k = "AppsEdge.VerticalAppListAdapter";
        this.f18226l = new ArrayList();
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemCount() {
        return this.f18226l.size();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f18225k;
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(t2 t2Var, int i6) {
        View view;
        c cVar = (c) t2Var;
        k.m(cVar, "holder");
        AppsEdgeItem appsEdgeItem = (AppsEdgeItem) this.f18226l.get(i6);
        cVar.f18220h.setTag(appsEdgeItem);
        IconItem item = appsEdgeItem.getItem();
        item.setStyle(this.f18221e);
        item.setContrastWord(new MutableLiveData<>(this.f18224j.getValue()));
        HoneyData honeyData = new HoneyData(-1, uh.a.Q(ItemType.APP.getValue(), item), null, null, 8, null);
        Honey honey = cVar.f18219e;
        if (honey != null) {
            honey.updateData(honeyData);
        }
        Honey honey2 = cVar.f18219e;
        if (honey2 == null || (view = honey2.getView()) == null) {
            return;
        }
        view.setTag(appsEdgeItem);
        view.setOnClickListener(new e2.a(26, this));
        view.setOnLongClickListener(new i(7, this, cVar));
        if (appsEdgeItem.isSelected()) {
            view.setAlpha(0.3f);
            view.setClickable(false);
            view.setEnabled(false);
            view.setLongClickable(false);
            view.setFocusable(1);
        } else {
            view.setAlpha(1.0f);
            view.setClickable(true);
            view.setEnabled(true);
            view.setLongClickable(true);
        }
        LiveIconSupplier.Companion companion = LiveIconSupplier.Companion;
        IconItem item2 = appsEdgeItem.getItem();
        k.k(item2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
        companion.attach((AppItem) item2, (IconView) view);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.recyclerview.widget.k1
    public final t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        Integer numValueOf;
        Integer numValueOf2;
        k.m(viewGroup, "parent");
        View viewInflate = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.vertical_app_list_item_layout, (ViewGroup) null);
        FrameLayout frameLayout = (FrameLayout) viewInflate.findViewById(R.id.container);
        k.l(frameLayout, "container");
        ViewGroup.LayoutParams layoutParams = frameLayout.getLayoutParams();
        MutableLiveData mutableLiveData = this.f18222h;
        b bVar = (b) mutableLiveData.getValue();
        if (bVar != null && bVar.f18218b == 0) {
            numValueOf = -1;
        } else {
            b bVar2 = (b) mutableLiveData.getValue();
            numValueOf = bVar2 != null ? Integer.valueOf(bVar2.f18218b) : null;
        }
        layoutParams.height = numValueOf != null ? numValueOf.intValue() : -1;
        b bVar3 = (b) mutableLiveData.getValue();
        if (bVar3 != null && bVar3.f18217a == 0) {
            numValueOf2 = -1;
        } else {
            b bVar4 = (b) mutableLiveData.getValue();
            numValueOf2 = bVar4 != null ? Integer.valueOf(bVar4.f18217a) : null;
        }
        layoutParams.width = numValueOf2 != null ? numValueOf2.intValue() : -1;
        Honey honeyCreateHoney = this.f18223i.createHoney(null, HoneyType.APPICON.getType(), -1, uh.a.Q(ItemType.APP.getValue(), h.a()));
        if (honeyCreateHoney != null) {
            View view = honeyCreateHoney.getView();
            FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-1, -1);
            layoutParams2.gravity = 1;
            frameLayout.addView(view, layoutParams2);
        }
        c cVar = new c(viewInflate);
        cVar.f18219e = honeyCreateHoney;
        return cVar;
    }
}
