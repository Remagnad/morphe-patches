package t1;

import gi.k;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class e extends zn.a {

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final /* synthetic */ int f22709x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final List f22710y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final List f22711z;

    public e(List list, List list2, int i6) {
        this.f22709x = i6;
        if (i6 != 1) {
            this.f22710y = list;
            this.f22711z = list2;
        } else {
            k.m(list, "oldCards");
            this.f22710y = list;
            this.f22711z = list2;
        }
    }

    @Override // zn.a
    public final boolean c(int i6, int i10) {
        int i11 = this.f22709x;
        List list = this.f22711z;
        List list2 = this.f22710y;
        switch (i11) {
            case 0:
                p2.h hVar = (p2.h) list2.get(i6);
                p2.h hVar2 = (p2.h) list.get(i10);
                return (hVar == null || hVar2 == null || hVar != hVar2) ? false : true;
            default:
                if (i6 < list2.size() && i10 < list.size()) {
                    t9.a aVar = (t9.a) list2.get(i6);
                    t9.a aVar2 = (t9.a) list.get(i10);
                    aVar.getClass();
                    k.m(aVar2, "card");
                    if (aVar.f22896t == aVar2.f22896t && k.d(aVar.f22877a, aVar2.f22877a)) {
                        List list3 = aVar.f22880d;
                        int size = list3.size();
                        List list4 = aVar2.f22880d;
                        if (size == list4.size()) {
                            if (list3.isEmpty()) {
                                return true;
                            }
                            Iterator it = list3.iterator();
                            while (it.hasNext()) {
                                if (!list4.contains((u9.c) it.next())) {
                                }
                            }
                            return true;
                        }
                    }
                }
                return false;
        }
    }

    @Override // zn.a
    public final boolean d(int i6, int i10) {
        int i11 = this.f22709x;
        List list = this.f22711z;
        List list2 = this.f22710y;
        switch (i11) {
            case 0:
                p2.h hVar = (p2.h) list2.get(i6);
                p2.h hVar2 = (p2.h) list.get(i10);
                if (hVar == null || hVar2 == null) {
                    return false;
                }
                return hVar.getKey().equals(hVar2.getKey());
            default:
                if (i6 >= list2.size() || i10 >= list.size()) {
                    return false;
                }
                return k.d(((t9.a) list2.get(i6)).f22895s, ((t9.a) list.get(i10)).f22895s);
        }
    }

    @Override // zn.a
    public final Object s(int i6, int i10) {
        switch (this.f22709x) {
            case 0:
                if (i6 < 0) {
                    return null;
                }
                List list = this.f22710y;
                if (list.size() <= i6 || i10 < 0) {
                    return null;
                }
                List list2 = this.f22711z;
                if (list2.size() > i10 && ((p2.h) list.get(i6)).equals((p2.h) list2.get(i10))) {
                    return Boolean.TRUE;
                }
                return null;
            default:
                return null;
        }
    }

    @Override // zn.a
    public final int w() {
        int i6 = this.f22709x;
        List list = this.f22711z;
        switch (i6) {
            case 0:
                break;
            default:
                break;
        }
        return list.size();
    }

    @Override // zn.a
    public final int x() {
        int i6 = this.f22709x;
        List list = this.f22710y;
        switch (i6) {
            case 0:
                break;
            default:
                break;
        }
        return list.size();
    }
}
