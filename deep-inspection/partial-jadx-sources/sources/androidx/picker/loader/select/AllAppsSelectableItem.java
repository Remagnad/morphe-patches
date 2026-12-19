package androidx.picker.loader.select;

import cn.n;
import gi.k;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.DisposableHandle;
import m2.a;
import m2.b;
import nm.m;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public class AllAppsSelectableItem extends SelectableItem implements DisposableHandle {
    private DisposableHandle disposableHandle;
    private final List<SelectableItem> selectableItemList;

    public /* synthetic */ AllAppsSelectableItem(List list, c cVar, int i6, f fVar) {
        this(list, (i6 & 2) != 0 ? t.f.f22678l : cVar);
    }

    private final void bindSelectableItemList() {
        DisposableHandle disposableHandle = this.disposableHandle;
        if (disposableHandle != null) {
            disposableHandle.dispose();
        }
        int i6 = 0;
        DisposableHandle disposableHandleRegisterAfterChangeUpdateListener = registerAfterChangeUpdateListener(new b(this, i6));
        List<SelectableItem> list = this.selectableItemList;
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(((SelectableItem) it.next()).registerAfterChangeUpdateListener(new b(this, 1)));
        }
        this.disposableHandle = new a(disposableHandleRegisterAfterChangeUpdateListener, arrayList, i6);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: bindSelectableItemList$lambda-4, reason: not valid java name */
    public static final void m32bindSelectableItemList$lambda4(DisposableHandle disposableHandle, List list) {
        k.m(disposableHandle, "$disposable1");
        k.m(list, "$disposableHandleList");
        disposableHandle.dispose();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            ((DisposableHandle) it.next()).dispose();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateAllAppsStatus() {
        if (this.selectableItemList.isEmpty()) {
            return;
        }
        List<SelectableItem> list = this.selectableItemList;
        boolean z2 = true;
        if (!(list instanceof Collection) || !list.isEmpty()) {
            Iterator<T> it = list.iterator();
            while (it.hasNext()) {
                if (!((SelectableItem) it.next()).isSelected()) {
                    z2 = false;
                    break;
                }
            }
        }
        setValueSilence(Boolean.valueOf(z2));
    }

    @Override // kotlinx.coroutines.DisposableHandle
    public void dispose() {
        DisposableHandle disposableHandle = this.disposableHandle;
        if (disposableHandle != null) {
            disposableHandle.dispose();
        }
    }

    public final void reset(List<? extends SelectableItem> list) {
        k.m(list, "dataList");
        List<SelectableItem> list2 = this.selectableItemList;
        list2.clear();
        list2.addAll(list);
        bindSelectableItemList();
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public AllAppsSelectableItem(List<? extends SelectableItem> list, c cVar) {
        boolean z2;
        k.m(list, "selectableItemList");
        k.m(cVar, "onUpdated");
        if (list.isEmpty()) {
            z2 = true;
        } else {
            Iterator<T> it = list.iterator();
            while (it.hasNext()) {
                if (!((SelectableItem) it.next()).isSelected()) {
                    z2 = false;
                }
            }
            z2 = true;
        }
        super(new androidx.picker.features.observable.a(z2), cVar);
        this.selectableItemList = m.X0(list);
        bindSelectableItemList();
    }
}
