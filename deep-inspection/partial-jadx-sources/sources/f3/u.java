package f3;

import android.database.sqlite.SQLiteException;
import android.os.RemoteException;
import android.util.Log;
import com.google.api.client.http.HttpMethods;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.IdentityHashMap;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.locks.ReentrantReadWriteLock;

/* JADX INFO: loaded from: classes.dex */
public final class u {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final String[] f10271o = {"UPDATE", HttpMethods.DELETE, "INSERT"};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d0 f10272a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Map f10273b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Map f10274c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final LinkedHashMap f10275d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String[] f10276e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final AtomicBoolean f10277f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public volatile boolean f10278g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public volatile k3.j f10279h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final r f10280i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final m.g f10281j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public x f10282k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Object f10283l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Object f10284m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final androidx.activity.e f10285n;

    public u(d0 d0Var, HashMap map, HashMap map2, String... strArr) {
        String lowerCase;
        gi.k.m(d0Var, "database");
        this.f10272a = d0Var;
        this.f10273b = map;
        this.f10274c = map2;
        this.f10277f = new AtomicBoolean(false);
        this.f10280i = new r(strArr.length);
        gi.k.l(Collections.newSetFromMap(new IdentityHashMap()), "newSetFromMap(IdentityHashMap())");
        this.f10281j = new m.g();
        this.f10283l = new Object();
        this.f10284m = new Object();
        this.f10275d = new LinkedHashMap();
        int length = strArr.length;
        String[] strArr2 = new String[length];
        for (int i6 = 0; i6 < length; i6++) {
            String str = strArr[i6];
            Locale locale = Locale.US;
            gi.k.l(locale, "US");
            String lowerCase2 = str.toLowerCase(locale);
            gi.k.l(lowerCase2, "this as java.lang.String).toLowerCase(locale)");
            this.f10275d.put(lowerCase2, Integer.valueOf(i6));
            String str2 = (String) this.f10273b.get(strArr[i6]);
            if (str2 != null) {
                lowerCase = str2.toLowerCase(locale);
                gi.k.l(lowerCase, "this as java.lang.String).toLowerCase(locale)");
            } else {
                lowerCase = null;
            }
            if (lowerCase != null) {
                lowerCase2 = lowerCase;
            }
            strArr2[i6] = lowerCase2;
        }
        this.f10276e = strArr2;
        for (Map.Entry entry : this.f10273b.entrySet()) {
            String str3 = (String) entry.getValue();
            Locale locale2 = Locale.US;
            gi.k.l(locale2, "US");
            String lowerCase3 = str3.toLowerCase(locale2);
            gi.k.l(lowerCase3, "this as java.lang.String).toLowerCase(locale)");
            if (this.f10275d.containsKey(lowerCase3)) {
                String lowerCase4 = ((String) entry.getKey()).toLowerCase(locale2);
                gi.k.l(lowerCase4, "this as java.lang.String).toLowerCase(locale)");
                LinkedHashMap linkedHashMap = this.f10275d;
                linkedHashMap.put(lowerCase4, nm.u.s0(linkedHashMap, lowerCase3));
            }
        }
        this.f10285n = new androidx.activity.e(16, this);
    }

    public final void a(s sVar) {
        t tVar;
        boolean z2;
        gi.k.m(sVar, "observer");
        String[] strArr = sVar.f10266a;
        om.i iVar = new om.i();
        for (String str : strArr) {
            Locale locale = Locale.US;
            gi.k.l(locale, "US");
            String lowerCase = str.toLowerCase(locale);
            gi.k.l(lowerCase, "this as java.lang.String).toLowerCase(locale)");
            Map map = this.f10274c;
            if (map.containsKey(lowerCase)) {
                String lowerCase2 = str.toLowerCase(locale);
                gi.k.l(lowerCase2, "this as java.lang.String).toLowerCase(locale)");
                Object obj = map.get(lowerCase2);
                gi.k.j(obj);
                iVar.addAll((Collection) obj);
            } else {
                iVar.add(str);
            }
        }
        tm.a.c(iVar);
        Object[] array = iVar.toArray(new String[0]);
        gi.k.k(array, "null cannot be cast to non-null type kotlin.Array<T of kotlin.collections.ArraysKt__ArraysJVMKt.toTypedArray>");
        String[] strArr2 = (String[]) array;
        ArrayList arrayList = new ArrayList(strArr2.length);
        for (String str2 : strArr2) {
            LinkedHashMap linkedHashMap = this.f10275d;
            Locale locale2 = Locale.US;
            gi.k.l(locale2, "US");
            String lowerCase3 = str2.toLowerCase(locale2);
            gi.k.l(lowerCase3, "this as java.lang.String).toLowerCase(locale)");
            Integer num = (Integer) linkedHashMap.get(lowerCase3);
            if (num == null) {
                throw new IllegalArgumentException("There is no table with name ".concat(str2));
            }
            arrayList.add(Integer.valueOf(num.intValue()));
        }
        int[] iArrV0 = nm.m.V0(arrayList);
        t tVar2 = new t(sVar, iArrV0, strArr2);
        synchronized (this.f10281j) {
            tVar = (t) this.f10281j.t(sVar, tVar2);
        }
        if (tVar == null) {
            r rVar = this.f10280i;
            int[] iArrCopyOf = Arrays.copyOf(iArrV0, iArrV0.length);
            rVar.getClass();
            gi.k.m(iArrCopyOf, "tableIds");
            synchronized (rVar) {
                z2 = false;
                for (int i6 : iArrCopyOf) {
                    long[] jArr = rVar.f10262a;
                    long j10 = jArr[i6];
                    jArr[i6] = 1 + j10;
                    if (j10 == 0) {
                        z2 = true;
                        rVar.f10265d = true;
                    }
                }
            }
            if (z2) {
                d0 d0Var = this.f10272a;
                if (d0Var.n()) {
                    f(d0Var.h().getWritableDatabase());
                }
            }
        }
    }

