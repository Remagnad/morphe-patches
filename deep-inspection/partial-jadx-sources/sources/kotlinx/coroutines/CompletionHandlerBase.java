package kotlinx.coroutines;

import kotlinx.coroutines.internal.LockFreeLinkedListNode;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public abstract class CompletionHandlerBase extends LockFreeLinkedListNode implements c {
    public abstract /* synthetic */ Object invoke(Object obj);

    public abstract void invoke(Throwable th2);
}
