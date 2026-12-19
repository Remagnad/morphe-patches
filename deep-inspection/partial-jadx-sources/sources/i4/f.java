package i4;

import com.honeyspace.common.constants.ParserConstants;
import java.util.List;
import java.util.Locale;
import w8.h0;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List f14033a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a4.j f14034b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f14035c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f14036d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f14037e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final long f14038f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f14039g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final List f14040h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final g4.d f14041i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f14042j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f14043k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f14044l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final float f14045m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final float f14046n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f14047o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f14048p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final g4.a f14049q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final h0 f14050r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final g4.b f14051s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final List f14052t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final int f14053u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final boolean f14054v;
    public final j4.c w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final w8.h f14055x;

    public f(List list, a4.j jVar, String str, long j10, int i6, long j11, String str2, List list2, g4.d dVar, int i10, int i11, int i12, float f10, float f11, int i13, int i14, g4.a aVar, h0 h0Var, List list3, int i15, g4.b bVar, boolean z2, j4.c cVar, w8.h hVar) {
        this.f14033a = list;
        this.f14034b = jVar;
        this.f14035c = str;
        this.f14036d = j10;
        this.f14037e = i6;
        this.f14038f = j11;
        this.f14039g = str2;
        this.f14040h = list2;
        this.f14041i = dVar;
        this.f14042j = i10;
        this.f14043k = i11;
        this.f14044l = i12;
        this.f14045m = f10;
        this.f14046n = f11;
        this.f14047o = i13;
        this.f14048p = i14;
        this.f14049q = aVar;
        this.f14050r = h0Var;
        this.f14052t = list3;
        this.f14053u = i15;
        this.f14051s = bVar;
        this.f14054v = z2;
        this.w = cVar;
        this.f14055x = hVar;
    }

    public final String a(String str) {
        int i6;
        StringBuilder sbO = com.honeyspace.ui.common.parser.a.o(str);
        sbO.append(this.f14035c);
        sbO.append(ParserConstants.NEW_LINE);
        a4.j jVar = this.f14034b;
        f fVar = (f) jVar.f91h.d(null, this.f14038f);
        if (fVar != null) {
            sbO.append("\t\tParents: ");
            sbO.append(fVar.f14035c);
            for (f fVar2 = (f) jVar.f91h.d(null, fVar.f14038f); fVar2 != null; fVar2 = (f) jVar.f91h.d(null, fVar2.f14038f)) {
                sbO.append("->");
                sbO.append(fVar2.f14035c);
            }
            sbO.append(str);
            sbO.append(ParserConstants.NEW_LINE);
        }
        List list = this.f14040h;
        if (!list.isEmpty()) {
            sbO.append(str);
            sbO.append("\tMasks: ");
            sbO.append(list.size());
            sbO.append(ParserConstants.NEW_LINE);
        }
        int i10 = this.f14042j;
        if (i10 != 0 && (i6 = this.f14043k) != 0) {
            sbO.append(str);
            sbO.append("\tBackground: ");
            sbO.append(String.format(Locale.US, "%dx%d %X\n", Integer.valueOf(i10), Integer.valueOf(i6), Integer.valueOf(this.f14044l)));
        }
        List list2 = this.f14033a;
        if (!list2.isEmpty()) {
            sbO.append(str);
            sbO.append("\tShapes:\n");
            for (Object obj : list2) {
                sbO.append(str);
                sbO.append("\t\t");
                sbO.append(obj);
                sbO.append(ParserConstants.NEW_LINE);
            }
        }
        return sbO.toString();
    }

    public final String toString() {
        return a("");
    }
}
