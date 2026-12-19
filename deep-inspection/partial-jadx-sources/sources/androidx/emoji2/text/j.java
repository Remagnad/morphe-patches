package androidx.emoji2.text;

import android.os.Handler;
import android.os.Looper;
import java.util.ArrayList;
import java.util.concurrent.locks.ReentrantReadWriteLock;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Object f1968i = new Object();

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static volatile j f1969j;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ReentrantReadWriteLock f1970a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final androidx.collection.c f1971b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public volatile int f1972c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Handler f1973d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final e f1974e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final i f1975f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f1976g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final c f1977h;

    public j(k kVar) {
        ReentrantReadWriteLock reentrantReadWriteLock = new ReentrantReadWriteLock();
        this.f1970a = reentrantReadWriteLock;
        this.f1972c = 3;
        this.f1975f = kVar.f1965a;
        int i6 = kVar.f1966b;
        this.f1976g = i6;
        this.f1977h = kVar.f1967c;
        this.f1973d = new Handler(Looper.getMainLooper());
        this.f1971b = new androidx.collection.c();
        e eVar = new e(this);
        this.f1974e = eVar;
        reentrantReadWriteLock.writeLock().lock();
        if (i6 == 0) {
            try {
                this.f1972c = 0;
            } catch (Throwable th2) {
                this.f1970a.writeLock().unlock();
                throw th2;
            }
        }
        reentrantReadWriteLock.writeLock().unlock();
        if (b() == 0) {
            try {
                ((j) eVar.f14778h).f1975f.b(new d(eVar));
            } catch (Throwable th3) {
                ((j) eVar.f14778h).d(th3);
            }
        }
    }

    public static j a() {
        j jVar;
        synchronized (f1968i) {
            jVar = f1969j;
            if (!(jVar != null)) {
                throw new IllegalStateException("EmojiCompat is not initialized.\n\nYou must initialize EmojiCompat prior to referencing the EmojiCompat instance.\n\nThe most likely cause of this error is disabling the EmojiCompatInitializer\neither explicitly in AndroidManifest.xml, or by including\nandroidx.emoji2:emoji2-bundled.\n\nAutomatic initialization is typically performed by EmojiCompatInitializer. If\nyou are not expecting to initialize EmojiCompat manually in your application,\nplease check to ensure it has not been removed from your APK's manifest. You can\ndo this in Android Studio using Build > Analyze APK.\n\nIn the APK Analyzer, ensure that the startup entry for\nEmojiCompatInitializer and InitializationProvider is present in\n AndroidManifest.xml. If it is missing or contains tools:node=\"remove\", and you\nintend to use automatic configuration, verify:\n\n  1. Your application does not include emoji2-bundled\n  2. All modules do not contain an exclusion manifest rule for\n     EmojiCompatInitializer or InitializationProvider. For more information\n     about manifest exclusions see the documentation for the androidx startup\n     library.\n\nIf you intend to use emoji2-bundled, please call EmojiCompat.init. You can\nlearn more in the documentation for BundledEmojiCompatConfig.\n\nIf you intended to perform manual configuration, it is recommended that you call\nEmojiCompat.init immediately on application startup.\n\nIf you still cannot resolve this issue, please open a bug with your specific\nconfiguration to help improve error message.");
            }
        }
        return jVar;
    }

    public final int b() {
        this.f1970a.readLock().lock();
        try {
            return this.f1972c;
        } finally {
            this.f1970a.readLock().unlock();
        }
    }

    public final void c() {
        if (!(this.f1976g == 1)) {
            throw new IllegalStateException("Set metadataLoadStrategy to LOAD_STRATEGY_MANUAL to execute manual loading");
        }
        if (b() == 1) {
            return;
        }
        this.f1970a.writeLock().lock();
        try {
            if (this.f1972c == 0) {
                this.f1970a.writeLock().unlock();
                return;
            }
            this.f1972c = 0;
            this.f1970a.writeLock().unlock();
            e eVar = this.f1974e;
            eVar.getClass();
            try {
                ((j) eVar.f14778h).f1975f.b(new d(eVar));
            } catch (Throwable th2) {
                ((j) eVar.f14778h).d(th2);
            }
        } catch (Throwable th3) {
            this.f1970a.writeLock().unlock();
            throw th3;
        }
    }

    public final void d(Throwable th2) {
        ArrayList arrayList = new ArrayList();
        this.f1970a.writeLock().lock();
        try {
            this.f1972c = 2;
            arrayList.addAll(this.f1971b);
            this.f1971b.clear();
            this.f1970a.writeLock().unlock();
            this.f1973d.post(new a.b(arrayList, this.f1972c, th2));
        } catch (Throwable th3) {
            this.f1970a.writeLock().unlock();
            throw th3;
        }
    }

    public final void e() {
        ArrayList arrayList = new ArrayList();
        this.f1970a.writeLock().lock();
        try {
            this.f1972c = 1;
            arrayList.addAll(this.f1971b);
            this.f1971b.clear();
            this.f1970a.writeLock().unlock();
            this.f1973d.post(new a.b(arrayList, this.f1972c));
        } catch (Throwable th2) {
            this.f1970a.writeLock().unlock();
            throw th2;
        }
    }

    public final CharSequence f(int i6, int i10, CharSequence charSequence) {
        if (!(b() == 1)) {
            throw new IllegalStateException("Not initialized yet");
        }
        if (i6 < 0) {
            throw new IllegalArgumentException("start cannot be negative");
        }
        if (i10 < 0) {
            throw new IllegalArgumentException("end cannot be negative");
        }
        k9.a.i(i6 <= i10, "start should be <= than end");
        if (charSequence == null) {
            return null;
        }
        k9.a.i(i6 <= charSequence.length(), "start should be < than charSequence length");
        k9.a.i(i10 <= charSequence.length(), "end should be < than charSequence length");
        return (charSequence.length() == 0 || i6 == i10) ? charSequence : this.f1974e.E(charSequence, i6, i10, false);
    }

    public final void g(h hVar) {
        if (hVar == null) {
            throw new NullPointerException("initCallback cannot be null");
        }
        this.f1970a.writeLock().lock();
        try {
            if (this.f1972c == 1 || this.f1972c == 2) {
                this.f1973d.post(new a.b(hVar, this.f1972c));
            } else {
                this.f1971b.add(hVar);
            }
        } finally {
            this.f1970a.writeLock().unlock();
        }
    }
}
