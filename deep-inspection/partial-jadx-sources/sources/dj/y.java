package dj;

import android.content.ComponentName;
import android.content.Context;
import android.os.UserHandle;
import android.text.TextUtils;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.MultiWindowUtils;
import com.honeyspace.common.utils.SemWrapper;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.sdk.source.RecentTaskDataSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.model.AppItemCreator;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.honeyspace.ui.common.util.GroupTask;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.ItemFactory;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import ti.b0;
import ti.g0;

/* JADX INFO: loaded from: classes2.dex */
public final class y implements fj.a, LogTag {
    public final String[] A;
    public final boolean B;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f9071e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final IconItemDataCreator f9072h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final RecentTaskDataSource f9073i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ti.w f9074j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ui.b f9075k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ItemFactory f9076l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final b0 f9077m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final HoneySystemSource f9078n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final GlobalSettingsDataSource f9079o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final AppItemCreator f9080p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final HoneySpacePackageSource f9081q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final CoroutineScope f9082r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final CoroutineDispatcher f9083s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final CoroutineDispatcher f9084t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final gi.l f9085u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final String f9086v;
    public final Flow w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final String[] f9087x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final String[] f9088y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final String[] f9089z;

    @Inject
    public y(@ApplicationContext Context context, IconItemDataCreator iconItemDataCreator, RecentTaskDataSource recentTaskDataSource, ti.w wVar, ui.b bVar, ItemFactory itemFactory, b0 b0Var, HoneySystemSource honeySystemSource, GlobalSettingsDataSource globalSettingsDataSource, AppItemCreator appItemCreator, HoneySpacePackageSource honeySpacePackageSource, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, gi.l lVar) {
        gi.k.m(context, "context");
        gi.k.m(iconItemDataCreator, "itemDataCreator");
        gi.k.m(recentTaskDataSource, "recentTaskDataSource");
        gi.k.m(wVar, "dbHelper");
        gi.k.m(bVar, "itemDao");
        gi.k.m(itemFactory, "itemFactory");
        gi.k.m(b0Var, "oldDatabaseMigration");
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        gi.k.m(appItemCreator, "appItemCreator");
        gi.k.m(honeySpacePackageSource, "packageSource");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(coroutineDispatcher, "ioDispatcher");
        gi.k.m(coroutineDispatcher2, "defaultDispatcher");
        gi.k.m(lVar, "logger");
        this.f9071e = context;
        this.f9072h = iconItemDataCreator;
        this.f9073i = recentTaskDataSource;
        this.f9074j = wVar;
        this.f9075k = bVar;
        this.f9076l = itemFactory;
        this.f9077m = b0Var;
        this.f9078n = honeySystemSource;
        this.f9079o = globalSettingsDataSource;
        this.f9080p = appItemCreator;
        this.f9081q = honeySpacePackageSource;
        this.f9082r = coroutineScope;
        this.f9083s = coroutineDispatcher;
        this.f9084t = coroutineDispatcher2;
        this.f9085u = lVar;
        this.f9086v = "AppsEdge.Repository";
        this.w = honeySystemSource.getPackageSource().getPackageUpdateEvent();
        String[] stringArray = context.getResources().getStringArray(R.array.recent_block_array);
        gi.k.l(stringArray, "context.resources.getStr…array.recent_block_array)");
        this.f9087x = stringArray;
        String[] stringArray2 = context.getResources().getStringArray(R.array.deprecated_package_array);
        gi.k.l(stringArray2, "context.resources.getStr…cated_package_array\n    )");
        this.f9088y = stringArray2;
        String[] stringArray3 = context.getResources().getStringArray(R.array.changed_component_array);
        gi.k.l(stringArray3, "context.resources.getStr…ged_component_array\n    )");
        this.f9089z = stringArray3;
        boolean z2 = pi.g.f20386a;
        this.A = pi.g.f20386a ? g0.f23132h : g0.f23131g;
        this.B = MultiWindowUtils.INSTANCE.isSupportMultiSplit();
    }

