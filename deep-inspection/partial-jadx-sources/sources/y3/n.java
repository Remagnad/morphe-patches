package y3;

import android.app.Activity;
import androidx.window.extensions.core.util.function.Consumer;
import androidx.window.extensions.core.util.function.Function;
import f.u0;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class n extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25939e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o f25940h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ n(o oVar, int i6) {
        super(0);
        this.f25939e = i6;
        this.f25940h = oVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        switch (this.f25939e) {
            case 0:
                break;
            case 1:
                break;
            case 2:
                break;
            case 3:
                break;
            case 4:
                break;
            case 5:
                break;
            case 6:
                break;
            default:
                break;
        }
        return mo181invoke();
    }

    /* JADX WARN: Code duplicated, block: B:10:0x004e  */
    /* JADX WARN: Code duplicated, block: B:30:0x00fc  */
    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Boolean mo181invoke() throws NoSuchMethodException, ClassNotFoundException {
        boolean z2;
        Class<?> clsLoadClass;
        int i6 = this.f25939e;
        o oVar = this.f25940h;
        switch (i6) {
            case 0:
                Class<?> clsLoadClass2 = oVar.f25941a.loadClass("androidx.window.extensions.WindowExtensions");
                gi.k.l(clsLoadClass2, "loader.loadClass(WINDOW_EXTENSIONS_CLASS)");
                Method method = clsLoadClass2.getMethod("getActivityEmbeddingComponent", new Class[0]);
                Class clsA = o.a(oVar);
                gi.k.l(method, "getActivityEmbeddingComponentMethod");
                return Boolean.valueOf(Modifier.isPublic(method.getModifiers()) && method.getReturnType().equals(clsA));
            case 1:
                Method method2 = o.a(oVar).getMethod("clearSplitInfoCallback", new Class[0]);
                gi.k.l(method2, "clearSplitInfoCallbackMethod");
                return Boolean.valueOf(Modifier.isPublic(method2.getModifiers()));
            case 2:
                Method method3 = o.a(oVar).getMethod("isActivityEmbedded", Activity.class);
                gi.k.l(method3, "isActivityEmbeddedMethod");
                if (Modifier.isPublic(method3.getModifiers())) {
                    Class cls = Boolean.TYPE;
                    gi.k.m(cls, "clazz");
                    z2 = method3.getReturnType().equals(cls);
                }
                return Boolean.valueOf(z2);
            case 3:
                Method method4 = o.a(oVar).getMethod("setEmbeddingRules", Set.class);
                gi.k.l(method4, "setEmbeddingRulesMethod");
                return Boolean.valueOf(Modifier.isPublic(method4.getModifiers()));
            case 4:
                u0 u0Var = oVar.f25942b;
                u0Var.getClass();
                try {
                    clsLoadClass = ((ClassLoader) u0Var.f10108h).loadClass("java.util.function.Consumer");
                    gi.k.l(clsLoadClass, "loader.loadClass(\"java.util.function.Consumer\")");
                    break;
                } catch (ClassNotFoundException unused) {
                    clsLoadClass = null;
                }
                if (clsLoadClass == null) {
                    return Boolean.FALSE;
                }
                Method method5 = o.a(oVar).getMethod("setSplitInfoCallback", clsLoadClass);
                gi.k.l(method5, "setSplitInfoCallbackMethod");
                return Boolean.valueOf(Modifier.isPublic(method5.getModifiers()));
            case 5:
                Method method6 = o.a(oVar).getMethod("setSplitInfoCallback", Consumer.class);
                gi.k.l(method6, "setSplitInfoCallbackMethod");
                return Boolean.valueOf(Modifier.isPublic(method6.getModifiers()));
            case 6:
                Method method7 = o.a(oVar).getMethod("setSplitAttributesCalculator", Function.class);
                Method method8 = o.a(oVar).getMethod("clearSplitAttributesCalculator", new Class[0]);
                gi.k.l(method7, "setSplitAttributesCalculatorMethod");
                if (Modifier.isPublic(method7.getModifiers())) {
                    gi.k.l(method8, "clearSplitAttributesCalculatorMethod");
                    z2 = Modifier.isPublic(method8.getModifiers());
                }
                return Boolean.valueOf(z2);
            default:
                Class<?> clsLoadClass3 = oVar.f25941a.loadClass("androidx.window.extensions.WindowExtensionsProvider");
                gi.k.l(clsLoadClass3, "loader.loadClass(WINDOW_EXTENSIONS_PROVIDER_CLASS)");
                Method declaredMethod = clsLoadClass3.getDeclaredMethod("getWindowExtensions", new Class[0]);
                Class<?> clsLoadClass4 = oVar.f25941a.loadClass("androidx.window.extensions.WindowExtensions");
                gi.k.l(clsLoadClass4, "loader.loadClass(WINDOW_EXTENSIONS_CLASS)");
                gi.k.l(declaredMethod, "getWindowExtensionsMethod");
                return Boolean.valueOf(Modifier.isPublic(declaredMethod.getModifiers()) && declaredMethod.getReturnType().equals(clsLoadClass4));
        }
    }
}
