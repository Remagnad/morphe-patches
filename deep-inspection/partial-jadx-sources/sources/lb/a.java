package lb;

import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.ModelItemSupplier;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.util.GroupTask;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements ModelItemSupplier {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IconItem f16822e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public GroupTask f16823h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f16824i;

    public a(IconItem iconItem) {
        k.m(iconItem, "_item");
        this.f16822e = iconItem;
        this.f16823h = null;
        this.f16824i = 0;
    }

    public final IconItem a() {
        return this.f16822e;
    }

    public final GroupTask b() {
        return this.f16823h;
    }

    public final void c(GroupTask groupTask) {
        this.f16823h = groupTask;
    }

    public final boolean equals(Object obj) {
        Task task1;
        Task.TaskKey taskKey;
        Task task2;
        Task.TaskKey taskKey2;
        Integer numValueOf = null;
        a aVar = obj instanceof a ? (a) obj : null;
        if (aVar == null) {
            return false;
        }
        IconItem iconItem = this.f16822e;
        boolean z2 = iconItem instanceof PairAppsItem;
        IconItem iconItem2 = aVar.f16822e;
        if (z2 && (iconItem2 instanceof PairAppsItem)) {
            return k.d(((PairAppsItem) iconItem).getData(), ((PairAppsItem) iconItem2).getData());
        }
        if (!k.d(iconItem, iconItem2)) {
            return false;
        }
        GroupTask groupTask = this.f16823h;
        Integer numValueOf2 = (groupTask == null || (task2 = groupTask.getTask1()) == null || (taskKey2 = task2.key) == null) ? null : Integer.valueOf(taskKey2.f4893id);
        GroupTask groupTask2 = ((a) obj).f16823h;
        if (groupTask2 != null && (task1 = groupTask2.getTask1()) != null && (taskKey = task1.key) != null) {
            numValueOf = Integer.valueOf(taskKey.f4893id);
        }
        return k.d(numValueOf2, numValueOf);
    }

    @Override // com.honeyspace.sdk.source.entity.ModelItemSupplier
    public final BaseItem getItem() {
        return this.f16822e;
    }

    public final String toString() {
        int i6 = this.f16824i;
        StringBuilder sb2 = new StringBuilder();
        sb2.append(i6);
        sb2.append(this.f16822e);
        return sb2.toString();
    }
}
