package i1;

import androidx.datastore.preferences.protobuf.a0;
import androidx.datastore.preferences.protobuf.a1;
import androidx.datastore.preferences.protobuf.b0;
import androidx.datastore.preferences.protobuf.b1;
import androidx.datastore.preferences.protobuf.g0;
import androidx.datastore.preferences.protobuf.w;
import androidx.datastore.preferences.protobuf.x;
import androidx.datastore.preferences.protobuf.y;
import androidx.datastore.preferences.protobuf.y0;
import androidx.datastore.preferences.protobuf.z;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class g extends z {
    private static final g DEFAULT_INSTANCE;
    private static volatile y0 PARSER = null;
    public static final int STRINGS_FIELD_NUMBER = 1;
    private a0 strings_ = a1.f1727j;

    static {
        g gVar = new g();
        DEFAULT_INSTANCE = gVar;
        z.h(g.class, gVar);
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public static void j(g gVar, Set set) {
        a0 a0Var = gVar.strings_;
        if (!((androidx.datastore.preferences.protobuf.c) a0Var).f1736e) {
            int size = a0Var.size();
            gVar.strings_ = a0Var.b(size == 0 ? 10 : size * 2);
        }
        List list = gVar.strings_;
        Charset charset = b0.f1730a;
        set.getClass();
        if (!(set instanceof g0)) {
            if (list instanceof ArrayList) {
                ((ArrayList) list).ensureCapacity(set.size() + list.size());
            }
            int size2 = list.size();
            for (Object obj : set) {
                if (obj == null) {
                    String str = "Element at index " + (list.size() - size2) + " is null.";
                    int size3 = list.size();
                    while (true) {
                        size3--;
                        if (size3 < size2) {
                            throw new NullPointerException(str);
                        }
                        list.remove(size3);
                    }
                } else {
                    list.add(obj);
                }
            }
            return;
        }
        List listI = ((g0) set).i();
        g0 g0Var = (g0) list;
        int size4 = list.size();
        for (Object obj2 : listI) {
            if (obj2 == null) {
                String str2 = "Element at index " + (g0Var.size() - size4) + " is null.";
                int size5 = g0Var.size();
                while (true) {
                    size5--;
                    if (size5 < size4) {
                        throw new NullPointerException(str2);
                    }
                    g0Var.remove(size5);
                }
            } else if (obj2 instanceof androidx.datastore.preferences.protobuf.h) {
                g0Var.h((androidx.datastore.preferences.protobuf.h) obj2);
            } else {
                g0Var.add((String) obj2);
            }
        }
    }

    public static g k() {
        return DEFAULT_INSTANCE;
    }

    public static f m() {
        return (f) ((w) DEFAULT_INSTANCE.d(y.NEW_BUILDER));
    }

    @Override // androidx.datastore.preferences.protobuf.z
    public final Object d(y yVar) {
        switch (yVar) {
            case GET_MEMOIZED_IS_INITIALIZED:
                return (byte) 1;
            case SET_MEMOIZED_IS_INITIALIZED:
                return null;
            case BUILD_MESSAGE_INFO:
                return new b1(DEFAULT_INSTANCE, "\u0001\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0001\u0000\u0001\u001a", new Object[]{"strings_"});
            case NEW_MUTABLE_INSTANCE:
                return new g();
            case NEW_BUILDER:
                return new f();
            case GET_DEFAULT_INSTANCE:
                return DEFAULT_INSTANCE;
            case GET_PARSER:
                y0 xVar = PARSER;
                if (xVar == null) {
                    synchronized (g.class) {
                        try {
                            xVar = PARSER;
                            if (xVar == null) {
                                xVar = new x();
                                PARSER = xVar;
                            }
                        } catch (Throwable th2) {
                            throw th2;
                        }
                        break;
                    }
                }
                return xVar;
            default:
                throw new UnsupportedOperationException();
        }
    }

    public final a0 l() {
        return this.strings_;
    }
}
