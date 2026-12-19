package kotlin.jvm.internal;

import java.io.Serializable;
import java.lang.annotation.Annotation;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c implements bn.b, Serializable {
    public static final Object NO_RECEIVER = b.f16606e;
    private final boolean isTopLevel;
    private final String name;
    private final Class owner;
    protected final Object receiver;
    private transient bn.b reflected;
    private final String signature;

    public c(Object obj, Class cls, String str, String str2, boolean z2) {
        this.receiver = obj;
        this.owner = cls;
        this.name = str;
        this.signature = str2;
        this.isTopLevel = z2;
    }

    @Override // bn.b
    public Object call(Object... objArr) {
        return getReflected().call(objArr);
    }

    @Override // bn.b
    public Object callBy(Map map) {
        return getReflected().callBy(map);
    }

    public bn.b compute() {
        bn.b bVar = this.reflected;
        if (bVar != null) {
            return bVar;
        }
        bn.b bVarComputeReflected = computeReflected();
        this.reflected = bVarComputeReflected;
        return bVarComputeReflected;
    }

    public abstract bn.b computeReflected();

    @Override // bn.a
    public List<Annotation> getAnnotations() {
        return getReflected().getAnnotations();
    }

    public Object getBoundReceiver() {
        return this.receiver;
    }

    @Override // bn.b
    public String getName() {
        return this.name;
    }

    public bn.e getOwner() {
        Class cls = this.owner;
        if (cls == null) {
            return null;
        }
        if (!this.isTopLevel) {
            return a0.a(cls);
        }
        a0.f16605a.getClass();
        return new o(cls);
    }

    @Override // bn.b
    public List<Object> getParameters() {
        return getReflected().getParameters();
    }

    public abstract bn.b getReflected();

    @Override // bn.b
    public bn.p getReturnType() {
        return getReflected().getReturnType();
    }

    public String getSignature() {
        return this.signature;
    }

    @Override // bn.b
    public List<Object> getTypeParameters() {
        return getReflected().getTypeParameters();
    }

    @Override // bn.b
    public bn.s getVisibility() {
        return getReflected().getVisibility();
    }

    @Override // bn.b
    public boolean isAbstract() {
        return getReflected().isAbstract();
    }

    @Override // bn.b
    public boolean isFinal() {
        return getReflected().isFinal();
    }

    @Override // bn.b
    public boolean isOpen() {
        return getReflected().isOpen();
    }

    @Override // bn.b
    public boolean isSuspend() {
        return getReflected().isSuspend();
    }
}
