package v7;

import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public abstract class b extends g {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final f f24232e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final d f24233h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final w7.a f24234i;

    public b(f fVar, d dVar) {
        w7.a aVar;
        int i6;
        if (fVar == null) {
            throw new NullPointerException("definingClass == null");
        }
        this.f24232e = fVar;
        this.f24233h = dVar;
        String str = dVar.f24236h.f24237e;
        if (str == null) {
            HashMap map = w7.a.f24777j;
            throw new NullPointerException("descriptor == null");
        }
        HashMap map2 = w7.a.f24777j;
        synchronized (map2) {
            aVar = (w7.a) map2.get(str);
        }
        if (aVar == null) {
            int length = str.length();
            if (str.charAt(0) != '(') {
                throw new IllegalArgumentException("bad descriptor");
            }
            int i10 = 0;
            int i11 = 1;
            while (true) {
                if (i11 >= length) {
                    i11 = 0;
                    break;
                }
                char cCharAt = str.charAt(i11);
                if (cCharAt == ')') {
                    break;
                }
                if (cCharAt >= 'A' && cCharAt <= 'Z') {
                    i10++;
                }
                i11++;
            }
            if (i11 == 0 || i11 == length - 1) {
                throw new IllegalArgumentException("bad descriptor");
            }
            if (str.indexOf(41, i11 + 1) != -1) {
                throw new IllegalArgumentException("bad descriptor");
            }
            w7.c[] cVarArr = new w7.c[i10];
            int i12 = 0;
            int i13 = 1;
            while (true) {
                char cCharAt2 = str.charAt(i13);
                if (cCharAt2 == ')') {
                    String strSubstring = str.substring(i13 + 1);
                    HashMap map3 = w7.c.f24781l;
                    try {
                        w7.c cVarC = strSubstring.equals("V") ? w7.c.f24790u : w7.c.c(strSubstring);
                        w7.b bVar = new w7.b(i12);
                        for (int i14 = 0; i14 < i12; i14++) {
                            bVar.g(i14, cVarArr[i14]);
                        }
                        aVar = new w7.a(str, cVarC, bVar);
                        HashMap map4 = w7.a.f24777j;
                        synchronized (map4) {
                            w7.a aVar2 = (w7.a) map4.get(str);
                            if (aVar2 != null) {
                                aVar = aVar2;
                            } else {
                                map4.put(str, aVar);
                            }
                        }
                        break;
                    } catch (NullPointerException unused) {
                        throw new NullPointerException("descriptor == null");
                    }
                }
                int i15 = i13;
                while (cCharAt2 == '[') {
                    i15++;
                    cCharAt2 = str.charAt(i15);
                }
                if (cCharAt2 == 'L') {
                    int iIndexOf = str.indexOf(59, i15);
                    if (iIndexOf == -1) {
                        throw new IllegalArgumentException("bad descriptor");
                    }
                    i6 = iIndexOf + 1;
                } else {
                    i6 = i15 + 1;
                }
                cVarArr[i12] = w7.c.c(str.substring(i13, i6));
                i12++;
                i13 = i6;
            }
        }
        this.f24234i = aVar;
    }

    @Override // x7.c
    public final String a() {
        return this.f24232e.a() + '.' + this.f24233h.a();
    }

    @Override // v7.a
    public final int c(a aVar) {
        b bVar = (b) aVar;
        int iCompareTo = this.f24232e.compareTo(bVar.f24232e);
        if (iCompareTo == 0) {
            iCompareTo = this.f24233h.f24235e.compareTo(bVar.f24233h.f24235e);
        }
        return iCompareTo != 0 ? iCompareTo : this.f24234i.compareTo(bVar.f24234i);
    }

    /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
    public final boolean equals(Object obj) {
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        b bVar = (b) obj;
        return this.f24232e.equals(bVar.f24232e) && this.f24233h.equals(bVar.f24233h);
    }

    /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
    public final int hashCode() {
        return this.f24233h.hashCode() ^ (this.f24232e.hashCode() * 31);
    }

    /* JADX INFO: renamed from: f, reason: merged with bridge method [inline-methods] */
    public final String toString() {
        return "method{" + a() + '}';
    }
}
