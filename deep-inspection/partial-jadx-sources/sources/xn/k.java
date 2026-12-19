package xn;

import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import com.samsung.android.sdk.cover.ScoverState;
import java.io.EOFException;
import java.io.IOException;
import java.nio.charset.Charset;
import java.util.logging.Logger;
import java.util.zip.CRC32;
import java.util.zip.Inflater;

/* JADX INFO: loaded from: classes2.dex */
public final class k implements v {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final q f25778h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Inflater f25779i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final l f25780j;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25777e = 0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final CRC32 f25781k = new CRC32();

    public k(v vVar) {
        if (vVar == null) {
            throw new IllegalArgumentException("source == null");
        }
        Inflater inflater = new Inflater(true);
        this.f25779i = inflater;
        Logger logger = m.f25786a;
        q qVar = new q(vVar);
        this.f25778h = qVar;
        this.f25780j = new l(qVar, inflater);
    }

    public static void N(int i6, int i10, String str) throws IOException {
        if (i10 != i6) {
            throw new IOException(String.format("%s: actual 0x%08x != expected 0x%08x", str, Integer.valueOf(i10), Integer.valueOf(i6)));
        }
    }

    @Override // xn.v
    public final long C(f fVar, long j10) throws IOException {
        q qVar;
        long j11;
        if (j10 < 0) {
            throw new IllegalArgumentException(i4.e.h("byteCount < 0: ", j10));
        }
        if (j10 == 0) {
            return 0L;
        }
        int i6 = this.f25777e;
        CRC32 crc32 = this.f25781k;
        q qVar2 = this.f25778h;
        if (i6 == 0) {
            qVar2.T(10L);
            f fVar2 = qVar2.f25798e;
            byte bY = fVar2.Y(3L);
            boolean z2 = ((bY >> 1) & 1) == 1;
            if (z2) {
                U(qVar2.f25798e, 0L, 10L);
            }
            N(8075, qVar2.S(), "ID1ID2");
            qVar2.J(8L);
            if (((bY >> 2) & 1) == 1) {
                qVar2.T(2L);
                if (z2) {
                    U(qVar2.f25798e, 0L, 2L);
                }
                short S = fVar2.S();
                Charset charset = y.f25819a;
                int i10 = S & 65535;
                long j12 = (short) (((i10 & ScoverState.TYPE_NFC_SMART_COVER) << 8) | ((i10 & 65280) >>> 8));
                qVar2.T(j12);
                if (z2) {
                    U(qVar2.f25798e, 0L, j12);
                    j11 = j12;
                } else {
                    j11 = j12;
                }
                qVar2.J(j11);
            }
            if (((bY >> 3) & 1) == 1) {
                qVar = qVar2;
                long jN = qVar2.N((byte) 0, 0L, Long.MAX_VALUE);
                if (jN == -1) {
                    throw new EOFException();
                }
                if (z2) {
                    U(qVar.f25798e, 0L, jN + 1);
                }
                qVar.J(jN + 1);
            } else {
                qVar = qVar2;
            }
            if (((bY >> 4) & 1) == 1) {
                long jN2 = qVar.N((byte) 0, 0L, Long.MAX_VALUE);
                if (jN2 == -1) {
                    throw new EOFException();
                }
                if (z2) {
                    U(qVar.f25798e, 0L, jN2 + 1);
                }
                qVar.J(jN2 + 1);
            }
            if (z2) {
                qVar.T(2L);
                short S2 = fVar2.S();
                Charset charset2 = y.f25819a;
                int i11 = S2 & 65535;
                N((short) (((i11 & ScoverState.TYPE_NFC_SMART_COVER) << 8) | ((65280 & i11) >>> 8)), (short) crc32.getValue(), "FHCRC");
                crc32.reset();
            }
            this.f25777e = 1;
        } else {
            qVar = qVar2;
        }
        if (this.f25777e == 1) {
            long j13 = fVar.f25770h;
            long jC = this.f25780j.C(fVar, j10);
            if (jC != -1) {
                U(fVar, j13, jC);
                return jC;
            }
            this.f25777e = 2;
        }
        if (this.f25777e == 2) {
            qVar.T(4L);
            int iN = qVar.f25798e.n();
            Charset charset3 = y.f25819a;
            N(((iN & ScoverState.TYPE_NFC_SMART_COVER) << 24) | ((iN & TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR) >>> 24) | ((iN & 16711680) >>> 8) | ((65280 & iN) << 8), (int) crc32.getValue(), "CRC");
            qVar.T(4L);
            int iN2 = qVar.f25798e.n();
            N(((iN2 & ScoverState.TYPE_NFC_SMART_COVER) << 24) | ((iN2 & TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR) >>> 24) | ((iN2 & 16711680) >>> 8) | ((65280 & iN2) << 8), (int) this.f25779i.getBytesWritten(), "ISIZE");
            this.f25777e = 3;
            if (!qVar.q()) {
                throw new IOException("gzip finished without exhausting source");
            }
        }
        return -1L;
    }

    public final void U(f fVar, long j10, long j11) {
        r rVar = fVar.f25769e;
        while (true) {
            int i6 = rVar.f25803c;
            int i10 = rVar.f25802b;
            if (j10 < i6 - i10) {
                break;
            }
            j10 -= (long) (i6 - i10);
            rVar = rVar.f25806f;
        }
        while (j11 > 0) {
            int i11 = (int) (((long) rVar.f25802b) + j10);
            int iMin = (int) Math.min(rVar.f25803c - i11, j11);
            this.f25781k.update(rVar.f25801a, i11, iMin);
            j11 -= (long) iMin;
            rVar = rVar.f25806f;
            j10 = 0;
        }
    }

    @Override // xn.v
    public final x a() {
        return this.f25778h.a();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        this.f25780j.close();
    }
}
