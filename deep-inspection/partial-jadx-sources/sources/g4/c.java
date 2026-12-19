package g4;

import d4.i;
import d4.p;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class c implements e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final b f11582e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final b f11583h;

    public c(b bVar, b bVar2) {
        this.f11582e = bVar;
        this.f11583h = bVar2;
    }

    @Override // g4.e
    public final d4.e o() {
        return new p((i) this.f11582e.o(), (i) this.f11583h.o());
    }

    @Override // g4.e
    public final List q() {
        throw new UnsupportedOperationException("Cannot call getKeyframes on AnimatableSplitDimensionPathValue.");
    }

    @Override // g4.e
    public final boolean r() {
        return this.f11582e.r() && this.f11583h.r();
    }
}
