package jf;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.util.SparseIntArray;
import androidx.fragment.app.y;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.postposition.WorkspacePostPositionOperator;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.DataSanitizer;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.PostPositionDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.AppTimerDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.sdk.source.PackageSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.sdk.source.entity.SpannableItem;
import com.honeyspace.ui.common.InstallSessionHelper;
import com.honeyspace.ui.common.model.AppItemCreator;
import com.honeyspace.ui.common.model.ChangeMessage;
import com.honeyspace.ui.common.model.ContainerDataRetriever;
import com.honeyspace.ui.common.model.HiddenEventOperator;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.honeyspace.ui.common.model.ItemDataExtensionKt;
import com.honeyspace.ui.common.model.StkOperator;
import com.honeyspace.ui.common.util.BitmapUtils;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostHolder;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import lf.a0;
import lf.b0;
import lf.c0;
import lf.d0;
import lf.e0;
import lf.f0;
import lf.g0;
import lf.h0;
import lf.i0;

/* JADX INFO: loaded from: classes2.dex */
public final class q implements mf.b, LogTag {
    public final StkOperator A;
    public final AppTimerDataSource B;
    public final InstallSessionHelper C;
    public final CoroutineScope D;
    public final String E;
    public final Flow F;
    public final boolean G;
    public final boolean H;
    public boolean I;
    public List J;
    public List K;
    public int L;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final a0 f15619e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneySystemSource f15620h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyDataSource f15621i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final IconItemDataCreator f15622j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneySpacePackageSource f15623k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final AppItemCreator f15624l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final CoroutineDispatcher f15625m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Context f15626n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final CoroutineDispatcher f15627o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final PreferenceDataSource f15628p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final ShortcutDataSource f15629q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final ContainerDataRetriever f15630r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final HoneyAppWidgetHostHolder f15631s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final DataSanitizer f15632t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final DeviceStatusSource f15633u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final PostPositionDataSource f15634v;
    public final WorkspacePostPositionOperator w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final HiddenEventOperator f15635x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final CoverSyncHelper f15636y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final ChangeMessage f15637z;

    @Inject
    public q(HoneySpaceInfo honeySpaceInfo, a0 a0Var, HoneySystemSource honeySystemSource, HoneyDataSource honeyDataSource, IconItemDataCreator iconItemDataCreator, HoneySpacePackageSource honeySpacePackageSource, AppItemCreator appItemCreator, CoroutineDispatcher coroutineDispatcher, @ApplicationContext Context context, CoroutineDispatcher coroutineDispatcher2, PreferenceDataSource preferenceDataSource, ShortcutDataSource shortcutDataSource, ContainerDataRetriever containerDataRetriever, HoneyAppWidgetHostHolder honeyAppWidgetHostHolder, DataSanitizer dataSanitizer, DeviceStatusSource deviceStatusSource, PostPositionDataSource postPositionDataSource, WorkspacePostPositionOperator workspacePostPositionOperator, HiddenEventOperator<b0> hiddenEventOperator, CoverSyncHelper coverSyncHelper, ChangeMessage changeMessage, StkOperator stkOperator, AppTimerDataSource appTimerDataSource, InstallSessionHelper installSessionHelper, CoroutineScope coroutineScope) {
        gi.k.m(honeySpaceInfo, "spaceInfo");
        gi.k.m(a0Var, "workProfileFolder");
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(honeyDataSource, "honeyDataSource");
        gi.k.m(iconItemDataCreator, "iconItemDataCreator");
        gi.k.m(honeySpacePackageSource, "honeySpacePackageSource");
        gi.k.m(appItemCreator, "appItemCreator");
        gi.k.m(coroutineDispatcher, "defaultDispatcher");
        gi.k.m(context, "context");
        gi.k.m(coroutineDispatcher2, "mainImmediateDispatcher");
        gi.k.m(preferenceDataSource, "preferenceDataSource");
        gi.k.m(shortcutDataSource, "shortcutDataSource");
        gi.k.m(containerDataRetriever, "containerDataRetriever");
        gi.k.m(honeyAppWidgetHostHolder, "appWidgetHostHolder");
        gi.k.m(dataSanitizer, "dataSanitizer");
        gi.k.m(deviceStatusSource, "deviceStatusSource");
        gi.k.m(postPositionDataSource, "postPositionDataSource");
        gi.k.m(workspacePostPositionOperator, "postPositionOperator");
        gi.k.m(hiddenEventOperator, "hiddenEventOperator");
        gi.k.m(coverSyncHelper, "coverSyncHelper");
        gi.k.m(changeMessage, "changeMessage");
        gi.k.m(stkOperator, "stkOperator");
        gi.k.m(appTimerDataSource, "appTimerDataSource");
        gi.k.m(installSessionHelper, "installSessionHelper");
        gi.k.m(coroutineScope, "scope");
        this.f15619e = a0Var;
        this.f15620h = honeySystemSource;
        this.f15621i = honeyDataSource;
        this.f15622j = iconItemDataCreator;
        this.f15623k = honeySpacePackageSource;
        this.f15624l = appItemCreator;
        this.f15625m = coroutineDispatcher;
        this.f15626n = context;
        this.f15627o = coroutineDispatcher2;
        this.f15628p = preferenceDataSource;
        this.f15629q = shortcutDataSource;
        this.f15630r = containerDataRetriever;
        this.f15631s = honeyAppWidgetHostHolder;
        this.f15632t = dataSanitizer;
        this.f15633u = deviceStatusSource;
        this.f15634v = postPositionDataSource;
        this.w = workspacePostPositionOperator;
        this.f15635x = hiddenEventOperator;
        this.f15636y = coverSyncHelper;
        this.f15637z = changeMessage;
        this.A = stkOperator;
        this.B = appTimerDataSource;
        this.C = installSessionHelper;
        this.D = coroutineScope;
        this.E = "WorkspaceRepositoryImpl";
        this.F = honeySystemSource.getPackageSource().getPackageUpdateEvent();
        this.G = honeySpaceInfo.isHomeOnlySpace();
        this.H = honeySpaceInfo.isEasySpace();
        nm.o oVar = nm.o.f18313e;
        this.J = oVar;
        this.K = oVar;
        this.L = -1;
    }

