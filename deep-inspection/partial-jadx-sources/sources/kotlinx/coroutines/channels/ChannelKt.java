package kotlinx.coroutines.channels;

import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class ChannelKt {
    public static final <E> Channel<E> Channel(int i6, BufferOverflow bufferOverflow, c cVar) {
        if (i6 == -2) {
            return new ArrayChannel(bufferOverflow == BufferOverflow.SUSPEND ? Channel.Factory.getCHANNEL_DEFAULT_CAPACITY$kotlinx_coroutines_core() : 1, bufferOverflow, cVar);
        }
        if (i6 == -1) {
            if ((bufferOverflow != BufferOverflow.SUSPEND ? 0 : 1) != 0) {
                return new ConflatedChannel(cVar);
            }
            throw new IllegalArgumentException("CONFLATED capacity cannot be used with non-default onBufferOverflow".toString());
        }
        if (i6 == 0) {
            return bufferOverflow == BufferOverflow.SUSPEND ? new RendezvousChannel(cVar) : new ArrayChannel(1, bufferOverflow, cVar);
        }
        if (i6 != Integer.MAX_VALUE) {
            return (i6 == 1 && bufferOverflow == BufferOverflow.DROP_OLDEST) ? new ConflatedChannel(cVar) : new ArrayChannel(i6, bufferOverflow, cVar);
        }
        return new LinkedListChannel(cVar);
    }

    public static /* synthetic */ Channel Channel$default(int i6, BufferOverflow bufferOverflow, c cVar, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            i6 = 0;
        }
        if ((i10 & 2) != 0) {
            bufferOverflow = BufferOverflow.SUSPEND;
        }
        if ((i10 & 4) != 0) {
            cVar = null;
        }
        return Channel(i6, bufferOverflow, cVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: getOrElse-WpGqRn0, reason: not valid java name */
    public static final <T> T m205getOrElseWpGqRn0(Object obj, c cVar) {
        return obj instanceof ChannelResult.Failed ? (T) cVar.invoke(ChannelResult.m213exceptionOrNullimpl(obj)) : obj;
    }

    /* JADX INFO: renamed from: onClosed-WpGqRn0, reason: not valid java name */
    public static final <T> Object m206onClosedWpGqRn0(Object obj, c cVar) {
        if (obj instanceof ChannelResult.Closed) {
            cVar.invoke(ChannelResult.m213exceptionOrNullimpl(obj));
        }
        return obj;
    }

    /* JADX INFO: renamed from: onFailure-WpGqRn0, reason: not valid java name */
    public static final <T> Object m207onFailureWpGqRn0(Object obj, c cVar) {
        if (obj instanceof ChannelResult.Failed) {
            cVar.invoke(ChannelResult.m213exceptionOrNullimpl(obj));
        }
        return obj;
    }

    /* JADX INFO: renamed from: onSuccess-WpGqRn0, reason: not valid java name */
    public static final <T> Object m208onSuccessWpGqRn0(Object obj, c cVar) {
        if (!(obj instanceof ChannelResult.Failed)) {
            cVar.invoke(obj);
        }
        return obj;
    }

    public static /* synthetic */ Channel Channel$default(int i6, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            i6 = 0;
        }
        return Channel(i6);
    }

    public static final /* synthetic */ Channel Channel(int i6) {
        return Channel$default(i6, null, null, 6, null);
    }
}
