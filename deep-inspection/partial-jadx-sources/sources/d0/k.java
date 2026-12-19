package d0;

/* JADX INFO: loaded from: classes.dex */
public final class k extends h {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ l f8256n;

    public k(l lVar) {
        this.f8256n = lVar;
    }

    @Override // d0.h
    public final String d() {
        i iVar = (i) this.f8256n.f8257e.get();
        if (iVar == null) {
            return "Completer object has been garbage collected, future will fail soon";
        }
        return "tag=[" + iVar.f8252a + "]";
    }
}
