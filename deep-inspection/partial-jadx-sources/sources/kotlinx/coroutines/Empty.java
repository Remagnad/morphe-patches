package kotlinx.coroutines;

import i4.e;

/* JADX INFO: loaded from: classes2.dex */
final class Empty implements Incomplete {
    private final boolean isActive;

    public Empty(boolean z2) {
        this.isActive = z2;
    }

    @Override // kotlinx.coroutines.Incomplete
    public NodeList getList() {
        return null;
    }

    @Override // kotlinx.coroutines.Incomplete
    public boolean isActive() {
        return this.isActive;
    }

    public String toString() {
        return e.k(new StringBuilder("Empty{"), isActive() ? "Active" : "New", '}');
    }
}
