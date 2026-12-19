package q7;

import com.honeyspace.sdk.source.entity.PairAppsItem;
import java.io.Serializable;
import java.util.Arrays;
import java.util.Comparator;

/* JADX INFO: loaded from: classes.dex */
public final class k implements Serializable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Comparator f20745e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f20746h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Object f20747i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final f f20748j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f20749k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Object f20750l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final f f20751m;

    public k(Comparator comparator, boolean z2, Object obj, f fVar, boolean z3, Object obj2, f fVar2) {
        comparator.getClass();
        this.f20745e = comparator;
        this.f20746h = z2;
        this.f20749k = z3;
        this.f20747i = obj;
        fVar.getClass();
        this.f20748j = fVar;
        this.f20750l = obj2;
        fVar2.getClass();
        this.f20751m = fVar2;
        if (z2) {
            comparator.compare(obj, obj);
        }
        if (z3) {
            comparator.compare(obj2, obj2);
        }
        if (z2 && z3) {
            int iCompare = comparator.compare(obj, obj2);
            if (!(iCompare <= 0)) {
                throw new IllegalArgumentException(k9.a.d0("lowerEndpoint (%s) > upperEndpoint (%s)", obj, obj2));
            }
            if (iCompare == 0) {
                f fVar3 = f.OPEN;
                xn.s.f((fVar != fVar3) | (fVar2 != fVar3));
            }
        }
    }

    public final boolean a(Object obj) {
        return (d(obj) || c(obj)) ? false : true;
    }

    public final k b(k kVar) {
        boolean z2;
        int iCompare;
        boolean z3;
        Object obj;
        int iCompare2;
        f fVar;
        Object obj2;
        f fVar2;
        int iCompare3;
        Comparator comparator = this.f20745e;
        xn.s.f(comparator.equals(kVar.f20745e));
        f fVar3 = f.OPEN;
        boolean z9 = kVar.f20746h;
        f fVar4 = kVar.f20748j;
        Object obj3 = kVar.f20747i;
        boolean z10 = this.f20746h;
        if (z10) {
            Object obj4 = this.f20747i;
            if (!z9 || ((iCompare = comparator.compare(obj4, obj3)) >= 0 && !(iCompare == 0 && fVar4 == fVar3))) {
                fVar4 = this.f20748j;
                z2 = z10;
                obj3 = obj4;
            } else {
                z2 = z10;
            }
        } else {
            z2 = z9;
        }
        boolean z11 = kVar.f20749k;
        f fVar5 = kVar.f20751m;
        Object obj5 = kVar.f20750l;
        boolean z12 = this.f20749k;
        if (z12) {
            Object obj6 = this.f20750l;
            if (!z11 || ((iCompare2 = comparator.compare(obj6, obj5)) <= 0 && !(iCompare2 == 0 && fVar5 == fVar3))) {
                fVar5 = this.f20751m;
                z3 = z12;
                obj = obj6;
            } else {
                obj = obj5;
                z3 = z12;
            }
        } else {
            obj = obj5;
            z3 = z11;
        }
        if (z2 && z3 && ((iCompare3 = comparator.compare(obj3, obj)) > 0 || (iCompare3 == 0 && fVar4 == fVar3 && fVar5 == fVar3))) {
            fVar2 = f.CLOSED;
            fVar = fVar3;
            obj2 = obj;
        } else {
            fVar = fVar4;
            obj2 = obj3;
            fVar2 = fVar5;
        }
        return new k(this.f20745e, z2, obj2, fVar, z3, obj, fVar2);
    }

    public final boolean c(Object obj) {
        if (!this.f20749k) {
            return false;
        }
        int iCompare = this.f20745e.compare(obj, this.f20750l);
        return ((iCompare == 0) & (this.f20751m == f.OPEN)) | (iCompare > 0);
    }

    public final boolean d(Object obj) {
        if (!this.f20746h) {
            return false;
        }
        int iCompare = this.f20745e.compare(obj, this.f20747i);
        return ((iCompare == 0) & (this.f20748j == f.OPEN)) | (iCompare < 0);
    }

    public final boolean equals(Object obj) {
        if (obj instanceof k) {
            k kVar = (k) obj;
            if (this.f20745e.equals(kVar.f20745e) && this.f20746h == kVar.f20746h && this.f20749k == kVar.f20749k && this.f20748j.equals(kVar.f20748j) && this.f20751m.equals(kVar.f20751m) && k9.a.x(this.f20747i, kVar.f20747i) && k9.a.x(this.f20750l, kVar.f20750l)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f20745e, this.f20747i, this.f20748j, this.f20750l, this.f20751m});
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(this.f20745e);
        sb2.append(PairAppsItem.DELIMITER_USER_ID);
        f fVar = f.CLOSED;
        sb2.append(this.f20748j == fVar ? '[' : '(');
        sb2.append(this.f20746h ? this.f20747i : "-∞");
        sb2.append(',');
        sb2.append(this.f20749k ? this.f20750l : "∞");
        sb2.append(this.f20751m == fVar ? ']' : ')');
        return sb2.toString();
    }
}
