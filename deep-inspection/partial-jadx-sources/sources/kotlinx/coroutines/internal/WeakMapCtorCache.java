package kotlinx.coroutines.internal;

import java.util.WeakHashMap;
import java.util.concurrent.locks.ReentrantReadWriteLock;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
final class WeakMapCtorCache extends CtorCache {
    public static final WeakMapCtorCache INSTANCE = new WeakMapCtorCache();
    private static final ReentrantReadWriteLock cacheLock = new ReentrantReadWriteLock();
    private static final WeakHashMap<Class<? extends Throwable>, c> exceptionCtors = new WeakHashMap<>();

    private WeakMapCtorCache() {
    }

    @Override // kotlinx.coroutines.internal.CtorCache
    public c get(Class<? extends Throwable> cls) {
        ReentrantReadWriteLock reentrantReadWriteLock = cacheLock;
        ReentrantReadWriteLock.ReadLock lock = reentrantReadWriteLock.readLock();
        lock.lock();
        try {
            c cVar = exceptionCtors.get(cls);
            lock.unlock();
            if (cVar != null) {
                return cVar;
            }
            ReentrantReadWriteLock.ReadLock lock2 = reentrantReadWriteLock.readLock();
            int i6 = 0;
            int readHoldCount = reentrantReadWriteLock.getWriteHoldCount() == 0 ? reentrantReadWriteLock.getReadHoldCount() : 0;
            for (int i10 = 0; i10 < readHoldCount; i10++) {
                lock2.unlock();
            }
            ReentrantReadWriteLock.WriteLock writeLock = reentrantReadWriteLock.writeLock();
            writeLock.lock();
            try {
                WeakHashMap<Class<? extends Throwable>, c> weakHashMap = exceptionCtors;
                c cVar2 = weakHashMap.get(cls);
                if (cVar2 != null) {
                    while (i6 < readHoldCount) {
                        lock2.lock();
                        i6++;
                    }
                    writeLock.unlock();
                    return cVar2;
                }
                c cVarCreateConstructor = ExceptionsConstructorKt.createConstructor(cls);
                weakHashMap.put(cls, cVarCreateConstructor);
                while (i6 < readHoldCount) {
                    lock2.lock();
                    i6++;
                }
                writeLock.unlock();
                return cVarCreateConstructor;
            } catch (Throwable th2) {
                while (i6 < readHoldCount) {
                    lock2.lock();
                    i6++;
                }
                writeLock.unlock();
                throw th2;
            }
        } catch (Throwable th3) {
            lock.unlock();
            throw th3;
        }
    }
}
