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
import m2.d;
import nm.m;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public class CategorySelectableItem extends SelectableItem implements DisposableHandle {
    private DisposableHandle disposableHandle;
    private final List<SelectableItem> selectableItemList;

    public /* synthetic */ CategorySelectableItem(List list, c cVar, int i6, f fVar) {
        this(list, (i6 & 2) != 0 ? t.f.f22679m : cVar);
    }

    private final void bindSelectableItemList() {
        DisposableHandle disposableHandle = this.disposableHandle;
        if (disposableHandle != null) {
            disposableHandle.dispose();
        }
        DisposableHandle disposableHandleRegisterAfterChangeUpdateListener = registerAfterChangeUpdateListener(new d(this, 0));
        List<SelectableItem> list = this.selectableItemList;
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (true) {
            int i6 = 1;
            if (!it.hasNext()) {
                this.disposableHandle = new a(disposableHandleRegisterAfterChangeUpdateListener, arrayList, i6);
                return;
            }
            arrayList.add(((SelectableItem) it.next()).registerAfterChangeUpdateListener(new d(this, i6)));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: bindSelectableItemList$lambda-3, reason: not valid java name */
    public static final void m33bindSelectableItemList$lambda3(DisposableHandle disposableHandle, List list) {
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

    /* JADX WARN: Illegal instructions before constructor call */
    public CategorySelectableItem(List<? extends SelectableItem> list, c cVar) {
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
