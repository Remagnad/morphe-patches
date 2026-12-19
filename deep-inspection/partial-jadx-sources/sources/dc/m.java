package dc;

import android.content.ComponentName;
import android.content.Context;
import android.os.UserHandle;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.DataSanitizer;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.AppTimerDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.sdk.source.PackageSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.HideAppsSharedEventData;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.ui.common.model.AppItemCreator;
import com.honeyspace.ui.common.model.ChangeMessage;
import com.honeyspace.ui.common.model.HiddenEventOperator;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.honeyspace.ui.common.model.ItemDataExtensionKt;
import com.honeyspace.ui.common.model.StkOperator;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class m implements gc.a, LogTag {
    public int A;
    public List B;
    public List C;
    public boolean D;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f8708e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneySystemSource f8709h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyDataSource f8710i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final IconItemDataCreator f8711j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneySpacePackageSource f8712k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final AppItemCreator f8713l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ShortcutDataSource f8714m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final HoneySpaceInfo f8715n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final PreferenceDataSource f8716o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final HiddenEventOperator f8717p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final CoverSyncHelper f8718q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final ChangeMessage f8719r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final DeviceStatusSource f8720s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final StkOperator f8721t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final DataSanitizer f8722u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final AppTimerDataSource f8723v;
    public final CoroutineScope w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final HoneySharedData f8724x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final String f8725y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final Flow f8726z;

    @Inject
    public m(@ApplicationContext Context context, HoneySystemSource honeySystemSource, HoneyDataSource honeyDataSource, IconItemDataCreator iconItemDataCreator, HoneySpacePackageSource honeySpacePackageSource, AppItemCreator appItemCreator, ShortcutDataSource shortcutDataSource, HoneySpaceInfo honeySpaceInfo, PreferenceDataSource preferenceDataSource, HiddenEventOperator<fc.c> hiddenEventOperator, CoverSyncHelper coverSyncHelper, ChangeMessage changeMessage, DeviceStatusSource deviceStatusSource, StkOperator stkOperator, DataSanitizer dataSanitizer, AppTimerDataSource appTimerDataSource, CoroutineScope coroutineScope, HoneySharedData honeySharedData) {
        gi.k.m(context, "context");
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(honeyDataSource, "honeyDataSource");
        gi.k.m(iconItemDataCreator, "iconItemDataCreator");
        gi.k.m(honeySpacePackageSource, "honeySpacePackageSource");
        gi.k.m(appItemCreator, "appItemCreator");
        gi.k.m(shortcutDataSource, "shortcutDataSource");
        gi.k.m(honeySpaceInfo, "spaceInfo");
        gi.k.m(preferenceDataSource, "preferenceDataSource");
        gi.k.m(hiddenEventOperator, "hiddenEventOperator");
        gi.k.m(coverSyncHelper, "coverSyncHelper");
        gi.k.m(changeMessage, "changeMessage");
        gi.k.m(deviceStatusSource, "deviceStatusSource");
        gi.k.m(stkOperator, "stkOperator");
        gi.k.m(dataSanitizer, "dataSanitizer");
        gi.k.m(appTimerDataSource, "appTimerDataSource");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(honeySharedData, "honeySharedData");
        this.f8708e = context;
        this.f8709h = honeySystemSource;
        this.f8710i = honeyDataSource;
        this.f8711j = iconItemDataCreator;
        this.f8712k = honeySpacePackageSource;
        this.f8713l = appItemCreator;
        this.f8714m = shortcutDataSource;
        this.f8715n = honeySpaceInfo;
        this.f8716o = preferenceDataSource;
        this.f8717p = hiddenEventOperator;
        this.f8718q = coverSyncHelper;
        this.f8719r = changeMessage;
        this.f8720s = deviceStatusSource;
        this.f8721t = stkOperator;
        this.f8722u = dataSanitizer;
        this.f8723v = appTimerDataSource;
        this.w = coroutineScope;
        this.f8724x = honeySharedData;
        this.f8725y = "HotseatRepositoryImpl";
        this.f8726z = honeySystemSource.getPackageSource().getPackageUpdateEvent();
        this.A = -1;
        this.B = new ArrayList();
        this.C = nm.o.f18313e;
    }

    public final void a(fc.i iVar, String str) {
        gi.k.m(iVar, ParserConstants.TAG_ITEM);
        int id2 = iVar.b().getId();
        HoneyDataSource honeyDataSource = this.f8710i;
        ItemData honeyData = honeyDataSource.getHoneyData(id2);
        if (honeyData == null) {
            return;
        }
        if (this.f8715n.isHomeOnlySpace() && (iVar.b() instanceof AppItem)) {
            IconItem iconItemB = iVar.b();
            gi.k.k(iconItemB, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            String packageName = ((AppItem) iconItemB).getComponent().getPackageName();
            StkOperator stkOperator = this.f8721t;
            if (stkOperator.isStk(packageName)) {
                stkOperator.backupStkPosition(HoneyType.HOTSEAT, packageName, honeyData);
            }
        }
        honeyDataSource.deleteItem(honeyData, "(Hotseat) ".concat(str));
        if (honeyData.getType() == ItemType.DEEP_SHORTCUT) {
            BuildersKt__Builders_commonKt.launch$default(this.w, null, null, new l(this, honeyData.getProfileId(), null), 3, null);
        }
    }

    public final List b() {
        if (!Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() || !this.f8715n.isHomeOnlySpace()) {
            return nm.o.f18313e;
        }
        DisplayType displayTypeC = c();
        DisplayType displayType = DisplayType.COVER;
        if (displayTypeC == displayType) {
            displayType = DisplayType.MAIN;
        }
        String type = HoneyType.WORKSPACE.getType();
        HoneyDataSource honeyDataSource = this.f8710i;
        List<ItemGroupData> honeyGroupData = honeyDataSource.getHoneyGroupData(type, displayType);
        if (true ^ honeyGroupData.isEmpty()) {
            return honeyDataSource.getHoneyGroupData(((ItemGroupData) nm.m.H0(honeyGroupData)).getId(), displayType);
        }
        throw new IllegalArgumentException("Failed requirement.".toString());
    }

    public final DisplayType c() {
        DisplayType displayType;
        ItemGroupData honeyGroupData = this.f8710i.getHoneyGroupData(this.A);
        return (honeyGroupData == null || (displayType = honeyGroupData.getDisplayType()) == null) ? CoverSyncHelper.getCurrentDisplay$default(this.f8718q, false, 1, null) : displayType;
    }

    /* JADX WARN: Code duplicated, block: B:47:0x0109  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object d(int i6, Continuation continuation) {
        d dVar;
        ArrayList arrayList;
        ArrayList arrayList2;
        if (continuation instanceof d) {
            dVar = (d) continuation;
            int i10 = dVar.f8651j;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                dVar.f8651j = i10 - Integer.MIN_VALUE;
            } else {
                dVar = new d(this, continuation);
            }
        } else {
            dVar = new d(this, continuation);
        }
        Object obj = dVar.f8649h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = dVar.f8651j;
        if (i11 == 0) {
            uh.a.l0(obj);
            HoneyDataSource honeyDataSource = this.f8710i;
            ItemData honeyData = honeyDataSource.getHoneyData(i6);
            if (honeyData != null) {
                HoneySpacePackageSource honeySpacePackageSource = this.f8712k;
                this.B = nm.m.X0(honeySpacePackageSource.getActiveItems());
                this.C = honeySpacePackageSource.getHiddenItems();
                arrayList = new ArrayList();
                int i12 = a.f8637a[honeyData.getType().ordinal()];
                if (i12 == 1) {
                    dVar.f8648e = arrayList;
                    dVar.f8651j = 1;
                    if (j(honeyData, arrayList, false, false, c(), dVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else if (i12 != 2) {
                    int i13 = 4;
                    if (i12 == 3) {
                        DisplayType displayTypeC = c();
                        ShortcutItem shortcut = ItemDataExtensionKt.toShortcut(honeyData, this.f8708e, new j(this, honeyData, i13));
                        if (shortcut != null) {
                            arrayList.add(new fc.h(shortcut, f(honeyData, false, displayTypeC)));
                        }
                    } else if (i12 == 4) {
                        dVar.f8648e = arrayList;
                        dVar.f8651j = 3;
                        if (k(honeyData, arrayList, false, c(), dVar) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    } else {
                        if (i12 != 5) {
                            honeyDataSource.deleteItem(honeyData, "invalid hotseat item, id : " + honeyData.getId() + " / type : " + honeyData.getType());
                            return null;
                        }
                        m(honeyData, arrayList, false, c());
                    }
                    if (arrayList.size() != 0) {
                        return arrayList.get(0);
                    }
                } else {
                    int i14 = this.A;
                    dVar.f8648e = arrayList;
                    dVar.f8651j = 2;
                    if (l(honeyData, arrayList, i14, false, false, c(), dVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                arrayList2 = arrayList;
            }
            return null;
        }
        if (i11 != 1 && i11 != 2 && i11 != 3) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        arrayList2 = dVar.f8648e;
        uh.a.l0(obj);
        arrayList = arrayList2;
        if (arrayList.size() != 0) {
            return arrayList.get(0);
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object e(ComponentName componentName, UserHandle userHandle, Continuation continuation) {
        e eVar;
        if (continuation instanceof e) {
            eVar = (e) continuation;
            int i6 = eVar.f8656k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                eVar.f8656k = i6 - Integer.MIN_VALUE;
            } else {
                eVar = new e(this, continuation);
            }
        } else {
            eVar = new e(this, continuation);
        }
        e eVar2 = eVar;
        Object objI = eVar2.f8654i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = eVar2.f8656k;
        if (i10 == 0) {
            uh.a.l0(objI);
            List honeyData = this.f8710i.getHoneyData(ContainerType.ITEM_GROUP, this.A);
            int i11 = this.A;
            eVar2.f8652e = componentName;
            eVar2.f8653h = userHandle;
            eVar2.f8656k = 1;
            objI = i(honeyData, false, false, i11, eVar2);
            if (objI == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            userHandle = eVar2.f8653h;
            componentName = eVar2.f8652e;
            uh.a.l0(objI);
        }
        ArrayList arrayList = new ArrayList();
        for (fc.i iVar : (List) objI) {
            if (iVar instanceof fc.c) {
                fc.c cVar = (fc.c) iVar;
                if (gi.k.d(cVar.f10975j.getComponent().getComponentName().getPackageName(), componentName != null ? componentName.getPackageName() : null) && cVar.f10975j.getComponent().getUser().equals(userHandle)) {
                    arrayList.add(iVar);
                }
            }
        }
        return arrayList;
    }

    public final int f(ItemData itemData, boolean z2, DisplayType displayType) {
        MultiDisplayPosition multiDisplayPosition;
        return (!(((!z2 && displayType == DisplayType.COVER && this.f8715n.isHomeOnlySpace()) || (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() && z2 && this.f8718q.isCoverMainSyncEnabled())) && itemData.getContainerType() != ContainerType.FOLDER) || (multiDisplayPosition = itemData.getMultiDisplayPosition()) == null) ? itemData.getRank() : multiDisplayPosition.getRank();
    }

    /* JADX WARN: Code duplicated, block: B:30:0x009b  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object g(ComponentName componentName, UserHandle userHandle, Continuation continuation) {
        f fVar;
        Object obj;
        Object next;
        boolean z2;
        if (continuation instanceof f) {
            fVar = (f) continuation;
            int i6 = fVar.f8661k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                fVar.f8661k = i6 - Integer.MIN_VALUE;
            } else {
                fVar = new f(this, continuation);
            }
        } else {
            fVar = new f(this, continuation);
        }
        f fVar2 = fVar;
        Object objI = fVar2.f8659i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = fVar2.f8661k;
        if (i10 == 0) {
            uh.a.l0(objI);
            List honeyData = this.f8710i.getHoneyData(ContainerType.ITEM_GROUP, this.A);
            int i11 = this.A;
            fVar2.f8657e = componentName;
            fVar2.f8658h = userHandle;
            fVar2.f8661k = 1;
            objI = i(honeyData, false, false, i11, fVar2);
            if (objI == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            userHandle = fVar2.f8658h;
            componentName = fVar2.f8657e;
            uh.a.l0(objI);
        }
        Iterator it = ((List) objI).iterator();
        do {
            obj = null;
            if (it.hasNext()) {
                next = it.next();
                fc.i iVar = (fc.i) next;
                if (iVar instanceof fc.c) {
                    fc.c cVar = (fc.c) iVar;
                    if (gi.k.d(cVar.f10975j.getComponent().getComponentName().getPackageName(), componentName != null ? componentName.getPackageName() : null) && cVar.f10975j.getComponent().getUser().equals(userHandle)) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                } else {
                    z2 = false;
                }
            }
            return (fc.i) obj;
        } while (!z2);
        obj = next;
        return (fc.i) obj;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f8725y;
    }

    public final int h(int i6, fc.i iVar) {
        gi.k.m(iVar, ParserConstants.TAG_ITEM);
        ItemData itemDataK1 = hi.a.k1(iVar, iVar.b().getId(), i6);
        if (itemDataK1 == null) {
            return -1;
        }
        HoneyDataSource honeyDataSource = this.f8710i;
        honeyDataSource.insertItem(itemDataK1);
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() && this.f8715n.isHomeOnlySpace()) {
            n(itemDataK1);
            MultiDisplayPosition multiDisplayPosition = itemDataK1.getMultiDisplayPosition();
            if (multiDisplayPosition != null) {
                honeyDataSource.insertMultiDisplayPosition(multiDisplayPosition);
            }
        }
        if (iVar instanceof fc.e) {
            BuildersKt__Builders_commonKt.launch$default(this.w, null, null, new l(this, ((fc.e) iVar).e().getUser().semGetIdentifier(), null), 3, null);
        }
        return itemDataK1.getId();
    }

    /* JADX WARN: Code duplicated, block: B:25:0x00b1  */
    /* JADX WARN: Code duplicated, block: B:28:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:30:0x00d2  */
    /* JADX WARN: Code duplicated, block: B:32:0x00f2  */
    /* JADX WARN: Code duplicated, block: B:35:0x0108 A[LOOP:0: B:33:0x0102->B:35:0x0108, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:36:0x0114  */
    /* JADX WARN: Code duplicated, block: B:38:0x0122 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:39:0x0124  */
    /* JADX WARN: Code duplicated, block: B:52:0x018c  */
    /* JADX WARN: Code duplicated, block: B:55:0x019e  */
    /* JADX WARN: Code duplicated, block: B:60:0x01d6  */
    /* JADX WARN: Code duplicated, block: B:62:0x01fc A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:50:0x017c -> B:51:0x0188). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:56:0x01aa -> B:66:0x0215). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object i(java.util.List r38, boolean r39, boolean r40, int r41, kotlin.coroutines.Continuation r42) {
        /*
            Method dump skipped, instruction units count: 657
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: dc.m.i(java.util.List, boolean, boolean, int, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    public final Object j(ItemData itemData, List list, boolean z2, boolean z3, DisplayType displayType, Continuation continuation) {
        h hVar;
        List list2;
        DisplayType displayType2;
        Object obj;
        boolean z9;
        m mVar = this;
        ItemData itemData2 = itemData;
        if (continuation instanceof h) {
            hVar = (h) continuation;
            int i6 = hVar.f8680n;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                hVar.f8680n = i6 - Integer.MIN_VALUE;
            } else {
                hVar = new h(mVar, continuation);
            }
        } else {
            hVar = new h(mVar, continuation);
        }
        h hVar2 = hVar;
        Object obj2 = hVar2.f8678l;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = hVar2.f8680n;
        if (i10 == 0) {
            uh.a.l0(obj2);
            if (mVar.D) {
                String component = itemData.getComponent();
                ChangeMessage.Companion companion = ChangeMessage.Companion;
                if (dn.n.k0(component, companion.getCOMPONENT_NAME_SM(), false)) {
                    LogTagBuildersKt.info(mVar, "changeMessage(), component change from SM to AM");
                    itemData2.setComponent(companion.getCOMPONENT_NAME_AM());
                    mVar.f8710i.updateItem(itemData2);
                }
            }
            AppItemCreator appItemCreator = mVar.f8713l;
            List list3 = mVar.B;
            List list4 = mVar.C;
            hVar2.f8673e = mVar;
            hVar2.f8674h = itemData2;
            hVar2.f8675i = list;
            hVar2.f8676j = displayType;
            hVar2.f8677k = z3;
            hVar2.f8680n = 1;
            Object app = ItemDataExtensionKt.toApp(itemData, appItemCreator, ParserConstants.TAG_HOTSEAT, list3, list4, (240 & 16) != 0 ? null : null, (240 & 32) != 0 ? false : false, (240 & 64) != 0, (240 & 128) != 0 ? false : false, (240 & 256) != 0 ? false : z2, hVar2);
            if (app == coroutine_suspended) {
                return coroutine_suspended;
            }
            list2 = list;
            displayType2 = displayType;
            obj = app;
            z9 = z3;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            boolean z10 = hVar2.f8677k;
            displayType2 = hVar2.f8676j;
            list2 = hVar2.f8675i;
            ItemData itemData3 = hVar2.f8674h;
            m mVar2 = hVar2.f8673e;
            uh.a.l0(obj2);
            itemData2 = itemData3;
            obj = obj2;
            z9 = z10;
            mVar = mVar2;
        }
        AppItem appItem = (AppItem) obj;
        mm.n nVar = mm.n.f17980a;
        if (appItem == null) {
            return nVar;
        }
        if (IconState.Companion.isPromisedState(itemData2.getRestored()) && mVar.B.contains(appItem.getComponent())) {
            IconState iconState = IconState.NONE;
            itemData2.setRestored(iconState.getState());
            appItem.getIconState().postValue(iconState);
            mVar.f8710i.updateItem(itemData2);
        }
        list2.add(new fc.c(appItem, mVar.f(itemData2, z9, displayType2)));
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object k(ItemData itemData, List list, boolean z2, DisplayType displayType, Continuation continuation) {
        i iVar;
        if (continuation instanceof i) {
            iVar = (i) continuation;
            int i6 = iVar.f8688n;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                iVar.f8688n = i6 - Integer.MIN_VALUE;
            } else {
                iVar = new i(this, continuation);
            }
        } else {
            iVar = new i(this, continuation);
        }
        i iVar2 = iVar;
        Object deepShortcut = iVar2.f8686l;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = iVar2.f8688n;
        if (i10 == 0) {
            uh.a.l0(deepShortcut);
            Context context = this.f8708e;
            ShortcutDataSource shortcutDataSource = this.f8714m;
            AppTimerDataSource appTimerDataSource = this.f8723v;
            PackageSource packageSource = this.f8709h.getPackageSource();
            j jVar = new j(this, itemData, 0);
            iVar2.f8681e = this;
            iVar2.f8682h = itemData;
            iVar2.f8683i = list;
            iVar2.f8684j = displayType;
            iVar2.f8685k = z2;
            iVar2.f8688n = 1;
            deepShortcut = ItemDataExtensionKt.toDeepShortcut(itemData, context, shortcutDataSource, appTimerDataSource, packageSource, jVar, iVar2);
            if (deepShortcut == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            z2 = iVar2.f8685k;
            displayType = iVar2.f8684j;
            list = iVar2.f8683i;
            itemData = iVar2.f8682h;
            this = iVar2.f8681e;
            uh.a.l0(deepShortcut);
        }
        ShortcutItem shortcutItem = (ShortcutItem) deepShortcut;
        mm.n nVar = mm.n.f17980a;
        if (shortcutItem == null) {
            return nVar;
        }
        list.add(new fc.e(shortcutItem, this.f(itemData, z2, displayType)));
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:152:0x0223 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:153:0x029b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:154:0x029b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:157:0x029f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:56:0x01b7  */
    /* JADX WARN: Code duplicated, block: B:58:0x01bf  */
    /* JADX WARN: Code duplicated, block: B:60:0x01c8  */
    /* JADX WARN: Code duplicated, block: B:63:0x01df  */
    /* JADX WARN: Code duplicated, block: B:65:0x01e2  */
    /* JADX WARN: Code duplicated, block: B:67:0x01e5  */
    /* JADX WARN: Code duplicated, block: B:69:0x01e8  */
    /* JADX WARN: Code duplicated, block: B:70:0x01f3  */
    /* JADX WARN: Code duplicated, block: B:72:0x0208 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:74:0x020d  */
    /* JADX WARN: Code duplicated, block: B:7:0x0021  */
    /* JADX WARN: Code duplicated, block: B:80:0x0266 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:81:0x0267  */
    /* JADX WARN: Code duplicated, block: B:85:0x028b  */
    /* JADX WARN: Code duplicated, block: B:91:0x02db A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:92:0x02dc  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:81:0x0267 -> B:82:0x0279). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object l(com.honeyspace.sdk.database.entity.ItemData r45, java.util.List r46, int r47, boolean r48, boolean r49, com.honeyspace.sdk.database.field.DisplayType r50, kotlin.coroutines.Continuation r51) {
        /*
            Method dump skipped, instruction units count: 1189
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: dc.m.l(com.honeyspace.sdk.database.entity.ItemData, java.util.List, int, boolean, boolean, com.honeyspace.sdk.database.field.DisplayType, kotlin.coroutines.Continuation):java.lang.Object");
    }

    public final void m(ItemData itemData, List list, boolean z2, DisplayType displayType) {
        PairAppsItem pairAppsShortcut = ItemDataExtensionKt.toPairAppsShortcut(itemData, this.f8708e, this.f8709h.getPackageSource(), this.f8723v, this.f8720s.isCoverState(true) && !z2, new j(this, itemData, 3));
        if (pairAppsShortcut == null) {
            return;
        }
        list.add(new fc.g(pairAppsShortcut, f(itemData, z2, displayType)));
    }

    public final void n(ItemData itemData) {
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() && this.f8715n.isHomeOnlySpace()) {
            List listB = b();
            LogTagBuildersKt.info(this, "makeNewMultiDisplayPosition : " + listB);
            boolean z2 = c() == DisplayType.COVER;
            Object next = null;
            HoneyDataSource honeyDataSource = this.f8710i;
            if (z2) {
                itemData.setMultiDisplayPosition(new MultiDisplayPosition(honeyDataSource.getNewMultiDisplayPositionId(), itemData.getId(), DeviceStatusSource.Companion.getDISPLAY_COVER(), itemData.getContainerType(), itemData.getContainerId(), 0, 0, itemData.getRank(), 96, null));
                Iterator it = listB.iterator();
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
                return;
            }
            int newMultiDisplayPositionId = honeyDataSource.getNewMultiDisplayPositionId();
            int id2 = itemData.getId();
            DisplayType display_cover = DeviceStatusSource.Companion.getDISPLAY_COVER();
            ContainerType containerType = itemData.getContainerType();
            Iterator it2 = listB.iterator();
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
            itemData.setMultiDisplayPosition(new MultiDisplayPosition(newMultiDisplayPositionId, id2, display_cover, containerType, itemGroupData2 != null ? itemGroupData2.getId() : -1, 0, 0, 0, 224, null));
        }
    }

    public final Object o(HiddenType hiddenType, List list, ContinuationImpl continuationImpl) {
        Object objEmit;
        MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f8724x, "HideApps");
        return (event == null || (objEmit = event.emit(new HideAppsSharedEventData(hiddenType, new ArrayList(), list), continuationImpl)) != IntrinsicsKt.getCOROUTINE_SUSPENDED()) ? mm.n.f17980a : objEmit;
    }

    public final void p(fc.i iVar, int i6, int i10, ContainerType containerType) {
        gi.k.m(iVar, ParserConstants.TAG_ITEM);
        gi.k.m(containerType, "containerType");
        int id2 = iVar.b().getId();
        HoneyDataSource honeyDataSource = this.f8710i;
        ItemData honeyData = honeyDataSource.getHoneyData(id2);
        if (honeyData != null) {
            q(honeyData, iVar, i6, i10, containerType);
            honeyDataSource.updateItem(honeyData);
        } else {
            LogTagBuildersKt.info(this, "skip update itemData is null - " + iVar);
        }
    }

    /* JADX WARN: Code duplicated, block: B:65:0x00d2  */
    public final void q(ItemData itemData, fc.i iVar, int i6, int i10, ContainerType containerType) {
        DisplayType currentDisplay$default;
        Object next;
        if (i10 == -1) {
            i10 = iVar != null ? iVar.c() : 0;
        }
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() && this.f8715n.isHomeOnlySpace()) {
            MultiDisplayPosition multiDisplayPosition = itemData.getMultiDisplayPosition();
            HoneyDataSource honeyDataSource = this.f8710i;
            if (multiDisplayPosition == null) {
                n(itemData);
                MultiDisplayPosition multiDisplayPosition2 = itemData.getMultiDisplayPosition();
                if (multiDisplayPosition2 != null) {
                    honeyDataSource.insertMultiDisplayPosition(multiDisplayPosition2);
                }
            }
            if (itemData.getContainerType() == ContainerType.FOLDER && containerType == ContainerType.ITEM_GROUP) {
                Iterator it = b().iterator();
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
                } else {
                    next = null;
                }
                ItemGroupData itemGroupData = (ItemGroupData) next;
                int id2 = itemGroupData != null ? itemGroupData.getId() : -1;
                if (c() == DisplayType.COVER) {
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
            if (containerType != ContainerType.ITEM_GROUP) {
                itemData.setContainerId(i6);
                itemData.setRank(i10);
            } else {
                ItemGroupData honeyGroupData = honeyDataSource.getHoneyGroupData(i6);
                if (honeyGroupData == null || (currentDisplay$default = honeyGroupData.getDisplayType()) == null) {
                    currentDisplay$default = CoverSyncHelper.getCurrentDisplay$default(this.f8718q, false, 1, null);
                }
                if (currentDisplay$default == DisplayType.COVER) {
                    MultiDisplayPosition multiDisplayPosition4 = itemData.getMultiDisplayPosition();
                    if (multiDisplayPosition4 != null) {
                        multiDisplayPosition4.setContainerId(i6);
                    }
                    MultiDisplayPosition multiDisplayPosition5 = itemData.getMultiDisplayPosition();
                    if (multiDisplayPosition5 != null) {
                        multiDisplayPosition5.setRank(i10);
                    }
                } else {
                    itemData.setContainerId(i6);
                    itemData.setRank(i10);
                }
            }
            MultiDisplayPosition multiDisplayPosition6 = itemData.getMultiDisplayPosition();
            if (multiDisplayPosition6 != null) {
                multiDisplayPosition6.setContainerType(containerType);
            }
        } else {
            itemData.setRank(i10);
            itemData.setContainerId(i6);
        }
        itemData.setContainerType(containerType);
        if (iVar instanceof fc.c) {
            itemData.setComponent(((fc.c) iVar).f10975j.getComponent().toStringWithoutUserInfo());
        }
    }
}
