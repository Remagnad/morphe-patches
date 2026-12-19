package com.honeyspace.ui.common.quickoption;

import android.content.Context;
import android.content.pm.ShortcutInfo;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DropTarget;
import kotlin.jvm.internal.k;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class DeepShortcutImpl$startDrag$dragInfo$1 extends k implements e {
    final /* synthetic */ ShortcutInfo $shortcutInfo;
    final /* synthetic */ DeepShortcutImpl this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DeepShortcutImpl$startDrag$dragInfo$1(DeepShortcutImpl deepShortcutImpl, ShortcutInfo shortcutInfo) {
        super(2);
        this.this$0 = deepShortcutImpl;
        this.$shortcutInfo = shortcutInfo;
    }

    @Override // um.e
    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
        invoke((DropTarget) obj, (DragInfo) obj2);
        return n.f17980a;
    }

    public final void invoke(DropTarget dropTarget, DragInfo dragInfo) {
        gi.k.m(dropTarget, "dropTarget");
        gi.k.m(dragInfo, "<anonymous parameter 1>");
        if ((dropTarget instanceof DropTarget.Workspace) || (dropTarget instanceof DropTarget.Hotseat) || (dropTarget instanceof DropTarget.HomeFolder)) {
            SALogging sALogging = this.this$0.saLogging;
            Context context = this.this$0.getContext();
            String str = gi.k.d(dropTarget, DropTarget.HomeFolder.INSTANCE) ? SALogging.Constants.Screen.HOME_FOLDER_PAGE : SALogging.Constants.Screen.HOME_PAGE;
            String id2 = this.$shortcutInfo.isDeclaredInManifest() ? this.$shortcutInfo.getId() : "App Option";
            gi.k.l(id2, "if (shortcutInfo.isDecla…                        }");
            SALogging.insertEventLog$default(sALogging, context, str, SALogging.Constants.Event.ADD_PINNED_SHORTCUT, 0L, id2, null, 40, null);
        }
    }
}
