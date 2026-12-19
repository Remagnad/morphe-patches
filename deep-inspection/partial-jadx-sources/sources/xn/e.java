package xn;

import com.android.systemui.shared.system.QuickStepContract;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends InputStream {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25766e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ h f25767h;

    public /* synthetic */ e(h hVar, int i6) {
        this.f25766e = i6;
        this.f25767h = hVar;
    }

    @Override // java.io.InputStream
    public final int available() throws IOException {
        long jMin;
        int i6 = this.f25766e;
        h hVar = this.f25767h;
        switch (i6) {
            case 0:
                jMin = Math.min(((f) hVar).f25770h, 2147483647L);
                break;
            default:
                q qVar = (q) hVar;
                if (qVar.f25800i) {
                    throw new IOException("closed");
                }
                jMin = Math.min(qVar.f25798e.f25770h, 2147483647L);
                break;
        }
        return (int) jMin;
    }

    @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        switch (this.f25766e) {
            case 0:
                break;
            default:
                ((q) this.f25767h).close();
                break;
        }
    }

    @Override // java.io.InputStream
    public final int read() throws IOException {
        int i6 = this.f25766e;
        h hVar = this.f25767h;
        switch (i6) {
            case 0:
                f fVar = (f) hVar;
                if (fVar.f25770h > 0) {
                    return fVar.G() & 255;
                }
                return -1;
            default:
                q qVar = (q) hVar;
                if (qVar.f25800i) {
                    throw new IOException("closed");
                }
                f fVar2 = qVar.f25798e;
                if (fVar2.f25770h == 0 && qVar.f25799h.C(fVar2, QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED) == -1) {
                    return -1;
                }
                return fVar2.G() & 255;
        }
    }

    public final String toString() {
        int i6 = this.f25766e;
        h hVar = this.f25767h;
        switch (i6) {
            case 0:
                return ((f) hVar) + ".inputStream()";
            default:
                return ((q) hVar) + ".inputStream()";
        }
    }

    @Override // java.io.InputStream
    public final int read(byte[] bArr, int i6, int i10) throws IOException {
        int i11 = this.f25766e;
        h hVar = this.f25767h;
        switch (i11) {
            case 0:
                return ((f) hVar).b0(bArr, i6, i10);
            default:
                q qVar = (q) hVar;
                if (!qVar.f25800i) {
                    y.a(bArr.length, i6, i10);
                    f fVar = qVar.f25798e;
                    if (fVar.f25770h == 0 && qVar.f25799h.C(fVar, QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED) == -1) {
                        return -1;
                    }
                    return fVar.b0(bArr, i6, i10);
                }
                throw new IOException("closed");
        }
    }
}
