package x7;

import java.io.PrintStream;
import java.io.PrintWriter;

/* JADX INFO: loaded from: classes.dex */
public final class b extends RuntimeException {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final StringBuffer f25229e;

    public b() {
        super("immutable instance", null);
        this.f25229e = new StringBuffer(200);
    }

    @Override // java.lang.Throwable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final void printStackTrace(PrintStream printStream) {
        super.printStackTrace(printStream);
        printStream.println(this.f25229e);
    }

    @Override // java.lang.Throwable
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public final void printStackTrace(PrintWriter printWriter) {
        super.printStackTrace(printWriter);
        printWriter.println(this.f25229e);
    }
}
