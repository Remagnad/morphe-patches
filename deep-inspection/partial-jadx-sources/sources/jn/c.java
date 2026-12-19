package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends e0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ int f15756c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(hn.g gVar, int i6) {
        super(gVar);
        this.f15756c = i6;
        if (i6 == 1) {
            gi.k.m(gVar, "elementDesc");
            super(gVar);
        } else if (i6 == 2) {
            gi.k.m(gVar, "elementDesc");
            super(gVar);
        } else if (i6 != 3) {
            gi.k.m(gVar, "elementDesc");
        } else {
            gi.k.m(gVar, "elementDesc");
            super(gVar);
        }
    }

    @Override // hn.g
    public final String a() {
        switch (this.f15756c) {
            case 0:
                return "kotlin.Array";
            case 1:
                return "kotlin.collections.ArrayList";
            case 2:
                return "kotlin.collections.HashSet";
            default:
                return "kotlin.collections.LinkedHashSet";
        }
    }
}
