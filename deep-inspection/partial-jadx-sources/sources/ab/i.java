package ab;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import androidx.fragment.app.y;
import androidx.lifecycle.MutableLiveData;
import cb.j;
import cb.l;
import cb.m;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.DataSanitizer;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.AppTimerDataSource;
import com.honeyspace.sdk.source.BadgeDataSource;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.sdk.source.PackageSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.ui.common.model.AppItemCreator;
import com.honeyspace.ui.common.model.HiddenEventOperator;
import com.honeyspace.ui.common.model.ItemDataExtensionKt;
import com.honeyspace.ui.common.model.StkOperator;
import com.honeyspace.ui.common.util.BitmapUtils;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import mm.n;
import nm.o;

/* JADX INFO: loaded from: classes2.dex */
public final class i implements db.a, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySystemSource f334e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneySpaceInfo f335h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyDataSource f336i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneySpacePackageSource f337j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Context f338k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final AppItemCreator f339l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ShortcutDataSource f340m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final HiddenEventOperator f341n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final CoroutineDispatcher f342o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final CoroutineScope f343p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final StkOperator f344q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final DataSanitizer f345r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final AppTimerDataSource f346s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final String f347t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final Flow f348u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public List f349v;
    public List w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final Flow f350x;

    @Inject
    public i(HoneySystemSource honeySystemSource, HoneySpaceInfo honeySpaceInfo, HoneyDataSource honeyDataSource, HoneySpacePackageSource honeySpacePackageSource, BadgeDataSource badgeDataSource, @ApplicationContext Context context, AppItemCreator appItemCreator, ShortcutDataSource shortcutDataSource, HiddenEventOperator<j> hiddenEventOperator, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, CoroutineScope coroutineScope, StkOperator stkOperator, DataSanitizer dataSanitizer, AppTimerDataSource appTimerDataSource) {
        k.m(honeySystemSource, "honeySystemSource");
        k.m(honeySpaceInfo, "spaceInfo");
        k.m(honeyDataSource, "honeyDataSource");
        k.m(honeySpacePackageSource, "honeySpacePackageSource");
        k.m(badgeDataSource, "badgeDataSource");
        k.m(context, "context");
        k.m(appItemCreator, "appItemCreator");
        k.m(shortcutDataSource, "shortcutDataSource");
        k.m(hiddenEventOperator, "hiddenEventOperator");
        k.m(coroutineDispatcher, "ioDispatcher");
        k.m(coroutineDispatcher2, "defaultDispatcher");
        k.m(coroutineScope, "scope");
        k.m(stkOperator, "stkOperator");
        k.m(dataSanitizer, "dataSanitizer");
        k.m(appTimerDataSource, "appTimerDataSource");
        this.f334e = honeySystemSource;
        this.f335h = honeySpaceInfo;
        this.f336i = honeyDataSource;
        this.f337j = honeySpacePackageSource;
        this.f338k = context;
        this.f339l = appItemCreator;
        this.f340m = shortcutDataSource;
        this.f341n = hiddenEventOperator;
        this.f342o = coroutineDispatcher;
        this.f343p = coroutineScope;
        this.f344q = stkOperator;
        this.f345r = dataSanitizer;
        this.f346s = appTimerDataSource;
        this.f347t = "FolderRepositoryImpl";
        this.f348u = honeySystemSource.getPackageSource().getPackageUpdateEvent();
        o oVar = o.f18313e;
        this.f349v = oVar;
        this.w = oVar;
        this.f350x = badgeDataSource.getCounter();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    public static final Object h(i iVar, ItemData itemData, List list, Continuation continuation) {
        d dVar;
        ItemData itemData2;
        List list2;
        Object obj;
        i iVar2;
        iVar.getClass();
        if (continuation instanceof d) {
            dVar = (d) continuation;
            int i6 = dVar.f317l;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                dVar.f317l = i6 - Integer.MIN_VALUE;
            } else {
                dVar = new d(iVar, continuation);
            }
        } else {
            dVar = new d(iVar, continuation);
        }
        d dVar2 = dVar;
        Object obj2 = dVar2.f315j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = dVar2.f317l;
        if (i10 == 0) {
            uh.a.l0(obj2);
            AppItemCreator appItemCreator = iVar.f339l;
            List list3 = iVar.f349v;
            List list4 = iVar.w;
            dVar2.f312e = iVar;
            itemData2 = itemData;
            dVar2.f313h = itemData2;
            dVar2.f314i = list;
            dVar2.f317l = 1;
            Object app = ItemDataExtensionKt.toApp(itemData, appItemCreator, ParserConstants.TAG_FOLDER, list3, list4, (240 & 16) != 0 ? null : null, (240 & 32) != 0 ? false : false, (240 & 64) != 0, (240 & 128) != 0 ? false : true, (240 & 256) != 0 ? false : false, dVar2);
            if (app == coroutine_suspended) {
                return coroutine_suspended;
            }
            list2 = list;
            obj = app;
            iVar2 = iVar;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            List list5 = dVar2.f314i;
            ItemData itemData3 = dVar2.f313h;
            iVar2 = dVar2.f312e;
            uh.a.l0(obj2);
            obj = obj2;
            itemData2 = itemData3;
            list2 = list5;
        }
        AppItem appItem = (AppItem) obj;
        n nVar = n.f17980a;
        if (appItem != null) {
            if (IconState.Companion.isPromisedState(itemData2.getRestored()) && iVar2.f349v.contains(appItem.getComponent())) {
                IconState iconState = IconState.NONE;
                itemData2.setRestored(iconState.getState());
                appItem.getIconState().postValue(iconState);
                iVar2.f336i.updateItem(itemData2);
            }
            list2.add(new j(itemData2.getRank(), appItem, true));
        }
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object i(i iVar, ItemData itemData, List list, Continuation continuation) {
        e eVar;
        iVar.getClass();
        if (continuation instanceof e) {
            eVar = (e) continuation;
            int i6 = eVar.f323l;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                eVar.f323l = i6 - Integer.MIN_VALUE;
            } else {
                eVar = new e(iVar, continuation);
            }
        } else {
            eVar = new e(iVar, continuation);
        }
        e eVar2 = eVar;
        Object deepShortcut = eVar2.f321j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = eVar2.f323l;
        if (i10 == 0) {
            uh.a.l0(deepShortcut);
            Context context = iVar.f338k;
            ShortcutDataSource shortcutDataSource = iVar.f340m;
            AppTimerDataSource appTimerDataSource = iVar.f346s;
            PackageSource packageSource = iVar.f334e.getPackageSource();
            a2.c cVar = new a2.c(18, iVar, itemData);
            eVar2.f318e = iVar;
            eVar2.f319h = itemData;
            eVar2.f320i = list;
            eVar2.f323l = 1;
            deepShortcut = ItemDataExtensionKt.toDeepShortcut(itemData, context, shortcutDataSource, appTimerDataSource, packageSource, cVar, eVar2);
            if (deepShortcut != coroutine_suspended) {
            }
            return coroutine_suspended;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        list = eVar2.f320i;
        itemData = eVar2.f319h;
        iVar = eVar2.f318e;
        uh.a.l0(deepShortcut);
        ShortcutItem shortcutItem = (ShortcutItem) deepShortcut;
        coroutine_suspended = n.f17980a;
        if (shortcutItem != null) {
            if (shortcutItem.isValid()) {
                list.add(new cb.k(itemData.getRank(), shortcutItem, true));
            } else {
                iVar.f336i.deleteItem(itemData, "invalid shortcut in folder");
            }
        }
        return coroutine_suspended;
    }

    public static final void j(i iVar, ItemData itemData, List list) {
        Object next;
        iVar.getClass();
        String intent = itemData.getIntent();
        HoneyDataSource honeyDataSource = iVar.f336i;
        if (intent == null) {
            honeyDataSource.deleteItem(itemData, "pair apps intent is null in folder");
            return;
        }
        int restored = itemData.getRestored();
        IconState iconState = IconState.SMARTSWITCH_RESTORED;
        if (restored != iconState.getState()) {
            iconState = IconState.NONE;
        }
        PairAppsItem pairAppsItem = new PairAppsItem(itemData.getId(), null, null, null, null, null, null, null, new MutableLiveData(iconState), null, null, null, null, itemData.getIntent(), 7934, null);
        if (!pairAppsItem.isValid()) {
            honeyDataSource.deleteItem(itemData, "invalid pair apps in folder");
            return;
        }
        for (PairAppsItem.PairAppChildren pairAppChildren : pairAppsItem.getChildren()) {
            Iterator<T> it = iVar.f334e.getPackageSource().getActivityList().iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!k.d((ComponentKey) next, pairAppChildren.getComponentKey()));
            ComponentKey componentKey = (ComponentKey) next;
            if (componentKey != null && componentKey.isSuspended()) {
                pairAppsItem.getIconState().postValue(iVar.f346s.getIconState(componentKey));
            }
        }
        list.add(new l(pairAppsItem, itemData.getRank(), true));
    }

    public static final void k(i iVar, ItemData itemData, List list) {
        iVar.getClass();
        String intent = itemData.getIntent();
        HoneyDataSource honeyDataSource = iVar.f336i;
        if (intent != null) {
            String intent2 = itemData.getIntent();
            boolean z2 = false;
            if (intent2 != null) {
                if (intent2.length() == 0) {
                    z2 = true;
                }
            }
            if (!z2) {
                String intent3 = itemData.getIntent();
                k.j(intent3);
                ShortcutItem shortcutItem = new ShortcutItem(itemData.getId(), new MutableLiveData(new BitmapDrawable(iVar.f338k.getResources(), itemData.getIcon())), new MutableLiveData(itemData.getTitle()), null, null, null, null, null, null, null, null, null, null, intent3, UserHandleWrapper.INSTANCE.getUserHandle(itemData.getProfileId()), null, 40952, null);
                if (shortcutItem.isValid()) {
                    list.add(new m(itemData.getRank(), shortcutItem, true));
                    return;
                } else {
                    honeyDataSource.deleteItem(itemData, "invalid shortcut in folder");
                    return;
                }
            }
        }
        honeyDataSource.deleteItem(itemData, "shortcut intent is null or empty in folder");
    }

    @Override // db.a
    public final void a(int i6, ArrayList arrayList) {
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            b((cb.n) it.next(), i6);
        }
    }

    @Override // db.a
    public final void b(cb.n nVar, int i6) {
        MultiDisplayPosition multiDisplayPosition;
        k.m(nVar, ParserConstants.TAG_ITEM);
        int id2 = nVar.d().getId();
        HoneyDataSource honeyDataSource = this.f336i;
        ItemData honeyData = honeyDataSource.getHoneyData(id2);
        if (honeyData == null) {
            return;
        }
        honeyData.setRank(nVar.e());
        honeyData.setContainerId(i6);
        ContainerType containerType = ContainerType.FOLDER;
        honeyData.setContainerType(containerType);
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() && (multiDisplayPosition = honeyData.getMultiDisplayPosition()) != null) {
            multiDisplayPosition.setContainerId(i6);
            multiDisplayPosition.setContainerType(containerType);
        }
        if (nVar.d() instanceof AppItem) {
            IconItem iconItemD = nVar.d();
            k.k(iconItemD, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            honeyData.setComponent(((AppItem) iconItemD).getComponent().toStringWithoutUserInfo());
        }
        honeyDataSource.updateItem(honeyData);
    }

    @Override // db.a
    public final void c(cb.n nVar, String str) {
        k.m(nVar, ParserConstants.TAG_ITEM);
        int id2 = nVar.d().getId();
        HoneyDataSource honeyDataSource = this.f336i;
        ItemData honeyData = honeyDataSource.getHoneyData(id2);
        if (honeyData == null) {
            return;
        }
        if (this.f335h.isHomeOnlySpace() && (nVar.d() instanceof AppItem)) {
            IconItem iconItemD = nVar.d();
            k.k(iconItemD, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            String packageName = ((AppItem) iconItemD).getComponent().getPackageName();
            StkOperator stkOperator = this.f344q;
            if (stkOperator.isStk(packageName)) {
                stkOperator.backupStkPosition(HoneyType.FOLDER, packageName, honeyData);
            }
        }
        honeyDataSource.deleteItem(honeyData, "(folder) ".concat(str));
        if (honeyData.getType() == ItemType.DEEP_SHORTCUT) {
            BuildersKt__Builders_commonKt.launch$default(this.f343p, null, null, new g(honeyData.getProfileId(), this, null), 3, null);
        }
    }

    @Override // db.a
    public final void d(int i6, String str) {
        k.m(str, "title");
        BuildersKt__Builders_commonKt.launch$default(this.f343p, this.f342o, null, new h(this, i6, str, null), 2, null);
    }

    @Override // db.a
    public final int e() {
        return this.f336i.getNewHoneyId();
    }

    @Override // db.a
    public final void f(int i6, int i10, int i11) {
        BuildersKt__Builders_commonKt.launch$default(this.f343p, this.f342o, null, new f(this, i6, i10, i11, null), 2, null);
    }

    @Override // db.a
    public final void g(cb.n nVar, int i6) {
        ItemData itemData;
        k.m(nVar, ParserConstants.TAG_ITEM);
        boolean z2 = nVar instanceof j;
        HoneyDataSource honeyDataSource = this.f336i;
        if (z2) {
            j jVar = (j) nVar;
            int id2 = jVar.j().getId();
            ItemType itemType = ItemType.APP;
            String stringWithoutUserInfo = jVar.j().getComponent().toStringWithoutUserInfo();
            int iE = nVar.e();
            ContainerType containerType = ContainerType.FOLDER;
            int userId = jVar.j().getComponent().getUserId();
            ItemData honeyData = honeyDataSource.getHoneyData(jVar.j().getId());
            Bitmap icon = honeyData != null ? honeyData.getIcon() : null;
            IconState value = jVar.j().getIconState().getValue();
            if (value == null) {
                value = IconState.NONE;
            }
            itemData = new ItemData(id2, itemType, null, null, stringWithoutUserInfo, 0, icon, null, null, 0, 0, userId, value.getState(), null, 0, 0, iE, null, 0, 0, containerType, i6, 0.0f, 0.0f, 0.0f, null, 0, 131000236, null);
        } else if (nVar instanceof m) {
            m mVar = (m) nVar;
            int id3 = mVar.j().getId();
            ItemType itemType2 = ItemType.SHORTCUT;
            String strValueOf = String.valueOf(mVar.j().getLabel().getValue());
            Drawable value2 = mVar.j().getIcon().getValue();
            Bitmap bitmapDrawableToBitmap = value2 != null ? BitmapUtils.INSTANCE.drawableToBitmap(value2) : null;
            itemData = new ItemData(id3, itemType2, strValueOf, mVar.j().toString(), null, 0, bitmapDrawableToBitmap, null, null, 0, 0, mVar.j().getUser().semGetIdentifier(), 0, null, 0, 0, nVar.e(), null, 0, 0, ContainerType.FOLDER, i6, 0.0f, 0.0f, 0.0f, null, 0, 131004336, null);
        } else if (nVar instanceof cb.k) {
            cb.k kVar = (cb.k) nVar;
            itemData = new ItemData(kVar.j().getId(), ItemType.DEEP_SHORTCUT, String.valueOf(kVar.j().getLabel().getValue()), kVar.j().toString(), null, 0, null, null, null, 0, 0, kVar.j().getUser().semGetIdentifier(), 0, null, 0, 0, nVar.e(), null, 0, 0, ContainerType.FOLDER, i6, 0.0f, 0.0f, 0.0f, null, 0, 131004400, null);
        } else {
            if (!(nVar instanceof l)) {
                throw new y();
            }
            l lVar = (l) nVar;
            itemData = new ItemData(lVar.j().getId(), ItemType.PAIR_APPS, String.valueOf(lVar.j().getLabel().getValue()), lVar.j().toString(), null, 0, null, null, null, 0, 0, 0, 0, null, 0, 0, nVar.e(), null, 0, 0, ContainerType.FOLDER, i6, 0.0f, 0.0f, 0.0f, null, 0, 131006448, null);
        }
        honeyDataSource.insertItem(itemData);
        if (itemData.getType() == ItemType.DEEP_SHORTCUT) {
            BuildersKt__Builders_commonKt.launch$default(this.f343p, null, null, new g(itemData.getProfileId(), this, null), 3, null);
        }
    }

    @Override // db.a
    public final Flow get(int i6) {
        return FlowKt.m227catch(FlowKt.flow(new b(i6, this, null)), new c(null));
    }

    @Override // db.a
    public final Flow getPackageUpdateEvent() {
        return this.f348u;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f347t;
    }
}
