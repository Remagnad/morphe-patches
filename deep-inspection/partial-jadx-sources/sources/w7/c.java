package w7;

import android.support.v4.media.e;
import com.honeyspace.common.log.SALoggingUtils;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class c implements x7.c, Comparable {
    public static final c A;
    public static final c B;
    public static final c C;
    public static final c D;
    public static final c E;
    public static final c F;
    public static final c G;
    public static final c H;
    public static final c I;
    public static final c J;
    public static final c K;
    public static final c L;
    public static final c M;
    public static final c N;
    public static final c O;
    public static final c P;
    public static final c Q;
    public static final c R;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final HashMap f24781l = new HashMap(500);

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final c f24782m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final c f24783n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final c f24784o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final c f24785p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final c f24786q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final c f24787r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final c f24788s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final c f24789t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final c f24790u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final c f24791v;
    public static final c w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final c f24792x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final c f24793y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final c f24794z;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f24795e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f24796h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f24797i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public c f24798j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public c f24799k;

    static {
        c cVar = new c("Z", 1);
        f24782m = cVar;
        c cVar2 = new c("B", 2);
        f24783n = cVar2;
        c cVar3 = new c("C", 3);
        f24784o = cVar3;
        c cVar4 = new c("D", 4);
        f24785p = cVar4;
        c cVar5 = new c("F", 5);
        f24786q = cVar5;
        c cVar6 = new c("I", 6);
        f24787r = cVar6;
        c cVar7 = new c("J", 7);
        f24788s = cVar7;
        c cVar8 = new c("S", 8);
        f24789t = cVar8;
        f24790u = new c("V", 0);
        f24791v = new c("<null>", 9);
        w = new c("<addr>", 10);
        d(cVar);
        d(cVar2);
        d(cVar3);
        d(cVar4);
        d(cVar5);
        d(cVar6);
        d(cVar7);
        d(cVar8);
        c("Ljava/lang/annotation/Annotation;");
        c("Ljava/lang/Class;");
        c("Ljava/lang/Cloneable;");
        c cVarC = c("Ljava/lang/Object;");
        f24792x = cVarC;
        c("Ljava/io/Serializable;");
        f24793y = c("Ljava/lang/String;");
        f24794z = c("Ljava/lang/Throwable;");
        A = c("Ljava/lang/Boolean;");
        B = c("Ljava/lang/Byte;");
        C = c("Ljava/lang/Character;");
        D = c("Ljava/lang/Double;");
        E = c("Ljava/lang/Float;");
        F = c("Ljava/lang/Integer;");
        G = c("Ljava/lang/Long;");
        H = c("Ljava/lang/Short;");
        I = c("Ljava/lang/Void;");
        J = cVar.b();
        K = cVar2.b();
        L = cVar3.b();
        M = cVar4.b();
        N = cVar5.b();
        O = cVar6.b();
        P = cVar7.b();
        Q = cVarC.b();
        R = cVar8.b();
    }

    public c(String str, int i6) {
        if (str == null) {
            throw new NullPointerException("descriptor == null");
        }
        if (i6 < 0 || i6 >= 11) {
            throw new IllegalArgumentException("bad basicType");
        }
        this.f24795e = str;
        this.f24796h = i6;
        this.f24798j = null;
        this.f24799k = null;
    }

    public static c c(String str) {
        c cVar;
        HashMap map = f24781l;
        synchronized (map) {
            cVar = (c) map.get(str);
        }
        if (cVar != null) {
            return cVar;
        }
        try {
            char cCharAt = str.charAt(0);
            if (cCharAt == '[') {
                return c(str.substring(1)).b();
            }
            int length = str.length();
            if (cCharAt == 'L') {
                int i6 = length - 1;
                if (str.charAt(i6) == ';') {
                    for (int i10 = 1; i10 < i6; i10++) {
                        char cCharAt2 = str.charAt(i10);
                        if (cCharAt2 != '(' && cCharAt2 != ')' && cCharAt2 != '.') {
                            if (cCharAt2 == '/') {
                                if (i10 == 1 || i10 == i6 || str.charAt(i10 - 1) == '/') {
                                    throw new IllegalArgumentException("bad descriptor: ".concat(str));
                                }
                            } else if (cCharAt2 == ';' || cCharAt2 == '[') {
                            }
                        }
                        throw new IllegalArgumentException("bad descriptor: ".concat(str));
                    }
                    return d(new c(str, 9));
                }
            }
            throw new IllegalArgumentException("bad descriptor: ".concat(str));
        } catch (IndexOutOfBoundsException unused) {
            throw new IllegalArgumentException("descriptor is empty");
        } catch (NullPointerException unused2) {
            throw new NullPointerException("descriptor == null");
        }
    }

    public static c d(c cVar) {
        HashMap map = f24781l;
        synchronized (map) {
            String str = cVar.f24795e;
            c cVar2 = (c) map.get(str);
            if (cVar2 != null) {
                return cVar2;
            }
            map.put(str, cVar);
            return cVar;
        }
    }

    @Override // x7.c
    public final String a() {
        String str = this.f24795e;
        int i6 = this.f24796h;
        switch (i6) {
            case 0:
                return "void";
            case 1:
                return "boolean";
            case 2:
                return "byte";
            case 3:
                return "char";
            case 4:
                return "double";
            case 5:
                return "float";
            case 6:
                return "int";
            case 7:
                return SALoggingUtils.SA_VALUE_LONG;
            case 8:
                return "short";
            case 9:
                if (!(str.charAt(0) == '[')) {
                    if (this.f24797i == null) {
                        if (!(i6 == 9)) {
                            throw new IllegalArgumentException(e.q("not an object type: ", str));
                        }
                        if (str.charAt(0) == '[') {
                            this.f24797i = str;
                        } else {
                            this.f24797i = str.substring(1, str.length() - 1);
                        }
                    }
                    return this.f24797i.replace("/", ".");
                }
                StringBuilder sb2 = new StringBuilder();
                if (this.f24799k == null) {
                    if (str.charAt(0) != '[') {
                        throw new IllegalArgumentException("not an array type: ".concat(str));
                    }
                    this.f24799k = c(str.substring(1));
                }
                sb2.append(this.f24799k.a());
                sb2.append("[]");
                return sb2.toString();
            default:
                return str;
        }
    }

    public final c b() {
        if (this.f24798j == null) {
            this.f24798j = d(new c("[" + this.f24795e, 9));
        }
        return this.f24798j;
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        return this.f24795e.compareTo(((c) obj).f24795e);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c)) {
            return false;
        }
        return this.f24795e.equals(((c) obj).f24795e);
    }

    public final int hashCode() {
        return this.f24795e.hashCode();
    }

    public final String toString() {
        return this.f24795e;
    }
}
