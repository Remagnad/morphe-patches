package h0;

import com.honeyspace.sdk.source.entity.PairAppsItem;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public class f implements d {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final n f12602d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f12604f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f12605g;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public n f12599a = null;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f12600b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f12601c = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f12603e = 1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f12606h = 1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public g f12607i = null;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f12608j = false;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayList f12609k = new ArrayList();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList f12610l = new ArrayList();

    public f(n nVar) {
        this.f12602d = nVar;
    }

    @Override // h0.d
    public final void a(d dVar) {
        ArrayList<f> arrayList = this.f12610l;
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            if (!((f) it.next()).f12608j) {
                return;
            }
        }
        this.f12601c = true;
        n nVar = this.f12599a;
        if (nVar != null) {
            nVar.a(this);
        }
        if (this.f12600b) {
            this.f12602d.a(this);
            return;
        }
        f fVar = null;
        int i6 = 0;
        for (f fVar2 : arrayList) {
            if (!(fVar2 instanceof g)) {
                i6++;
                fVar = fVar2;
            }
        }
        if (fVar != null && i6 == 1 && fVar.f12608j) {
            g gVar = this.f12607i;
            if (gVar != null) {
                if (!gVar.f12608j) {
                    return;
                } else {
                    this.f12604f = this.f12606h * gVar.f12605g;
                }
            }
            d(fVar.f12605g + this.f12604f);
        }
        n nVar2 = this.f12599a;
        if (nVar2 != null) {
            nVar2.a(this);
        }
    }

    public final void b(d dVar) {
        this.f12609k.add(dVar);
        if (this.f12608j) {
            dVar.a(dVar);
        }
    }

    public final void c() {
        this.f12610l.clear();
        this.f12609k.clear();
        this.f12608j = false;
        this.f12605g = 0;
        this.f12601c = false;
        this.f12600b = false;
    }

    public void d(int i6) {
        if (this.f12608j) {
            return;
        }
        this.f12608j = true;
        this.f12605g = i6;
        for (d dVar : this.f12609k) {
            dVar.a(dVar);
        }
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(this.f12602d.f12624b.f11376g0);
        sb2.append(PairAppsItem.DELIMITER_USER_ID);
        sb2.append(com.honeyspace.ui.common.parser.a.z(this.f12603e));
        sb2.append("(");
        sb2.append(this.f12608j ? Integer.valueOf(this.f12605g) : "unresolved");
        sb2.append(") <t=");
        sb2.append(this.f12610l.size());
        sb2.append(":d=");
        sb2.append(this.f12609k.size());
        sb2.append(">");
        return sb2.toString();
    }
}
