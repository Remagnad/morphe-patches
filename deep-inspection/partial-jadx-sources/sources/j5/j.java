package j5;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public abstract class j extends IOException {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final f f14836e;

    public j(String str, f fVar, NumberFormatException numberFormatException) {
        super(str);
        if (numberFormatException != null) {
            initCause(numberFormatException);
        }
        this.f14836e = fVar;
    }

    @Override // java.lang.Throwable
    public String getMessage() {
        String message = super.getMessage();
        if (message == null) {
            message = "N/A";
        }
        f fVar = this.f14836e;
        if (fVar == null) {
            return message;
        }
        StringBuilder sb2 = new StringBuilder(100);
        sb2.append(message);
        if (fVar != null) {
            sb2.append("\n at ");
            sb2.append(fVar.toString());
        }
        return sb2.toString();
    }

    @Override // java.lang.Throwable
    public final String toString() {
        return getClass().getName() + ": " + getMessage();
    }
}
