package androidx.picker.widget;

import java.util.ArrayList;
import java.util.LinkedHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class m implements x1.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinkedHashMap f2666e = new LinkedHashMap();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinkedHashMap f2667h = new LinkedHashMap();

    public final n2.d a(n2.c cVar) {
        LinkedHashMap linkedHashMap = this.f2667h;
        if (linkedHashMap.containsKey(cVar)) {
            return (n2.d) linkedHashMap.get(cVar);
        }
        LinkedHashMap linkedHashMap2 = this.f2666e;
        if (linkedHashMap2.containsKey(cVar)) {
            return (n2.d) linkedHashMap2.get(cVar);
        }
        return null;
    }

    public final ArrayList b() {
        ArrayList arrayList = new ArrayList();
        arrayList.addAll(this.f2666e.values());
        arrayList.addAll(this.f2667h.values());
        return arrayList;
    }

    @Override // x1.a
    public final String getLogTag() {
        return "CheckStateManager";
    }
}