    /* JADX WARN: Code duplicated, block: B:78:0x0286  */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Code duplicated, block: B:81:0x02b9  */
    /* JADX WARN: Code duplicated, block: B:84:0x02c0  */
    /* JADX WARN: Code duplicated, block: B:85:0x02c4  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v0, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r3v3, types: [java.util.ArrayList] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:103:0x0389 -> B:104:0x0393). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:113:0x03e3 -> B:114:0x03eb). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:81:0x02b9 -> B:82:0x02bc). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:92:0x0319 -> B:93:0x032a). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public static final java.lang.Object a(dj.y r26, kotlin.coroutines.Continuation r27) {
        /*
            Method dump skipped, instruction units count: 1168
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: dj.y.a(dj.y, kotlin.coroutines.Continuation):java.lang.Object");
    }

    public static boolean i(List list, ComponentKey componentKey) {
        Iterator it = list.iterator();
        while (it.hasNext()) {
            ComponentKey componentKey2 = (ComponentKey) it.next();
            if (gi.k.d(componentKey2, componentKey)) {
                return true;
            }
            if (gi.k.d(componentKey2.getPackageName(), componentKey.getPackageName()) && componentKey2.getUserId() == componentKey.getUserId()) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object b(Continuation continuation) {
        a aVar;
        if (continuation instanceof a) {
            aVar = (a) continuation;
            int i6 = aVar.f8949i;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                aVar.f8949i = i6 - Integer.MIN_VALUE;
            } else {
                aVar = new a(this, continuation);
            }
        } else {
            aVar = new a(this, continuation);
        }
        a aVar2 = aVar;
        Object objCreateAppItem$default = aVar2.f8947e;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = aVar2.f8949i;
        if (i10 == 0) {
            uh.a.l0(objCreateAppItem$default);
            IconItemDataCreator iconItemDataCreator = this.f9072h;
            ComponentKey componentKey = new ComponentKey("", 0);
            aVar2.f8949i = 1;
            objCreateAppItem$default = IconItemDataCreator.createAppItem$default(iconItemDataCreator, -1, componentKey, (IconStyle) null, false, (Continuation) aVar2, 12, (Object) null);
            if (objCreateAppItem$default == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(objCreateAppItem$default);
        }
        AppsEdgeItem.App app = new AppsEdgeItem.App((IconItem) objCreateAppItem$default, 0, false, false, null, 28, null);
        app.setPosition(-1);
        app.setStartPos(-1);
        app.setDummy(true);
        return app;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object c(int i6, int i10, AppsEdgeItem appsEdgeItem, Continuation continuation) {
        b bVar;
        ui.i itemData;
        if (continuation instanceof b) {
            bVar = (b) continuation;
            int i11 = bVar.f8952i;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                bVar.f8952i = i11 - Integer.MIN_VALUE;
            } else {
                bVar = new b(this, continuation);
            }
        } else {
            bVar = new b(this, continuation);
        }
        Object objF = bVar.f8950e;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i12 = bVar.f8952i;
        if (i12 == 0) {
            uh.a.l0(objF);
            if (appsEdgeItem != null) {
                itemData = this.f9076l.getItemData(appsEdgeItem);
                if (appsEdgeItem.getItem().getId() != -1 && itemData != null) {
                    itemData.f24123a = appsEdgeItem.getItem().getId();
                }
            } else {
                itemData = null;
            }
            bVar.f8952i = 1;
            objF = this.f9074j.f(i6, i10, itemData, bVar);
            if (objF == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i12 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(objF);
        }
        return Boxing.boxInt(((Number) objF).intValue());
    }

    /* JADX WARN: Code duplicated, block: B:24:0x0083  */
    /* JADX WARN: Code duplicated, block: B:28:0x00af A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:32:0x00be  */
    /* JADX WARN: Code duplicated, block: B:34:0x00d7 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:36:0x00b6 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r7v1 */
    /* JADX WARN: Type inference failed for: r7v2, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r7v3 */
    /* JADX WARN: Type inference failed for: r7v5 */
    /* JADX WARN: Type inference failed for: r7v6 */
    /* JADX WARN: Type inference failed for: r7v7 */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:27:0x00ad -> B:29:0x00b0). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:16:0x003a
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object d(ui.i r12, int r13, kotlin.coroutines.Continuation r14) {
        /*
            Method dump skipped, instruction units count: 217
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: dj.y.d(ui.i, int, kotlin.coroutines.Continuation):java.lang.Object");
    }

    public final String e(ComponentName componentName, Integer num, List list) {
        if (componentName == null || num == null) {
            return "";
        }
        Iterator it = list.iterator();
        while (it.hasNext()) {
            ComponentKey componentKey = (ComponentKey) it.next();
            String packageName = componentName.getPackageName();
            gi.k.l(packageName, "component.packageName");
            if (componentKey.equalsTo(packageName, num.intValue())) {
                String strFlattenToShortString = componentKey.getComponentName().flattenToShortString();
                gi.k.l(strFlattenToShortString, "it.componentName.flattenToShortString()");
                return strFlattenToShortString;
            }
        }
        return "";
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object f(ComponentKey componentKey, List list, Continuation continuation) {
        j jVar;
        if (continuation instanceof j) {
            jVar = (j) continuation;
            int i6 = jVar.f8989i;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                jVar.f8989i = i6 - Integer.MIN_VALUE;
            } else {
                jVar = new j(this, continuation);
            }
        } else {
            jVar = new j(this, continuation);
        }
        j jVar2 = jVar;
        Object objCreateAppItem$default = jVar2.f8987e;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = jVar2.f8989i;
        if (i10 == 0) {
            uh.a.l0(objCreateAppItem$default);
            Iterator it = list.iterator();
            while (it.hasNext()) {
                ComponentKey componentKey2 = (ComponentKey) it.next();
                String packageName = componentKey.getComponentName().getPackageName();
                gi.k.l(packageName, "key.componentName.packageName");
                if (componentKey2.equalsTo(packageName, componentKey.getUser())) {
                    IconItemDataCreator iconItemDataCreator = this.f9072h;
                    jVar2.f8989i = 1;
                    objCreateAppItem$default = IconItemDataCreator.createAppItem$default(iconItemDataCreator, -1, componentKey2, (IconStyle) null, false, (Continuation) jVar2, 12, (Object) null);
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
        return new AppsEdgeItem.App((IconItem) objCreateAppItem$default, 0, false, false, null, 20, null);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001b  */
    /* JADX WARN: Code duplicated, block: B:91:0x022b  */
    public final Object g(GroupTask groupTask, List list, List list2, List list3, List list4, boolean z2, Continuation continuation) {
        k kVar;
        GroupTask groupTask2;
        ComponentKey componentKey;
        Task task2;
        float leftTaskPercent;
        float cellLeftTaskPercent;
        int i6;
        Task task3;
        float leftTaskPercent2;
        Task task4;
        String str;
        Task.TaskKey taskKey;
        Task.TaskKey taskKey2;
        Task.TaskKey taskKey3;
        Task.TaskKey taskKey4;
        ComponentName component;
        Task.TaskKey taskKey5;
        Task.TaskKey taskKey6;
        List list5 = list3;
        if (continuation instanceof k) {
            kVar = (k) continuation;
            int i10 = kVar.f8995l;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                kVar.f8995l = i10 - Integer.MIN_VALUE;
            } else {
                kVar = new k(this, continuation);
            }
        } else {
            kVar = new k(this, continuation);
        }
        Object obj = kVar.f8993j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = kVar.f8995l;
        if (i11 == 0) {
            uh.a.l0(obj);
            if (groupTask.hasMultipleTasks()) {
                boolean appsStackedVertically = groupTask.getSplitBounds().getAppsStackedVertically();
                int cellPosition = groupTask.getSplitBounds().getCellPosition();
                int i12 = groupTask.getTask3() == null ? 2 : 3;
                if (i12 != 3) {
                    Task task1 = groupTask.getTask1();
                    task2 = groupTask.getTask2();
                    gi.k.j(task2);
                    if (appsStackedVertically) {
                        float topTaskPercent = groupTask.getSplitBounds().getTopTaskPercent();
                        i6 = 3;
                        cellLeftTaskPercent = groupTask.getSplitBounds().getCellTopTaskPercent();
                        leftTaskPercent = topTaskPercent;
                    } else {
                        int i13 = this.B ? 2 : 3;
                        leftTaskPercent = groupTask.getSplitBounds().getLeftTaskPercent();
                        cellLeftTaskPercent = groupTask.getSplitBounds().getCellLeftTaskPercent();
                        i6 = i13;
                    }
                    task3 = task1;
                    leftTaskPercent2 = leftTaskPercent;
                    task4 = null;
                } else if (appsStackedVertically) {
                    if ((cellPosition & 16) != 0) {
                        task3 = groupTask.getTask1();
                        task2 = groupTask.getTask2();
                        gi.k.j(task2);
                        task4 = groupTask.getTask3();
                        gi.k.j(task4);
                        i6 = 3;
                    } else {
                        task3 = groupTask.getTask3();
                        gi.k.j(task3);
                        task2 = groupTask.getTask1();
                        task4 = groupTask.getTask2();
                        gi.k.j(task4);
                        i6 = 5;
                    }
                    if ((cellPosition & 8) != 0) {
                        Task task = task4;
                        task4 = task3;
                        task3 = task;
                    }
                    leftTaskPercent2 = groupTask.getSplitBounds().getTopTaskPercent();
                    cellLeftTaskPercent = groupTask.getSplitBounds().getCellLeftTaskPercent();
                } else {
                    if ((cellPosition & 8) != 0) {
                        task3 = groupTask.getTask3();
                        gi.k.j(task3);
                        task2 = groupTask.getTask2();
                        gi.k.j(task2);
                        task4 = groupTask.getTask1();
                        i6 = 2;
                    } else {
                        task3 = groupTask.getTask2();
                        gi.k.j(task3);
                        task2 = groupTask.getTask1();
                        task4 = groupTask.getTask3();
                        gi.k.j(task4);
                        i6 = 4;
                    }
                    if ((cellPosition & 16) != 0) {
                        gi.k.j(task4);
                        Task task5 = task4;
                        task4 = task3;
                        task3 = task5;
                    }
                    leftTaskPercent2 = groupTask.getSplitBounds().getLeftTaskPercent();
                    cellLeftTaskPercent = groupTask.getSplitBounds().getCellTopTaskPercent();
                }
                String strE = e(task3.key.getComponent(), Integer.valueOf(task3.key.userId), list4);
                String strE2 = e(task2.key.getComponent(), Integer.valueOf(task2.key.userId), list4);
                if (strE.length() == 0) {
                    str = "";
                } else if (strE2.length() == 0) {
                    str = "";
                } else {
                    str = i12 + ";" + i6 + ";" + leftTaskPercent2 + ";" + cellLeftTaskPercent + ";" + strE + PairAppsItem.DELIMITER_USER_ID + task3.key.userId + ";" + strE2 + PairAppsItem.DELIMITER_USER_ID + task2.key.userId + ";";
                    if (i12 == 3) {
                        if (e((task4 == null || (taskKey6 = task4.key) == null) ? null : taskKey6.getComponent(), (task4 == null || (taskKey5 = task4.key) == null) ? null : Integer.valueOf(taskKey5.userId), list4).length() == 0) {
                            str = "";
                        } else {
                            str = str + ((task4 == null || (taskKey4 = task4.key) == null || (component = taskKey4.getComponent()) == null) ? null : component.flattenToShortString()) + PairAppsItem.DELIMITER_USER_ID + ((task4 == null || (taskKey3 = task4.key) == null) ? null : Integer.valueOf(taskKey3.userId)) + ";";
                        }
                    }
                    LogTagBuildersKt.info(this, "getPairRecentItem() info=" + str);
                }
                if (str.length() == 0) {
                    return null;
                }
                if (z2) {
                    List listD0 = dn.n.D0(str, new String[]{";"});
                    ArrayList arrayList = new ArrayList();
                    for (Object obj2 : listD0) {
                        if (((String) obj2).length() > 0) {
                            arrayList.add(obj2);
                        }
                    }
                    if ((arrayList.isEmpty() || arrayList.size() < PairAppsItem.PairInfo.COMPONENT3.getType()) ? false : list2.contains(gi.q.a(arrayList))) {
                        return null;
                    }
                }
                int i14 = -1;
                AppsEdgeItem.Pair pair = new AppsEdgeItem.Pair(this.f9072h.createPairItem(-1, str), 0, false, groupTask.getSplitBounds());
                pair.getTaskIds()[0] = Boxing.boxInt(groupTask.getTask1().key.f4893id);
                Integer[] taskIds = pair.getTaskIds();
                Task task6 = groupTask.getTask2();
                taskIds[1] = Boxing.boxInt((task6 == null || (taskKey2 = task6.key) == null) ? -1 : taskKey2.f4893id);
                Integer[] taskIds2 = pair.getTaskIds();
                Task task7 = groupTask.getTask3();
                if (task7 != null && (taskKey = task7.key) != null) {
                    i14 = taskKey.f4893id;
                }
                taskIds2[2] = Boxing.boxInt(i14);
                return pair;
            }
            if (nm.j.b1(groupTask.getTask1().key.getComponent().getPackageName(), this.f9087x)) {
                return null;
            }
            ComponentName component2 = groupTask.getTask1().key.getComponent();
            gi.k.l(component2, "groupTask.task1.key.component");
            ComponentKey componentKey2 = new ComponentKey(component2, SemWrapper.INSTANCE.semOf(groupTask.getTask1().key.userId));
            if (list5.contains(componentKey2)) {
                return null;
            }
            if (z2 && i(list, componentKey2)) {
                return null;
            }
            kVar.f8990e = groupTask;
            kVar.f8991h = list5;
            kVar.f8992i = componentKey2;
            kVar.f8995l = 1;
            Object objF = f(componentKey2, list4, kVar);
            if (objF == coroutine_suspended) {
                return coroutine_suspended;
            }
            groupTask2 = groupTask;
            obj = objF;
            componentKey = componentKey2;
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            componentKey = kVar.f8992i;
            list5 = kVar.f8991h;
            groupTask2 = kVar.f8990e;
            uh.a.l0(obj);
        }
        AppsEdgeItem.App app = (AppsEdgeItem.App) obj;
        list5.add(componentKey);
        if (app != null) {
            app.setTaskId(groupTask2.getTask1().key.f4893id);
        }
        return (AppsEdgeItem) obj;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f9086v;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object h(String str, List list, List list2, List list3, boolean z2, Continuation continuation) {
        n nVar;
        ComponentKey componentKey;
        if (continuation instanceof n) {
            nVar = (n) continuation;
            int i6 = nVar.f9007k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                nVar.f9007k = i6 - Integer.MIN_VALUE;
            } else {
                nVar = new n(this, continuation);
            }
        } else {
            nVar = new n(this, continuation);
        }
        Object objF = nVar.f9005i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = nVar.f9007k;
        if (i10 == 0) {
            uh.a.l0(objF);
            ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(str);
            objF = null;
            if (componentNameUnflattenFromString != null) {
                UserHandle userHandleSemOf = UserHandle.semOf(UserHandle.semGetMyUserId());
                gi.k.l(userHandleSemOf, "semOf(UserHandle.semGetMyUserId())");
                ComponentKey componentKey2 = new ComponentKey(componentNameUnflattenFromString, userHandleSemOf);
                if (list2.contains(componentKey2)) {
                    return null;
                }
                if (z2 && i(list, componentKey2)) {
                    return null;
                }
                nVar.f9003e = list2;
                nVar.f9004h = componentKey2;
                nVar.f9007k = 1;
                objF = f(componentKey2, list3, nVar);
                if (objF == coroutine_suspended) {
                    return coroutine_suspended;
                }
                componentKey = componentKey2;
            }
            return objF;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        componentKey = nVar.f9004h;
        list2 = nVar.f9003e;
        uh.a.l0(objF);
        list2.add(componentKey);
        return objF;
    }

    /* JADX WARN: Code duplicated, block: B:76:0x01c8  */
    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    /* JADX WARN: Code duplicated, block: B:81:0x0206  */
    /* JADX WARN: Code duplicated, block: B:83:0x020d  */
    /* JADX WARN: Code duplicated, block: B:85:0x0220 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:86:0x0221  */
    /* JADX WARN: Code duplicated, block: B:88:0x023a  */
    /* JADX WARN: Code duplicated, block: B:90:0x024d A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:91:0x024e  */
    /* JADX WARN: Code duplicated, block: B:95:0x01f5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:97:? A[LOOP:0: B:74:0x01c2->B:97:?, LOOP_END, SYNTHETIC] */
    public final Object j(ui.i iVar, List list, List list2, Continuation continuation) {
        u uVar;
        z zVar;
        Iterator it;
        int i6;
        int i10;
        ti.w wVar;
        int i11;
        y yVar;
        ui.i iVar2;
        int i12;
        y yVar2;
        ui.i iVar3;
        ti.w wVar2;
        y yVar3 = this;
        ui.i iVar4 = iVar;
        if (continuation instanceof u) {
            uVar = (u) continuation;
            int i13 = uVar.f9052m;
            if ((i13 & Integer.MIN_VALUE) != 0) {
                uVar.f9052m = i13 - Integer.MIN_VALUE;
            } else {
                uVar = new u(yVar3, continuation);
            }
        } else {
            uVar = new u(yVar3, continuation);
        }
        Object obj = uVar.f9050k;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i14 = uVar.f9052m;
        mm.n nVar = mm.n.f17980a;
        switch (i14) {
            case 0:
                uh.a.l0(obj);
                boolean z2 = !list2.isEmpty();
                ti.w wVar3 = yVar3.f9074j;
                if (z2 && (i6 = iVar4.f24124b) != -1 && !list2.contains(Boxing.boxInt(i6))) {
                    int i15 = iVar4.f24123a;
                    uVar.f9046e = yVar3;
                    uVar.f9047h = iVar4;
                    uVar.f9052m = 1;
                    if (wVar3.h(i15, uVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    yVar3.f9085u.a(yVar3.f9086v, "delete Item due to wrong container id " + iVar4);
                    return nVar;
                }
                zVar = new z();
                ComponentKey componentKey = new ComponentKey(iVar4.f24127e, iVar4.f24128f);
                zVar.f16619e = componentKey;
                if (nm.j.b1(componentKey.getComponentName().getPackageName(), yVar3.f9088y)) {
                    if (iVar4.f24124b == -1) {
                        int i16 = iVar4.f24123a;
                        uVar.f9046e = yVar3;
                        uVar.f9047h = iVar4;
                        uVar.f9052m = 2;
                        if (wVar3.h(i16, uVar) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    } else {
                        int i17 = iVar4.f24123a;
                        uVar.f9046e = yVar3;
                        uVar.f9047h = iVar4;
                        uVar.f9052m = 3;
                        if (wVar3.i(i17, uVar) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                    yVar3.f9085u.a(yVar3.f9086v, "delete Item due to deprecated pkg " + iVar4);
                    return nVar;
                }
                for (String str : yVar3.f9089z) {
                    ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(str);
                    if (componentNameUnflattenFromString != null && ((!pi.g.f20386a || !TextUtils.equals(componentNameUnflattenFromString.getPackageName(), "com.sec.android.app.myfiles")) && gi.k.d(componentNameUnflattenFromString.getPackageName(), ((ComponentKey) zVar.f16619e).getComponentName().getPackageName()) && !gi.k.d(iVar4.f24127e, str))) {
                        gi.k.l(str, "cnStr");
                        iVar4.f24127e = str;
                        uVar.f9052m = 4;
                        return wVar3.s(iVar4, uVar) == coroutine_suspended ? coroutine_suspended : nVar;
                    }
                }
                if (list.contains(zVar.f16619e)) {
                    return nVar;
                }
                ArrayList arrayList = new ArrayList();
                for (Object obj2 : list) {
                    ComponentKey componentKey2 = (ComponentKey) obj2;
                    if (gi.k.d(componentKey2.getPackageName(), ((ComponentKey) zVar.f16619e).getPackageName()) && !componentKey2.getComponentName().getShortClassName().equals(((ComponentKey) zVar.f16619e).getComponentName().getShortClassName())) {
                        arrayList.add(obj2);
                    }
                }
                it = arrayList.iterator();
                while (it.hasNext()) {
                    ComponentKey componentKey3 = (ComponentKey) it.next();
                    zVar.f16619e = componentKey3;
                    String strFlattenToShortString = componentKey3.getComponentName().flattenToShortString();
                    gi.k.l(strFlattenToShortString, "it.componentName.flattenToShortString()");
                    iVar4.getClass();
                    iVar4.f24127e = strFlattenToShortString;
                    wVar2 = yVar3.f9074j;
                    uVar.f9046e = yVar3;
                    uVar.f9047h = iVar4;
                    uVar.f9048i = zVar;
                    uVar.f9049j = it;
                    uVar.f9052m = 5;
                    if (wVar2.s(iVar4, uVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                if (!yVar3.f9078n.getPackageSource().isComponentExist((ComponentKey) zVar.f16619e)) {
                    i10 = iVar4.f24124b;
                    wVar = yVar3.f9074j;
                    if (i10 == -1) {
                        i12 = iVar4.f24123a;
                        uVar.f9046e = yVar3;
                        uVar.f9047h = iVar4;
                        uVar.f9048i = null;
                        uVar.f9049j = null;
                        uVar.f9052m = 6;
                        if (wVar.h(i12, uVar) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        ui.i iVar5 = iVar4;
                        yVar2 = yVar3;
                        iVar3 = iVar5;
                        yVar2.f9085u.a(yVar2.f9086v, "delete item due to non exist component " + iVar3);
                    } else {
                        i11 = iVar4.f24123a;
                        uVar.f9046e = yVar3;
                        uVar.f9047h = iVar4;
                        uVar.f9048i = null;
                        uVar.f9049j = null;
                        uVar.f9052m = 7;
                        if (wVar.i(i11, uVar) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        ui.i iVar6 = iVar4;
                        yVar = yVar3;
                        iVar2 = iVar6;
                        yVar.f9085u.a(yVar.f9086v, "delete item due to non exist component " + iVar2);
                    }
                }
                return nVar;
            case 1:
                ui.i iVar7 = uVar.f9047h;
                y yVar4 = uVar.f9046e;
                uh.a.l0(obj);
                iVar4 = iVar7;
                yVar3 = yVar4;
                yVar3.f9085u.a(yVar3.f9086v, "delete Item due to wrong container id " + iVar4);
                return nVar;
            case 2:
            case 3:
                ui.i iVar8 = uVar.f9047h;
                y yVar5 = uVar.f9046e;
                uh.a.l0(obj);
                iVar4 = iVar8;
                yVar3 = yVar5;
                yVar3.f9085u.a(yVar3.f9086v, "delete Item due to deprecated pkg " + iVar4);
                return nVar;
            case 4:
                uh.a.l0(obj);
            case 5:
                Iterator it2 = uVar.f9049j;
                z zVar2 = uVar.f9048i;
                ui.i iVar9 = uVar.f9047h;
                y yVar6 = uVar.f9046e;
                uh.a.l0(obj);
                zVar = zVar2;
                iVar4 = iVar9;
                it = it2;
                yVar3 = yVar6;
                while (it.hasNext()) {
                    ComponentKey componentKey4 = (ComponentKey) it.next();
                    zVar.f16619e = componentKey4;
                    String strFlattenToShortString2 = componentKey4.getComponentName().flattenToShortString();
                    gi.k.l(strFlattenToShortString2, "it.componentName.flattenToShortString()");
                    iVar4.getClass();
                    iVar4.f24127e = strFlattenToShortString2;
                    wVar2 = yVar3.f9074j;
                    uVar.f9046e = yVar3;
                    uVar.f9047h = iVar4;
                    uVar.f9048i = zVar;
                    uVar.f9049j = it;
                    uVar.f9052m = 5;
                    if (wVar2.s(iVar4, uVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                if (!yVar3.f9078n.getPackageSource().isComponentExist((ComponentKey) zVar.f16619e)) {
                    i10 = iVar4.f24124b;
                    wVar = yVar3.f9074j;
                    if (i10 == -1) {
                        i12 = iVar4.f24123a;
                        uVar.f9046e = yVar3;
                        uVar.f9047h = iVar4;
                        uVar.f9048i = null;
                        uVar.f9049j = null;
                        uVar.f9052m = 6;
                        if (wVar.h(i12, uVar) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        ui.i iVar10 = iVar4;
                        yVar2 = yVar3;
                        iVar3 = iVar10;
                        yVar2.f9085u.a(yVar2.f9086v, "delete item due to non exist component " + iVar3);
                    } else {
                        i11 = iVar4.f24123a;
                        uVar.f9046e = yVar3;
                        uVar.f9047h = iVar4;
                        uVar.f9048i = null;
                        uVar.f9049j = null;
                        uVar.f9052m = 7;
                        if (wVar.i(i11, uVar) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        ui.i iVar11 = iVar4;
                        yVar = yVar3;
                        iVar2 = iVar11;
                        yVar.f9085u.a(yVar.f9086v, "delete item due to non exist component " + iVar2);
                    }
                }
                return nVar;
            case 6:
                iVar3 = uVar.f9047h;
                yVar2 = uVar.f9046e;
                uh.a.l0(obj);
                yVar2.f9085u.a(yVar2.f9086v, "delete item due to non exist component " + iVar3);
                return nVar;
            case 7:
                iVar2 = uVar.f9047h;
                yVar = uVar.f9046e;
                uh.a.l0(obj);
                yVar.f9085u.a(yVar.f9086v, "delete item due to non exist component " + iVar2);
                return nVar;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    /* JADX WARN: Code duplicated, block: B:39:0x00e3  */
    /* JADX WARN: Code duplicated, block: B:49:0x0115  */
    /* JADX WARN: Code duplicated, block: B:52:0x0131  */
    /* JADX WARN: Code duplicated, block: B:55:0x0145  */
    /* JADX WARN: Code duplicated, block: B:62:0x015a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:63:0x0149 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:64:0x0103 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:65:0x00f2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:66:0x0102 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:67:0x00ef A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:68:0x0148 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:69:0x00ed A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:70:0x0159 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:72:0x00db A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:73:0x00db A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:74:0x00db A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:75:0x00db A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Instruction removed from duplicated block: B:49:0x0115, please report this as an issue */
    public final Object k(Continuation continuation) {
        v vVar;
        List list;
        y yVar;
        Iterator it;
        List list2;
        List list3;
        boolean zHasNext;
        Object obj;
        ui.i iVar;
        int i6;
        Object objS;
        if (continuation instanceof v) {
            vVar = (v) continuation;
            int i10 = vVar.f9059m;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                vVar.f9059m = i10 - Integer.MIN_VALUE;
            } else {
                vVar = new v(this, continuation);
            }
        } else {
            vVar = new v(this, continuation);
        }
        Object obj2 = vVar.f9057k;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = vVar.f9059m;
        if (i11 != 0) {
            if (i11 == 1) {
                List list4 = vVar.f9054h;
                y yVar2 = vVar.f9053e;
                uh.a.l0(obj2);
                list = list4;
                this = yVar2;
            } else {
                if (i11 != 2 && i11 != 3 && i11 != 4) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                it = vVar.f9056j;
                list3 = vVar.f9055i;
                list2 = vVar.f9054h;
                yVar = vVar.f9053e;
                uh.a.l0(obj2);
            }
            while (true) {
                zHasNext = it.hasNext();
                obj = mm.n.f17980a;
                if (zHasNext) {
                    return obj;
                }
                iVar = (ui.i) it.next();
                i6 = iVar.f24125c;
                if (i6 != 0) {
                    vVar.f9053e = yVar;
                    vVar.f9054h = list2;
                    vVar.f9055i = list3;
                    vVar.f9056j = it;
                    vVar.f9059m = 2;
                    if (yVar.j(iVar, list2, list3, vVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else if (i6 != 2) {
                    vVar.f9053e = yVar;
                    vVar.f9054h = list2;
                    vVar.f9055i = list3;
                    vVar.f9056j = it;
                    vVar.f9059m = 4;
                    yVar.getClass();
                    if (iVar.f24124b != -1) {
                        iVar.f24124b = -1;
                        yVar.f9085u.a(yVar.f9086v, "folder container id is updated " + iVar);
                    }
                    if (iVar.f24130h == 5) {
                        iVar.f24130h = iVar.f24131i;
                        iVar.f24131i = 8;
                    }
                    objS = yVar.f9074j.s(iVar, vVar);
                    if (objS == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                        obj = objS;
                    }
                    if (obj == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else if (i6 != 4) {
                    continue;
                } else {
                    vVar.f9053e = yVar;
                    vVar.f9054h = list2;
                    vVar.f9055i = list3;
                    vVar.f9056j = it;
                    vVar.f9059m = 3;
                    if (yVar.m(iVar, list2, vVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            }
        } else {
            uh.a.l0(obj2);
            LogTagBuildersKt.info(this, "updateDbByValidation");
            ArrayList arrayList = new ArrayList();
            HoneySpacePackageSource honeySpacePackageSource = this.f9081q;
            arrayList.addAll(nm.m.E0(honeySpacePackageSource.getActiveItems()));
            arrayList.addAll(nm.m.E0(honeySpacePackageSource.getHiddenItems(HiddenType.GAME)));
            vVar.f9053e = this;
            vVar.f9054h = arrayList;
            vVar.f9059m = 1;
            Object objK = this.f9074j.k(vVar);
            if (objK == coroutine_suspended) {
                return coroutine_suspended;
            }
            list = arrayList;
            obj2 = objK;
        }
        List list5 = (List) obj2;
        ArrayList arrayList2 = new ArrayList();
        for (Object obj3 : list5) {
            if (((ui.i) obj3).f24125c == 2) {
                arrayList2.add(obj3);
            }
        }
        ArrayList arrayList3 = new ArrayList(cn.n.u0(arrayList2, 10));
        Iterator it2 = arrayList2.iterator();
        while (it2.hasNext()) {
            arrayList3.add(Boxing.boxInt(((ui.i) it2.next()).f24123a));
        }
        yVar = this;
        it = list5.iterator();
        list2 = list;
        list3 = arrayList3;
        while (true) {
            zHasNext = it.hasNext();
            obj = mm.n.f17980a;
            if (zHasNext) {
                return obj;
            }
            iVar = (ui.i) it.next();
            i6 = iVar.f24125c;
            if (i6 != 0) {
                vVar.f9053e = yVar;
                vVar.f9054h = list2;
                vVar.f9055i = list3;
                vVar.f9056j = it;
                vVar.f9059m = 2;
                if (yVar.j(iVar, list2, list3, vVar) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else if (i6 != 2) {
                vVar.f9053e = yVar;
                vVar.f9054h = list2;
                vVar.f9055i = list3;
                vVar.f9056j = it;
                vVar.f9059m = 4;
                yVar.getClass();
                if (iVar.f24124b != -1) {
                    iVar.f24124b = -1;
                    yVar.f9085u.a(yVar.f9086v, "folder container id is updated " + iVar);
                }
                if (iVar.f24130h == 5) {
                    iVar.f24130h = iVar.f24131i;
                    iVar.f24131i = 8;
                }
                objS = yVar.f9074j.s(iVar, vVar);
                if (objS == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                    obj = objS;
                }
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else if (i6 != 4) {
                continue;
            } else {
                vVar.f9053e = yVar;
                vVar.f9054h = list2;
                vVar.f9055i = list3;
                vVar.f9056j = it;
                vVar.f9059m = 3;
                if (yVar.m(iVar, list2, vVar) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:100:0x00c4 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:25:0x006c  */
    /* JADX WARN: Code duplicated, block: B:35:0x0099  */
    /* JADX WARN: Code duplicated, block: B:37:0x009c A[Catch: IndexOutOfBoundsException -> 0x0097, TryCatch #0 {IndexOutOfBoundsException -> 0x0097, blocks: (B:32:0x008c, B:37:0x009c, B:38:0x00a4, B:41:0x00b4, B:42:0x00c4, B:44:0x00ca, B:49:0x00db, B:51:0x00eb), top: B:78:0x008c }] */
    /* JADX WARN: Code duplicated, block: B:40:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:41:0x00b4 A[Catch: IndexOutOfBoundsException -> 0x0097, TryCatch #0 {IndexOutOfBoundsException -> 0x0097, blocks: (B:32:0x008c, B:37:0x009c, B:38:0x00a4, B:41:0x00b4, B:42:0x00c4, B:44:0x00ca, B:49:0x00db, B:51:0x00eb), top: B:78:0x008c }] */
    /* JADX WARN: Code duplicated, block: B:44:0x00ca A[Catch: IndexOutOfBoundsException -> 0x0097, TryCatch #0 {IndexOutOfBoundsException -> 0x0097, blocks: (B:32:0x008c, B:37:0x009c, B:38:0x00a4, B:41:0x00b4, B:42:0x00c4, B:44:0x00ca, B:49:0x00db, B:51:0x00eb), top: B:78:0x008c }] */
    /* JADX WARN: Code duplicated, block: B:46:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:47:0x00d8  */
    /* JADX WARN: Code duplicated, block: B:56:0x0110  */
    /* JADX WARN: Code duplicated, block: B:58:0x011e  */
    /* JADX WARN: Code duplicated, block: B:67:0x0141  */
    /* JADX WARN: Code duplicated, block: B:78:0x008c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Code duplicated, block: B:80:0x0165 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:81:0x0131 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:82:0x0122 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:83:0x007b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:84:0x0121 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:85:0x0078 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:86:0x0130 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:87:0x0164 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:88:0x0076 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:90:0x0064 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:91:0x0064 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:92:0x0064 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:93:0x0064 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:95:0x00db A[SYNTHETIC] */
    public final Object l(int i6, Continuation continuation) {
        w wVar;
        y yVar;
        int i10;
        Iterator it;
        boolean zHasNext;
        Object obj;
        ui.i iVar;
        int i11;
        String str;
        boolean z2;
        List listD0;
        Object objH;
        int iIntValue;
        PairAppsItem.PairInfo pairInfo;
        boolean z3;
        List listD1;
        Object objI;
        if (continuation instanceof w) {
            wVar = (w) continuation;
            int i12 = wVar.f9065l;
            if ((i12 & Integer.MIN_VALUE) != 0) {
                wVar.f9065l = i12 - Integer.MIN_VALUE;
            } else {
                wVar = new w(this, continuation);
            }
        } else {
            wVar = new w(this, continuation);
        }
        Object objK = wVar.f9063j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i13 = wVar.f9065l;
        if (i13 != 0) {
            if (i13 == 1) {
                i6 = wVar.f9062i;
                this = wVar.f9060e;
                uh.a.l0(objK);
            } else {
                if (i13 != 2 && i13 != 3 && i13 != 4) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                i10 = wVar.f9062i;
                it = wVar.f9061h;
                yVar = wVar.f9060e;
                uh.a.l0(objK);
            }
            while (true) {
                zHasNext = it.hasNext();
                obj = mm.n.f17980a;
                if (zHasNext) {
                    return obj;
                }
                iVar = (ui.i) it.next();
                i11 = iVar.f24125c;
                if (i11 != 0) {
                    wVar.f9060e = yVar;
                    wVar.f9061h = it;
                    wVar.f9062i = i10;
                    wVar.f9065l = 2;
                    yVar.getClass();
                    if (iVar.f24128f == i10) {
                        int i14 = iVar.f24124b;
                        ti.w wVar2 = yVar.f9074j;
                        if (i14 == -1 ? (objI = wVar2.i(iVar.f24123a, wVar)) == IntrinsicsKt.getCOROUTINE_SUSPENDED() : (objI = wVar2.h(iVar.f24123a, wVar)) == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                        }
                    }
                    if (obj == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else if (i11 != 2) {
                    wVar.f9060e = yVar;
                    wVar.f9061h = it;
                    wVar.f9062i = i10;
                    wVar.f9065l = 4;
                    if (yVar.d(iVar, i10, wVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else if (i11 != 4) {
                    continue;
                } else {
                    wVar.f9060e = yVar;
                    wVar.f9061h = it;
                    wVar.f9062i = i10;
                    wVar.f9065l = 3;
                    yVar.getClass();
                    str = iVar.f24132j;
                    z2 = false;
                    if (str != null) {
                        try {
                            listD0 = dn.n.D0(str, new String[]{";"});
                        } catch (IndexOutOfBoundsException e3) {
                            LogTagBuildersKt.errorInfo(yVar, "checkAndDeleteRemoveUserItem: index out of range " + e3.getMessage());
                        }
                    } else {
                        listD0 = null;
                    }
                    Integer numValueOf = listD0 != null ? Integer.valueOf(listD0.size()) : null;
                    gi.k.j(numValueOf);
                    iIntValue = numValueOf.intValue();
                    pairInfo = PairAppsItem.PairInfo.COMPONENT1;
                    if (iIntValue < pairInfo.getType()) {
                        for (String str2 : listD0.subList(pairInfo.getType(), listD0.size())) {
                            if (str2.length() == 0) {
                                z3 = true;
                            } else {
                                z3 = false;
                            }
                            if (!z3) {
                                listD1 = dn.n.D0(str2, new String[]{PairAppsItem.DELIMITER_USER_ID});
                                if (!listD1.isEmpty() && Integer.parseInt((String) listD1.get(1)) == i10) {
                                    z2 = true;
                                    break;
                                }
                            }
                        }
                    }
                    if (z2) {
                        objH = yVar.f9074j.h(iVar.f24123a, wVar);
                        if (objH == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                            obj = objH;
                        }
                    }
                    if (obj == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            }
        } else {
            uh.a.l0(objK);
            wVar.f9060e = this;
            wVar.f9062i = i6;
            wVar.f9065l = 1;
            objK = this.f9074j.k(wVar);
            if (objK == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        yVar = this;
        i10 = i6;
        it = ((List) objK).iterator();
        while (true) {
            zHasNext = it.hasNext();
            obj = mm.n.f17980a;
            if (zHasNext) {
                return obj;
            }
            iVar = (ui.i) it.next();
            i11 = iVar.f24125c;
            if (i11 != 0) {
                wVar.f9060e = yVar;
                wVar.f9061h = it;
                wVar.f9062i = i10;
                wVar.f9065l = 2;
                yVar.getClass();
                if (iVar.f24128f == i10) {
                    int i15 = iVar.f24124b;
                    ti.w wVar3 = yVar.f9074j;
                    obj = i15 == -1 ? objI : objI;
                }
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else if (i11 != 2) {
                wVar.f9060e = yVar;
                wVar.f9061h = it;
                wVar.f9062i = i10;
                wVar.f9065l = 4;
                if (yVar.d(iVar, i10, wVar) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else if (i11 != 4) {
                continue;
            } else {
                wVar.f9060e = yVar;
                wVar.f9061h = it;
                wVar.f9062i = i10;
                wVar.f9065l = 3;
                yVar.getClass();
                str = iVar.f24132j;
                z2 = false;
                if (str != null) {
                    listD0 = dn.n.D0(str, new String[]{";"});
                } else {
                    listD0 = null;
                }
                if (listD0 != null) {
                }
                gi.k.j(numValueOf);
                iIntValue = numValueOf.intValue();
                pairInfo = PairAppsItem.PairInfo.COMPONENT1;
                if (iIntValue < pairInfo.getType()) {
                    while (r8.hasNext()) {
                        if (str2.length() == 0) {
                            z3 = true;
                        } else {
                            z3 = false;
                        }
                        if (!z3) {
                            listD1 = dn.n.D0(str2, new String[]{PairAppsItem.DELIMITER_USER_ID});
                            if (!listD1.isEmpty()) {
                                continue;
                            }
                        }
                    }
                }
                if (z2) {
                    objH = yVar.f9074j.h(iVar.f24123a, wVar);
                    if (objH == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                        obj = objH;
                    }
                }
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:101:0x01b7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:102:0x01fa A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:103:0x0105 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:105:0x01f3 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:108:0x0166 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:42:0x00b5 A[Catch: NumberFormatException -> 0x0115, IndexOutOfBoundsException -> 0x0118, TRY_ENTER, TryCatch #4 {IndexOutOfBoundsException -> 0x0118, NumberFormatException -> 0x0115, blocks: (B:30:0x006a, B:32:0x006e, B:39:0x00a7, B:42:0x00b5, B:47:0x00c8, B:49:0x00de, B:51:0x0105, B:59:0x011b, B:61:0x0123, B:62:0x012c, B:64:0x0132, B:66:0x0148, B:71:0x0163, B:73:0x016b, B:74:0x016f, B:76:0x0175, B:78:0x0194, B:79:0x01b7, B:81:0x01d0, B:84:0x01e0, B:90:0x01f3, B:92:0x01fc, B:36:0x0093, B:37:0x009d), top: B:99:0x006a }] */
    /* JADX WARN: Code duplicated, block: B:44:0x00c1  */
    /* JADX WARN: Code duplicated, block: B:45:0x00c4  */
    /* JADX WARN: Code duplicated, block: B:47:0x00c8 A[Catch: NumberFormatException -> 0x0115, IndexOutOfBoundsException -> 0x0118, TryCatch #4 {IndexOutOfBoundsException -> 0x0118, NumberFormatException -> 0x0115, blocks: (B:30:0x006a, B:32:0x006e, B:39:0x00a7, B:42:0x00b5, B:47:0x00c8, B:49:0x00de, B:51:0x0105, B:59:0x011b, B:61:0x0123, B:62:0x012c, B:64:0x0132, B:66:0x0148, B:71:0x0163, B:73:0x016b, B:74:0x016f, B:76:0x0175, B:78:0x0194, B:79:0x01b7, B:81:0x01d0, B:84:0x01e0, B:90:0x01f3, B:92:0x01fc, B:36:0x0093, B:37:0x009d), top: B:99:0x006a }] */
    /* JADX WARN: Code duplicated, block: B:49:0x00de A[Catch: NumberFormatException -> 0x0115, IndexOutOfBoundsException -> 0x0118, TryCatch #4 {IndexOutOfBoundsException -> 0x0118, NumberFormatException -> 0x0115, blocks: (B:30:0x006a, B:32:0x006e, B:39:0x00a7, B:42:0x00b5, B:47:0x00c8, B:49:0x00de, B:51:0x0105, B:59:0x011b, B:61:0x0123, B:62:0x012c, B:64:0x0132, B:66:0x0148, B:71:0x0163, B:73:0x016b, B:74:0x016f, B:76:0x0175, B:78:0x0194, B:79:0x01b7, B:81:0x01d0, B:84:0x01e0, B:90:0x01f3, B:92:0x01fc, B:36:0x0093, B:37:0x009d), top: B:99:0x006a }] */
    /* JADX WARN: Code duplicated, block: B:53:0x0113 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:54:0x0114 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:59:0x011b A[Catch: NumberFormatException -> 0x0115, IndexOutOfBoundsException -> 0x0118, TryCatch #4 {IndexOutOfBoundsException -> 0x0118, NumberFormatException -> 0x0115, blocks: (B:30:0x006a, B:32:0x006e, B:39:0x00a7, B:42:0x00b5, B:47:0x00c8, B:49:0x00de, B:51:0x0105, B:59:0x011b, B:61:0x0123, B:62:0x012c, B:64:0x0132, B:66:0x0148, B:71:0x0163, B:73:0x016b, B:74:0x016f, B:76:0x0175, B:78:0x0194, B:79:0x01b7, B:81:0x01d0, B:84:0x01e0, B:90:0x01f3, B:92:0x01fc, B:36:0x0093, B:37:0x009d), top: B:99:0x006a }] */
    /* JADX WARN: Code duplicated, block: B:61:0x0123 A[Catch: NumberFormatException -> 0x0115, IndexOutOfBoundsException -> 0x0118, TryCatch #4 {IndexOutOfBoundsException -> 0x0118, NumberFormatException -> 0x0115, blocks: (B:30:0x006a, B:32:0x006e, B:39:0x00a7, B:42:0x00b5, B:47:0x00c8, B:49:0x00de, B:51:0x0105, B:59:0x011b, B:61:0x0123, B:62:0x012c, B:64:0x0132, B:66:0x0148, B:71:0x0163, B:73:0x016b, B:74:0x016f, B:76:0x0175, B:78:0x0194, B:79:0x01b7, B:81:0x01d0, B:84:0x01e0, B:90:0x01f3, B:92:0x01fc, B:36:0x0093, B:37:0x009d), top: B:99:0x006a }] */
    /* JADX WARN: Code duplicated, block: B:64:0x0132 A[Catch: NumberFormatException -> 0x0115, IndexOutOfBoundsException -> 0x0118, TryCatch #4 {IndexOutOfBoundsException -> 0x0118, NumberFormatException -> 0x0115, blocks: (B:30:0x006a, B:32:0x006e, B:39:0x00a7, B:42:0x00b5, B:47:0x00c8, B:49:0x00de, B:51:0x0105, B:59:0x011b, B:61:0x0123, B:62:0x012c, B:64:0x0132, B:66:0x0148, B:71:0x0163, B:73:0x016b, B:74:0x016f, B:76:0x0175, B:78:0x0194, B:79:0x01b7, B:81:0x01d0, B:84:0x01e0, B:90:0x01f3, B:92:0x01fc, B:36:0x0093, B:37:0x009d), top: B:99:0x006a }] */
    /* JADX WARN: Code duplicated, block: B:69:0x0160  */
    /* JADX WARN: Code duplicated, block: B:71:0x0163 A[Catch: NumberFormatException -> 0x0115, IndexOutOfBoundsException -> 0x0118, TryCatch #4 {IndexOutOfBoundsException -> 0x0118, NumberFormatException -> 0x0115, blocks: (B:30:0x006a, B:32:0x006e, B:39:0x00a7, B:42:0x00b5, B:47:0x00c8, B:49:0x00de, B:51:0x0105, B:59:0x011b, B:61:0x0123, B:62:0x012c, B:64:0x0132, B:66:0x0148, B:71:0x0163, B:73:0x016b, B:74:0x016f, B:76:0x0175, B:78:0x0194, B:79:0x01b7, B:81:0x01d0, B:84:0x01e0, B:90:0x01f3, B:92:0x01fc, B:36:0x0093, B:37:0x009d), top: B:99:0x006a }] */
    /* JADX WARN: Code duplicated, block: B:76:0x0175 A[Catch: NumberFormatException -> 0x0115, IndexOutOfBoundsException -> 0x0118, TryCatch #4 {IndexOutOfBoundsException -> 0x0118, NumberFormatException -> 0x0115, blocks: (B:30:0x006a, B:32:0x006e, B:39:0x00a7, B:42:0x00b5, B:47:0x00c8, B:49:0x00de, B:51:0x0105, B:59:0x011b, B:61:0x0123, B:62:0x012c, B:64:0x0132, B:66:0x0148, B:71:0x0163, B:73:0x016b, B:74:0x016f, B:76:0x0175, B:78:0x0194, B:79:0x01b7, B:81:0x01d0, B:84:0x01e0, B:90:0x01f3, B:92:0x01fc, B:36:0x0093, B:37:0x009d), top: B:99:0x006a }] */
    /* JADX WARN: Code duplicated, block: B:78:0x0194 A[Catch: NumberFormatException -> 0x0115, IndexOutOfBoundsException -> 0x0118, LOOP:2: B:74:0x016f->B:78:0x0194, LOOP_END, TryCatch #4 {IndexOutOfBoundsException -> 0x0118, NumberFormatException -> 0x0115, blocks: (B:30:0x006a, B:32:0x006e, B:39:0x00a7, B:42:0x00b5, B:47:0x00c8, B:49:0x00de, B:51:0x0105, B:59:0x011b, B:61:0x0123, B:62:0x012c, B:64:0x0132, B:66:0x0148, B:71:0x0163, B:73:0x016b, B:74:0x016f, B:76:0x0175, B:78:0x0194, B:79:0x01b7, B:81:0x01d0, B:84:0x01e0, B:90:0x01f3, B:92:0x01fc, B:36:0x0093, B:37:0x009d), top: B:99:0x006a }] */
    /* JADX WARN: Code duplicated, block: B:7:0x001b  */
    /* JADX WARN: Code duplicated, block: B:81:0x01d0 A[Catch: NumberFormatException -> 0x0115, IndexOutOfBoundsException -> 0x0118, TryCatch #4 {IndexOutOfBoundsException -> 0x0118, NumberFormatException -> 0x0115, blocks: (B:30:0x006a, B:32:0x006e, B:39:0x00a7, B:42:0x00b5, B:47:0x00c8, B:49:0x00de, B:51:0x0105, B:59:0x011b, B:61:0x0123, B:62:0x012c, B:64:0x0132, B:66:0x0148, B:71:0x0163, B:73:0x016b, B:74:0x016f, B:76:0x0175, B:78:0x0194, B:79:0x01b7, B:81:0x01d0, B:84:0x01e0, B:90:0x01f3, B:92:0x01fc, B:36:0x0093, B:37:0x009d), top: B:99:0x006a }] */
    /* JADX WARN: Code duplicated, block: B:83:0x01df A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:84:0x01e0 A[Catch: NumberFormatException -> 0x0115, IndexOutOfBoundsException -> 0x0118, TryCatch #4 {IndexOutOfBoundsException -> 0x0118, NumberFormatException -> 0x0115, blocks: (B:30:0x006a, B:32:0x006e, B:39:0x00a7, B:42:0x00b5, B:47:0x00c8, B:49:0x00de, B:51:0x0105, B:59:0x011b, B:61:0x0123, B:62:0x012c, B:64:0x0132, B:66:0x0148, B:71:0x0163, B:73:0x016b, B:74:0x016f, B:76:0x0175, B:78:0x0194, B:79:0x01b7, B:81:0x01d0, B:84:0x01e0, B:90:0x01f3, B:92:0x01fc, B:36:0x0093, B:37:0x009d), top: B:99:0x006a }] */
    /* JADX WARN: Code duplicated, block: B:86:0x01ef A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:92:0x01fc A[Catch: NumberFormatException -> 0x0115, IndexOutOfBoundsException -> 0x0118, TRY_LEAVE, TryCatch #4 {IndexOutOfBoundsException -> 0x0118, NumberFormatException -> 0x0115, blocks: (B:30:0x006a, B:32:0x006e, B:39:0x00a7, B:42:0x00b5, B:47:0x00c8, B:49:0x00de, B:51:0x0105, B:59:0x011b, B:61:0x0123, B:62:0x012c, B:64:0x0132, B:66:0x0148, B:71:0x0163, B:73:0x016b, B:74:0x016f, B:76:0x0175, B:78:0x0194, B:79:0x01b7, B:81:0x01d0, B:84:0x01e0, B:90:0x01f3, B:92:0x01fc, B:36:0x0093, B:37:0x009d), top: B:99:0x006a }] */
    /* JADX WARN: Code duplicated, block: B:94:0x0219 A[RETURN] */
    /* JADX WARN: Instruction removed from duplicated block: B:78:0x0194, please report this as an issue */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v1 */
    /* JADX WARN: Type inference failed for: r1v10 */
    /* JADX WARN: Type inference failed for: r1v2 */
    /* JADX WARN: Type inference failed for: r1v7, types: [com.honeyspace.common.log.LogTag] */
    /* JADX WARN: Type inference failed for: r1v8, types: [com.honeyspace.common.log.LogTag] */
    /* JADX WARN: Type inference failed for: r1v9 */
    /* JADX WARN: Type inference failed for: r23v0, types: [java.lang.Iterable, java.util.List] */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v6, types: [ui.i] */
    /* JADX WARN: Type inference failed for: r2v8 */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final Object m(ui.i iVar, List list, Continuation continuation) {
        x xVar;
        ?? r10;
        ?? r11;
        ?? r12;
        boolean z2;
        int type;
        int size;
        ti.w wVar;
        int i6;
        List listD0;
        ComponentKey componentKey;
        int i10;
        ArrayList arrayList;
        Iterator it;
        ComponentKey componentKey2;
        int i11;
        int i12;
        ComponentKey componentKey3;
        boolean z3;
        y yVar = this;
        ui.i iVar2 = iVar;
        if (continuation instanceof x) {
            xVar = (x) continuation;
            int i13 = xVar.f9070k;
            if ((i13 & Integer.MIN_VALUE) != 0) {
                xVar.f9070k = i13 - Integer.MIN_VALUE;
            } else {
                xVar = new x(yVar, continuation);
            }
        } else {
            xVar = new x(yVar, continuation);
        }
        Object obj = xVar.f9068i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i14 = xVar.f9070k;
        mm.n nVar = mm.n.f17980a;
        int i15 = 1;
        if (i14 != 0) {
            try {
                if (i14 == 1) {
                    ui.i iVar3 = xVar.f9067h;
                    y yVar2 = xVar.f9066e;
                    uh.a.l0(obj);
                    return nVar;
                }
                if (i14 == 2 || i14 == 3) {
                    ui.i iVar4 = xVar.f9067h;
                    y yVar3 = xVar.f9066e;
                    uh.a.l0(obj);
                    return nVar;
                }
                if (i14 != 4) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ui.i iVar5 = xVar.f9067h;
                y yVar4 = xVar.f9066e;
                uh.a.l0(obj);
            } catch (IndexOutOfBoundsException e3) {
                e = e3;
                r11 = yVar;
                r12 = iVar2;
                LogTagBuildersKt.warn((LogTag) r12, "updatePairItem: intent=" + r11.f24132j + " " + e);
            } catch (NumberFormatException e10) {
                e = e10;
                r10 = iVar2;
                LogTagBuildersKt.warn((LogTag) r10, "updatePairItem error " + e);
            }
        } else {
            uh.a.l0(obj);
            try {
                String str = iVar2.f24132j;
                if (str == null) {
                    return nVar;
                }
                ArrayList arrayListX0 = nm.m.X0(dn.n.D0(str, new String[]{";"}));
                PairAppsItem.PairInfo pairInfo = PairAppsItem.PairInfo.ORIENTATION;
                int i16 = Integer.parseInt((String) arrayListX0.get(pairInfo.getType()));
                int i17 = 0;
                if (i16 != 0) {
                    if (i16 != 1) {
                        z2 = false;
                    } else {
                        arrayListX0.set(pairInfo.getType(), "2");
                    }
                    type = PairAppsItem.PairInfo.COMPONENT1.getType();
                    size = arrayListX0.size();
                    loop0: while (true) {
                        wVar = yVar.f9074j;
                        if (type < size) {
                            if (((CharSequence) arrayListX0.get(type)).length() == 0) {
                                i6 = i15;
                            } else {
                                i6 = i17;
                            }
                            if (i6 == 0) {
                                listD0 = dn.n.D0((CharSequence) arrayListX0.get(type), new String[]{PairAppsItem.DELIMITER_USER_ID});
                                if (!listD0.isEmpty()) {
                                    componentKey = new ComponentKey((String) listD0.get(i17), Integer.parseInt((String) listD0.get(i15)));
                                    if (nm.j.b1(componentKey.getComponentName().getPackageName(), yVar.f9088y)) {
                                        i10 = iVar2.f24123a;
                                        xVar.f9066e = yVar;
                                        xVar.f9067h = iVar2;
                                        xVar.f9070k = i15;
                                        if (wVar.h(i10, xVar) == coroutine_suspended) {
                                            return coroutine_suspended;
                                        }
                                        return nVar;
                                    }
                                    if (!list.contains(componentKey)) {
                                        arrayList = new ArrayList();
                                        for (Object obj2 : list) {
                                            componentKey3 = (ComponentKey) obj2;
                                            if (gi.k.d(componentKey3.getPackageName(), componentKey.getPackageName()) || componentKey3.getComponentName().getShortClassName().equals(componentKey.getComponentName().getShortClassName())) {
                                                z3 = false;
                                            } else {
                                                z3 = true;
                                            }
                                            if (z3) {
                                                arrayList.add(obj2);
                                            }
                                        }
                                        it = arrayList.iterator();
                                        while (it.hasNext()) {
                                            componentKey2 = new ComponentKey(((ComponentKey) it.next()).getComponentName(), componentKey.getUserId());
                                            if (yVar.f9078n.getPackageSource().isComponentExist(componentKey2)) {
                                                arrayListX0.set(type, componentKey2.getComponentName().flattenToShortString() + PairAppsItem.DELIMITER_USER_ID + componentKey2.getUserId());
                                                z2 = true;
                                            } else {
                                                LogTagBuildersKt.info(yVar, iVar2 + " is invalid");
                                                if (iVar2.f24124b == -1) {
                                                    i12 = iVar2.f24123a;
                                                    xVar.f9066e = yVar;
                                                    xVar.f9067h = iVar2;
                                                    xVar.f9070k = 2;
                                                    if (wVar.h(i12, xVar) == coroutine_suspended) {
                                                        return coroutine_suspended;
                                                    }
                                                } else {
                                                    i11 = iVar2.f24123a;
                                                    xVar.f9066e = yVar;
                                                    xVar.f9067h = iVar2;
                                                    xVar.f9070k = 3;
                                                    if (wVar.i(i11, xVar) == coroutine_suspended) {
                                                        return coroutine_suspended;
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            type++;
                            i15 = 1;
                            i17 = 0;
                        } else if (z2) {
                            iVar2.f24132j = nm.m.M0(arrayListX0, ";", null, null, null, 62);
                            xVar.f9066e = yVar;
                            xVar.f9067h = iVar2;
                            xVar.f9070k = 4;
                            if (wVar.s(iVar2, xVar) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        }
                    }
                    return nVar;
                }
                arrayListX0.set(pairInfo.getType(), "3");
                z2 = true;
                type = PairAppsItem.PairInfo.COMPONENT1.getType();
                size = arrayListX0.size();
                loop0: while (true) {
                    wVar = yVar.f9074j;
                    if (type < size) {
                        if (((CharSequence) arrayListX0.get(type)).length() == 0) {
                            i6 = i15;
                        } else {
                            i6 = i17;
                        }
                        if (i6 == 0) {
                            listD0 = dn.n.D0((CharSequence) arrayListX0.get(type), new String[]{PairAppsItem.DELIMITER_USER_ID});
                            if (!listD0.isEmpty()) {
                                componentKey = new ComponentKey((String) listD0.get(i17), Integer.parseInt((String) listD0.get(i15)));
                                if (nm.j.b1(componentKey.getComponentName().getPackageName(), yVar.f9088y)) {
                                    i10 = iVar2.f24123a;
                                    xVar.f9066e = yVar;
                                    xVar.f9067h = iVar2;
                                    xVar.f9070k = i15;
                                    if (wVar.h(i10, xVar) == coroutine_suspended) {
                                        return coroutine_suspended;
                                    }
                                    return nVar;
                                }
                                if (!list.contains(componentKey)) {
                                    arrayList = new ArrayList();
                                    while (r17.hasNext()) {
                                        componentKey3 = (ComponentKey) obj2;
                                        if (gi.k.d(componentKey3.getPackageName(), componentKey.getPackageName())) {
                                            z3 = false;
                                        } else {
                                            z3 = false;
                                        }
                                        if (z3) {
                                            arrayList.add(obj2);
                                        }
                                    }
                                    it = arrayList.iterator();
                                    while (it.hasNext()) {
                                        componentKey2 = new ComponentKey(((ComponentKey) it.next()).getComponentName(), componentKey.getUserId());
                                        if (yVar.f9078n.getPackageSource().isComponentExist(componentKey2)) {
                                            arrayListX0.set(type, componentKey2.getComponentName().flattenToShortString() + PairAppsItem.DELIMITER_USER_ID + componentKey2.getUserId());
                                            z2 = true;
                                        } else {
                                            LogTagBuildersKt.info(yVar, iVar2 + " is invalid");
                                            if (iVar2.f24124b == -1) {
                                                i12 = iVar2.f24123a;
                                                xVar.f9066e = yVar;
                                                xVar.f9067h = iVar2;
                                                xVar.f9070k = 2;
                                                if (wVar.h(i12, xVar) == coroutine_suspended) {
                                                    return coroutine_suspended;
                                                }
                                            } else {
                                                i11 = iVar2.f24123a;
                                                xVar.f9066e = yVar;
                                                xVar.f9067h = iVar2;
                                                xVar.f9070k = 3;
                                                if (wVar.i(i11, xVar) == coroutine_suspended) {
                                                    return coroutine_suspended;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        type++;
                        i15 = 1;
                        i17 = 0;
                    } else if (z2) {
                        iVar2.f24132j = nm.m.M0(arrayListX0, ";", null, null, null, 62);
                        xVar.f9066e = yVar;
                        xVar.f9067h = iVar2;
                        xVar.f9070k = 4;
                        if (wVar.s(iVar2, xVar) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                }
                return nVar;
            } catch (IndexOutOfBoundsException e11) {
                e = e11;
                r12 = yVar;
                r11 = iVar2;
                LogTagBuildersKt.warn((LogTag) r12, "updatePairItem: intent=" + r11.f24132j + " " + e);
            } catch (NumberFormatException e12) {
                e = e12;
                r10 = yVar;
                LogTagBuildersKt.warn((LogTag) r10, "updatePairItem error " + e);
            }
        }
        return nVar;
    }
}
