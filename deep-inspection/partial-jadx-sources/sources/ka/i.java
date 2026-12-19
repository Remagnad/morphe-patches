package ka;

import androidx.databinding.ObservableList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ q f16272a;

    public i(q qVar) {
        this.f16272a = qVar;
    }

    @Override // androidx.databinding.ObservableList.OnListChangedCallback
    public final void onItemRangeInserted(ObservableList observableList, int i6, int i10) {
        Object next;
        if (observableList != null) {
            for (ha.e eVar : nm.m.W0(observableList)) {
                Iterator it = this.f16272a.f16338q.iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!(((ha.e) next).c().getId() == eVar.c().getId()));
                ha.e eVar2 = (ha.e) next;
                if (eVar2 != null) {
                    eVar2.h(eVar.e());
                    eVar2.g(eVar.d());
                }
            }
        }
    }
}
