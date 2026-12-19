package dn;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends nm.d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ e f9111e;

    public d(e eVar) {
        this.f9111e = eVar;
    }

    @Override // nm.a, java.util.Collection, java.util.List
    public final /* bridge */ boolean contains(Object obj) {
        if (obj instanceof String) {
            return super.contains((String) obj);
        }
        return false;
    }

    @Override // java.util.List
    public final Object get(int i6) {
        String strGroup = this.f9111e.f9112a.group(i6);
        return strGroup == null ? "" : strGroup;
    }

    @Override // nm.d, java.util.List
    public final /* bridge */ int indexOf(Object obj) {
        if (obj instanceof String) {
            return super.indexOf((String) obj);
        }
        return -1;
    }

    @Override // nm.d, java.util.List
    public final /* bridge */ int lastIndexOf(Object obj) {
        if (obj instanceof String) {
            return super.lastIndexOf((String) obj);
        }
        return -1;
    }

    @Override // nm.a
    public final int s() {
        return this.f9111e.f9112a.groupCount() + 1;
    }
}
