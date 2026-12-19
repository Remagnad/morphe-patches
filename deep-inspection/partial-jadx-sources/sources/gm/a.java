package gm;

import java.util.concurrent.atomic.AtomicReference;
import java.util.logging.Level;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final b f12561a;

    static {
        b hVar;
        AtomicReference atomicReference = new AtomicReference();
        try {
            hVar = (b) Class.forName("io.grpc.override.ContextStorageOverride").asSubclass(b.class).getConstructor(new Class[0]).newInstance(new Object[0]);
        } catch (ClassNotFoundException e3) {
            atomicReference.set(e3);
            hVar = new h();
        } catch (Exception e10) {
            throw new RuntimeException("Storage override failed to initialize", e10);
        }
        f12561a = hVar;
        Throwable th2 = (Throwable) atomicReference.get();
        if (th2 != null) {
            c.f12562c.log(Level.FINE, "Storage override doesn't exist. Using default", th2);
        }
    }
}
