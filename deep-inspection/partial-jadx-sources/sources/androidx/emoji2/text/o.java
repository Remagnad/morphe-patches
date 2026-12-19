package androidx.emoji2.text;

import java.nio.ByteBuffer;
import w8.h0;

/* JADX INFO: loaded from: classes.dex */
public final class o {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final ThreadLocal f1985d = new ThreadLocal();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f1986a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h0 f1987b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public volatile int f1988c = 0;

    public o(h0 h0Var, int i6) {
        this.f1987b = h0Var;
        this.f1986a = i6;
    }

    public final int a(int i6) {
        k1.a aVarC = c();
        int iA = aVarC.a(16);
        if (iA == 0) {
            return 0;
        }
        ByteBuffer byteBuffer = aVarC.f16022b;
        int i10 = iA + aVarC.f16021a;
        return byteBuffer.getInt((i6 * 4) + byteBuffer.getInt(i10) + i10 + 4);
    }

    public final int b() {
        k1.a aVarC = c();
        int iA = aVarC.a(16);
        if (iA == 0) {
            return 0;
        }
        int i6 = iA + aVarC.f16021a;
        return aVarC.f16022b.getInt(aVarC.f16022b.getInt(i6) + i6);
    }

    public final k1.a c() {
        ThreadLocal threadLocal = f1985d;
        k1.a aVar = (k1.a) threadLocal.get();
        if (aVar == null) {
            aVar = new k1.a();
            threadLocal.set(aVar);
        }
        k1.b bVar = (k1.b) this.f1987b.f24860a;
        int iA = bVar.a(6);
        if (iA != 0) {
            int i6 = iA + bVar.f16021a;
            int i10 = (this.f1986a * 4) + bVar.f16022b.getInt(i6) + i6 + 4;
            aVar.b(bVar.f16022b.getInt(i10) + i10, bVar.f16022b);
        }
        return aVar;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(super.toString());
        sb2.append(", id:");
        k1.a aVarC = c();
        int iA = aVarC.a(4);
        sb2.append(Integer.toHexString(iA != 0 ? aVarC.f16022b.getInt(iA + aVarC.f16021a) : 0));
        sb2.append(", codepoints:");
        int iB = b();
        for (int i6 = 0; i6 < iB; i6++) {
            sb2.append(Integer.toHexString(a(i6)));
            sb2.append(" ");
        }
        return sb2.toString();
    }
}
