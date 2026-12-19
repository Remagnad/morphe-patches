package androidx.picker.loader.select;

import gi.k;
import kotlin.jvm.internal.f;
import m2.c;
import n2.d;

/* JADX INFO: loaded from: classes.dex */
public class AppDataSelectableItem extends SelectableItem {
    private final c mutableState;

    public /* synthetic */ AppDataSelectableItem(c cVar, um.c cVar2, int i6, f fVar) {
        this(cVar, (i6 & 2) != 0 ? null : cVar2);
    }

    public final void updateBase(d dVar) {
        k.m(dVar, "appInfoData");
        this.mutableState.f2320a = dVar;
    }

    private AppDataSelectableItem(c cVar, um.c cVar2) {
        super(cVar, cVar2);
        this.mutableState = cVar;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public AppDataSelectableItem(d dVar, um.c cVar) {
        this(new c(dVar), cVar);
        k.m(dVar, "appInfoData");
        k.m(cVar, "onUpdated");
    }
}
