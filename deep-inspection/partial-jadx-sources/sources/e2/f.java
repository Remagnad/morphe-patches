package e2;

import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class f implements g {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final e f9198e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final e f9199h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final e f9200i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final e f9201j;

    public f(e eVar, e eVar2, e eVar3, e eVar4) {
        this.f9198e = eVar;
        this.f9199h = eVar2;
        this.f9200i = eVar3;
        this.f9201j = eVar4;
    }

    @Override // e2.g
    public final e a() {
        return this.f9198e;
    }

    @Override // e2.g
    public final e b() {
        return this.f9201j;
    }

    @Override // e2.g
    public final e c() {
        return this.f9199h;
    }

    @Override // e2.g
    public final e d() {
        return this.f9200i;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof f)) {
            return false;
        }
        f fVar = (f) obj;
        return k.d(this.f9198e, fVar.f9198e) && k.d(this.f9199h, fVar.f9199h) && k.d(this.f9200i, fVar.f9200i) && k.d(this.f9201j, fVar.f9201j);
    }

    public final int hashCode() {
        e eVar = this.f9198e;
        int iHashCode = (eVar == null ? 0 : eVar.hashCode()) * 31;
        e eVar2 = this.f9199h;
        int iHashCode2 = (iHashCode + (eVar2 == null ? 0 : eVar2.hashCode())) * 31;
        e eVar3 = this.f9200i;
        int iHashCode3 = (iHashCode2 + (eVar3 == null ? 0 : eVar3.hashCode())) * 31;
        e eVar4 = this.f9201j;
        return iHashCode3 + (eVar4 != null ? eVar4.hashCode() : 0);
    }

    public final String toString() {
        return "ComposableTypeImpl(leftFrame=" + this.f9198e + ", iconFrame=" + this.f9199h + ", titleFrame=" + this.f9200i + ", widgetFrame=" + this.f9201j + ')';
    }
}
