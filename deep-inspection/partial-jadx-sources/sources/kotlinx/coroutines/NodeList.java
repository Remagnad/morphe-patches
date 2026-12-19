package kotlinx.coroutines;

import android.support.v4.media.e;
import gi.k;
import kotlinx.coroutines.internal.LockFreeLinkedListHead;
import kotlinx.coroutines.internal.LockFreeLinkedListNode;

/* JADX INFO: loaded from: classes2.dex */
public final class NodeList extends LockFreeLinkedListHead implements Incomplete {
    @Override // kotlinx.coroutines.Incomplete
    public NodeList getList() {
        return this;
    }

    public final String getString(String str) {
        StringBuilder sbT = e.t("List{", str, "}[");
        boolean z2 = true;
        for (LockFreeLinkedListNode nextNode = (LockFreeLinkedListNode) getNext(); !k.d(nextNode, this); nextNode = nextNode.getNextNode()) {
            if (nextNode instanceof JobNode) {
                JobNode jobNode = (JobNode) nextNode;
                if (z2) {
                    z2 = false;
                } else {
                    sbT.append(", ");
                }
                sbT.append(jobNode);
            }
        }
        sbT.append("]");
        String string = sbT.toString();
        k.l(string, "StringBuilder().apply(builderAction).toString()");
        return string;
    }

    @Override // kotlinx.coroutines.Incomplete
    public boolean isActive() {
        return true;
    }

    @Override // kotlinx.coroutines.internal.LockFreeLinkedListNode
    public String toString() {
        return super.toString();
    }
}
