package g0;

import com.honeyspace.sdk.source.entity.PairAppsItem;
import h0.m;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f11356b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f11357c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final e f11358d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final c f11359e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public d f11360f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public e0.i f11363i;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public HashSet f11355a = null;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f11361g = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f11362h = Integer.MIN_VALUE;

    public d(e eVar, c cVar) {
        this.f11358d = eVar;
        this.f11359e = cVar;
    }

    public final void a(d dVar, int i6, int i10) {
        if (dVar == null) {
            g();
            return;
        }
        this.f11360f = dVar;
        if (dVar.f11355a == null) {
            dVar.f11355a = new HashSet();
        }
        HashSet hashSet = this.f11360f.f11355a;
        if (hashSet != null) {
            hashSet.add(this);
        }
        this.f11361g = i6;
        this.f11362h = i10;
    }

    public final void b(int i6, m mVar, ArrayList arrayList) {
        HashSet hashSet = this.f11355a;
        if (hashSet != null) {
            Iterator it = hashSet.iterator();
            while (it.hasNext()) {
                k9.c.t(((d) it.next()).f11358d, i6, arrayList, mVar);
            }
        }
    }

    public final int c() {
        if (this.f11357c) {
            return this.f11356b;
        }
        return 0;
    }

    public final int d() {
        d dVar;
        if (this.f11358d.f0 == 8) {
            return 0;
        }
        int i6 = this.f11362h;
        return (i6 == Integer.MIN_VALUE || (dVar = this.f11360f) == null || dVar.f11358d.f0 != 8) ? this.f11361g : i6;
    }

    public final boolean e() {
        d dVar;
        HashSet<d> hashSet = this.f11355a;
        if (hashSet == null) {
            return false;
        }
        for (d dVar2 : hashSet) {
            c cVar = dVar2.f11359e;
            int iOrdinal = cVar.ordinal();
            e eVar = dVar2.f11358d;
            switch (iOrdinal) {
                case 0:
                case 5:
                case 6:
                case 7:
                case 8:
                    dVar = null;
                    break;
                case 1:
                    dVar = eVar.J;
                    break;
                case 2:
                    dVar = eVar.K;
                    break;
                case 3:
                    dVar = eVar.H;
                    break;
                case 4:
                    dVar = eVar.I;
                    break;
                default:
                    throw new AssertionError(cVar.name());
            }
            if (dVar.f()) {
                return true;
            }
        }
        return false;
    }

    public final boolean f() {
        return this.f11360f != null;
    }

    public final void g() {
        HashSet hashSet;
        d dVar = this.f11360f;
        if (dVar != null && (hashSet = dVar.f11355a) != null) {
            hashSet.remove(this);
            if (this.f11360f.f11355a.size() == 0) {
                this.f11360f.f11355a = null;
            }
        }
        this.f11355a = null;
        this.f11360f = null;
        this.f11361g = 0;
        this.f11362h = Integer.MIN_VALUE;
        this.f11357c = false;
        this.f11356b = 0;
    }

    public final void h() {
        e0.i iVar = this.f11363i;
        if (iVar == null) {
            this.f11363i = new e0.i(1);
        } else {
            iVar.c();
        }
    }

    public final void i(int i6) {
        this.f11356b = i6;
        this.f11357c = true;
    }

    public final String toString() {
        return this.f11358d.f11376g0 + PairAppsItem.DELIMITER_USER_ID + this.f11359e.toString();
    }
}
