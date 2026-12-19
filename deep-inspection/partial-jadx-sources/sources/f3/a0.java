package f3;

import android.database.sqlite.SQLiteProgram;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class a0 implements k3.g {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f10145e = 1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f10146h;

    public a0(SQLiteProgram sQLiteProgram) {
        gi.k.m(sQLiteProgram, "delegate");
        this.f10146h = sQLiteProgram;
    }

    @Override // k3.g
    public final void B(int i6, byte[] bArr) {
        switch (this.f10145e) {
            case 0:
                gi.k.m(bArr, "value");
                N(i6, bArr);
                break;
            default:
                gi.k.m(bArr, "value");
                ((SQLiteProgram) this.f10146h).bindBlob(i6, bArr);
                break;
        }
    }

    @Override // k3.g
    public final void L(int i6) {
        switch (this.f10145e) {
            case 0:
                N(i6, null);
                break;
            default:
                ((SQLiteProgram) this.f10146h).bindNull(i6);
                break;
        }
    }

    public final void N(int i6, Object obj) {
        int size;
        int i10 = i6 - 1;
        Object obj2 = this.f10146h;
        if (i10 >= ((List) obj2).size() && (size = ((List) obj2).size()) <= i10) {
            while (true) {
                ((List) obj2).add(null);
                if (size == i10) {
                    break;
                } else {
                    size++;
                }
            }
        }
        ((List) obj2).set(i10, obj);
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        switch (this.f10145e) {
            case 0:
                break;
            default:
                ((SQLiteProgram) this.f10146h).close();
                break;
        }
    }

    @Override // k3.g
    public final void i(int i6, String str) {
        switch (this.f10145e) {
            case 0:
                gi.k.m(str, "value");
                N(i6, str);
                break;
            default:
                gi.k.m(str, "value");
                ((SQLiteProgram) this.f10146h).bindString(i6, str);
                break;
        }
    }

    @Override // k3.g
    public final void p(int i6, double d3) {
        switch (this.f10145e) {
            case 0:
                N(i6, Double.valueOf(d3));
                break;
            default:
                ((SQLiteProgram) this.f10146h).bindDouble(i6, d3);
                break;
        }
    }

    @Override // k3.g
    public final void x(int i6, long j10) {
        switch (this.f10145e) {
            case 0:
                N(i6, Long.valueOf(j10));
                break;
            default:
                ((SQLiteProgram) this.f10146h).bindLong(i6, j10);
                break;
        }
    }
}
