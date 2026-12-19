package kotlinx.coroutines.channels;

/* JADX INFO: loaded from: classes2.dex */
public final class BroadcastChannelKt {
    public static final <E> BroadcastChannel<E> BroadcastChannel(int i6) {
        if (i6 == -2) {
            return new ArrayBroadcastChannel(Channel.Factory.getCHANNEL_DEFAULT_CAPACITY$kotlinx_coroutines_core());
        }
        if (i6 == -1) {
            return new ConflatedBroadcastChannel();
        }
        if (i6 == 0) {
            throw new IllegalArgumentException("Unsupported 0 capacity for BroadcastChannel");
        }
        if (i6 != Integer.MAX_VALUE) {
            return new ArrayBroadcastChannel(i6);
        }
        throw new IllegalArgumentException("Unsupported UNLIMITED capacity for BroadcastChannel");
    }
}
