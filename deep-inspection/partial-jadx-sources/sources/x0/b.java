package x0;

import android.util.Log;
import com.google.gson.internal.q;
import java.io.IOException;
import java.io.Writer;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public final class b extends Writer {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25124e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f25125h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CharSequence f25126i;

    public b(int i6) {
        this.f25124e = i6;
        if (i6 != 1) {
            this.f25126i = new StringBuilder(128);
            this.f25125h = "FragmentManager";
        } else {
            this.f25126i = new StringBuilder(128);
            this.f25125h = "FragmentManager";
        }
    }

    public final void N() {
        int i6 = this.f25124e;
        Object obj = this.f25125h;
        CharSequence charSequence = this.f25126i;
        switch (i6) {
            case 0:
                StringBuilder sb2 = (StringBuilder) charSequence;
                if (sb2.length() > 0) {
                    Log.d((String) obj, sb2.toString());
                    sb2.delete(0, sb2.length());
                }
                break;
            default:
                StringBuilder sb3 = (StringBuilder) charSequence;
                if (sb3.length() > 0) {
                    Log.d((String) obj, sb3.toString());
                    sb3.delete(0, sb3.length());
                }
                break;
        }
    }

    @Override // java.io.Writer, java.lang.Appendable
    public final /* bridge */ /* synthetic */ Appendable append(CharSequence charSequence) {
        switch (this.f25124e) {
            case 2:
                return append(charSequence);
            default:
                return super.append(charSequence);
        }
    }

    @Override // java.io.Writer, java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        switch (this.f25124e) {
            case 0:
                N();
                break;
            case 1:
                N();
                break;
        }
    }

    @Override // java.io.Writer, java.io.Flushable
    public final void flush() {
        switch (this.f25124e) {
            case 0:
                N();
                break;
            case 1:
                N();
                break;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // java.io.Writer
    public final void write(char[] cArr, int i6, int i10) throws IOException {
        int i11 = this.f25124e;
        int i12 = 0;
        CharSequence charSequence = this.f25126i;
        switch (i11) {
            case 0:
                while (i12 < i10) {
                    char c3 = cArr[i6 + i12];
                    if (c3 == '\n') {
                        N();
                    } else {
                        ((StringBuilder) charSequence).append(c3);
                    }
                    i12++;
                }
                break;
            case 1:
                while (i12 < i10) {
                    char c7 = cArr[i6 + i12];
                    if (c7 == '\n') {
                        N();
                    } else {
                        ((StringBuilder) charSequence).append(c7);
                    }
                    i12++;
                }
                break;
            default:
                q qVar = (q) charSequence;
                qVar.getClass();
                qVar.getClass();
                ((Appendable) this.f25125h).append(qVar, i6, i10 + i6);
                break;
        }
    }

    @Override // java.io.Writer, java.lang.Appendable
    public final /* bridge */ /* synthetic */ Appendable append(CharSequence charSequence, int i6, int i10) {
        switch (this.f25124e) {
            case 2:
                return append(charSequence, i6, i10);
            default:
                return super.append(charSequence, i6, i10);
        }
    }

    @Override // java.io.Writer, java.lang.Appendable
    public final Writer append(CharSequence charSequence) throws IOException {
        switch (this.f25124e) {
            case 2:
                ((Appendable) this.f25125h).append(charSequence);
                return this;
            default:
                return super.append(charSequence);
        }
    }

    @Override // java.io.Writer, java.lang.Appendable
    public final Writer append(CharSequence charSequence, int i6, int i10) throws IOException {
        switch (this.f25124e) {
            case 2:
                ((Appendable) this.f25125h).append(charSequence, i6, i10);
                return this;
            default:
                return super.append(charSequence, i6, i10);
        }
    }

    @Override // java.io.Writer
    public final void write(int i6) throws IOException {
        switch (this.f25124e) {
            case 2:
                ((Appendable) this.f25125h).append((char) i6);
                break;
            default:
                super.write(i6);
                break;
        }
    }

    @Override // java.io.Writer
    public final void write(String str, int i6, int i10) throws IOException {
        switch (this.f25124e) {
            case 2:
                Objects.requireNonNull(str);
                ((Appendable) this.f25125h).append(str, i6, i10 + i6);
                break;
            default:
                super.write(str, i6, i10);
                break;
        }
    }
}
