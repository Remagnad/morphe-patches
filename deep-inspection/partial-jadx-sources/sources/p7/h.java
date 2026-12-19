package p7;

import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class h implements Iterable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ CharSequence f19734e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ j f19735h;

    public h(j jVar, CharSequence charSequence) {
        this.f19735h = jVar;
        this.f19734e = charSequence;
    }

    @Override // java.lang.Iterable
    public final Iterator iterator() {
        j jVar = this.f19735h;
        w6.f fVar = jVar.f19744b;
        fVar.getClass();
        return new g(fVar, jVar, this.f19734e);
    }

    public final String toString() {
        e eVar = new e(", ");
        StringBuilder sb2 = new StringBuilder();
        sb2.append('[');
        eVar.a(sb2, iterator());
        sb2.append(']');
        return sb2.toString();
    }
}
