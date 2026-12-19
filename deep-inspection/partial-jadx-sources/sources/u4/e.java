package u4;

import android.content.ComponentName;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f23552a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f23553b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f23554c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f23555d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ComponentName f23556e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final ArrayList f23557f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f23558g = true;

    public e(int i6, int i10, int i11, String str, ComponentName componentName, ArrayList arrayList) {
        this.f23552a = i6;
        this.f23553b = i10;
        this.f23554c = i11;
        this.f23555d = str;
        this.f23556e = componentName;
        this.f23557f = arrayList;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof e)) {
            return false;
        }
        e eVar = (e) obj;
        return this.f23552a == eVar.f23552a && this.f23553b == eVar.f23553b && this.f23554c == eVar.f23554c && gi.k.d(this.f23555d, eVar.f23555d) && gi.k.d(this.f23556e, eVar.f23556e) && gi.k.d(this.f23557f, eVar.f23557f) && this.f23558g == eVar.f23558g;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v10, types: [int] */
    /* JADX WARN: Type inference failed for: r3v2, types: [int] */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v4 */
    public final int hashCode() {
        int iF = i4.e.f(this.f23555d, i4.e.e(this.f23554c, i4.e.e(this.f23553b, Integer.hashCode(this.f23552a) * 31, 31), 31), 31);
        ComponentName componentName = this.f23556e;
        int iHashCode = (this.f23557f.hashCode() + ((iF + (componentName == null ? 0 : componentName.hashCode())) * 31)) * 31;
        boolean z2 = this.f23558g;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iHashCode + r10;
    }

    public final String toString() {
        return "PendingAddItem(itemType=" + this.f23552a + ", cellX=" + this.f23553b + ", cellY=" + this.f23554c + ", folderName=" + this.f23555d + ", componentName=" + this.f23556e + ", folderChildren=" + this.f23557f + ", canAddPosition=" + this.f23558g + ")";
    }
}
