package zm;

import gi.k;
import java.util.Random;
import java.util.concurrent.ThreadLocalRandom;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends ym.a {
    @Override // ym.a
    public final Random b() {
        ThreadLocalRandom threadLocalRandomCurrent = ThreadLocalRandom.current();
        k.l(threadLocalRandomCurrent, "current()");
        return threadLocalRandomCurrent;
    }
}