    public final boolean b() {
        if (!this.f10272a.n()) {
            return false;
        }
        if (!this.f10278g) {
            this.f10272a.h().getWritableDatabase();
        }
        if (this.f10278g) {
            return true;
        }
        Log.e("ROOM", "database is not initialized even though it is open");
        return false;
    }

    public final void c(s sVar) {
        t tVar;
        boolean z2;
        gi.k.m(sVar, "observer");
        synchronized (this.f10281j) {
            tVar = (t) this.f10281j.u(sVar);
        }
        if (tVar != null) {
            r rVar = this.f10280i;
            int[] iArr = tVar.f10268b;
            int[] iArrCopyOf = Arrays.copyOf(iArr, iArr.length);
            rVar.getClass();
            gi.k.m(iArrCopyOf, "tableIds");
            synchronized (rVar) {
                z2 = false;
                for (int i6 : iArrCopyOf) {
                    long[] jArr = rVar.f10262a;
                    long j10 = jArr[i6];
                    jArr[i6] = j10 - 1;
                    if (j10 == 1) {
                        z2 = true;
                        rVar.f10265d = true;
                    }
                }
            }
            if (z2) {
                d0 d0Var = this.f10272a;
                if (d0Var.n()) {
                    f(d0Var.h().getWritableDatabase());
                }
            }
        }
    }

    public final void d(k3.b bVar, int i6) {
        bVar.h("INSERT OR IGNORE INTO room_table_modification_log VALUES(" + i6 + ", 0)");
        String str = this.f10276e[i6];
        String[] strArr = f10271o;
        for (int i10 = 0; i10 < 3; i10++) {
            String str2 = strArr[i10];
            String str3 = "CREATE TEMP TRIGGER IF NOT EXISTS " + e2.b.e(str, str2) + " AFTER " + str2 + " ON `" + str + "` BEGIN UPDATE room_table_modification_log SET invalidated = 1 WHERE table_id = " + i6 + " AND invalidated = 0; END";
            gi.k.l(str3, "StringBuilder().apply(builderAction).toString()");
            bVar.h(str3);
        }
    }

    public final void e() {
        x xVar = this.f10282k;
        if (xVar != null && xVar.f10298i.compareAndSet(false, true)) {
            s sVar = xVar.f10295f;
            if (sVar == null) {
                gi.k.Z("observer");
                throw null;
            }
            xVar.f10291b.c(sVar);
            try {
                q qVar = xVar.f10296g;
                if (qVar != null) {
                    qVar.c(xVar.f10297h, xVar.f10294e);
                }
            } catch (RemoteException e3) {
                Log.w("ROOM", "Cannot unregister multi-instance invalidation callback", e3);
            }
            xVar.f10293d.unbindService(xVar.f10299j);
        }
        this.f10282k = null;
    }

    public final void f(k3.b bVar) {
        gi.k.m(bVar, "database");
        if (bVar.O()) {
            return;
        }
        try {
            ReentrantReadWriteLock.ReadLock lock = this.f10272a.f10178i.readLock();
            gi.k.l(lock, "readWriteLock.readLock()");
            lock.lock();
            try {
                synchronized (this.f10283l) {
                    int[] iArrA = this.f10280i.a();
                    if (iArrA == null) {
                        lock.unlock();
                        return;
                    }
                    if (bVar.Q()) {
                        bVar.z();
                    } else {
                        bVar.d();
                    }
                    try {
                        int length = iArrA.length;
                        int i6 = 0;
                        int i10 = 0;
                        while (i6 < length) {
                            int i11 = iArrA[i6];
                            int i12 = i10 + 1;
                            if (i11 == 1) {
                                d(bVar, i10);
                            } else if (i11 == 2) {
                                String str = this.f10276e[i10];
                                String[] strArr = f10271o;
                                for (int i13 = 0; i13 < 3; i13++) {
                                    String str2 = "DROP TRIGGER IF EXISTS " + e2.b.e(str, strArr[i13]);
                                    gi.k.l(str2, "StringBuilder().apply(builderAction).toString()");
                                    bVar.h(str2);
                                }
                            }
                            i6++;
                            i10 = i12;
                        }
                        bVar.y();
                        bVar.H();
                        lock.unlock();
                    } catch (Throwable th2) {
                        bVar.H();
                        throw th2;
                    }
                }
            } catch (Throwable th3) {
                lock.unlock();
                throw th3;
            }
        } catch (SQLiteException e3) {
            Log.e("ROOM", "Cannot run invalidation tracker. Is the db closed?", e3);
        } catch (IllegalStateException e10) {
            Log.e("ROOM", "Cannot run invalidation tracker. Is the db closed?", e10);
        }
    }
}
