package f3;

import java.util.Collections;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class t {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final s f10267a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int[] f10268b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String[] f10269c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Set f10270d;

    public t(s sVar, int[] iArr, String[] strArr) {
        Set setSingleton;
        gi.k.m(sVar, "observer");
        this.f10267a = sVar;
        this.f10268b = iArr;
        this.f10269c = strArr;
        if (!(strArr.length == 0)) {
            setSingleton = Collections.singleton(strArr[0]);
            gi.k.l(setSingleton, "singleton(element)");
        } else {
            setSingleton = nm.q.f18315e;
        }
        this.f10270d = setSingleton;
        if (!(iArr.length == strArr.length)) {
            throw new IllegalStateException("Check failed.".toString());
        }
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final void a(Set set) {
        int[] iArr = this.f10268b;
        int length = iArr.length;
        nm.q qVar = nm.q.f18315e;
        Set set2 = qVar;
        if (length != 0) {
            int i6 = 0;
            if (length != 1) {
                om.i iVar = new om.i();
                int length2 = iArr.length;
                int i10 = 0;
                while (i6 < length2) {
                    int i11 = i10 + 1;
                    if (set.contains(Integer.valueOf(iArr[i6]))) {
                        iVar.add(this.f10269c[i10]);
                    }
                    i6++;
                    i10 = i11;
                }
                tm.a.c(iVar);
                set2 = iVar;
            } else {
                set2 = qVar;
                if (set.contains(Integer.valueOf(iArr[0]))) {
                    set2 = this.f10270d;
                }
            }
        }
        if (!set2.isEmpty()) {
            this.f10267a.a(set2);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r11v1, types: [f3.s] */
    /* JADX WARN: Type inference failed for: r2v0, types: [nm.q] */
    /* JADX WARN: Type inference failed for: r2v1, types: [java.util.Collection, java.util.Set] */
    /* JADX WARN: Type inference failed for: r2v2, types: [java.util.Set] */
    /* JADX WARN: Type inference failed for: r2v3, types: [om.i] */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final void b(String[] strArr) {
        String[] strArr2 = this.f10269c;
        int length = strArr2.length;
        ?? iVar = nm.q.f18315e;
        if (length != 0) {
            boolean z2 = false;
            if (length != 1) {
                iVar = new om.i();
                for (String str : strArr) {
                    for (String str2 : strArr2) {
                        if (dn.n.k0(str2, str, true)) {
                            iVar.add(str2);
                        }
                    }
                }
                tm.a.c(iVar);
            } else {
                for (String str3 : strArr) {
                    if (dn.n.k0(str3, strArr2[0], true)) {
                        z2 = true;
                        break;
                    }
                }
                if (z2) {
                    iVar = this.f10270d;
                }
            }
        }
        if (!iVar.isEmpty()) {
            this.f10267a.a(iVar);
        }
    }
}
