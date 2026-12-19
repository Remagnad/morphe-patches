package androidx.fragment.app;

/* JADX INFO: loaded from: classes.dex */
public final class q0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final androidx.collection.k f2189b = new androidx.collection.k();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ x0 f2190a;

    public q0(x0 x0Var) {
        this.f2190a = x0Var;
    }

    public static Class b(ClassLoader classLoader, String str) throws ClassNotFoundException {
        androidx.collection.k kVar = f2189b;
        androidx.collection.k kVar2 = (androidx.collection.k) kVar.get(classLoader);
        if (kVar2 == null) {
            kVar2 = new androidx.collection.k();
            kVar.put(classLoader, kVar2);
        }
        Class cls = (Class) kVar2.get(str);
        if (cls != null) {
            return cls;
        }
        Class<?> cls2 = Class.forName(str, false, classLoader);
        kVar2.put(str, cls2);
        return cls2;
    }

    public static Class c(ClassLoader classLoader, String str) {
        try {
            return b(classLoader, str);
        } catch (ClassCastException e3) {
            throw new y(android.support.v4.media.e.r("Unable to instantiate fragment ", str, ": make sure class is a valid subclass of Fragment"), e3);
        } catch (ClassNotFoundException e10) {
            throw new y(android.support.v4.media.e.r("Unable to instantiate fragment ", str, ": make sure class name exists"), e10);
        }
    }

    public final Fragment a(String str) {
        return Fragment.instantiate(this.f2190a.f2270v.f2125h, str, null);
    }
}
