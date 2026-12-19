package dn;

import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends kotlin.jvm.internal.k implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9121e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f9122h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f9123i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ m(boolean z2, int i6, List list) {
        super(2);
        this.f9121e = i6;
        this.f9123i = list;
        this.f9122h = z2;
    }

    /* JADX WARN: Code duplicated, block: B:44:0x00b7 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:45:0x00b9 A[LOOP:0: B:34:0x0086->B:45:0x00b9, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:60:0x00f2 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:61:0x00f4 A[LOOP:2: B:50:0x00c3->B:61:0x00f4, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:62:0x00f6  */
    /* JADX WARN: Code duplicated, block: B:66:0x00ad A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:67:0x00f6 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:72:0x00e8 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:73:0x00f6 A[SYNTHETIC] */
    public final mm.f a(int i6, CharSequence charSequence) {
        Object next;
        String str;
        mm.f fVar;
        String str2;
        Object next2;
        String str3;
        String str4;
        int i10 = this.f9121e;
        Object obj = this.f9123i;
        switch (i10) {
            case 0:
                gi.k.m(charSequence, "$this$$receiver");
                int iR0 = n.r0(i6, charSequence, this.f9122h, (char[]) obj);
                if (iR0 < 0) {
                    return null;
                }
                return new mm.f(Integer.valueOf(iR0), 1);
            default:
                gi.k.m(charSequence, "$this$$receiver");
                List list = (List) obj;
                boolean z2 = this.f9122h;
                if (z2 || list.size() != 1) {
                    if (i6 < 0) {
                        i6 = 0;
                    }
                    an.c cVar = new an.c(i6, charSequence.length());
                    boolean z3 = charSequence instanceof String;
                    int i11 = cVar.f535i;
                    int i12 = cVar.f534h;
                    if (z3) {
                        if ((i11 <= 0 || i6 > i12) && (i11 >= 0 || i12 > i6)) {
                            fVar = null;
                        } else {
                            while (true) {
                                Iterator it = list.iterator();
                                do {
                                    if (it.hasNext()) {
                                        next2 = it.next();
                                        str4 = (String) next2;
                                    } else {
                                        next2 = null;
                                    }
                                    str3 = (String) next2;
                                    if (str3 != null) {
                                        fVar = new mm.f(Integer.valueOf(i6), str3);
                                    } else if (i6 != i12) {
                                        i6 += i11;
                                    } else {
                                        fVar = null;
                                    }
                                } while (!n.v0(0, i6, str4.length(), str4, (String) charSequence, z2));
                                str3 = (String) next2;
                                if (str3 != null) {
                                    fVar = new mm.f(Integer.valueOf(i6), str3);
                                } else if (i6 != i12) {
                                    i6 += i11;
                                } else {
                                    fVar = null;
                                }
                            }
                        }
                    } else if ((i11 <= 0 || i6 > i12) && (i11 >= 0 || i12 > i6)) {
                        fVar = null;
                    } else {
                        while (true) {
                            Iterator it2 = list.iterator();
                            do {
                                if (it2.hasNext()) {
                                    next = it2.next();
                                    str2 = (String) next;
                                } else {
                                    next = null;
                                }
                                str = (String) next;
                                if (str != null) {
                                    fVar = new mm.f(Integer.valueOf(i6), str);
                                } else if (i6 != i12) {
                                    i6 += i11;
                                } else {
                                    fVar = null;
                                }
                            } while (!n.w0(str2, 0, charSequence, i6, str2.length(), z2));
                            str = (String) next;
                            if (str != null) {
                                fVar = new mm.f(Integer.valueOf(i6), str);
                            } else if (i6 != i12) {
                                i6 += i11;
                            } else {
                                fVar = null;
                            }
                        }
                    }
                } else {
                    int size = list.size();
                    if (size == 0) {
                        throw new NoSuchElementException("List is empty.");
                    }
                    if (size != 1) {
                        throw new IllegalArgumentException("List has more than one element.");
                    }
                    String str5 = (String) list.get(0);
                    int iQ0 = n.q0(charSequence, str5, i6, false, 4);
                    if (iQ0 < 0) {
                        fVar = null;
                    } else {
                        fVar = new mm.f(Integer.valueOf(iQ0), str5);
                    }
                }
                if (fVar == null) {
                    return null;
                }
                return new mm.f(fVar.f17966e, Integer.valueOf(((String) fVar.f17967h).length()));
        }
    }

    @Override // um.e
    public final /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
        switch (this.f9121e) {
            case 0:
                return a(((Number) obj2).intValue(), (CharSequence) obj);
            default:
                return a(((Number) obj2).intValue(), (CharSequence) obj);
        }
    }
}
