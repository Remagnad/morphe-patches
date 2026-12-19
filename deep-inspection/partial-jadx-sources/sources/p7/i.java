package p7;

import androidx.appcompat.widget.b3;
import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes.dex */
public abstract class i implements Iterator {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f19737h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CharSequence f19738i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final g.b f19739j;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f19742m;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19736e = 2;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f19741l = 0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f19740k = false;

    public i(j jVar, CharSequence charSequence) {
        this.f19739j = jVar.f19743a;
        this.f19742m = jVar.f19745c;
        this.f19738i = charSequence;
    }

    @Override // java.util.Iterator
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final boolean hasNext() {
        String string;
        g.b bVar;
        int i6 = this.f19736e;
        if (!(i6 != 4)) {
            throw new IllegalStateException();
        }
        int iG = b3.g(i6);
        if (iG == 0) {
            return true;
        }
        if (iG == 2) {
            return false;
        }
        this.f19736e = 4;
        int i10 = this.f19741l;
        while (true) {
            int i11 = this.f19741l;
            if (i11 == -1) {
                this.f19736e = 3;
                string = null;
                break;
            }
            g gVar = (g) this;
            int iL = ((g.b) gVar.f19733n.f24683h).l(i11, gVar.f19738i);
            CharSequence charSequence = this.f19738i;
            if (iL == -1) {
                iL = charSequence.length();
                this.f19741l = -1;
            } else {
                this.f19741l = iL + 1;
            }
            int i12 = this.f19741l;
            if (i12 == i10) {
                int i13 = i12 + 1;
                this.f19741l = i13;
                if (i13 > charSequence.length()) {
                    this.f19741l = -1;
                }
            } else {
                while (true) {
                    bVar = this.f19739j;
                    if (i10 >= iL || !bVar.n(charSequence.charAt(i10))) {
                        break;
                    }
                    i10++;
                }
                while (iL > i10) {
                    int i14 = iL - 1;
                    if (!bVar.n(charSequence.charAt(i14))) {
                        break;
                    }
                    iL = i14;
                }
                if (!this.f19740k || i10 != iL) {
                    int i15 = this.f19742m;
                    if (i15 == 1) {
                        iL = charSequence.length();
                        this.f19741l = -1;
                        while (iL > i10) {
                            int i16 = iL - 1;
                            if (!bVar.n(charSequence.charAt(i16))) {
                                break;
                            }
                            iL = i16;
                        }
                    } else {
                        this.f19742m = i15 - 1;
                    }
                    string = charSequence.subSequence(i10, iL).toString();
                    break;
                }
                i10 = this.f19741l;
            }
        }
        this.f19737h = string;
        if (this.f19736e == 3) {
            return false;
        }
        this.f19736e = 1;
        return true;
    }

    @Override // java.util.Iterator
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public final Object next() {
        if (!hasNext()) {
            throw new NoSuchElementException();
        }
        this.f19736e = 2;
        String str = this.f19737h;
        this.f19737h = null;
        return str;
    }

    public final void c() {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Iterator
    public final /* bridge */ /* synthetic */ void remove() {
        c();
        throw null;
    }
}
