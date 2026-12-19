package androidx.lifecycle;

import com.samsung.android.gtscell.GtsCellProvider;
import gi.k;
import java.time.Duration;

/* JADX INFO: loaded from: classes.dex */
public final class Api26Impl {
    public static final Api26Impl INSTANCE = new Api26Impl();

    private Api26Impl() {
    }

    public final long toMillis(Duration duration) {
        k.m(duration, GtsCellProvider.EXTRA_TIMEOUT);
        return duration.toMillis();
    }
}
