package ic;

import android.content.ClipData;
import android.content.ClipDescription;
import android.content.ComponentName;
import android.content.Intent;
import android.graphics.PointF;
import android.os.PersistableBundle;
import android.os.Process;
import android.os.UserHandle;
import android.view.DragEvent;
import android.view.View;
import android.widget.Toast;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.drag.ClipDataHelper;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.DragType;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import com.sec.android.app.launcher.R;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class x implements a, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final RunningTaskViewModel f14297e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ClipDataHelper f14298h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CommonSettingsDataSource f14299i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneySpacePackageSource f14300j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f14301k;

    public x(RunningTaskViewModel runningTaskViewModel, ClipDataHelper clipDataHelper, CommonSettingsDataSource commonSettingsDataSource, HoneySpacePackageSource honeySpacePackageSource) {
        gi.k.m(runningTaskViewModel, "runningTaskViewModel");
        gi.k.m(commonSettingsDataSource, "commonSettingsDataSource");
        gi.k.m(honeySpacePackageSource, "honeySpacePackageSource");
        this.f14297e = runningTaskViewModel;
        this.f14298h = clipDataHelper;
        this.f14299i = commonSettingsDataSource;
        this.f14300j = honeySpacePackageSource;
        this.f14301k = "RunningDragOperator";
    }

    @Override // ic.a
    public final boolean a(DragEvent dragEvent) {
        gi.k.m(dragEvent, "event");
        return false;
    }

    @Override // ic.a
    public final boolean b(View view, int i6, PointF pointF) {
        boolean z2;
        gi.k.m(view, "view");
        if (this.f14299i.getWorkspaceLock().getValue().booleanValue()) {
            String string = view.getContext().getResources().getString(R.string.home_screen_layout_is_locked);
            gi.k.l(string, "view.context.resources.g…_screen_layout_is_locked)");
            Toast.makeText(view.getContext(), string, 0).show();
            return false;
        }
        Object tag = view.getTag();
        gi.k.k(tag, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.runningtasks.domain.model.RunningTaskItem");
        IconItem iconItem = ((yc.g) tag).f26073n;
        IconItem iconItemCopyDeep = iconItem != null ? iconItem.copyDeep() : null;
        Object tag2 = view.getTag();
        gi.k.k(tag2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.runningtasks.domain.model.RunningTaskItem");
        yc.g gVar = (yc.g) tag2;
        if (iconItemCopyDeep != null) {
            ClipDescription clipDescription = new ClipDescription(ClipDataHelper.ADD_ICON_LABEL, new String[]{"text/vnd.android.intent"});
            PersistableBundle persistableBundle = new PersistableBundle();
            ComponentName componentName = gVar.f26068i;
            if (componentName != null) {
                UserHandle userHandleMyUserHandle = Process.myUserHandle();
                gi.k.l(userHandleMyUserHandle, "myUserHandle()");
                ComponentKey componentKey = new ComponentKey(componentName, userHandleMyUserHandle);
                List<ComponentKey> activeItems = this.f14300j.getActiveItems();
                if (!(activeItems instanceof Collection) || !activeItems.isEmpty()) {
                    Iterator<T> it = activeItems.iterator();
                    while (true) {
                        if (it.hasNext()) {
                            if (gi.k.d((ComponentKey) it.next(), componentKey)) {
                                z2 = true;
                            }
                        }
                    }
                }
                z2 = false;
            } else {
                z2 = true;
            }
            persistableBundle.putBoolean(ClipDataHelper.CHECK_MAIN_ACTIVITY, z2);
            clipDescription.setExtras(persistableBundle);
            Intent intent = new Intent();
            intent.putExtra("android.intent.extra.USER", Process.myUserHandle());
            ClipData clipData = new ClipData(clipDescription, new ClipData.Item(intent));
            View.DragShadowBuilder kVar = new la.k(view, this, 2);
            if (pointF != null) {
                kVar.semSetLastTouchPoint(pointF.x, pointF.y);
            }
            DragInfo dragInfo = new DragInfo(uh.a.O(new DragItem(view, iconItemCopyDeep, null, null, 0, 28, null)), new DragType(HomeScreen.Normal.INSTANCE, HoneyType.RUNNINGTASKS, null, 0, null, 28, null), null, null, 12, null);
            ClipDataHelper clipDataHelper = this.f14298h;
            clipDataHelper.setClipDataView(view);
            clipDataHelper.setDragInfo(dragInfo);
            if (view.startDragAndDrop(clipData, kVar, dragInfo, 768)) {
                return true;
            }
        }
        return false;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f14301k;
    }
}
