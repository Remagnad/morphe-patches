package m3;

import android.util.Log;
import gi.k;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.channels.FileChannel;
import java.util.HashMap;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final HashMap f17409e = new HashMap();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f17410a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final File f17411b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Lock f17412c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public FileChannel f17413d;

    public a(String str, File file, boolean z2) {
        Lock lock;
        this.f17410a = z2;
        File file2 = new File(file, str.concat(".lck"));
        this.f17411b = file2;
        String absolutePath = file2.getAbsolutePath();
        k.l(absolutePath, "lockFile.absolutePath");
        HashMap map = f17409e;
        synchronized (map) {
            Object reentrantLock = map.get(absolutePath);
            if (reentrantLock == null) {
                reentrantLock = new ReentrantLock();
                map.put(absolutePath, reentrantLock);
            }
            lock = (Lock) reentrantLock;
        }
        this.f17412c = lock;
    }

    public final void a(boolean z2) {
        this.f17412c.lock();
        if (z2) {
            File file = this.f17411b;
            try {
                File parentFile = file.getParentFile();
                if (parentFile != null) {
                    parentFile.mkdirs();
                }
                FileChannel channel = new FileOutputStream(file).getChannel();
                channel.lock();
                this.f17413d = channel;
            } catch (IOException e3) {
                this.f17413d = null;
                Log.w("SupportSQLiteLock", "Unable to grab file lock.", e3);
            }
        }
    }

    public final void b() {
        try {
            FileChannel fileChannel = this.f17413d;
            if (fileChannel != null) {
                fileChannel.close();
            }
        } catch (IOException unused) {
        }
        this.f17412c.unlock();
    }
}
