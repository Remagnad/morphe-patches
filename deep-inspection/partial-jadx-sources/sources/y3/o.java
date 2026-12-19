package y3;

import androidx.window.extensions.WindowExtensions;
import androidx.window.extensions.embedding.ActivityEmbeddingComponent;
import f.u0;

/* JADX INFO: loaded from: classes.dex */
public final class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ClassLoader f25941a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final u0 f25942b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final WindowExtensions f25943c;

    public o(ClassLoader classLoader, u0 u0Var, WindowExtensions windowExtensions) {
        this.f25941a = classLoader;
        this.f25942b = u0Var;
        this.f25943c = windowExtensions;
    }

    public static final Class a(o oVar) throws ClassNotFoundException {
        Class<?> clsLoadClass = oVar.f25941a.loadClass("androidx.window.extensions.embedding.ActivityEmbeddingComponent");
        gi.k.l(clsLoadClass, "loader.loadClass(ACTIVIT…MBEDDING_COMPONENT_CLASS)");
        return clsLoadClass;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final ActivityEmbeddingComponent b() {
        boolean zC = false;
        zC = false;
        zC = false;
        zC = false;
        zC = false;
        zC = false;
        zC = false;
        if (k9.a.w0("WindowExtensionsProvider#getWindowExtensions is not valid", new n(this, 7)) && k9.a.w0("WindowExtensions#getActivityEmbeddingComponent is not valid", new n(this, zC ? 1 : 0))) {
            int iA = x3.b.a();
            int i6 = 1;
            if (iA == 1) {
                zC = c();
            } else {
                if ((2 <= iA && iA <= Integer.MAX_VALUE) != false && c() && k9.a.w0("ActivityEmbeddingComponent#setSplitInfoCallback is not valid", new n(this, 5)) && k9.a.w0("ActivityEmbeddingComponent#clearSplitInfoCallback is not valid", new n(this, i6)) && k9.a.w0("ActivityEmbeddingComponent#setSplitAttributesCalculator is not valid", new n(this, 6))) {
                    zC = true;
                }
            }
        }
        if (zC) {
            try {
                return this.f25943c.getActivityEmbeddingComponent();
            } catch (UnsupportedOperationException unused) {
            }
        }
        return null;
    }

    public final boolean c() {
        return k9.a.w0("ActivityEmbeddingComponent#setEmbeddingRules is not valid", new n(this, 3)) && k9.a.w0("ActivityEmbeddingComponent#isActivityEmbedded is not valid", new n(this, 2)) && k9.a.w0("ActivityEmbeddingComponent#setSplitInfoCallback is not valid", new n(this, 4));
    }
}
