package ka;

import androidx.databinding.ObservableList;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistCellLayout;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ q f16286a;

    public k(q qVar) {
        this.f16286a = qVar;
    }

    @Override // androidx.databinding.ObservableList.OnListChangedCallback
    public final void onItemRangeInserted(ObservableList observableList, int i6, int i10) {
        int size;
        if (observableList != null) {
            ArrayList<ha.e> arrayList = new ArrayList();
            int i11 = 0;
            for (Object obj : observableList) {
                int i12 = i11 + 1;
                if (i11 < 0) {
                    uh.a.k0();
                    throw null;
                }
                if (i11 >= i6 && i11 < i6 + i10) {
                    arrayList.add(obj);
                }
                i11 = i12;
            }
            for (ha.e eVar : arrayList) {
                boolean z2 = eVar instanceof ha.c;
                q qVar = this.f16286a;
                if (z2) {
                    qVar.f16338q.add(new ha.c(AppItem.copy$default(((ha.c) eVar).f12930e, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, false, 0, 131071, null), eVar.d(), eVar.e()));
                } else if (eVar instanceof ha.d) {
                    qVar.f16338q.add(new ha.d(FolderItem.copy$default(((ha.d) eVar).f12936e, 0, null, 0, null, null, null, null, null, null, null, null, null, null, null, null, 0, null, null, null, 524287, null), eVar.d(), eVar.e()));
                }
                CharSequence value = eVar.c().getLabel().getValue();
                LogTagBuildersKt.info(qVar, "onItemRangeInserted " + ((Object) value) + " " + eVar.e() + " " + eVar.d());
                try {
                    if (qVar.f16336o.isEmpty()) {
                        an.b it = new an.c(0, qVar.f16329h.f6670m1 - 1).iterator();
                        while (it.f538i) {
                            qVar.notifyAddEmptyViewHolder(it.a());
                        }
                    }
                    int iD = eVar.d();
                    ArrayList arrayList2 = qVar.f16336o;
                    if (arrayList2.size() <= iD && (size = arrayList2.size()) <= iD) {
                        while (true) {
                            qVar.notifyAddEmptyViewHolder(size);
                            if (size == iD) {
                                break;
                            } else {
                                size++;
                            }
                        }
                    }
                    ApplistCellLayout applistCellLayout = ((ga.a) arrayList2.get(eVar.d())).f12086e;
                    gi.k.l(applistCellLayout, "pageItems.get(it.pageRank).cellLayout");
                    qVar.g(applistCellLayout, eVar);
                } catch (IndexOutOfBoundsException unused) {
                }
            }
        }
    }

    @Override // ka.e, androidx.databinding.ObservableList.OnListChangedCallback
    public final void onItemRangeRemoved(ObservableList observableList, int i6, int i10) {
        if (observableList == null || !observableList.isEmpty()) {
            return;
        }
        q qVar = this.f16286a;
        int size = qVar.f16336o.size();
        while (true) {
            size--;
            if (-1 >= size) {
                break;
            } else {
                qVar.notifyRemoveViewHolder(size);
            }
        }
        qVar.f16336o.clear();
        qVar.f16338q.clear();
        if (gi.k.d(qVar.f16339r, HoneyType.OVERLAY_APPS.getType())) {
            return;
        }
        qVar.f16330i.clearHoneys();
    }
}
