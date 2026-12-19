package j8;

import com.honeyspace.sdk.database.entity.ItemData;

/* JADX INFO: loaded from: classes.dex */
public final class z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ItemData f15132a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f15133b;

    public z(ItemData itemData, int i6) {
        this.f15132a = itemData;
        this.f15133b = i6;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof z)) {
            return false;
        }
        z zVar = (z) obj;
        return gi.k.d(this.f15132a, zVar.f15132a) && this.f15133b == zVar.f15133b;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f15133b) + (this.f15132a.hashCode() * 31);
    }

    public final String toString() {
        return "Item(item=" + this.f15132a + ", pageRank=" + this.f15133b + ")";
    }
}
