package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class w extends m0 {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w(hn.g gVar, hn.g gVar2, int i6) {
        super("kotlin.collections.HashMap", gVar, gVar2);
        if (i6 != 1) {
            gi.k.m(gVar, "keyDesc");
            gi.k.m(gVar2, "valueDesc");
        } else {
            gi.k.m(gVar, "keyDesc");
            gi.k.m(gVar2, "valueDesc");
            super("kotlin.collections.LinkedHashMap", gVar, gVar2);
        }
    }
}
