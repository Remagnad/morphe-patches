package ic;

import android.app.PendingIntent;
import android.content.ClipData;
import android.content.ClipDescription;
import android.content.Context;
import android.content.Intent;
import android.graphics.PointF;
import android.os.Process;
import android.view.DragEvent;
import android.view.View;
import com.android.systemui.shared.launcher.ClipDescriptionCompat;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LoggingConstants;
import com.honeyspace.common.utils.IntentExtensionKt;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.ui.common.tips.TaskbarTips;

/* JADX INFO: loaded from: classes2.dex */
public final class u implements a, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TaskbarTips f14286e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f14287h = "HotseatOnTaskbarDragOperator";

    public u(TaskbarTips taskbarTips) {
        this.f14286e = taskbarTips;
    }

    public static IconItem c(View view) {
        IconItem iconItemB;
        Object tag = view.getTag();
        fc.i iVar = tag instanceof fc.i ? (fc.i) tag : null;
        if (iVar != null && (iconItemB = iVar.b()) != null) {
            return iconItemB;
        }
        Object tag2 = view.getTag();
        yc.g gVar = tag2 instanceof yc.g ? (yc.g) tag2 : null;
        if (gVar != null) {
            return gVar.f26073n;
        }
        return null;
    }

    @Override // ic.a
    public final boolean a(DragEvent dragEvent) {
        gi.k.m(dragEvent, "event");
        return true;
    }

    @Override // ic.a
    public final boolean b(View view, int i6, PointF pointF) {
        PendingIntent activity;
        String packageName;
        gi.k.m(view, "view");
        IconItem iconItemC = c(view);
        if (!(iconItemC instanceof AppItem) && !(iconItemC instanceof ShortcutItem)) {
            return false;
        }
        Intent intent = new Intent();
        IconItem iconItemC2 = c(view);
        if (iconItemC2 instanceof AppItem) {
            Context context = view.getContext();
            Intent intent2 = new Intent();
            intent2.setComponent(((AppItem) iconItemC2).getComponent().getComponentName());
            activity = PendingIntent.getActivity(context, 0, intent2, 67108864);
            gi.k.l(activity, "{\n                Pendin…          )\n            }");
        } else if (iconItemC2 instanceof ShortcutItem) {
            activity = PendingIntent.getActivity(view.getContext(), 0, ((ShortcutItem) iconItemC2).getIntent(), 67108864);
            gi.k.l(activity, "{\n                Pendin…_IMMUTABLE)\n            }");
        } else {
            activity = PendingIntent.getActivity(view.getContext(), 0, new Intent(), 67108864);
            gi.k.l(activity, "{\n                Pendin…_IMMUTABLE)\n            }");
        }
        intent.putExtra("android.intent.extra.PENDING_INTENT", activity);
        intent.putExtra("android.intent.extra.USER", Process.myUserHandle());
        IconItem iconItemC3 = c(view);
        if (iconItemC3 instanceof AppItem) {
            packageName = ((AppItem) iconItemC3).getComponent().getComponentName().getPackageName();
            gi.k.l(packageName, "{\n                item.c…packageName\n            }");
        } else if (!(iconItemC3 instanceof ShortcutItem) || (packageName = ((ShortcutItem) iconItemC3).getIntent().getPackage()) == null) {
            packageName = "";
        }
        intent.putExtra("android.intent.extra.PACKAGE_NAME", packageName);
        IconItem iconItemC4 = c(view);
        intent.putExtra("android.intent.extra.shortcut.ID", iconItemC4 instanceof ShortcutItem ? ((ShortcutItem) iconItemC4).getShortcutId() : "");
        IntentExtensionKt.putExtraForDnDSaLogging(intent, LoggingConstants.DND_REQUEST_FROM_TASK_BAR);
        boolean zStartDragAndDrop = view.startDragAndDrop(new ClipData(new ClipDescription(iconItemC.getLabel().toString(), iconItemC instanceof AppItem ? new String[]{ClipDescriptionCompat.MIMETYPE_APPLICATION_ACTIVITY} : new String[]{ClipDescriptionCompat.MIMETYPE_APPLICATION_SHORTCUT}), new ClipData.Item(intent)), new ob.a(view, 1), null, 2816);
        this.f14286e.hide();
        if (zStartDragAndDrop) {
            view.setAlpha(0.0f);
        }
        return zStartDragAndDrop;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f14287h;
    }
}
