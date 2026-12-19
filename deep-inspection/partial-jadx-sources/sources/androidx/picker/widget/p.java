package androidx.picker.widget;

import androidx.picker.loader.select.AllAppsSelectableItem;
import androidx.picker.loader.select.SelectableItem;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class p implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2686e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ u f2687h;

    public /* synthetic */ p(u uVar, int i6) {
        this.f2686e = i6;
        this.f2687h = uVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        SelectableItem selectableItem;
        int i6 = this.f2686e;
        u uVar = this.f2687h;
        switch (i6) {
            case 0:
                uVar.f2769e.notifyDataSetChanged();
                break;
            default:
                uVar.getClass();
                ArrayList arrayList = new ArrayList();
                for (p2.h hVar : (List) uVar.f2772j.f25911b) {
                    if ((hVar instanceof p2.c) && (selectableItem = ((p2.c) hVar).f19583c) != null) {
                        arrayList.add(selectableItem);
                    }
                }
                m2.e eVar = uVar.f2773k;
                eVar.getClass();
                AllAppsSelectableItem allAppsSelectableItem = eVar.f17405b;
                if (allAppsSelectableItem != null) {
                    allAppsSelectableItem.reset(arrayList);
                }
                break;
        }
    }
}
