package androidx.datastore.preferences.protobuf;

/* JADX INFO: loaded from: classes.dex */
public abstract class b {
    protected int memoizedHashCode = 0;

    public abstract int a();

    public final int b(d1 d1Var) {
        z zVar = (z) this;
        int i6 = zVar.memoizedSerializedSize;
        if (i6 != -1) {
            return i6;
        }
        int iG = d1Var.g(this);
        zVar.memoizedSerializedSize = iG;
        return iG;
    }

    public abstract void c(o oVar);
}
