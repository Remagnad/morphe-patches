package qd;

import android.view.View;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.iconview.LiveIconSupplier;
import com.honeyspace.ui.honeypots.suggestedapps.viewmodel.SuggestedAppsViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.jvm.internal.k;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20854e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ h f20855h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ d(h hVar, int i6) {
        super(1);
        this.f20854e = i6;
        this.f20855h = hVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void a(Boolean bool) {
        int i6 = this.f20854e;
        h hVar = this.f20855h;
        switch (i6) {
            case 0:
                gi.k.l(bool, "it");
                if (bool.booleanValue()) {
                    a aVar = hVar.f20867k;
                    if (aVar == null) {
                        gi.k.Z("suggestedAppsAdapter");
                        throw null;
                    }
                    ArrayList arrayList = hVar.b().f7163p;
                    gi.k.m(arrayList, "_itemList");
                    aVar.f20849l = arrayList.size();
                    ArrayList arrayList2 = aVar.f20848k;
                    Iterator it = arrayList2.iterator();
                    while (it.hasNext()) {
                        ((od.a) it.next()).f18927a.getSupplier().setValue(null);
                    }
                    arrayList2.clear();
                    arrayList2.addAll(arrayList);
                    int i10 = aVar.f20849l;
                    ArrayList arrayList3 = aVar.f20850m;
                    if (i10 != arrayList3.size()) {
                        LogTagBuildersKt.info(aVar, "setItemList : itemCount = " + aVar.f20849l + " honeyIcons size = " + arrayList3.size());
                        aVar.a(aVar.f20849l);
                    }
                    boolean z2 = false;
                    int i11 = 0;
                    for (Object obj : arrayList2) {
                        int i12 = i11 + 1;
                        if (i11 < 0) {
                            uh.a.k0();
                            throw null;
                        }
                        od.a aVar2 = (od.a) obj;
                        LogTagBuildersKt.info(aVar, "setCellLayoutItems : position = " + i11);
                        AppItem appItem = aVar2.f18927a;
                        MutableLiveData<IconStyle> style = appItem.getStyle();
                        SuggestedAppsViewModel suggestedAppsViewModel = aVar.f20845h;
                        style.setValue(suggestedAppsViewModel.C.getIconStyleInfo());
                        ArrayList arrayListQ = uh.a.Q(ItemType.APP.getValue(), appItem);
                        Honey honey = (Honey) arrayList3.get(i11);
                        if (honey != null) {
                            honey.updateData(new HoneyData(0, arrayListQ, null, null, 13, null));
                            View view = honey.getView();
                            view.setTag(aVar2);
                            view.setOnClickListener(new com.honeyspace.search.plugin.honeyboard.a(aVar, i11, aVar2, view));
                            LiveIconSupplier.Companion companion = LiveIconSupplier.Companion;
                            AppItem appItem2 = aVar2.f18927a;
                            companion.attach(appItem2, view);
                            ((IconView) view).setLabel(appItem2.getLabel().toString());
                        }
                        if (i11 == aVar.f20849l - 1) {
                            suggestedAppsViewModel.f7166s.postValue(Boolean.TRUE);
                        }
                        i11 = i12;
                    }
                    if (!hVar.b().f7163p.isEmpty()) {
                        int size = hVar.b().f7163p.size();
                        T value = hVar.b().f7170x.getValue();
                        gi.k.k(value, "null cannot be cast to non-null type kotlin.Int");
                        if (size < ((Integer) value).intValue()) {
                            z2 = true;
                        }
                    }
                    if (z2) {
                        CellLayout cellLayout = hVar.f20866j;
                        if (cellLayout != null) {
                            cellLayout.setGridSize(hVar.b().f7163p.size(), 1);
                            return;
                        } else {
                            gi.k.Z("suggestedAppsCellLayout");
                            throw null;
                        }
                    }
                    return;
                }
                return;
            default:
                gi.k.l(bool, "it");
                if (bool.booleanValue()) {
                    hVar.c(true);
                    return;
                }
                return;
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        n nVar = n.f17980a;
        switch (this.f20854e) {
            case 0:
                a((Boolean) obj);
                return nVar;
            case 1:
                a((Boolean) obj);
                return nVar;
            default:
                Integer num = (Integer) obj;
                h hVar = this.f20855h;
                a aVar = hVar.f20867k;
                if (aVar == null) {
                    gi.k.Z("suggestedAppsAdapter");
                    throw null;
                }
                gi.k.l(num, "it");
                aVar.a(num.intValue());
                hVar.b().a();
                return nVar;
        }
    }
}
