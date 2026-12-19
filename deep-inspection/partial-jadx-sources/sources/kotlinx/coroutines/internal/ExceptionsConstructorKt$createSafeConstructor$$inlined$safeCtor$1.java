package kotlinx.coroutines.internal;

import java.lang.reflect.Constructor;
import kotlin.jvm.internal.k;
import mm.g;
import uh.a;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class ExceptionsConstructorKt$createSafeConstructor$$inlined$safeCtor$1 extends k implements c {
    final /* synthetic */ Constructor $constructor$inlined;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ExceptionsConstructorKt$createSafeConstructor$$inlined$safeCtor$1(Constructor constructor) {
        super(1);
        this.$constructor$inlined = constructor;
    }

    @Override // um.c
    public final Throwable invoke(Throwable th2) {
        Object objN;
        try {
            Object objNewInstance = this.$constructor$inlined.newInstance(th2.getMessage(), th2);
            if (objNewInstance == null) {
                throw new NullPointerException("null cannot be cast to non-null type kotlin.Throwable");
            }
            objN = (Throwable) objNewInstance;
            if (objN instanceof g) {
                objN = null;
            }
            return (Throwable) objN;
        } catch (Throwable th3) {
            objN = a.n(th3);
        }
    }
}
