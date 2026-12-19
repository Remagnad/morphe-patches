package kotlinx.coroutines.internal;

import gi.k;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public class LockFreeLinkedListHead extends LockFreeLinkedListNode {
    public final <T extends LockFreeLinkedListNode> void forEach(c cVar) {
        if (k.d((LockFreeLinkedListNode) getNext(), this)) {
            return;
        }
        k.Y();
        throw null;
    }

    public final boolean isEmpty() {
        return getNext() == this;
    }

    @Override // kotlinx.coroutines.internal.LockFreeLinkedListNode
    public boolean isRemoved() {
        return false;
    }

    @Override // kotlinx.coroutines.internal.LockFreeLinkedListNode
    public LockFreeLinkedListNode nextIfRemoved() {
        return null;
    }

    @Override // kotlinx.coroutines.internal.LockFreeLinkedListNode
    /* JADX INFO: renamed from: remove, reason: collision with other method in class */
    public /* bridge */ /* synthetic */ boolean mo248remove() {
        return ((Boolean) remove()).booleanValue();
    }

    public final void validate$kotlinx_coroutines_core() {
        LockFreeLinkedListNode lockFreeLinkedListNode = (LockFreeLinkedListNode) getNext();
        LockFreeLinkedListNode lockFreeLinkedListNode2 = this;
        while (!k.d(lockFreeLinkedListNode, this)) {
            LockFreeLinkedListNode nextNode = lockFreeLinkedListNode.getNextNode();
            lockFreeLinkedListNode.validateNode$kotlinx_coroutines_core(lockFreeLinkedListNode2, nextNode);
            lockFreeLinkedListNode2 = lockFreeLinkedListNode;
            lockFreeLinkedListNode = nextNode;
        }
        validateNode$kotlinx_coroutines_core(lockFreeLinkedListNode2, (LockFreeLinkedListNode) getNext());
    }

    public final Void remove() {
        throw new IllegalStateException("head cannot be removed".toString());
    }
}
