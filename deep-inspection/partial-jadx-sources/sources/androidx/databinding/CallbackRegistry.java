package androidx.databinding;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class CallbackRegistry<C, T, A> implements Cloneable {
    private static final String TAG = "CallbackRegistry";
    private List<C> mCallbacks = new ArrayList();
    private long mFirst64Removed = 0;
    private int mNotificationLevel;
    private final NotifierCallback<C, T, A> mNotifier;
    private long[] mRemainderRemoved;

    public static abstract class NotifierCallback<C, T, A> {
        public abstract void onNotifyCallback(C c3, T t10, int i6, A a3);
    }

    public CallbackRegistry(NotifierCallback<C, T, A> notifierCallback) {
        this.mNotifier = notifierCallback;
    }

    private boolean isRemoved(int i6) {
        int i10;
        if (i6 < 64) {
            return (this.mFirst64Removed & (1 << i6)) != 0;
        }
        long[] jArr = this.mRemainderRemoved;
        if (jArr != null && (i10 = (i6 / 64) - 1) < jArr.length) {
            return ((1 << (i6 % 64)) & jArr[i10]) != 0;
        }
        return false;
    }

    private void notifyFirst64(T t10, int i6, A a3) {
        notifyCallbacks(t10, i6, a3, 0, Math.min(64, this.mCallbacks.size()), this.mFirst64Removed);
    }

    private void notifyRecurse(T t10, int i6, A a3) {
        int size = this.mCallbacks.size();
        long[] jArr = this.mRemainderRemoved;
        int length = jArr == null ? -1 : jArr.length - 1;
        notifyRemainder(t10, i6, a3, length);
        notifyCallbacks(t10, i6, a3, (length + 2) * 64, size, 0L);
    }

    private void notifyRemainder(T t10, int i6, A a3, int i10) {
        if (i10 < 0) {
            notifyFirst64(t10, i6, a3);
            return;
        }
        long j10 = this.mRemainderRemoved[i10];
        int i11 = (i10 + 1) * 64;
        int iMin = Math.min(this.mCallbacks.size(), i11 + 64);
        notifyRemainder(t10, i6, a3, i10 - 1);
        notifyCallbacks(t10, i6, a3, i11, iMin, j10);
    }

    private void removeRemovedCallbacks(int i6, long j10) {
        long j11 = Long.MIN_VALUE;
        for (int i10 = (i6 + 64) - 1; i10 >= i6; i10--) {
            if ((j10 & j11) != 0) {
                this.mCallbacks.remove(i10);
            }
            j11 >>>= 1;
        }
    }

    private void setRemovalBit(int i6) {
        if (i6 < 64) {
            this.mFirst64Removed = (1 << i6) | this.mFirst64Removed;
            return;
        }
        int i10 = (i6 / 64) - 1;
        long[] jArr = this.mRemainderRemoved;
        if (jArr == null) {
            this.mRemainderRemoved = new long[this.mCallbacks.size() / 64];
        } else if (jArr.length <= i10) {
            long[] jArr2 = new long[this.mCallbacks.size() / 64];
            long[] jArr3 = this.mRemainderRemoved;
            System.arraycopy(jArr3, 0, jArr2, 0, jArr3.length);
            this.mRemainderRemoved = jArr2;
        }
        long[] jArr4 = this.mRemainderRemoved;
        jArr4[i10] = (1 << (i6 % 64)) | jArr4[i10];
    }

    public synchronized void add(C c3) {
        try {
            if (c3 == null) {
                throw new IllegalArgumentException("callback cannot be null");
            }
            int iLastIndexOf = this.mCallbacks.lastIndexOf(c3);
            if (iLastIndexOf < 0 || isRemoved(iLastIndexOf)) {
                this.mCallbacks.add(c3);
            }
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public synchronized void clear() {
        if (this.mNotificationLevel == 0) {
            this.mCallbacks.clear();
        } else if (!this.mCallbacks.isEmpty()) {
            for (int size = this.mCallbacks.size() - 1; size >= 0; size--) {
                setRemovalBit(size);
            }
        }
    }

    public synchronized ArrayList<C> copyCallbacks() {
        ArrayList<C> arrayList;
        arrayList = new ArrayList<>(this.mCallbacks.size());
        int size = this.mCallbacks.size();
        for (int i6 = 0; i6 < size; i6++) {
            if (!isRemoved(i6)) {
                arrayList.add(this.mCallbacks.get(i6));
            }
        }
        return arrayList;
    }

    public synchronized boolean isEmpty() {
        if (this.mCallbacks.isEmpty()) {
            return true;
        }
        if (this.mNotificationLevel == 0) {
            return false;
        }
        int size = this.mCallbacks.size();
        for (int i6 = 0; i6 < size; i6++) {
            if (!isRemoved(i6)) {
                return false;
            }
        }
        return true;
    }

    public synchronized void notifyCallbacks(T t10, int i6, A a3) {
        this.mNotificationLevel++;
        notifyRecurse(t10, i6, a3);
        int i10 = this.mNotificationLevel - 1;
        this.mNotificationLevel = i10;
        if (i10 == 0) {
            long[] jArr = this.mRemainderRemoved;
            if (jArr != null) {
                for (int length = jArr.length - 1; length >= 0; length--) {
                    long j10 = this.mRemainderRemoved[length];
                    if (j10 != 0) {
                        removeRemovedCallbacks((length + 1) * 64, j10);
                        this.mRemainderRemoved[length] = 0;
                    }
                }
            }
            long j11 = this.mFirst64Removed;
            if (j11 != 0) {
                removeRemovedCallbacks(0, j11);
                this.mFirst64Removed = 0L;
            }
        }
    }

    public synchronized void remove(C c3) {
        if (this.mNotificationLevel == 0) {
            this.mCallbacks.remove(c3);
        } else {
            int iLastIndexOf = this.mCallbacks.lastIndexOf(c3);
            if (iLastIndexOf >= 0) {
                setRemovalBit(iLastIndexOf);
            }
        }
    }

    /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
    public synchronized CallbackRegistry<C, T, A> m3clone() {
        CallbackRegistry<C, T, A> callbackRegistry;
        CloneNotSupportedException e3;
        try {
            callbackRegistry = (CallbackRegistry) super.clone();
            try {
                callbackRegistry.mFirst64Removed = 0L;
                callbackRegistry.mRemainderRemoved = null;
                callbackRegistry.mNotificationLevel = 0;
                callbackRegistry.mCallbacks = new ArrayList();
                int size = this.mCallbacks.size();
                for (int i6 = 0; i6 < size; i6++) {
                    if (!isRemoved(i6)) {
                        callbackRegistry.mCallbacks.add(this.mCallbacks.get(i6));
                    }
                }
            } catch (CloneNotSupportedException e10) {
                e3 = e10;
                e3.printStackTrace();
            }
        } catch (CloneNotSupportedException e11) {
            callbackRegistry = null;
            e3 = e11;
        }
        return callbackRegistry;
    }

    public synchronized void copyCallbacks(List<C> list) {
        list.clear();
        int size = this.mCallbacks.size();
        for (int i6 = 0; i6 < size; i6++) {
            if (!isRemoved(i6)) {
                list.add(this.mCallbacks.get(i6));
            }
        }
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    private void notifyCallbacks(T t10, int i6, A a3, int i10, int i11, long j10) {
        long j11 = 1;
        while (i10 < i11) {
            if ((j10 & j11) == 0) {
                this.mNotifier.onNotifyCallback(this.mCallbacks.get(i10), t10, i6, a3);
            }
            j11 <<= 1;
            i10++;
        }
    }
}