    public static final void a(q qVar, ItemData itemData, DisplayType displayType) {
        MultiDisplayPosition multiDisplayPosition;
        if (qVar.y(itemData)) {
            MultiDisplayPosition multiDisplayPosition2 = itemData.getMultiDisplayPosition();
            HoneyDataSource honeyDataSource = qVar.f15621i;
            if (multiDisplayPosition2 == null) {
                MultiDisplayPosition multiDisplayPosition3 = new MultiDisplayPosition(honeyDataSource.getNewMultiDisplayPositionId(), itemData.getId(), null, itemData.getContainerType(), 0, 0, 0, 0, 244, null);
                itemData.setMultiDisplayPosition(multiDisplayPosition3);
                honeyDataSource.insertMultiDisplayPosition(multiDisplayPosition3);
            }
            if (displayType != DisplayType.MAIN || (multiDisplayPosition = itemData.getMultiDisplayPosition()) == null) {
                return;
            }
            if (multiDisplayPosition.getContainerId() == -1) {
                ItemGroupData itemGroupData = (ItemGroupData) nm.m.I0(qVar.l());
                multiDisplayPosition.setContainerId(itemGroupData != null ? itemGroupData.getId() : -1);
                honeyDataSource.updateMultiDisplayPosition(multiDisplayPosition);
            }
        }
    }

