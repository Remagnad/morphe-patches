package f3;

import android.app.ActivityManager;
import android.content.Context;
import android.content.Intent;
import f.s0;
import f.t0;
import f.u0;
import java.util.ArrayList;
import java.util.BitSet;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public final class b0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f10152a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Class f10153b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f10154c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList f10155d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f10156e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final ArrayList f10157f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public Executor f10158g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Executor f10159h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f10160i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f10161j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f10162k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f10163l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final long f10164m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final u0 f10165n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final LinkedHashSet f10166o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public HashSet f10167p;

    public b0(Context context, Class cls, String str) {
        gi.k.m(context, "context");
        this.f10152a = context;
        this.f10153b = cls;
        this.f10154c = str;
        this.f10155d = new ArrayList();
        this.f10156e = new ArrayList();
        this.f10157f = new ArrayList();
        this.f10161j = 1;
        this.f10162k = true;
        this.f10164m = -1L;
        this.f10165n = new u0(20);
        this.f10166o = new LinkedHashSet();
    }

    public final d0 a() {
        boolean zContainsKey;
        Executor executor = this.f10158g;
        if (executor == null && this.f10159h == null) {
            t0 t0Var = l.a.f16630c;
            this.f10159h = t0Var;
            this.f10158g = t0Var;
        } else if (executor != null && this.f10159h == null) {
            this.f10159h = executor;
        } else if (executor == null) {
            this.f10158g = this.f10159h;
        }
        HashSet hashSet = this.f10167p;
        LinkedHashSet linkedHashSet = this.f10166o;
        if (hashSet != null) {
            Iterator it = hashSet.iterator();
            while (it.hasNext()) {
                int iIntValue = ((Number) it.next()).intValue();
                if (!(!linkedHashSet.contains(Integer.valueOf(iIntValue)))) {
                    throw new IllegalArgumentException(android.support.v4.media.e.l("Inconsistency detected. A Migration was supplied to addMigration(Migration... migrations) that has a start or end version equal to a start version supplied to fallbackToDestructiveMigrationFrom(int... startVersions). Start version: ", iIntValue).toString());
                }
            }
        }
        qh.a aVar = new qh.a();
        if (this.f10164m > 0) {
            if (this.f10154c != null) {
                throw new IllegalArgumentException("Required value was null.".toString());
            }
            throw new IllegalArgumentException("Cannot create auto-closing database for an in-memory database.".toString());
        }
        String str = this.f10154c;
        u0 u0Var = this.f10165n;
        ArrayList arrayList = this.f10155d;
        boolean z2 = this.f10160i;
        int i6 = this.f10161j;
        if (i6 == 0) {
            throw null;
        }
        Context context = this.f10152a;
        gi.k.m(context, "context");
        int i10 = 3;
        if (i6 != 1) {
            i10 = i6;
        } else {
            Object systemService = context.getSystemService("activity");
            gi.k.k(systemService, "null cannot be cast to non-null type android.app.ActivityManager");
            if (((ActivityManager) systemService).isLowRamDevice()) {
                i10 = 2;
            }
        }
        Executor executor2 = this.f10158g;
        if (executor2 == null) {
            throw new IllegalArgumentException("Required value was null.".toString());
        }
        Executor executor3 = this.f10159h;
        if (executor3 == null) {
            throw new IllegalArgumentException("Required value was null.".toString());
        }
        k kVar = new k(context, str, aVar, u0Var, arrayList, z2, i10, executor2, executor3, this.f10162k, this.f10163l, linkedHashSet, this.f10156e, this.f10157f);
        Class cls = this.f10153b;
        gi.k.m(cls, "klass");
        Package r10 = cls.getPackage();
        gi.k.j(r10);
        String name = r10.getName();
        String canonicalName = cls.getCanonicalName();
        gi.k.j(canonicalName);
        gi.k.l(name, "fullPackage");
        if (!(name.length() == 0)) {
            canonicalName = canonicalName.substring(name.length() + 1);
            gi.k.l(canonicalName, "this as java.lang.String).substring(startIndex)");
        }
        String strReplace = canonicalName.replace('.', '_');
        gi.k.l(strReplace, "this as java.lang.String…replace(oldChar, newChar)");
        String strConcat = strReplace.concat("_Impl");
        try {
            Class<?> cls2 = Class.forName(name.length() == 0 ? strConcat : name + '.' + strConcat, true, cls.getClassLoader());
            gi.k.k(cls2, "null cannot be cast to non-null type java.lang.Class<T of androidx.room.Room.getGeneratedImplementation>");
            d0 d0Var = (d0) cls2.newInstance();
            d0Var.getClass();
            d0Var.f10173d = d0Var.f(kVar);
            Set setI = d0Var.i();
            BitSet bitSet = new BitSet();
            Iterator it2 = setI.iterator();
            while (true) {
                boolean zHasNext = it2.hasNext();
                LinkedHashMap linkedHashMap = d0Var.f10177h;
                int i11 = -1;
                List list = kVar.f10242p;
                if (zHasNext) {
                    Class cls3 = (Class) it2.next();
                    int size = list.size() - 1;
                    if (size >= 0) {
                        while (true) {
                            int i12 = size - 1;
                            if (cls3.isAssignableFrom(list.get(size).getClass())) {
                                bitSet.set(size);
                                i11 = size;
                                break;
                            }
                            if (i12 < 0) {
                                break;
                            }
                            size = i12;
                        }
                    }
                    if (!(i11 >= 0)) {
                        throw new IllegalArgumentException(("A required auto migration spec (" + cls3.getCanonicalName() + ") is missing in the database configuration.").toString());
                    }
                    linkedHashMap.put(cls3, list.get(i11));
                } else {
                    int size2 = list.size() - 1;
                    if (size2 >= 0) {
                        while (true) {
                            int i13 = size2 - 1;
                            if (!bitSet.get(size2)) {
                                throw new IllegalArgumentException("Unexpected auto migration specs found. Annotate AutoMigrationSpec implementation with @ProvidedAutoMigrationSpec annotation or remove this spec from the builder.".toString());
                            }
                            if (i13 < 0) {
                                break;
                            }
                            size2 = i13;
                        }
                    }
                    for (vi.a aVar2 : d0Var.g(linkedHashMap)) {
                        aVar2.getClass();
                        u0 u0Var2 = kVar.f10230d;
                        Map map = (Map) u0Var2.f10108h;
                        if (map.containsKey(1)) {
                            Map map2 = (Map) map.get(1);
                            if (map2 == null) {
                                map2 = nm.p.f18314e;
                            }
                            zContainsKey = map2.containsKey(2);
                        } else {
                            zContainsKey = false;
                        }
                        if (!zContainsKey) {
                            u0Var2.t(aVar2);
                        }
                    }
                    m0 m0Var = (m0) d0.q(m0.class, d0Var.h());
                    if (m0Var != null) {
                        m0Var.getClass();
                    }
                    d dVar = (d) d0.q(d.class, d0Var.h());
                    u uVar = d0Var.f10174e;
                    if (dVar != null) {
                        uVar.getClass();
                        gi.k.m(null, "autoCloser");
                        throw null;
                    }
                    d0Var.h().setWriteAheadLoggingEnabled(kVar.f10233g == 3);
                    d0Var.f10176g = kVar.f10231e;
                    d0Var.f10171b = kVar.f10234h;
                    d0Var.f10172c = new s0(kVar.f10235i, 1);
                    d0Var.f10175f = kVar.f10232f;
                    Intent intent = kVar.f10236j;
                    if (intent != null) {
                        String str2 = kVar.f10228b;
                        if (str2 == null) {
                            throw new IllegalArgumentException("Required value was null.".toString());
                        }
                        uVar.getClass();
                        Context context2 = kVar.f10227a;
                        gi.k.m(context2, "context");
                        Executor executor4 = uVar.f10272a.f10171b;
                        if (executor4 == null) {
                            gi.k.Z("internalQueryExecutor");
                            throw null;
                        }
                        uVar.f10282k = new x(context2, str2, intent, uVar, executor4);
                    }
                    Map mapJ = d0Var.j();
                    BitSet bitSet2 = new BitSet();
                    Iterator it3 = mapJ.entrySet().iterator();
                    while (true) {
                        boolean zHasNext2 = it3.hasNext();
                        List list2 = kVar.f10241o;
                        if (!zHasNext2) {
                            int size3 = list2.size() - 1;
                            if (size3 >= 0) {
                                while (true) {
                                    int i14 = size3 - 1;
                                    if (!bitSet2.get(size3)) {
                                        throw new IllegalArgumentException("Unexpected type converter " + list2.get(size3) + ". Annotate TypeConverter class with @ProvidedTypeConverter annotation or remove this converter from the builder.");
                                    }
                                    if (i14 >= 0) {
                                        size3 = i14;
                                    }
                                }
                            }
                            return d0Var;
                        }
                        Map.Entry entry = (Map.Entry) it3.next();
                        Class cls4 = (Class) entry.getKey();
                        for (Class cls5 : (List) entry.getValue()) {
                            int size4 = list2.size() - 1;
                            if (size4 < 0) {
                                size4 = -1;
                                break;
                            }
                            while (true) {
                                int i15 = size4 - 1;
                                if (cls5.isAssignableFrom(list2.get(size4).getClass())) {
                                    bitSet2.set(size4);
                                    break;
                                }
                                if (i15 < 0) {
                                    size4 = -1;
                                    break;
                                }
                                size4 = i15;
                            }
                            if (!(size4 >= 0)) {
                                throw new IllegalArgumentException(("A required type converter (" + cls5 + ") for " + cls4.getCanonicalName() + " is missing in the database configuration.").toString());
                            }
                            d0Var.f10181l.put(cls5, list2.get(size4));
                        }
                    }
                }
            }
        } catch (ClassNotFoundException unused) {
            throw new RuntimeException("Cannot find implementation for " + cls.getCanonicalName() + ". " + strConcat + " does not exist");
        } catch (IllegalAccessException unused2) {
            throw new RuntimeException("Cannot access the constructor " + cls + ".canonicalName");
        } catch (InstantiationException unused3) {
            throw new RuntimeException("Failed to create an instance of " + cls + ".canonicalName");
        }
    }

    public final void b() {
        this.f10162k = false;
        this.f10163l = true;
    }
}
