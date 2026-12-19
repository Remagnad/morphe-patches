package jb;

import android.content.ComponentName;
import android.content.Context;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.sdk.source.RecentTaskDataSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.honeyspace.ui.common.util.GroupTask;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.CoroutineDispatcher;
import nm.m;
import nm.o;

/* JADX INFO: loaded from: classes2.dex */
public final class d implements mb.a, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f15176e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineDispatcher f15177h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final IconItemDataCreator f15178i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneyDataSource f15179j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final CoverSyncHelper f15180k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final HoneySpacePackageSource f15181l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final RecentTaskDataSource f15182m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f15183n;

    @Inject
    public d(@ApplicationContext Context context, CoroutineDispatcher coroutineDispatcher, IconItemDataCreator iconItemDataCreator, HoneyDataSource honeyDataSource, CoverSyncHelper coverSyncHelper, HoneySpacePackageSource honeySpacePackageSource, RecentTaskDataSource recentTaskDataSource) {
        k.m(context, "context");
        k.m(coroutineDispatcher, "ioDispatcher");
        k.m(iconItemDataCreator, "iconItemDataCreator");
        k.m(honeyDataSource, "honeyDataSource");
        k.m(coverSyncHelper, "coverSyncHelper");
        k.m(honeySpacePackageSource, "packageSource");
        k.m(recentTaskDataSource, "recentTaskDataSource");
        this.f15176e = context;
        this.f15177h = coroutineDispatcher;
        this.f15178i = iconItemDataCreator;
        this.f15179j = honeyDataSource;
        this.f15180k = coverSyncHelper;
        this.f15181l = honeySpacePackageSource;
        this.f15182m = recentTaskDataSource;
        this.f15183n = "HistoryRepositoryImpl";
    }

    public static String f(List list) {
        int size = list.size();
        PairAppsItem.PairInfo pairInfo = PairAppsItem.PairInfo.COMPONENT1;
        String str = "";
        if (size > pairInfo.getType()) {
            int size2 = list.size();
            PairAppsItem.PairInfo pairInfo2 = PairAppsItem.PairInfo.COMPONENT2;
            if (size2 > pairInfo2.getType()) {
                int size3 = list.size();
                PairAppsItem.PairInfo pairInfo3 = PairAppsItem.PairInfo.ORIENTATION;
                if (size3 > pairInfo3.getType()) {
                    int size4 = list.size();
                    PairAppsItem.PairInfo pairInfo4 = PairAppsItem.PairInfo.COUNT;
                    if (size4 > pairInfo4.getType()) {
                        Object obj = list.get(pairInfo3.getType());
                        Object obj2 = list.get(pairInfo.getType());
                        Object obj3 = list.get(pairInfo2.getType());
                        if (k.d(list.get(pairInfo4.getType()), "3")) {
                            int size5 = list.size();
                            PairAppsItem.PairInfo pairInfo5 = PairAppsItem.PairInfo.COMPONENT3;
                            if (size5 > pairInfo5.getType()) {
                                str = (String) list.get(pairInfo5.getType());
                            }
                        }
                        return obj + obj2 + obj3 + str;
                    }
                }
            }
        }
        return "";
    }

    public final List a() {
        String type = HoneyType.HOTSEAT.getType();
        DisplayType displayType = this.f15180k.isCoverMainSyncEnabled() ? DisplayType.COVER : DisplayType.MAIN;
        HoneyDataSource honeyDataSource = this.f15179j;
        ItemGroupData itemGroupData = (ItemGroupData) m.I0(honeyDataSource.getHoneyGroupData(type, displayType));
        if (itemGroupData != null) {
            return honeyDataSource.getHoneyData(ContainerType.ITEM_GROUP, itemGroupData.getId());
        }
        return o.f18313e;
    }

    public final String b(ComponentName componentName, Integer num, List list) {
        if (componentName == null || num == null) {
            return "";
        }
        Iterator it = list.iterator();
        while (it.hasNext()) {
            ComponentKey componentKey = (ComponentKey) it.next();
            String packageName = componentName.getPackageName();
            k.l(packageName, "component.packageName");
            if (componentKey.equalsTo(packageName, num.intValue())) {
                String strFlattenToShortString = componentKey.getComponentName().flattenToShortString();
                k.l(strFlattenToShortString, "it.componentName.flattenToShortString()");
                return strFlattenToShortString;
            }
        }
        return "";
    }

    public final String c(GroupTask groupTask, List list) {
        Task task1;
        Task task2;
        float cellLeftTaskPercent;
        int i6;
        float leftTaskPercent;
        Task task3;
        Task.TaskKey taskKey;
        Task.TaskKey taskKey2;
        ComponentName component;
        Task.TaskKey taskKey3;
        Task.TaskKey taskKey4;
        Task task4;
        int i10;
        boolean appsStackedVertically = groupTask.getSplitBounds().getAppsStackedVertically();
        int cellPosition = groupTask.getSplitBounds().getCellPosition();
        int i11 = groupTask.getTask3() == null ? 2 : 3;
        if (i11 != 3) {
            task1 = groupTask.getTask1();
            task2 = groupTask.getTask2();
            k.j(task2);
            if (appsStackedVertically) {
                float topTaskPercent = groupTask.getSplitBounds().getTopTaskPercent();
                cellLeftTaskPercent = groupTask.getSplitBounds().getCellTopTaskPercent();
                leftTaskPercent = topTaskPercent;
                i6 = 3;
            } else {
                float leftTaskPercent2 = groupTask.getSplitBounds().getLeftTaskPercent();
                cellLeftTaskPercent = groupTask.getSplitBounds().getCellLeftTaskPercent();
                i6 = 2;
                leftTaskPercent = leftTaskPercent2;
            }
            task3 = null;
        } else if (appsStackedVertically) {
            if ((cellPosition & 16) != 0) {
                task3 = groupTask.getTask1();
                task2 = groupTask.getTask2();
                k.j(task2);
                task4 = groupTask.getTask3();
                k.j(task4);
                i10 = 3;
            } else {
                task3 = groupTask.getTask3();
                k.j(task3);
                task2 = groupTask.getTask1();
                task4 = groupTask.getTask2();
                k.j(task4);
                i10 = 5;
            }
            if ((cellPosition & 8) == 0) {
                Task task = task4;
                task4 = task3;
                task3 = task;
            }
            leftTaskPercent = groupTask.getSplitBounds().getTopTaskPercent();
            cellLeftTaskPercent = groupTask.getSplitBounds().getCellLeftTaskPercent();
            int i12 = i10;
            task1 = task4;
            i6 = i12;
        } else {
            if ((cellPosition & 8) != 0) {
                task3 = groupTask.getTask3();
                k.j(task3);
                Task task5 = groupTask.getTask2();
                k.j(task5);
                task1 = groupTask.getTask1();
                i6 = 2;
                task2 = task5;
            } else {
                task3 = groupTask.getTask2();
                k.j(task3);
                task2 = groupTask.getTask1();
                task1 = groupTask.getTask3();
                k.j(task1);
                i6 = 4;
            }
            if ((cellPosition & 16) != 0) {
                k.j(task1);
            } else {
                Task task6 = task1;
                task1 = task3;
                task3 = task6;
            }
            leftTaskPercent = groupTask.getSplitBounds().getLeftTaskPercent();
            cellLeftTaskPercent = groupTask.getSplitBounds().getCellTopTaskPercent();
        }
        String strB = b(task1.key.getComponent(), Integer.valueOf(task1.key.userId), list);
        String strB2 = b(task2.key.getComponent(), Integer.valueOf(task2.key.userId), list);
        if (!(strB.length() == 0)) {
            if (!(strB2.length() == 0)) {
                String str = i11 + ";" + i6 + ";" + leftTaskPercent + ";" + cellLeftTaskPercent + ";" + strB + PairAppsItem.DELIMITER_USER_ID + task1.key.userId + ";" + strB2 + PairAppsItem.DELIMITER_USER_ID + task2.key.userId + ";";
                if (i11 == 3) {
                    if (b((task3 == null || (taskKey4 = task3.key) == null) ? null : taskKey4.getComponent(), (task3 == null || (taskKey3 = task3.key) == null) ? null : Integer.valueOf(taskKey3.userId), list).length() == 0) {
                        return "";
                    }
                    str = str + ((task3 == null || (taskKey2 = task3.key) == null || (component = taskKey2.getComponent()) == null) ? null : component.flattenToShortString()) + PairAppsItem.DELIMITER_USER_ID + ((task3 == null || (taskKey = task3.key) == null) ? null : Integer.valueOf(taskKey.userId)) + ";";
                }
                LogTagBuildersKt.info(this, "getPairRecentItem() info=" + str);
                return str;
            }
        }
        return "";
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object d(ComponentKey componentKey, List list, Continuation continuation) {
        a aVar;
        if (continuation instanceof a) {
            aVar = (a) continuation;
            int i6 = aVar.f15166i;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                aVar.f15166i = i6 - Integer.MIN_VALUE;
            } else {
                aVar = new a(this, continuation);
            }
        } else {
            aVar = new a(this, continuation);
        }
        a aVar2 = aVar;
        Object objCreateAppItem$default = aVar2.f15164e;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = aVar2.f15166i;
        if (i10 == 0) {
            uh.a.l0(objCreateAppItem$default);
            Iterator it = list.iterator();
            while (it.hasNext()) {
                ComponentKey componentKey2 = (ComponentKey) it.next();
                String packageName = componentKey.getComponentName().getPackageName();
                k.l(packageName, "key.componentName.packageName");
                if (componentKey2.equalsTo(packageName, componentKey.getUser())) {
                    IconItemDataCreator iconItemDataCreator = this.f15178i;
                    aVar2.f15166i = 1;
                    objCreateAppItem$default = IconItemDataCreator.createAppItem$default(iconItemDataCreator, -1, componentKey2, (IconStyle) null, false, (Continuation) aVar2, 12, (Object) null);
                    if (objCreateAppItem$default == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            }
            return null;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(objCreateAppItem$default);
        return new lb.a((IconItem) objCreateAppItem$default);
    }

    /* JADX WARN: Code duplicated, block: B:105:0x026b  */
    /* JADX WARN: Code duplicated, block: B:110:0x0272  */
    /* JADX WARN: Code duplicated, block: B:114:0x0278  */
    /* JADX WARN: Code duplicated, block: B:119:0x0293  */
    /* JADX WARN: Code duplicated, block: B:121:0x02af  */
    /* JADX WARN: Code duplicated, block: B:123:0x02b9  */
    /* JADX WARN: Code duplicated, block: B:124:0x02bb  */
    /* JADX WARN: Code duplicated, block: B:126:0x02be  */
    /* JADX WARN: Code duplicated, block: B:127:0x02c0  */
    /* JADX WARN: Code duplicated, block: B:128:0x02ce  */
    /* JADX WARN: Code duplicated, block: B:130:0x02f6 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:133:0x02fb  */
    /* JADX WARN: Code duplicated, block: B:157:0x0361  */
    /* JADX WARN: Code duplicated, block: B:167:0x027b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    /* JADX WARN: Code duplicated, block: B:99:0x0247  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:129:0x02f4 -> B:131:0x02f7). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object e(kotlin.coroutines.Continuation r21) {
        /*
            Method dump skipped, instruction units count: 890
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: jb.d.e(kotlin.coroutines.Continuation):java.lang.Object");
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f15183n;
    }
}
