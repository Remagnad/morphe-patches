package com.honeyspace.gesture.datasource;

import android.app.ActivityManager;
import androidx.appcompat.widget.b3;
import cn.n;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import nm.m;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public final class TopTaskSourceKt {
    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public static final List<ActivityManager.RunningTaskInfo> moveToFirst(List<? extends ActivityManager.RunningTaskInfo> list, ActivityManager.RunningTaskInfo runningTaskInfo) {
        return k.d(m.I0(list), runningTaskInfo) ? list : moveToFirst(list, (List<? extends ActivityManager.RunningTaskInfo>) uh.a.O(runningTaskInfo));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean moveToFirst$lambda$2$lambda$1(c cVar, Object obj) {
        k.m(cVar, "$tmp0");
        return ((Boolean) cVar.invoke(obj)).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List<ActivityManager.RunningTaskInfo> replace(List<? extends ActivityManager.RunningTaskInfo> list, ActivityManager.RunningTaskInfo runningTaskInfo) {
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        for (ActivityManager.RunningTaskInfo runningTaskInfo2 : list) {
            if (runningTaskInfo2.taskId == runningTaskInfo.taskId) {
                runningTaskInfo2 = runningTaskInfo;
            }
            arrayList.add(runningTaskInfo2);
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public static final List<ActivityManager.RunningTaskInfo> takeMax(List<? extends ActivityManager.RunningTaskInfo> list, int i6) {
        if (list.size() <= i6) {
            return list;
        }
        int size = list.size() - i6;
        if (!(size >= 0)) {
            throw new IllegalArgumentException(b3.d("Requested element count ", size, " is less than zero.").toString());
        }
        int size2 = list.size() - size;
        return m.S0(list, size2 >= 0 ? size2 : 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List<ActivityManager.RunningTaskInfo> moveToFirst(List<? extends ActivityManager.RunningTaskInfo> list, List<? extends ActivityManager.RunningTaskInfo> list2) {
        ArrayList arrayList = new ArrayList(n.u0(list2, 10));
        Iterator<T> it = list2.iterator();
        while (it.hasNext()) {
            arrayList.add(Integer.valueOf(((ActivityManager.RunningTaskInfo) it.next()).taskId));
        }
        ArrayList arrayListX0 = m.X0(list);
        arrayListX0.removeIf(new a(1, new TopTaskSourceKt$moveToFirst$1$1(arrayList)));
        arrayListX0.addAll(0, list2);
        return arrayListX0;
    }
}
