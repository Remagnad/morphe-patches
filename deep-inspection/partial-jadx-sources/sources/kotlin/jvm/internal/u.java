package kotlin.jvm.internal;

/* JADX INFO: loaded from: classes2.dex */
public abstract class u extends c implements bn.o {
    private final boolean syntheticJavaProperty;

    public u(Object obj, Class cls, String str, String str2, int i6) {
        super(obj, cls, str, str2, (i6 & 1) == 1);
        this.syntheticJavaProperty = (i6 & 2) == 2;
    }

    @Override // kotlin.jvm.internal.c
    public bn.b compute() {
        return this.syntheticJavaProperty ? this : super.compute();
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof u) {
            u uVar = (u) obj;
            return getOwner().equals(uVar.getOwner()) && getName().equals(uVar.getName()) && getSignature().equals(uVar.getSignature()) && gi.k.d(getBoundReceiver(), uVar.getBoundReceiver());
        }
        if (obj instanceof bn.o) {
            return obj.equals(compute());
        }
        return false;
    }

    public int hashCode() {
        return getSignature().hashCode() + ((getName().hashCode() + (getOwner().hashCode() * 31)) * 31);
    }

    @Override // bn.o
    public boolean isConst() {
        return getReflected().isConst();
    }

    @Override // bn.o
    public boolean isLateinit() {
        return getReflected().isLateinit();
    }

    public String toString() {
        bn.b bVarCompute = compute();
        if (bVarCompute != this) {
            return bVarCompute.toString();
        }
        return "property " + getName() + " (Kotlin reflection is not available)";
    }

    @Override // kotlin.jvm.internal.c
    public bn.o getReflected() {
        if (this.syntheticJavaProperty) {
            throw new UnsupportedOperationException("Kotlin reflection is not yet supported for synthetic Java properties");
        }
        bn.b bVarCompute = compute();
        if (bVarCompute != this) {
            return (bn.o) bVarCompute;
        }
        throw new tm.b();
    }
}
