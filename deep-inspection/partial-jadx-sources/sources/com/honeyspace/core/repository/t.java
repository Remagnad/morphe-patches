package com.honeyspace.core.repository;

import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;
import com.honeyspace.common.R;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ClassicDexModeHelper;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.source.GamePackageSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.HideAppsSharedEventData;
import com.honeyspace.sdk.source.entity.PackageKey;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes.dex */
public final class t implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f6132e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineScope f6133h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneySharedData f6134i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneyDataSource f6135j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ClassicDexModeHelper f6136k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final GamePackageSource f6137l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final GlobalSettingsDataSource f6138m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final HoneySystemSource f6139n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f6140o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f6141p;

    @Inject
    public t(@ApplicationContext Context context, CoroutineScope coroutineScope, HoneySharedData honeySharedData, HoneyDataSource honeyDataSource, ClassicDexModeHelper classicDexModeHelper, GamePackageSource gamePackageSource, GlobalSettingsDataSource globalSettingsDataSource, HoneySystemSource honeySystemSource) {
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "spaceScope");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(honeyDataSource, "honeyDataSource");
        gi.k.m(classicDexModeHelper, "classicDexModeHelper");
        gi.k.m(gamePackageSource, "gamePackageSource");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        gi.k.m(honeySystemSource, "honeySystemSource");
        this.f6132e = context;
        this.f6133h = coroutineScope;
        this.f6134i = honeySharedData;
        this.f6135j = honeyDataSource;
        this.f6136k = classicDexModeHelper;
        this.f6137l = gamePackageSource;
        this.f6138m = globalSettingsDataSource;
        this.f6139n = honeySystemSource;
        this.f6140o = "GameLauncherTracker";
        this.f6141p = -1;
        FlowKt.launchIn(FlowKt.onEach(gamePackageSource.getGamePackageEvent(), new r(this, null)), coroutineScope);
        f(false);
    }

    public static void a(t tVar, String str) {
        gi.k.m(tVar, "this$0");
        gi.k.m(str, "$message");
        Toast toastMakeText = Toast.makeText(tVar.f6132e, str, 0);
        toastMakeText.semSetPreferredDisplayType(0);
        toastMakeText.show();
    }

    public final ArrayList b(List list) {
        List<ComponentKey> activityList = this.f6139n.getPackageSource().getActivityList();
        ArrayList arrayList = new ArrayList();
        for (Object obj : activityList) {
            ComponentKey componentKey = (ComponentKey) obj;
            if (list.contains(new PackageKey(componentKey.getPackageName(), componentKey.getUser()))) {
                arrayList.add(obj);
            }
        }
        return arrayList;
    }

    public final int c() {
        Integer num = (Integer) this.f6138m.get(GlobalSettingKeys.INSTANCE.getGAME_HIDDEN_ENABLED()).getValue();
        if (num != null) {
            return num.intValue();
        }
        return 0;
    }

    public final Object d(List list, List list2, s sVar) {
        MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f6134i, "HideApps");
        if (event == null) {
            return null;
        }
        Object objEmit = event.emit(new HideAppsSharedEventData(HiddenType.GAME, list, list2), sVar);
        return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : mm.n.f17980a;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Code duplicated, block: B:87:0x0288  */
    public final Object e(Continuation continuation) {
        s sVar;
        t tVar;
        List list;
        boolean z2;
        boolean zContains;
        Context context;
        String string;
        if (continuation instanceof s) {
            sVar = (s) continuation;
            int i6 = sVar.f6109k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                sVar.f6109k = i6 - Integer.MIN_VALUE;
            } else {
                sVar = new s(this, continuation);
            }
        } else {
            sVar = new s(this, continuation);
        }
        Object obj = sVar.f6107i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = sVar.f6109k;
        int i11 = 15;
        if (i10 == 0) {
            uh.a.l0(obj);
            List<PackageKey> gameAppList = this.f6137l.getGameAppList();
            int i12 = this.f6141p;
            int iC = c();
            int size = gameAppList.size();
            StringBuilder sbS = android.support.v4.media.e.s("emit hideApps shared event ", i12, "|", iC, "|size: ");
            sbS.append(size);
            LogTagBuildersKt.info(this, sbS.toString());
            int iC2 = c();
            HoneyDataSource honeyDataSource = this.f6135j;
            if (iC2 == 1) {
                for (ItemData itemData : honeyDataSource.getHiddenAppList()) {
                    String component = itemData.getComponent();
                    if (component != null) {
                        ComponentKey componentKey = new ComponentKey(component, itemData.getProfileId());
                        if (gameAppList.contains(new PackageKey(componentKey.getPackageName(), componentKey.getUser()))) {
                            HiddenType hidden = itemData.getHidden();
                            HiddenType hiddenType = HiddenType.GAME;
                            if (hidden == hiddenType || itemData.getHidden() == HiddenType.USER_AND_GAME) {
                                break;
                            }
                            LogTagBuildersKt.info(this, "pre update hidden items : " + itemData + ": " + itemData.getHidden().getValue() + " -> " + (itemData.getHidden().getValue() | hiddenType.getValue()));
                            itemData.setHidden(HiddenType.Companion.getType(hiddenType.getValue() | itemData.getHidden().getValue()));
                            honeyDataSource.updateItem(itemData);
                        } else {
                            continue;
                        }
                    }
                }
            }
            if (this.f6141p != c()) {
                List listW0 = c() == 1 ? nm.m.W0(b(gameAppList)) : new ArrayList();
                List arrayList = c() == 1 ? new ArrayList() : nm.m.W0(b(gameAppList));
                sVar.f6105e = this;
                sVar.f6109k = 1;
                if (d(listW0, arrayList, sVar) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                if (this.f6141p != -1) {
                    context = this.f6132e;
                    String string2 = context.getPackageManager().getApplicationInfo("com.samsung.android.game.gamehome", 0).loadLabel(context.getPackageManager()).toString();
                    String string3 = context.getResources().getString(R.string.games_shown_only_in_game_home);
                    gi.k.l(string3, "context.resources.getStr…_shown_only_in_game_home)");
                    string = String.format(string3, Arrays.copyOf(new Object[]{string2}, 1));
                    gi.k.l(string, "format(format, *args)");
                    new Handler(Looper.getMainLooper()).post(new f.e(i11, this, string));
                }
            } else if (c() == 1) {
                List<ItemData> unhiddenAppList = honeyDataSource.getUnhiddenAppList();
                ArrayList<ItemData> arrayList2 = new ArrayList();
                for (Object obj2 : unhiddenAppList) {
                    ItemData itemData2 = (ItemData) obj2;
                    String component2 = itemData2.getComponent();
                    if (component2 != null) {
                        ComponentKey componentKey2 = new ComponentKey(component2, itemData2.getProfileId());
                        zContains = gameAppList.contains(new PackageKey(componentKey2.getPackageName(), componentKey2.getUser()));
                    } else {
                        zContains = false;
                    }
                    if (zContains) {
                        arrayList2.add(obj2);
                    }
                }
                ArrayList arrayList3 = new ArrayList(cn.n.u0(arrayList2, 10));
                for (ItemData itemData3 : arrayList2) {
                    String component3 = itemData3.getComponent();
                    arrayList3.add(component3 != null ? new ComponentKey(component3, itemData3.getProfileId()) : new ComponentKey("", -1));
                }
                List listE0 = nm.m.E0(arrayList3);
                List<ItemData> hiddenAppList = honeyDataSource.getHiddenAppList();
                ArrayList<ItemData> arrayList4 = new ArrayList();
                for (Object obj3 : hiddenAppList) {
                    ItemData itemData4 = (ItemData) obj3;
                    String component4 = itemData4.getComponent();
                    if (component4 != null) {
                        ComponentKey componentKey3 = new ComponentKey(component4, itemData4.getProfileId());
                        if (gameAppList.contains(new PackageKey(componentKey3.getPackageName(), componentKey3.getUser())) || !(itemData4.getHidden() == HiddenType.GAME || itemData4.getHidden() == HiddenType.USER_AND_GAME)) {
                            z2 = false;
                        } else {
                            z2 = true;
                        }
                    } else {
                        z2 = false;
                    }
                    if (z2) {
                        arrayList4.add(obj3);
                    }
                }
                ArrayList arrayList5 = new ArrayList(cn.n.u0(arrayList4, 10));
                for (ItemData itemData5 : arrayList4) {
                    String component5 = itemData5.getComponent();
                    arrayList5.add(component5 != null ? new ComponentKey(component5, itemData5.getProfileId()) : new ComponentKey("", -1));
                }
                List listE1 = nm.m.E0(arrayList5);
                if ((!listE0.isEmpty()) || (!listE1.isEmpty())) {
                    LogTagBuildersKt.info(this, "Added Game Item > size: " + listE0.size());
                    Iterator it = listE0.iterator();
                    while (it.hasNext()) {
                        LogTagBuildersKt.info(this, "\tadded: " + ((ComponentKey) it.next()));
                    }
                    LogTagBuildersKt.info(this, "Removed Game Item > size: " + listE1.size());
                    Iterator it2 = listE1.iterator();
                    while (it2.hasNext()) {
                        LogTagBuildersKt.info(this, "\tremoved: " + ((ComponentKey) it2.next()));
                    }
                    sVar.f6105e = this;
                    sVar.f6106h = listE0;
                    sVar.f6109k = 2;
                    if (d(listE0, listE1, sVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                tVar = this;
                list = listE0;
                if (!list.isEmpty()) {
                    String string4 = tVar.f6132e.getResources().getString(R.string.game_moved_to_gaming_hub);
                    gi.k.l(string4, "context.resources.getStr…game_moved_to_gaming_hub)");
                    new Handler(Looper.getMainLooper()).post(new f.e(15, tVar, string4));
                }
                this = tVar;
            }
        } else if (i10 == 1) {
            this = sVar.f6105e;
            uh.a.l0(obj);
            if (this.f6141p != -1 && this.c() == 1 && (this.f6136k.getCurrentMode() instanceof ClassicDexModeHelper.Mode.NONE)) {
                context = this.f6132e;
                try {
                    String string5 = context.getPackageManager().getApplicationInfo("com.samsung.android.game.gamehome", 0).loadLabel(context.getPackageManager()).toString();
                    String string6 = context.getResources().getString(R.string.games_shown_only_in_game_home);
                    gi.k.l(string6, "context.resources.getStr…_shown_only_in_game_home)");
                    string = String.format(string6, Arrays.copyOf(new Object[]{string5}, 1));
                    gi.k.l(string, "format(format, *args)");
                } catch (PackageManager.NameNotFoundException unused) {
                    string = context.getResources().getString(R.string.games_shown_only_in_gaming_hub);
                    gi.k.l(string, "{\n            context.re…_in_gaming_hub)\n        }");
                }
                new Handler(Looper.getMainLooper()).post(new f.e(i11, this, string));
            }
        } else {
            if (i10 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            list = sVar.f6106h;
            tVar = sVar.f6105e;
            uh.a.l0(obj);
            if ((!list.isEmpty()) && (tVar.f6136k.getCurrentMode() instanceof ClassicDexModeHelper.Mode.NONE)) {
                String string7 = tVar.f6132e.getResources().getString(R.string.game_moved_to_gaming_hub);
                gi.k.l(string7, "context.resources.getStr…game_moved_to_gaming_hub)");
                new Handler(Looper.getMainLooper()).post(new f.e(15, tVar, string7));
            }
            this = tVar;
        }
        this.f6141p = this.c();
        return mm.n.f17980a;
    }

    public final void f(boolean z2) {
        if (c() == 0 || z2) {
            try {
                LogTagBuildersKt.infoToFile$default(this, this.f6132e, this.f6133h, "updateHiddenSetting: " + z2, null, 8, null);
                this.f6138m.put(GlobalSettingKeys.INSTANCE.getGAME_HIDDEN_ENABLED(), 2);
            } catch (SecurityException e3) {
                LogTagBuildersKt.info(this, "Failed to put Game app hidden in updateHiddenSetting : " + e3);
            }
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f6140o;
    }
}
