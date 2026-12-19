package u7;

import v7.d;
import v7.e;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f23684a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b f23685b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f23686c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final c f23687d;

    public a(b bVar, b bVar2, String str, c cVar) {
        if (bVar == null || bVar2 == null) {
            throw null;
        }
        this.f23684a = bVar;
        this.f23685b = bVar2;
        this.f23686c = str;
        this.f23687d = cVar;
        e eVar = new e(str);
        StringBuilder sb2 = new StringBuilder("(");
        for (b bVar3 : cVar.f23700a) {
            sb2.append(bVar3.f23697a);
        }
        sb2.append(")");
        sb2.append(this.f23685b.f23697a);
        new v7.c(bVar.f23699c, new d(eVar, new e(sb2.toString())));
    }

    public final boolean equals(Object obj) {
        if (obj instanceof a) {
            a aVar = (a) obj;
            if (aVar.f23684a.equals(this.f23684a) && aVar.f23686c.equals(this.f23686c) && aVar.f23687d.equals(this.f23687d) && aVar.f23685b.equals(this.f23685b)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return this.f23685b.hashCode() + ((this.f23687d.hashCode() + i4.e.f(this.f23686c, (this.f23684a.hashCode() + 527) * 31, 31)) * 31);
    }

    public final String toString() {
        return this.f23684a + "." + this.f23686c + "(" + this.f23687d + ")";
    }
}
