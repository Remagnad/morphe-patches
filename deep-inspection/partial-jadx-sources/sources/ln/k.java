package ln;

import com.honeyspace.common.constants.ParserConstants;

/* JADX INFO: loaded from: classes2.dex */
public class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f17355a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f17356b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final StringBuilder f17357c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final kn.b f17358d;

    public k(StringBuilder sb2, kn.b bVar) {
        gi.k.m(sb2, "sb");
        gi.k.m(bVar, "json");
        this.f17357c = sb2;
        this.f17358d = bVar;
        this.f17356b = true;
    }

    public final void a() {
        this.f17356b = false;
        kn.b bVar = this.f17358d;
        if (bVar.f16571a.f17324e) {
            b(ParserConstants.NEW_LINE);
            int i6 = this.f17355a;
            for (int i10 = 0; i10 < i6; i10++) {
                b(bVar.f16571a.f17325f);
            }
        }
    }

    public final StringBuilder b(String str) {
        gi.k.m(str, "v");
        StringBuilder sb2 = this.f17357c;
        sb2.append(str);
        return sb2;
    }

    public void c(byte b3) {
        this.f17357c.append(Byte.valueOf(b3));
    }

    public final void d(char c3) {
        this.f17357c.append(c3);
    }

    public void e(int i6) {
        this.f17357c.append(i6);
    }

    public void f(long j10) {
        this.f17357c.append(j10);
    }

    public void g(short s10) {
        this.f17357c.append(Short.valueOf(s10));
    }

    public final void h() {
        if (this.f17358d.f16571a.f17324e) {
            d(' ');
        }
    }
}
