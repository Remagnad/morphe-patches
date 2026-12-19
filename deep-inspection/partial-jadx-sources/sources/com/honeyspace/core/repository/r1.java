package com.honeyspace.core.repository;

import com.android.systemui.flags.FlagManager;
import java.util.Iterator;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class r1 extends ClassLoader {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ClassLoader f6098a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Set f6099b;

    public r1(ClassLoader classLoader, Set set) {
        super(ClassLoader.getSystemClassLoader());
        this.f6098a = classLoader;
        this.f6099b = set;
    }

    @Override // java.lang.ClassLoader
    public final Class loadClass(String str, boolean z2) throws ClassNotFoundException {
        Object next;
        gi.k.m(str, FlagManager.EXTRA_NAME);
        Iterator it = this.f6099b.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!dn.n.F0(str, (String) next));
        if (next == null) {
            super.loadClass(str, z2);
        }
        Class<?> clsLoadClass = this.f6098a.loadClass(str);
        gi.k.l(clsLoadClass, "mBase.loadClass(name)");
        return clsLoadClass;
    }
}
