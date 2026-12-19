package hm;

import im.c;
import im.j;
import im.s;
import java.nio.ByteBuffer;
import java.util.Collections;
import java.util.List;
import km.b;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final List f13947a = Collections.singletonList("X-Cloud-Trace-Context");

    static {
        new s(s.f14640a);
    }

    @Override // km.b
    public final void a(j jVar, Object obj, km.a aVar) {
        String str;
        xn.s.h(jVar, "spanContext");
        xn.s.h(aVar, "setter");
        xn.s.h(obj, "carrier");
        StringBuilder sb2 = new StringBuilder();
        char[] cArr = new char[32];
        c.b(cArr, 0);
        c.b(cArr, 16);
        sb2.append(new String(cArr));
        sb2.append('/');
        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(8);
        byte b3 = (byte) 0;
        byteBufferAllocate.put(new byte[]{b3, b3, b3, b3, b3, b3, b3, b3});
        long j10 = byteBufferAllocate.getLong(0);
        if (j10 == 0) {
            str = "0";
        } else if (j10 > 0) {
            str = Long.toString(j10, 10);
        } else {
            char[] cArr2 = new char[64];
            long j11 = (j10 >>> 1) / ((long) 5);
            long j12 = 10;
            int i6 = 63;
            cArr2[63] = Character.forDigit((int) (j10 - (j11 * j12)), 10);
            while (j11 > 0) {
                i6--;
                cArr2[i6] = Character.forDigit((int) (j11 % j12), 10);
                j11 /= j12;
            }
            str = new String(cArr2, i6, 64 - i6);
        }
        sb2.append(str);
        sb2.append(";o=");
        sb2.append("0");
        aVar.put(obj, "X-Cloud-Trace-Context", sb2.toString());
    }
}
