package p5;

import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public abstract class i {
    static {
        Pattern.compile("[-_./;:]");
    }

    public static final void a() {
        throw new RuntimeException("Internal error: this code path should never get executed");
    }
}
