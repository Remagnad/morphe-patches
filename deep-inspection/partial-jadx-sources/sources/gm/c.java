package gm;

import java.util.logging.Level;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes2.dex */
public class c {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Logger f12562c = Logger.getLogger(c.class.getName());

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final c f12563d = new c(null, new r6.c(13));

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final r6.c f12564a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f12565b;

    public c(c cVar, r6.c cVar2) {
        this.f12564a = cVar2;
        int i6 = cVar == null ? 0 : cVar.f12565b + 1;
        this.f12565b = i6;
        if (i6 == 1000) {
            f12562c.log(Level.SEVERE, "Context ancestry chain length is abnormally long. This suggests an error in application code. Length exceeded: 1000", (Throwable) new Exception());
        }
    }
}
