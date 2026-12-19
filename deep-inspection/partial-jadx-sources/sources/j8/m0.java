package j8;

import android.content.ComponentName;
import android.content.Context;
import android.graphics.Bitmap;
import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.data.db.SpaceDB;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.folderlock.LockOperator;
import com.honeyspace.ui.common.iconview.FolderIconSupplier;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.model.StatusLoggingHelper;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderSharedViewModel;
import com.samsung.android.lib.episode.EternalContract;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class m0 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f15036e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f15037h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f15038i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Object f15039j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Object f15040k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Object f15041l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Object f15042m;

    public m0(Context context) {
        gi.k.m(context, "context");
        this.f15036e = context;
        this.f15038i = "SecondRestoreOperation";
        f3.b0 b0VarR = k9.c.r(context, SpaceDB.class, "OneUI.db");
        b0VarR.b();
        SpaceDB spaceDB = (SpaceDB) b0VarR.a();
        this.f15039j = spaceDB;
        f3.b0 b0VarR2 = k9.c.r(context, SpaceDB.class, "HomeOnly.db");
        b0VarR2.b();
        SpaceDB spaceDB2 = (SpaceDB) b0VarR2.a();
        this.f15040k = spaceDB2;
        f3.b0 b0VarR3 = k9.c.r(context, SpaceDB.class, "Easy.db");
        b0VarR3.b();
        SpaceDB spaceDB3 = (SpaceDB) b0VarR3.a();
        this.f15041l = spaceDB3;
        this.f15037h = uh.a.P(spaceDB, spaceDB2, spaceDB3);
    }

    public static String c(ComponentName componentName) {
        return com.honeyspace.ui.common.parser.a.k(componentName.getPackageName(), ",", componentName.getClassName());
    }

    public static void d(m0 m0Var, String str, int i6, String str2, int i10) {
        if ((i10 & 2) != 0) {
            i6 = -1;
        }
        int i11 = i6;
        if ((i10 & 4) != 0) {
            str2 = "";
        }
        SALogging.insertStatusLog$default((SALogging) ((mm.d) m0Var.f15042m).getValue(), m0Var.f15036e, str, i11, str2, false, 16, null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static void g(m0 m0Var, int i6, String str, Bitmap bitmap) {
        Object obj = m0Var.f15040k;
        String str2 = (String) ((hb.i0) obj).f13095v.getValue();
        if (str2 == null) {
            str2 = "";
        }
        String str3 = str2;
        ObservableArrayList observableArrayList = ((hb.i0) obj).f13073k;
        ArrayList arrayList = new ArrayList(cn.n.u0(observableArrayList, 10));
        Iterator<T> it = observableArrayList.iterator();
        while (it.hasNext()) {
            arrayList.add(((cb.n) it.next()).c().getPackageName());
        }
        m0Var.f(i6, str, bitmap, str3, arrayList);
    }

    public static void h(bb.g gVar, boolean z2, um.c cVar) {
        if (gVar != null) {
            FolderIconView folderIconView = gVar.f3688e;
            x0.h iconSupplier = folderIconView.getIconSupplier();
            FolderIconSupplier folderIconSupplier = iconSupplier instanceof FolderIconSupplier ? (FolderIconSupplier) iconSupplier : null;
            if (folderIconSupplier != null && folderIconSupplier.getLocked() == z2) {
                return;
            }
            x0.h iconSupplier2 = folderIconView.getIconSupplier();
            FolderIconSupplier folderIconSupplier2 = iconSupplier2 instanceof FolderIconSupplier ? (FolderIconSupplier) iconSupplier2 : null;
            if (folderIconSupplier2 != null) {
                folderIconSupplier2.setLocked(z2);
            }
            cVar.invoke(gVar.f3689h);
        }
    }

    public final void a() {
        BuildersKt__Builders_commonKt.launch$default((CoroutineScope) this.f15037h, (CoroutineDispatcher) this.f15042m, null, new eb.y0(this, null), 2, null);
    }

    public final void b(DisplayType displayType) throws Throwable {
        gi.k.m(displayType, "displayType");
        LogTagBuildersKt.info(this, "Execute secondRestoreOperation for " + displayType);
        Context context = this.f15036e;
        this.f15042m = new g1(context, displayType);
        for (SpaceDB spaceDB : (List) this.f15037h) {
            ArrayList arrayListK = spaceDB.r().k();
            if (!arrayListK.isEmpty()) {
                ArrayList arrayList = new ArrayList();
                Iterator it = arrayListK.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        break;
                    }
                    Object next = it.next();
                    if (((ItemData) next).getType() == ItemType.APP) {
                        arrayList.add(next);
                    }
                }
                ArrayList<ItemData> arrayList2 = new ArrayList();
                for (Object obj : arrayList) {
                    if (BnrUtils.INSTANCE.needKeepDummyItem(context, ((ItemData) obj).getComponent())) {
                        arrayList2.add(obj);
                    }
                }
                for (ItemData itemData : arrayList2) {
                    itemData.setRestored(IconState.NONE.getState());
                    spaceDB.r().o(itemData);
                    LogTagBuildersKt.info(this, "restore app: " + itemData);
                }
                BnrUtils.INSTANCE.resetKeepDummyList(context);
                ArrayList<ItemData> arrayList3 = new ArrayList();
                for (Object obj2 : arrayListK) {
                    ItemData itemData2 = (ItemData) obj2;
                    if (itemData2.getType() == ItemType.SHORTCUT || itemData2.getType() == ItemType.DEEP_SHORTCUT) {
                        arrayList3.add(obj2);
                    }
                }
                for (ItemData itemData3 : arrayList3) {
                    itemData3.setRestored(IconState.NONE.getState());
                    if (itemData3.getType() == ItemType.DEEP_SHORTCUT) {
                        itemData3.setIcon(null);
                    }
                    spaceDB.r().o(itemData3);
                    LogTagBuildersKt.info(this, "restore shortcut : " + itemData3);
                }
                ArrayList<ItemData> arrayList4 = new ArrayList();
                for (Object obj3 : arrayListK) {
                    if (((ItemData) obj3).getType() == ItemType.PAIR_APPS) {
                        arrayList4.add(obj3);
                    }
                }
                for (ItemData itemData4 : arrayList4) {
                    itemData4.setRestored(IconState.NONE.getState());
                    spaceDB.r().o(itemData4);
                    LogTagBuildersKt.info(this, "restore pairApps : " + itemData4);
                }
                ArrayList arrayListJ = spaceDB.r().j(spaceDB.r().f(HoneyType.WORKSPACE.getType(), displayType), displayType);
                ArrayList arrayList5 = new ArrayList(cn.n.u0(arrayListJ, 10));
                Iterator it2 = arrayListJ.iterator();
                while (it2.hasNext()) {
                    arrayList5.add(Integer.valueOf(((ItemGroupData) it2.next()).getId()));
                }
                ArrayList<ItemData> arrayList6 = new ArrayList();
                for (Object obj4 : arrayListK) {
                    ItemData itemData5 = (ItemData) obj4;
                    if (arrayList5.contains(Integer.valueOf(itemData5.getContainerId())) && (itemData5.getType() == ItemType.WIDGET || itemData5.getType() == ItemType.STACKED_WIDGET)) {
                        arrayList6.add(obj4);
                    }
                }
                for (ItemData itemData6 : arrayList6) {
                    int i6 = l0.f15035a[itemData6.getType().ordinal()];
                    if (i6 == 1) {
                        e(itemData6, spaceDB);
                        LogTagBuildersKt.info(this, "restore widget : " + itemData6);
                    } else if (i6 == 2) {
                        ArrayList arrayListK2 = spaceDB.r().k();
                        ArrayList<ItemData> arrayList7 = new ArrayList();
                        for (Object obj5 : arrayListK2) {
                            ItemData itemData7 = (ItemData) obj5;
                            if (itemData7.getType() == ItemType.WIDGET && itemData7.getContainerId() == itemData6.getId()) {
                                arrayList7.add(obj5);
                            }
                        }
                        for (ItemData itemData8 : arrayList7) {
                            e(itemData8, spaceDB);
                            LogTagBuildersKt.info(this, "restore internalWidget : " + itemData8);
                        }
                        itemData6.setRestored(IconState.NONE.getState());
                        spaceDB.r().o(itemData6);
                        LogTagBuildersKt.info(this, "restore stackedWidget : " + itemData6);
                    }
                }
            }
        }
    }

    public final void e(ItemData itemData, SpaceDB spaceDB) {
        int appWidgetId = itemData.getAppWidgetId();
        g1 g1Var = (g1) this.f15042m;
        if (g1Var == null) {
            gi.k.Z("widgetRestoreHelper");
            throw null;
        }
        int iB = g1Var.b(appWidgetId);
        String component = itemData.getComponent();
        ComponentName componentNameUnflattenFromString = component != null ? ComponentName.unflattenFromString(component) : null;
        if (componentNameUnflattenFromString == null) {
            componentNameUnflattenFromString = new ComponentName("", "");
        }
        g1 g1Var2 = (g1) this.f15042m;
        if (g1Var2 == null) {
            gi.k.Z("widgetRestoreHelper");
            throw null;
        }
        g1Var2.a(appWidgetId, iB, componentNameUnflattenFromString);
        itemData.setAppWidgetId(iB);
        itemData.setRestored(IconState.NONE.getState());
        spaceDB.r().o(itemData);
    }

    public final void f(int i6, String str, Bitmap bitmap, String str2, List list) {
        gi.k.m(str2, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        gi.k.m(list, EternalContract.EXTRA_PACKAGE_LIST);
        ((LockOperator) this.f15039j).startAppLockedActivity(this.f15036e, str2, bitmap, list, i6, str, new r9.b(12, this));
        ((hb.i0) this.f15040k).f13070i0 = true;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f15038i;
    }

    public m0(Context context, ObservableArrayList observableArrayList, CoroutineScope coroutineScope, StatusLoggingHelper statusLoggingHelper, ma.f1 f1Var, ma.d1 d1Var) {
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "viewModelScoped");
        gi.k.m(statusLoggingHelper, "statusLoggingHelper");
        this.f15036e = context;
        this.f15037h = observableArrayList;
        this.f15039j = statusLoggingHelper;
        this.f15040k = f1Var;
        this.f15041l = d1Var;
        this.f15038i = "AppListStatusLogger";
        mm.j jVarG = gi.k.G(new r9.b(7, this));
        this.f15042m = jVarG;
        FlowKt.launchIn(FlowKt.onEach(((SALogging) jVarG.getValue()).getStatusLoggingEvent(), new ma.b(coroutineScope, this, null)), coroutineScope);
    }

    public m0(Context context, LockOperator lockOperator, hb.i0 i0Var, FolderSharedViewModel folderSharedViewModel, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher) {
        gi.k.m(context, "context");
        gi.k.m(i0Var, "folderViewModel");
        gi.k.m(folderSharedViewModel, "sharedViewModel");
        gi.k.m(coroutineScope, "honeyPotScope");
        gi.k.m(coroutineDispatcher, "defaultDispatcher");
        this.f15036e = context;
        this.f15039j = lockOperator;
        this.f15040k = i0Var;
        this.f15041l = folderSharedViewModel;
        this.f15037h = coroutineScope;
        this.f15042m = coroutineDispatcher;
        this.f15038i = "FolderLockOperator";
    }
}
