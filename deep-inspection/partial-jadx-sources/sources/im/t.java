package im;

import java.util.logging.Level;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes2.dex */
public abstract class t {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Logger f14641a = Logger.getLogger(t.class.getName());

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final n f14642b;

    static {
        n nVar;
        ClassLoader classLoader = n.class.getClassLoader();
        try {
            nVar = (n) gi.k.t(Class.forName("io.opencensus.impl.trace.TraceComponentImpl", true, classLoader));
        } catch (ClassNotFoundException e3) {
            Level level = Level.FINE;
            Logger logger = f14641a;
            logger.log(level, "Couldn't load full implementation for TraceComponent, now trying to load lite implementation.", (Throwable) e3);
            try {
                nVar = (n) gi.k.t(Class.forName("io.opencensus.impllite.trace.TraceComponentImplLite", true, classLoader));
            } catch (ClassNotFoundException e10) {
                logger.log(Level.FINE, "Couldn't load lite implementation for TraceComponent, now using default implementation for TraceComponent.", (Throwable) e10);
                nVar = new n();
            }
        }
        f14642b = nVar;
    }
}
