package kotlin.jvm.internal;

/* JADX INFO: loaded from: classes2.dex */
public abstract class i extends c implements h, bn.f {
    private final int arity;
    private final int flags;

    public i(int i6, Object obj, Class cls, String str, String str2) {
        super(obj, cls, str, str2, false);
        this.arity = i6;
        this.flags = 0;
    }

    @Override // kotlin.jvm.internal.c
    public bn.b computeReflected() {
        a0.f16605a.getClass();
        return this;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof i) {
            i iVar = (i) obj;
            return getName().equals(iVar.getName()) && getSignature().equals(iVar.getSignature()) && this.flags == iVar.flags && this.arity == iVar.arity && gi.k.d(getBoundReceiver(), iVar.getBoundReceiver()) && gi.k.d(getOwner(), iVar.getOwner());
        }
        if (obj instanceof bn.f) {
            return obj.equals(compute());
        }
        return false;
    }

    @Override // kotlin.jvm.internal.h
    public int getArity() {
        return this.arity;
    }

    public int hashCode() {
        return getSignature().hashCode() + ((getName().hashCode() + (getOwner() == null ? 0 : getOwner().hashCode() * 31)) * 31);
    }

    @Override // bn.f
    public boolean isExternal() {
        return getReflected().isExternal();
    }

    @Override // bn.f
    public boolean isInfix() {
        return getReflected().isInfix();
    }

    @Override // bn.f
    public boolean isInline() {
        return getReflected().isInline();
    }

    @Override // bn.f
    public boolean isOperator() {
        return getReflected().isOperator();
    }

    @Override // kotlin.jvm.internal.c, bn.b
    public boolean isSuspend() {
        return getReflected().isSuspend();
    }

    public String toString() {
        bn.b bVarCompute = compute();
        if (bVarCompute != this) {
            return bVarCompute.toString();
        }
        if ("<init>".equals(getName())) {
            return "constructor (Kotlin reflection is not available)";
        }
        return "function " + getName() + " (Kotlin reflection is not available)";
    }

    @Override // kotlin.jvm.internal.c
    public bn.f getReflected() {
        bn.b bVarCompute = compute();
        if (bVarCompute != this) {
            return (bn.f) bVarCompute;
        }
        throw new tm.b();
    }
}
