package kn;

import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends b {
    public l(ln.c cVar) {
        super(cVar);
        mn.a aVar = mn.b.f17987a;
        mn.a aVar2 = cVar.f17330k;
        if (gi.k.d(aVar2, aVar)) {
            return;
        }
        String str = cVar.f17328i;
        gi.k.m(str, "discriminator");
        aVar2.getClass();
        for (Map.Entry entry : aVar2.f17983a.entrySet()) {
            bn.c cVar2 = (bn.c) entry.getKey();
            gn.b bVar = (gn.b) entry.getValue();
            if (cVar2 == null) {
                throw new NullPointerException("null cannot be cast to non-null type kotlin.reflect.KClass<kotlin.Any>");
            }
            if (bVar == null) {
                throw new NullPointerException("null cannot be cast to non-null type kotlinx.serialization.KSerializer<T>");
            }
        }
        for (Map.Entry entry2 : aVar2.f17984b.entrySet()) {
            bn.c cVar3 = (bn.c) entry2.getKey();
            for (Map.Entry entry3 : ((Map) entry2.getValue()).entrySet()) {
                bn.c cVar4 = (bn.c) entry3.getKey();
                gn.b bVar2 = (gn.b) entry3.getValue();
                if (cVar3 == null) {
                    throw new NullPointerException("null cannot be cast to non-null type kotlin.reflect.KClass<kotlin.Any>");
                }
                if (cVar4 == null) {
                    throw new NullPointerException("null cannot be cast to non-null type kotlin.reflect.KClass<kotlin.Any>");
                }
                if (bVar2 == null) {
                    throw new NullPointerException("null cannot be cast to non-null type kotlinx.serialization.KSerializer<T>");
                }
                hn.g descriptor = bVar2.getDescriptor();
                hn.k kVarE = descriptor.e();
                if ((kVarE instanceof hn.d) || gi.k.d(kVarE, hn.i.f13978a)) {
                    throw new IllegalArgumentException("Serializer for " + ((kotlin.jvm.internal.e) cVar4).b() + " can't be registered as a subclass for polymorphic serialization because its kind " + kVarE + " is not concrete. To work with multiple hierarchies, register it as a base class.");
                }
                boolean z2 = cVar.f17327h;
                if (!z2 && (gi.k.d(kVarE, hn.l.f13981b) || gi.k.d(kVarE, hn.l.f13982c) || (kVarE instanceof hn.f) || (kVarE instanceof hn.j))) {
                    throw new IllegalArgumentException("Serializer for " + ((kotlin.jvm.internal.e) cVar4).b() + " of kind " + kVarE + " cannot be serialized polymorphically with class discriminator.");
                }
                if (!z2) {
                    int iF = descriptor.f();
                    for (int i6 = 0; i6 < iF; i6++) {
                        String strG = descriptor.g(i6);
                        if (gi.k.d(strG, str)) {
                            throw new IllegalArgumentException("Polymorphic serializer for " + cVar4 + " has property '" + strG + "' that conflicts with JSON class discriminator. You can either change class discriminator in JsonConfiguration, rename property with @SerialName annotation or fall back to array polymorphism");
                        }
                    }
                }
            }
        }
        for (Map.Entry entry4 : aVar2.f17986d.entrySet()) {
            bn.c cVar5 = (bn.c) entry4.getKey();
            um.c cVar6 = (um.c) entry4.getValue();
            if (cVar5 == null) {
                throw new NullPointerException("null cannot be cast to non-null type kotlin.reflect.KClass<kotlin.Any>");
            }
            if (cVar6 == null) {
                throw new NullPointerException("null cannot be cast to non-null type kotlinx.serialization.modules.PolymorphicProvider<out kotlin.Any> /* = (className: kotlin.String?) -> kotlinx.serialization.DeserializationStrategy<out kotlin.Any>? */");
            }
            uh.a.f(1, cVar6);
        }
    }
}