    public static final ArrayList b(q qVar, List list) {
        String component;
        qVar.getClass();
        ArrayList arrayList = new ArrayList();
        for (ItemData itemData : m(qVar, list, false, 6)) {
            if (itemData.getType() == ItemType.APP && (component = itemData.getComponent()) != null) {
                arrayList.add(new ComponentKey(component, itemData.getProfileId()));
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    public static final Object c(q qVar, ItemData itemData, List list, ItemGroupData itemGroupData, boolean z2, DisplayType displayType, Continuation continuation) {
        f fVar;
        ItemData itemData2;
        List list2;
        ItemGroupData itemGroupData2;
        Object obj;
        DisplayType displayType2;
        q qVar2 = qVar;
        qVar.getClass();
        if (continuation instanceof f) {
            fVar = (f) continuation;
            int i6 = fVar.f15543n;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                fVar.f15543n = i6 - Integer.MIN_VALUE;
            } else {
                fVar = new f(qVar2, continuation);
            }
        } else {
            fVar = new f(qVar2, continuation);
        }
        f fVar2 = fVar;
        Object obj2 = fVar2.f15541l;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = fVar2.f15543n;
        if (i10 == 0) {
            uh.a.l0(obj2);
            AppItemCreator appItemCreator = qVar2.f15624l;
            List list3 = qVar2.J;
            List list4 = qVar2.K;
            fVar2.f15536e = qVar2;
            fVar2.f15537h = itemData;
            fVar2.f15538i = list;
            fVar2.f15539j = itemGroupData;
            fVar2.f15540k = displayType;
            fVar2.f15543n = 1;
            Object app = ItemDataExtensionKt.toApp(itemData, appItemCreator, "workspace", list3, list4, (240 & 16) != 0 ? null : null, (240 & 32) != 0 ? false : false, (240 & 64) != 0, (240 & 128) != 0 ? false : false, (240 & 256) != 0 ? false : z2, fVar2);
            if (app == coroutine_suspended) {
                return coroutine_suspended;
            }
            itemData2 = itemData;
            list2 = list;
            itemGroupData2 = itemGroupData;
            obj = app;
            displayType2 = displayType;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            DisplayType displayType3 = fVar2.f15540k;
            itemGroupData2 = fVar2.f15539j;
            list2 = fVar2.f15538i;
            itemData2 = fVar2.f15537h;
            q qVar3 = fVar2.f15536e;
            uh.a.l0(obj2);
            displayType2 = displayType3;
            qVar2 = qVar3;
            obj = obj2;
        }
        AppItem appItem = (AppItem) obj;
        mm.n nVar = mm.n.f17980a;
        if (appItem != null) {
            ComponentKey component = appItem.getComponent();
            if (IconState.Companion.isPromisedState(itemData2.getRestored()) && qVar2.J.contains(component)) {
                IconState iconState = IconState.NONE;
                itemData2.setRestored(iconState.getState());
                appItem.getIconState().postValue(iconState);
                qVar2.f15621i.updateItem(itemData2);
            }
            list2.add(new b0(appItem, itemGroupData2.getId(), qVar2.A(itemData2, displayType2), qVar2.B(itemData2, displayType2)));
        }
        return nVar;
    }

    public static final void d(q qVar, ItemData itemData, List list, ItemGroupData itemGroupData) {
        String component = itemData.getComponent();
        HoneyDataSource honeyDataSource = qVar.f15621i;
        if (component == null) {
            honeyDataSource.deleteItem(itemData, "widget has no component");
            return;
        }
        PackageSource packageSource = qVar.f15620h.getPackageSource();
        UserHandleWrapper userHandleWrapper = UserHandleWrapper.INSTANCE;
        if (packageSource.isInvalidWidget(component, userHandleWrapper.getUserHandle(itemData.getProfileId()), qVar.H)) {
            honeyDataSource.deleteItem(itemData, "widget provider info is not exist");
        } else {
            list.add(new h0(itemData.getId(), itemData.getAppWidgetId(), component, itemData.getSpanX(), itemData.getSpanY(), itemGroupData.getId(), itemData.getPositionX(), itemData.getPositionY(), userHandleWrapper.getUserHandle(itemData.getProfileId()), itemData.getRestored()));
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object e(q qVar, ItemData itemData, List list, ItemGroupData itemGroupData, DisplayType displayType, Continuation continuation) {
        j jVar;
        qVar.getClass();
        if (continuation instanceof j) {
            jVar = (j) continuation;
            int i6 = jVar.f15577n;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                jVar.f15577n = i6 - Integer.MIN_VALUE;
            } else {
                jVar = new j(qVar, continuation);
            }
        } else {
            jVar = new j(qVar, continuation);
        }
        j jVar2 = jVar;
        Object deepShortcut = jVar2.f15575l;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = jVar2.f15577n;
        if (i10 == 0) {
            uh.a.l0(deepShortcut);
            Context context = qVar.f15626n;
            ShortcutDataSource shortcutDataSource = qVar.f15629q;
            AppTimerDataSource appTimerDataSource = qVar.B;
            PackageSource packageSource = qVar.f15620h.getPackageSource();
            k kVar = new k(qVar, itemData, 0);
            jVar2.f15570e = qVar;
            jVar2.f15571h = itemData;
            jVar2.f15572i = list;
            jVar2.f15573j = itemGroupData;
            jVar2.f15574k = displayType;
            jVar2.f15577n = 1;
            deepShortcut = ItemDataExtensionKt.toDeepShortcut(itemData, context, shortcutDataSource, appTimerDataSource, packageSource, kVar, jVar2);
            if (deepShortcut != coroutine_suspended) {
            }
            return coroutine_suspended;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        displayType = jVar2.f15574k;
        itemGroupData = jVar2.f15573j;
        list = jVar2.f15572i;
        itemData = jVar2.f15571h;
        qVar = jVar2.f15570e;
        uh.a.l0(deepShortcut);
        ShortcutItem shortcutItem = (ShortcutItem) deepShortcut;
        coroutine_suspended = mm.n.f17980a;
        if (shortcutItem != null) {
            list.add(new c0(shortcutItem, itemGroupData.getId(), qVar.A(itemData, displayType), qVar.B(itemData, displayType)));
        }
        return coroutine_suspended;
    }

    /* JADX WARN: Code duplicated, block: B:170:0x02f9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:66:0x0210  */
    /* JADX WARN: Code duplicated, block: B:68:0x0218  */
    /* JADX WARN: Code duplicated, block: B:70:0x0220  */
    /* JADX WARN: Code duplicated, block: B:7:0x0024  */
    /* JADX WARN: Code duplicated, block: B:98:0x0335  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:87:0x02cf -> B:88:0x02d7). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public static final java.lang.Object f(jf.q r43, com.honeyspace.sdk.database.entity.ItemData r44, java.util.List r45, com.honeyspace.sdk.database.entity.ItemGroupData r46, boolean r47, boolean r48, com.honeyspace.sdk.database.field.DisplayType r49, kotlin.coroutines.Continuation r50) {
        /*
            Method dump skipped, instruction units count: 1507
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: jf.q.f(jf.q, com.honeyspace.sdk.database.entity.ItemData, java.util.List, com.honeyspace.sdk.database.entity.ItemGroupData, boolean, boolean, com.honeyspace.sdk.database.field.DisplayType, kotlin.coroutines.Continuation):java.lang.Object");
    }

    public static final void g(q qVar, ItemData itemData, List list, ItemGroupData itemGroupData, boolean z2, DisplayType displayType) {
        PairAppsItem pairAppsShortcut = ItemDataExtensionKt.toPairAppsShortcut(itemData, qVar.f15626n, qVar.f15620h.getPackageSource(), qVar.B, qVar.f15633u.isCoverState(z2), new k(qVar, itemData, 2));
        if (pairAppsShortcut == null) {
            return;
        }
        list.add(new e0(pairAppsShortcut, itemGroupData.getId(), qVar.A(itemData, displayType), qVar.B(itemData, displayType)));
    }

    public static final void h(q qVar, ItemData itemData, List list, ItemGroupData itemGroupData, HoneyState honeyState) {
        CopyOnWriteArrayList copyOnWriteArrayList = new CopyOnWriteArrayList();
        ContainerType containerType = ContainerType.STACK_WIDGET;
        int id2 = itemData.getId();
        HoneyDataSource honeyDataSource = qVar.f15621i;
        for (ItemData itemData2 : honeyDataSource.getHoneyData(containerType, id2)) {
            String component = itemData2.getComponent();
            if (component == null) {
                honeyDataSource.deleteItem(itemData2, "stacked widget child has no component");
            } else if (qVar.f15620h.getPackageSource().isInvalidWidget(component, UserHandleWrapper.INSTANCE.getUserHandle(itemData2.getProfileId()), qVar.H)) {
                honeyDataSource.deleteItem(itemData2, "stacked widget child is invalid");
            } else {
                copyOnWriteArrayList.add(itemData2);
            }
        }
        if (copyOnWriteArrayList.size() == 0) {
            honeyDataSource.deleteItem(itemData, "empty stacked widget in workspace");
            return;
        }
        if (copyOnWriteArrayList.size() != 1 || gi.k.d(honeyState, HomeScreen.StackedWidgetEdit.INSTANCE)) {
            list.add(new g0(itemData.getId(), itemData.getSpanX(), itemData.getSpanY(), itemGroupData.getId(), itemData.getPositionX(), itemData.getPositionY(), itemData.getRestored(), 448));
            return;
        }
        String component2 = ((ItemData) copyOnWriteArrayList.get(0)).getComponent();
        if (component2 != null) {
            h0 h0Var = new h0(((ItemData) copyOnWriteArrayList.get(0)).getId(), ((ItemData) copyOnWriteArrayList.get(0)).getAppWidgetId(), component2, itemData.getSpanX(), itemData.getSpanY(), itemGroupData.getId(), itemData.getPositionX(), itemData.getPositionY(), UserHandleWrapper.INSTANCE.getUserHandle(((ItemData) copyOnWriteArrayList.get(0)).getProfileId()), ((ItemData) copyOnWriteArrayList.get(0)).getRestored());
            qVar.D(h0Var);
            list.add(h0Var);
        }
        honeyDataSource.deleteItem(itemData, "final stacked widget in workspace");
    }

    public static ArrayList m(q qVar, List list, boolean z2, int i6) {
        HoneyDataSource honeyDataSource;
        if ((i6 & 2) != 0) {
            z2 = false;
        }
        DisplayType displayTypeO = (i6 & 4) != 0 ? qVar.o() : null;
        qVar.getClass();
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (ItemData itemData : nm.m.X0(qVar.f15630r.getAppItemDataList(HoneyType.HOTSEAT.getType(), displayTypeO))) {
            if (!z2 || !qVar.x(itemData, arrayList2)) {
                arrayList.add(itemData);
            }
        }
        Iterator it = list.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            honeyDataSource = qVar.f15621i;
            if (!zHasNext) {
                break;
            }
            for (ItemData itemData2 : honeyDataSource.getHoneyData(ContainerType.ITEM_GROUP, ((ItemGroupData) it.next()).getId())) {
                if (!z2 || !qVar.x(itemData2, arrayList2)) {
                    arrayList.add(itemData2);
                    if (itemData2.getType() == ItemType.FOLDER) {
                        for (ItemData itemData3 : honeyDataSource.getHoneyData(ContainerType.FOLDER, itemData2.getId())) {
                            if (!z2 || !qVar.x(itemData3, arrayList2)) {
                                arrayList.add(itemData3);
                            }
                        }
                    }
                }
            }
        }
        ArrayList arrayList3 = new ArrayList();
        ArrayList<ItemData> arrayList4 = new ArrayList();
        for (Object obj : arrayList) {
            if (((ItemData) obj).getType() == ItemType.APP) {
                arrayList4.add(obj);
            }
        }
        for (ItemData itemData4 : arrayList4) {
            String component = itemData4.getComponent();
            if (component != null) {
                if (qVar.K.contains(new ComponentKey(component, itemData4.getProfileId()))) {
                    arrayList3.add(itemData4);
                    honeyDataSource.deleteItem(itemData4, "Duplicated hidden item in workspace");
                }
            }
        }
        arrayList.removeAll(arrayList3);
        return arrayList;
    }

    public static int p(i0 i0Var) {
        return i0Var instanceof h0 ? i0Var.getId() : i0Var.getItem().getId();
    }

    public final int A(ItemData itemData, DisplayType displayType) {
        MultiDisplayPosition multiDisplayPosition;
        return (displayType == DisplayType.COVER && y(itemData) && (multiDisplayPosition = itemData.getMultiDisplayPosition()) != null) ? multiDisplayPosition.getPositionX() : itemData.getPositionX();
    }

    public final int B(ItemData itemData, DisplayType displayType) {
        MultiDisplayPosition multiDisplayPosition;
        return (displayType == DisplayType.COVER && y(itemData) && (multiDisplayPosition = itemData.getMultiDisplayPosition()) != null) ? multiDisplayPosition.getPositionY() : itemData.getPositionY();
    }

    public final void C(int i6, int i10, int i11, ContainerType containerType) {
        gi.k.m(containerType, "containerType");
        HoneyDataSource honeyDataSource = this.f15621i;
        ItemData honeyData = honeyDataSource.getHoneyData(i6);
        if (honeyData != null) {
            F(honeyData, null, i10, i11, containerType);
            honeyDataSource.updateItem(honeyData);
        } else {
            LogTagBuildersKt.info(this, "skip update itemData is null - " + i6);
        }
    }

    public final void D(i0 i0Var) {
        gi.k.m(i0Var, ParserConstants.TAG_ITEM);
        int iP = p(i0Var);
        HoneyDataSource honeyDataSource = this.f15621i;
        ItemData honeyData = honeyDataSource.getHoneyData(iP);
        if (honeyData == null) {
            return;
        }
        ItemGroupData honeyGroupDataById = honeyDataSource.getHoneyGroupDataById(HoneyType.PAGE.getType(), this.L, i0Var.c(), o());
        if (honeyGroupDataById == null) {
            honeyGroupDataById = w(n().size(), "update item");
        }
        F(honeyData, i0Var, honeyGroupDataById.getId(), -1, ContainerType.ITEM_GROUP);
        honeyDataSource.updateItem(honeyData);
    }

    public final void E(i0 i0Var, int i6, int i10, ContainerType containerType) {
        gi.k.m(i0Var, ParserConstants.TAG_ITEM);
        gi.k.m(containerType, "containerType");
        int iP = p(i0Var);
        HoneyDataSource honeyDataSource = this.f15621i;
        ItemData honeyData = honeyDataSource.getHoneyData(iP);
        if (honeyData != null) {
            F(honeyData, i0Var, i6, i10, containerType);
            honeyDataSource.updateItem(honeyData);
        } else {
            LogTagBuildersKt.info(this, "skip update itemData is null - " + i0Var);
        }
    }

    public final void F(ItemData itemData, i0 i0Var, int i6, int i10, ContainerType containerType) {
        MultiDisplayPosition multiDisplayPosition;
        Object obj;
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            if (y(itemData) && itemData.getMultiDisplayPosition() == null) {
                z(itemData);
                MultiDisplayPosition multiDisplayPosition2 = itemData.getMultiDisplayPosition();
                if (multiDisplayPosition2 != null) {
                    this.f15621i.insertMultiDisplayPosition(multiDisplayPosition2);
                }
            }
            if (itemData.getContainerType() == ContainerType.FOLDER && containerType == ContainerType.ITEM_GROUP) {
                Iterator it = l().iterator();
                if (it.hasNext()) {
                    Object next = it.next();
                    if (it.hasNext()) {
                        int rank = ((ItemGroupData) next).getRank();
                        do {
                            Object next2 = it.next();
                            int rank2 = ((ItemGroupData) next2).getRank();
                            if (rank < rank2) {
                                next = next2;
                                rank = rank2;
                            }
                        } while (it.hasNext());
                    }
                    obj = next;
                } else {
                    obj = null;
                }
                ItemGroupData itemGroupData = (ItemGroupData) obj;
                int id2 = itemGroupData != null ? itemGroupData.getId() : -1;
                if (I()) {
                    itemData.setContainerId(id2);
                    itemData.setPosition(-1, -1);
                } else {
                    MultiDisplayPosition multiDisplayPosition3 = itemData.getMultiDisplayPosition();
                    if (multiDisplayPosition3 != null) {
                        multiDisplayPosition3.setContainerId(id2);
                        multiDisplayPosition3.setPosition(-1, -1);
                    }
                }
            }
            if (I() && y(itemData) && containerType == ContainerType.ITEM_GROUP) {
                MultiDisplayPosition multiDisplayPosition4 = itemData.getMultiDisplayPosition();
                if (multiDisplayPosition4 != null) {
                    multiDisplayPosition4.setContainerId(i6);
                }
                if (i0Var != null && (multiDisplayPosition = itemData.getMultiDisplayPosition()) != null) {
                    multiDisplayPosition.setPosition(i0Var.d(), i0Var.e());
                }
            } else {
                itemData.setContainerId(i6);
                if (i0Var != null) {
                    itemData.setPosition(i0Var.d(), i0Var.e());
                }
            }
            MultiDisplayPosition multiDisplayPosition5 = itemData.getMultiDisplayPosition();
            if (multiDisplayPosition5 != null) {
                multiDisplayPosition5.setContainerType(containerType);
            }
        } else {
            itemData.setContainerId(i6);
            if (i0Var != null) {
                itemData.setPosition(i0Var.d(), i0Var.e());
            }
        }
        itemData.setContainerType(containerType);
        if (containerType == ContainerType.FOLDER || containerType == ContainerType.STACK_WIDGET) {
            itemData.setRank(i10);
        }
        if (i0Var instanceof SpannableItem) {
            itemData.setSpan(i0Var.getSpanX(), i0Var.getSpanY());
        }
        if (i0Var instanceof b0) {
            b0 b0Var = (b0) i0Var;
            itemData.setTitle(String.valueOf(b0Var.f16896m.getLabel().getValue()));
            itemData.setComponent(b0Var.f16896m.getComponent().toStringWithoutUserInfo());
        }
    }

    public final void G(int i6) {
        BuildersKt__Builders_commonKt.launch$default(this.D, null, null, new o(this, i6, null), 3, null);
    }

    public final void H(int i6, int i10, String str) {
        gi.k.m(str, "reason");
        HoneyDataSource honeyDataSource = this.f15621i;
        ItemGroupData honeyGroupData = honeyDataSource.getHoneyGroupData(i6);
        if (honeyGroupData != null) {
            Context context = this.f15626n;
            CoroutineScope coroutineScope = this.D;
            int id2 = honeyGroupData.getId();
            int rank = honeyGroupData.getRank();
            StringBuilder sbU = android.support.v4.media.e.u("update workspace page data ", str, " ", id2, " ");
            sbU.append(rank);
            sbU.append(" -> ");
            sbU.append(i10);
            LogTagBuildersKt.infoToFile$default(this, context, coroutineScope, sbU.toString(), null, 8, null);
            honeyGroupData.setRank(i10);
            honeyDataSource.updateItemGroup(honeyGroupData);
        }
    }

    public final boolean I() {
        return o() == DisplayType.COVER;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.E;
    }

    public final void i(i0 i0Var, String str) {
        gi.k.m(i0Var, ParserConstants.TAG_ITEM);
        int iP = p(i0Var);
        HoneyDataSource honeyDataSource = this.f15621i;
        ItemData honeyData = honeyDataSource.getHoneyData(iP);
        if (honeyData == null) {
            return;
        }
        if (this.G && (i0Var.getItem() instanceof AppItem)) {
            BaseItem item = i0Var.getItem();
            gi.k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            String packageName = ((AppItem) item).getComponent().getPackageName();
            StkOperator stkOperator = this.A;
            if (stkOperator.isStk(packageName)) {
                stkOperator.backupStkPosition(HoneyType.WORKSPACE, packageName, honeyData);
            }
        }
        honeyDataSource.deleteItem(honeyData, "(workspace) ".concat(str));
        if (honeyData.getType() == ItemType.DEEP_SHORTCUT) {
            G(honeyData.getProfileId());
        }
    }

    public final void j(int i6, String str) {
        gi.k.m(str, "reason");
        String type = HoneyType.PAGE.getType();
        int i10 = this.L;
        DisplayType displayTypeO = o();
        HoneyDataSource honeyDataSource = this.f15621i;
        ItemGroupData honeyGroupData = honeyDataSource.getHoneyGroupData(type, i10, i6, displayTypeO);
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        if (honeyGroupData != null) {
            for (ItemData itemData : honeyDataSource.getHoneyData(ContainerType.ITEM_GROUP, honeyGroupData.getId())) {
                if (itemData.getType() == ItemType.FOLDER) {
                    for (ItemData itemData2 : honeyDataSource.getHoneyData(ContainerType.FOLDER, itemData.getId())) {
                        honeyDataSource.deleteItem(itemData2, str);
                        ItemDataExtensionKt.getDeepShortcutProfileId(itemData2, linkedHashSet);
                    }
                }
                honeyDataSource.deleteItem(itemData, str);
                ItemDataExtensionKt.getDeepShortcutProfileId(itemData, linkedHashSet);
            }
            honeyDataSource.deleteItemGroup(honeyGroupData, str);
        }
        if (i6 > -1) {
            SparseIntArray sparseIntArrayN = n();
            int size = sparseIntArrayN.size();
            for (int i11 = 0; i11 < size; i11++) {
                int iKeyAt = sparseIntArrayN.keyAt(i11);
                int iValueAt = sparseIntArrayN.valueAt(i11);
                if (iKeyAt > i6) {
                    H(iValueAt, iKeyAt - 1, str);
                }
            }
        }
        Iterator it = linkedHashSet.iterator();
        while (it.hasNext()) {
            G(((Number) it.next()).intValue());
        }
    }

    public final int k() {
        if (!Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            return this.L;
        }
        ItemGroupData itemGroupData = (ItemGroupData) nm.m.I0(this.f15621i.getHoneyGroupData(HoneyType.WORKSPACE.getType(), I() ? DeviceStatusSource.Companion.getDISPLAY_MAIN() : DeviceStatusSource.Companion.getDISPLAY_COVER()));
        return itemGroupData != null ? itemGroupData.getId() : this.L;
    }

    public final List l() {
        if (!Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() || !this.G) {
            return nm.o.f18313e;
        }
        DisplayType display_main = I() ? DeviceStatusSource.Companion.getDISPLAY_MAIN() : DeviceStatusSource.Companion.getDISPLAY_COVER();
        String type = HoneyType.WORKSPACE.getType();
        HoneyDataSource honeyDataSource = this.f15621i;
        List<ItemGroupData> honeyGroupData = honeyDataSource.getHoneyGroupData(type, display_main);
        if (!honeyGroupData.isEmpty()) {
            return honeyDataSource.getHoneyGroupData(((ItemGroupData) nm.m.H0(honeyGroupData)).getId(), display_main);
        }
        throw new IllegalArgumentException("Failed requirement.".toString());
    }

    public final SparseIntArray n() {
        SparseIntArray sparseIntArray = new SparseIntArray();
        for (ItemGroupData itemGroupData : this.f15621i.getHoneyGroupData(this.L, o())) {
            if (itemGroupData.getRank() > -1) {
                sparseIntArray.put(itemGroupData.getRank(), itemGroupData.getId());
            }
        }
        return sparseIntArray;
    }

    public final DisplayType o() {
        DisplayType displayType;
        ItemGroupData honeyGroupData = this.f15621i.getHoneyGroupData(this.L);
        return (honeyGroupData == null || (displayType = honeyGroupData.getDisplayType()) == null) ? CoverSyncHelper.getCurrentDisplay$default(this.f15636y, false, 1, null) : displayType;
    }

    public final int q() {
        return this.f15621i.getNewHoneyId();
    }

    public final int r(int i6) {
        if (i6 == -1) {
            return -1;
        }
        ItemGroupData honeyGroupDataById = this.f15621i.getHoneyGroupDataById(HoneyType.PAGE.getType(), this.L, i6, o());
        if (honeyGroupDataById == null) {
            honeyGroupDataById = w(n().size(), "getPageDataId");
        }
        return honeyGroupDataById.getId();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0052  */
    public final int s(int i6, boolean z2) {
        ItemGroupData honeyGroupData;
        boolean support_foldable_cover_home = Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME();
        HoneyDataSource honeyDataSource = this.f15621i;
        if (support_foldable_cover_home) {
            DisplayType displayTypeO = o();
            CoverSyncHelper coverSyncHelper = this.f15636y;
            if (displayTypeO != coverSyncHelper.getCurrentDisplay(z2)) {
                LogTagBuildersKt.info(this, "getPageIdByRank for across container " + this.L + " " + o() + " " + coverSyncHelper.getCurrentDisplay(z2));
                honeyGroupData = honeyDataSource.getHoneyGroupData(HoneyType.PAGE.getType(), k(), i6, coverSyncHelper.getCurrentDisplay(z2));
            } else {
                honeyGroupData = honeyDataSource.getHoneyGroupData(HoneyType.PAGE.getType(), this.L, i6, o());
            }
        } else {
            honeyGroupData = honeyDataSource.getHoneyGroupData(HoneyType.PAGE.getType(), this.L, i6, o());
        }
        if (honeyGroupData != null) {
            return honeyGroupData.getId();
        }
        return -1;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0052  */
    public final int t(int i6, boolean z2) {
        ItemGroupData honeyGroupDataById;
        boolean support_foldable_cover_home = Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME();
        HoneyDataSource honeyDataSource = this.f15621i;
        if (support_foldable_cover_home) {
            DisplayType displayTypeO = o();
            CoverSyncHelper coverSyncHelper = this.f15636y;
            if (displayTypeO != coverSyncHelper.getCurrentDisplay(z2)) {
                LogTagBuildersKt.info(this, "getPageRankById for across container " + this.L + " " + o() + " " + coverSyncHelper.getCurrentDisplay(z2));
                honeyGroupDataById = honeyDataSource.getHoneyGroupDataById(HoneyType.PAGE.getType(), k(), i6, coverSyncHelper.getCurrentDisplay(z2));
            } else {
                honeyGroupDataById = honeyDataSource.getHoneyGroupDataById(HoneyType.PAGE.getType(), this.L, i6, o());
            }
        } else {
            honeyGroupDataById = honeyDataSource.getHoneyGroupDataById(HoneyType.PAGE.getType(), this.L, i6, o());
        }
        if (honeyGroupDataById != null) {
            return honeyGroupDataById.getRank();
        }
        return -1;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object u(ComponentKey componentKey, Continuation continuation) {
        e eVar;
        if (continuation instanceof e) {
            eVar = (e) continuation;
            int i6 = eVar.f15535j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                eVar.f15535j = i6 - Integer.MIN_VALUE;
            } else {
                eVar = new e(this, continuation);
            }
        } else {
            eVar = new e(this, continuation);
        }
        e eVar2 = eVar;
        Object objCreate = eVar2.f15533h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = eVar2.f15535j;
        if (i10 == 0) {
            uh.a.l0(objCreate);
            AppItemCreator appItemCreator = this.f15624l;
            int newHoneyId = this.f15621i.getNewHoneyId();
            eVar2.f15532e = this;
            eVar2.f15535j = 1;
            objCreate = appItemCreator.create(newHoneyId, null, componentKey, (24 & 8) != 0 ? false : false, (24 & 16) != 0 ? false : false, eVar2);
            if (objCreate == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            this = eVar2.f15532e;
            uh.a.l0(objCreate);
        }
        b0 b0Var = new b0((AppItem) objCreate, -1, -1, -1);
        this.v(b0Var);
        return b0Var;
    }

    public final void v(i0 i0Var) {
        ItemData itemData;
        gi.k.m(i0Var, ParserConstants.TAG_ITEM);
        boolean z2 = i0Var instanceof h0;
        HoneyDataSource honeyDataSource = this.f15621i;
        if (z2) {
            h0 h0Var = (h0) i0Var;
            itemData = new ItemData(i0Var.getId(), ItemType.WIDGET, null, null, h0Var.getComponent(), h0Var.getAppWidgetId(), null, null, null, 0, 0, h0Var.getUser().semGetIdentifier(), 0, null, i0Var.getSpanX(), i0Var.getSpanY(), 0, null, 0, 0, null, r(i0Var.c()), 0.0f, 0.0f, 0.0f, null, 0, 132069324, null);
        } else {
            if (i0Var instanceof b0) {
                b0 b0Var = (b0) i0Var;
                int id2 = b0Var.j().getId();
                ItemType itemType = ItemType.APP;
                String strValueOf = String.valueOf(b0Var.j().getLabel().getValue());
                String stringWithoutUserInfo = b0Var.j().getComponent().toStringWithoutUserInfo();
                int iR = r(i0Var.c());
                int userId = b0Var.j().getComponent().getUserId();
                ItemData honeyData = honeyDataSource.getHoneyData(i0Var.getId());
                Bitmap icon = honeyData != null ? honeyData.getIcon() : null;
                IconState value = b0Var.j().getIconState().getValue();
                if (value == null) {
                    value = IconState.NONE;
                }
                itemData = new ItemData(id2, itemType, strValueOf, null, stringWithoutUserInfo, 0, icon, null, null, 0, 0, userId, value.getState(), null, 0, 0, 0, null, 0, 0, null, iR, 0.0f, 0.0f, 0.0f, null, 0, 132114344, null);
            } else if (i0Var instanceof d0) {
                d0 d0Var = (d0) i0Var;
                int id3 = d0Var.j().getId();
                ItemType itemType2 = ItemType.FOLDER;
                String strValueOf2 = String.valueOf(d0Var.j().getLabel().getValue());
                int iR2 = r(i0Var.c());
                Integer value2 = d0Var.j().getColor().getValue();
                if (value2 == null) {
                    value2 = -1;
                }
                itemData = new ItemData(id3, itemType2, strValueOf2, null, null, 0, null, null, null, d0Var.j().getOptions(), value2.intValue(), d0Var.j().getProfileId(), 0, null, 0, 0, 0, null, 0, 0, null, iR2, 0.0f, 0.0f, 0.0f, null, 0, 132116984, null);
            } else if (i0Var instanceof e0) {
                e0 e0Var = (e0) i0Var;
                itemData = new ItemData(e0Var.j().getId(), ItemType.PAIR_APPS, String.valueOf(e0Var.j().getLabel().getValue()), e0Var.j().toString(), null, 0, null, null, null, 0, 0, 0, 0, null, 0, 0, 0, null, 0, 0, null, r(i0Var.c()), 0.0f, 0.0f, 0.0f, null, 0, 132120560, null);
            } else if (i0Var instanceof f0) {
                f0 f0Var = (f0) i0Var;
                int id4 = f0Var.j().getId();
                ItemType itemType3 = ItemType.SHORTCUT;
                String strValueOf3 = String.valueOf(f0Var.j().getLabel().getValue());
                Drawable value3 = f0Var.j().getIcon().getValue();
                itemData = new ItemData(id4, itemType3, strValueOf3, f0Var.j().toString(), null, 0, value3 != null ? BitmapUtils.INSTANCE.drawableToBitmap(value3) : null, null, null, 0, 0, f0Var.j().getUser().semGetIdentifier(), 0, null, 0, 0, 0, null, 0, 0, null, r(i0Var.c()), 0.0f, 0.0f, 0.0f, null, 0, 132118448, null);
            } else if (i0Var instanceof c0) {
                c0 c0Var = (c0) i0Var;
                int id5 = c0Var.j().getId();
                ItemType itemType4 = ItemType.DEEP_SHORTCUT;
                String strValueOf4 = String.valueOf(c0Var.j().getLabel().getValue());
                String string = c0Var.j().toString();
                int iR3 = r(i0Var.c());
                int iSemGetIdentifier = c0Var.j().getUser().semGetIdentifier();
                Drawable value4 = c0Var.j().getIcon().getValue();
                itemData = new ItemData(id5, itemType4, strValueOf4, string, null, 0, value4 != null ? BitmapUtils.INSTANCE.drawableToBitmap(value4) : null, null, null, 0, 0, iSemGetIdentifier, 0, null, 0, 0, 0, null, 0, 0, null, iR3, 0.0f, 0.0f, 0.0f, null, 0, 132118448, null);
            } else {
                if (!(i0Var instanceof g0)) {
                    throw new y();
                }
                itemData = new ItemData(i0Var.getId(), ItemType.STACKED_WIDGET, null, null, null, 0, null, null, null, Rune.Companion.getSUPPORT_STACKED_WIDGET_AUTO_ROTATION() ? 1 : 0, 0, 0, 0, null, i0Var.getSpanX(), i0Var.getSpanY(), ((g0) i0Var).getCurrentPage(), null, 0, 0, null, r(i0Var.c()), 0.0f, 0.0f, 0.0f, null, 0, 132005372, null);
            }
        }
        itemData.setPositionX(i0Var.d());
        itemData.setPositionY(i0Var.e());
        if (!Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() || itemData.getType() == ItemType.STACKED_WIDGET || itemData.getType() == ItemType.WIDGET) {
            honeyDataSource.insertItem(itemData);
            if (itemData.getType() == ItemType.DEEP_SHORTCUT) {
                G(itemData.getProfileId());
            }
            LogTagBuildersKt.infoToFile$default(this, this.f15626n, this.D, "insert workspace item " + itemData, null, 8, null);
            return;
        }
        z(itemData);
        honeyDataSource.insertItem(itemData);
        if (itemData.getType() == ItemType.DEEP_SHORTCUT) {
            G(itemData.getProfileId());
        }
        MultiDisplayPosition multiDisplayPosition = itemData.getMultiDisplayPosition();
        if (multiDisplayPosition != null) {
            honeyDataSource.insertMultiDisplayPosition(multiDisplayPosition);
        }
    }

    public final ItemGroupData w(int i6, String str) {
        HoneyDataSource honeyDataSource = this.f15621i;
        ItemGroupData itemGroupData = new ItemGroupData(honeyDataSource.getNewHoneyGroupId(), HoneyType.PAGE.getType(), this.L, null, 0, 0, i6, o(), null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32568, null);
        LogTagBuildersKt.infoToFile$default(this, this.f15626n, this.D, "insert workspace page data " + str + " " + itemGroupData, null, 8, null);
        if (i6 > -1) {
            SparseIntArray sparseIntArrayN = n();
            int size = sparseIntArrayN.size();
            for (int i10 = 0; i10 < size; i10++) {
                int iKeyAt = sparseIntArrayN.keyAt(i10);
                int iValueAt = sparseIntArrayN.valueAt(i10);
                if (iKeyAt >= i6) {
                    H(iValueAt, iKeyAt + 1, str);
                }
            }
        }
        honeyDataSource.insertItemGroup(itemGroupData);
        return itemGroupData;
    }

    public final boolean x(ItemData itemData, ArrayList arrayList) {
        ComponentKey validComponentKey$default;
        if (itemData.getType() != ItemType.APP || (validComponentKey$default = AppItemCreator.getValidComponentKey$default(this.f15624l, itemData, "[workspace] duplication check, ", this.J, this.K, false, false, 48, null)) == null) {
            return false;
        }
        if (!arrayList.contains(validComponentKey$default)) {
            arrayList.add(validComponentKey$default);
            return false;
        }
        this.f15621i.deleteItem(itemData, "duplicated item " + validComponentKey$default);
        return true;
    }

    public final boolean y(ItemData itemData) {
        return Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() && itemData.getType() != ItemType.WIDGET && itemData.getType() != ItemType.STACKED_WIDGET && this.G;
    }

    public final void z(ItemData itemData) {
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() && this.G) {
            List listL = l();
            LogTagBuildersKt.info(this, "makeNewMultiDisplayPosition : " + listL);
            boolean zI = I();
            Object next = null;
            HoneyDataSource honeyDataSource = this.f15621i;
            if (zI) {
                itemData.setMultiDisplayPosition(new MultiDisplayPosition(honeyDataSource.getNewMultiDisplayPositionId(), itemData.getId(), DeviceStatusSource.Companion.getDISPLAY_COVER(), itemData.getContainerType(), itemData.getContainerId(), itemData.getPositionX(), itemData.getPositionY(), 0, 128, null));
                Iterator it = listL.iterator();
                if (it.hasNext()) {
                    next = it.next();
                    if (it.hasNext()) {
                        int rank = ((ItemGroupData) next).getRank();
                        do {
                            Object next2 = it.next();
                            int rank2 = ((ItemGroupData) next2).getRank();
                            if (rank < rank2) {
                                next = next2;
                                rank = rank2;
                            }
                        } while (it.hasNext());
                    }
                }
                ItemGroupData itemGroupData = (ItemGroupData) next;
                itemData.setContainerId(itemGroupData != null ? itemGroupData.getId() : -1);
                itemData.setPositionX(-1);
                itemData.setPositionY(-1);
                return;
            }
            int newMultiDisplayPositionId = honeyDataSource.getNewMultiDisplayPositionId();
            int id2 = itemData.getId();
            DisplayType display_cover = DeviceStatusSource.Companion.getDISPLAY_COVER();
            ContainerType containerType = itemData.getContainerType();
            Iterator it2 = listL.iterator();
            if (it2.hasNext()) {
                next = it2.next();
                if (it2.hasNext()) {
                    int rank3 = ((ItemGroupData) next).getRank();
                    do {
                        Object next3 = it2.next();
                        int rank4 = ((ItemGroupData) next3).getRank();
                        if (rank3 < rank4) {
                            next = next3;
                            rank3 = rank4;
                        }
                    } while (it2.hasNext());
                }
            }
            ItemGroupData itemGroupData2 = (ItemGroupData) next;
            itemData.setMultiDisplayPosition(new MultiDisplayPosition(newMultiDisplayPositionId, id2, display_cover, containerType, itemGroupData2 != null ? itemGroupData2.getId() : -1, -1, -1, 0, 128, null));
        }
    }
}
