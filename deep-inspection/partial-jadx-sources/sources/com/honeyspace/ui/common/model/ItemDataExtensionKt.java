package com.honeyspace.ui.common.model;

import android.content.Context;
import android.content.Intent;
import android.content.pm.ShortcutInfo;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.os.Process;
import android.os.UserHandle;
import android.os.UserManager;
import android.util.Log;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.Rune;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.AppTimerDataSource;
import com.honeyspace.sdk.source.PackageSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.sdk.source.entity.ShortcutKey;
import com.honeyspace.ui.common.ModelFeature;
import gi.k;
import java.net.URISyntaxException;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.Dispatchers;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class ItemDataExtensionKt {

    /* JADX INFO: renamed from: com.honeyspace.ui.common.model.ItemDataExtensionKt$toDeepShortcut$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.model.ItemDataExtensionKt", f = "ItemDataExtension.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1}, l = {150, 177}, m = "toDeepShortcut", n = {"$this$toDeepShortcut", "context", "shortcutDataSource", "appTimerDataSource", "packageSource", "onInvalid", "shortcutIntent", "user", "$this$toDeepShortcut", "context", "onInvalid", "iconState"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$0", "L$1", "L$2", "L$3"})
    public static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ItemDataExtensionKt.toDeepShortcut(null, null, null, null, null, null, this);
        }
    }

    public static final void getDeepShortcutProfileId(ItemData itemData, Set<Integer> set) {
        k.m(itemData, "<this>");
        k.m(set, "profileIds");
        if (itemData.getType() != ItemType.DEEP_SHORTCUT) {
            return;
        }
        set.add(Integer.valueOf(itemData.getProfileId()));
    }

    public static final Object toApp(ItemData itemData, AppItemCreator appItemCreator, c cVar, boolean z2, boolean z3, Continuation<? super AppItem> continuation) {
        if (!(itemData.getType() == ItemType.APP)) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        if (cVar != null && itemData.getComponent() == null) {
            cVar.invoke("component is null");
        }
        int id2 = itemData.getId();
        String component = itemData.getComponent();
        if (component == null) {
            component = "";
        }
        return appItemCreator.create(id2, itemData, new ComponentKey(component, itemData.getProfileId()), z2, z3, continuation);
    }

    public static /* synthetic */ Object toApp$default(ItemData itemData, AppItemCreator appItemCreator, c cVar, boolean z2, boolean z3, Continuation continuation, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            cVar = null;
        }
        return toApp(itemData, appItemCreator, cVar, (i6 & 4) != 0 ? false : z2, (i6 & 8) != 0 ? false : z3, continuation);
    }

    /* JADX WARN: Code duplicated, block: B:100:0x01ec  */
    /* JADX WARN: Code duplicated, block: B:105:0x01fc  */
    /* JADX WARN: Code duplicated, block: B:108:0x021b  */
    /* JADX WARN: Code duplicated, block: B:7:0x001b  */
    /* JADX WARN: Code duplicated, block: B:84:0x01a1 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:85:0x01a3  */
    /* JADX WARN: Code duplicated, block: B:87:0x01a9  */
    /* JADX WARN: Code duplicated, block: B:99:0x01de  */
    public static final Object toDeepShortcut(ItemData itemData, Context context, ShortcutDataSource shortcutDataSource, AppTimerDataSource appTimerDataSource, PackageSource packageSource, c cVar, Continuation<? super ShortcutItem> continuation) {
        AnonymousClass1 anonymousClass1;
        Intent uri;
        ItemData itemData2;
        Object deepShortcut$getShortcutInfo;
        Context context2;
        AppTimerDataSource appTimerDataSource2;
        ShortcutDataSource shortcutDataSource2;
        UserHandle userHandle;
        PackageSource packageSource2;
        ShortcutInfo shortcutInfo;
        ComponentKey componentKey;
        IconState iconState;
        c cVar2;
        ItemData itemData3;
        Context context3;
        String str;
        Object next;
        BitmapDrawable bitmapDrawable;
        CharSequence title;
        c cVar3 = cVar;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            int i6 = anonymousClass1.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label = i6 - Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(continuation);
        }
        Object deepShortcut$getShortcutInfo2 = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = anonymousClass1.label;
        if (i10 != 0) {
            if (i10 == 1) {
                UserHandle userHandle2 = (UserHandle) anonymousClass1.L$7;
                Intent intent = (Intent) anonymousClass1.L$6;
                cVar3 = (c) anonymousClass1.L$5;
                packageSource2 = (PackageSource) anonymousClass1.L$4;
                AppTimerDataSource appTimerDataSource3 = (AppTimerDataSource) anonymousClass1.L$3;
                shortcutDataSource2 = (ShortcutDataSource) anonymousClass1.L$2;
                context2 = (Context) anonymousClass1.L$1;
                ItemData itemData4 = (ItemData) anonymousClass1.L$0;
                uh.a.l0(deepShortcut$getShortcutInfo2);
                userHandle = userHandle2;
                appTimerDataSource2 = appTimerDataSource3;
                itemData2 = itemData4;
                deepShortcut$getShortcutInfo = deepShortcut$getShortcutInfo2;
                uri = intent;
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                iconState = (IconState) anonymousClass1.L$3;
                cVar2 = (c) anonymousClass1.L$2;
                context3 = (Context) anonymousClass1.L$1;
                itemData3 = (ItemData) anonymousClass1.L$0;
                uh.a.l0(deepShortcut$getShortcutInfo2);
            }
            shortcutInfo = (ShortcutInfo) deepShortcut$getShortcutInfo2;
            if (shortcutInfo == null) {
                if (cVar2 != null) {
                    cVar2.invoke("shortcut info is null");
                }
                return null;
            }
            context2 = context3;
            itemData2 = itemData3;
            int id2 = itemData2.getId();
            if (itemData2.getIcon() != null) {
                bitmapDrawable = new BitmapDrawable(context2.getResources(), itemData2.getIcon());
            } else {
                bitmapDrawable = null;
            }
            MutableLiveData mutableLiveData = new MutableLiveData(bitmapDrawable);
            if (shortcutInfo != null || (title = shortcutInfo.getShortLabel()) == null) {
                title = itemData2.getTitle();
            }
            MutableLiveData mutableLiveData2 = new MutableLiveData(title);
            String intent2 = itemData2.getIntent();
            k.j(intent2);
            return new ShortcutItem(id2, mutableLiveData, mutableLiveData2, null, null, null, null, null, new MutableLiveData(iconState), null, null, null, null, intent2, UserHandleWrapper.INSTANCE.getUserHandle(itemData2.getProfileId()), shortcutInfo != null ? shortcutInfo.getExtras() : null, 7928, null);
        }
        uh.a.l0(deepShortcut$getShortcutInfo2);
        if (!(itemData.getType() == ItemType.DEEP_SHORTCUT)) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        if (itemData.getIntent() == null) {
            if (cVar3 != null) {
                cVar3.invoke("intent is null");
            }
            return null;
        }
        try {
            uri = Intent.parseUri(itemData.getIntent(), 0);
            UserHandle userHandle3 = UserHandleWrapper.INSTANCE.getUserHandle(itemData.getProfileId());
            if (!BnrUtils.INSTANCE.isFirstRestore(context) && itemData.getRestored() == IconState.SMARTSWITCH_RESTORED.getState()) {
                if (cVar3 != null) {
                    cVar3.invoke("bind DeepShortcut failed by firstRestore fail");
                }
                return null;
            }
            itemData2 = itemData;
            anonymousClass1.L$0 = itemData2;
            anonymousClass1.L$1 = context;
            anonymousClass1.L$2 = shortcutDataSource;
            anonymousClass1.L$3 = appTimerDataSource;
            anonymousClass1.L$4 = packageSource;
            anonymousClass1.L$5 = cVar3;
            anonymousClass1.L$6 = uri;
            anonymousClass1.L$7 = userHandle3;
            anonymousClass1.label = 1;
            deepShortcut$getShortcutInfo = toDeepShortcut$getShortcutInfo(uri, userHandle3, shortcutDataSource, anonymousClass1);
            if (deepShortcut$getShortcutInfo == coroutine_suspended) {
                return coroutine_suspended;
            }
            context2 = context;
            appTimerDataSource2 = appTimerDataSource;
            shortcutDataSource2 = shortcutDataSource;
            userHandle = userHandle3;
            packageSource2 = packageSource;
        } catch (URISyntaxException unused) {
            if (cVar3 != null) {
                cVar3.invoke("invalid shortcut intent");
            }
            return null;
        }
        shortcutInfo = (ShortcutInfo) deepShortcut$getShortcutInfo;
        if (uri == null || (str = uri.getPackage()) == null) {
            componentKey = null;
        } else {
            Iterator<T> it = packageSource2.getActivityList().iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!((ComponentKey) next).equalsTo(str, userHandle));
            componentKey = (ComponentKey) next;
        }
        int restored = itemData2.getRestored();
        IconState iconState2 = IconState.SMARTSWITCH_RESTORED;
        if (restored == iconState2.getState()) {
            iconState = iconState2;
        } else {
            if ((shortcutInfo == null || shortcutInfo.isEnabled()) ? false : true) {
                iconState = IconState.DISABLED;
            } else if (k.d(userHandle, Process.myUserHandle()) || !((UserManager) context2.getSystemService(UserManager.class)).isQuietModeEnabled(userHandle)) {
                iconState = componentKey != null ? appTimerDataSource2.getIconState(componentKey) : IconState.NONE;
            } else {
                iconState = IconState.APP_SUSPENDED;
            }
        }
        if (shortcutInfo == null && iconState != iconState2) {
            UserManager userManager = (UserManager) context2.getSystemService(UserManager.class);
            if (userManager.isUserUnlocked(userHandle)) {
                String str2 = uri != null ? uri.getPackage() : null;
                if (str2 == null) {
                    if (cVar3 != null) {
                        cVar3.invoke("shortcut info and packageName are null");
                    }
                    return null;
                }
                shortcutDataSource2.updateShortcutList(str2, userHandle);
                anonymousClass1.L$0 = itemData2;
                anonymousClass1.L$1 = context2;
                anonymousClass1.L$2 = cVar3;
                anonymousClass1.L$3 = iconState;
                anonymousClass1.L$4 = null;
                anonymousClass1.L$5 = null;
                anonymousClass1.L$6 = null;
                anonymousClass1.L$7 = null;
                anonymousClass1.label = 2;
                deepShortcut$getShortcutInfo2 = toDeepShortcut$getShortcutInfo(uri, userHandle, shortcutDataSource2, anonymousClass1);
                if (deepShortcut$getShortcutInfo2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                cVar2 = cVar3;
                itemData3 = itemData2;
                context3 = context2;
                shortcutInfo = (ShortcutInfo) deepShortcut$getShortcutInfo2;
                if (shortcutInfo == null) {
                    if (cVar2 != null) {
                        cVar2.invoke("shortcut info is null");
                    }
                    return null;
                }
                context2 = context3;
                itemData2 = itemData3;
            } else {
                if (!userManager.getUserProfiles().contains(userHandle)) {
                    if (cVar3 != null) {
                        cVar3.invoke("shortcut user is not exist " + userHandle);
                    }
                    return null;
                }
                iconState = IconState.USER_LOCKED;
            }
        }
        int id3 = itemData2.getId();
        if (itemData2.getIcon() != null) {
            bitmapDrawable = new BitmapDrawable(context2.getResources(), itemData2.getIcon());
        } else {
            bitmapDrawable = null;
        }
        MutableLiveData mutableLiveData3 = new MutableLiveData(bitmapDrawable);
        if (shortcutInfo != null) {
            title = itemData2.getTitle();
        } else {
            title = itemData2.getTitle();
        }
        MutableLiveData mutableLiveData4 = new MutableLiveData(title);
        String intent3 = itemData2.getIntent();
        k.j(intent3);
        return new ShortcutItem(id3, mutableLiveData3, mutableLiveData4, null, null, null, null, null, new MutableLiveData(iconState), null, null, null, null, intent3, UserHandleWrapper.INSTANCE.getUserHandle(itemData2.getProfileId()), shortcutInfo != null ? shortcutInfo.getExtras() : null, 7928, null);
    }

    public static /* synthetic */ Object toDeepShortcut$default(ItemData itemData, Context context, ShortcutDataSource shortcutDataSource, AppTimerDataSource appTimerDataSource, PackageSource packageSource, c cVar, Continuation continuation, int i6, Object obj) {
        if ((i6 & 16) != 0) {
            cVar = null;
        }
        return toDeepShortcut(itemData, context, shortcutDataSource, appTimerDataSource, packageSource, cVar, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Object toDeepShortcut$getShortcutInfo(Intent intent, UserHandle userHandle, ShortcutDataSource shortcutDataSource, Continuation<? super ShortcutInfo> continuation) {
        ShortcutKey shortcutKey;
        if (intent == null || (shortcutKey = ShortcutKey.Companion.getShortcutKey(intent, userHandle)) == null) {
            return null;
        }
        return BuildersKt.withContext(Dispatchers.getDefault(), new ItemDataExtensionKt$toDeepShortcut$getShortcutInfo$2$1(shortcutDataSource, shortcutKey, null), continuation);
    }

    public static final PairAppsItem toPairAppsShortcut(ItemData itemData, Context context, PackageSource packageSource, AppTimerDataSource appTimerDataSource, boolean z2, c cVar) {
        IconState iconState;
        Object next;
        Object next2;
        k.m(itemData, "<this>");
        k.m(context, "context");
        k.m(packageSource, "packageSource");
        k.m(appTimerDataSource, "appTimerDataSource");
        boolean z3 = true;
        if (!(itemData.getType() == ItemType.PAIR_APPS)) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        if (itemData.getIntent() == null) {
            if (cVar != null) {
                cVar.invoke("component is null");
            }
            return null;
        }
        if (!BnrUtils.INSTANCE.isFirstRestore(context) && itemData.getRestored() == IconState.SMARTSWITCH_RESTORED.getState()) {
            if (cVar != null) {
                cVar.invoke("bind PairApps failed by firstRestore fail");
            }
            return null;
        }
        PairAppsItem pairAppsItem = new PairAppsItem(itemData.getId(), null, null, null, null, null, null, null, null, null, null, null, null, itemData.getIntent(), 8190, null);
        if (!z2 || pairAppsItem.getChildren().size() <= 2) {
            int restored = itemData.getRestored();
            IconState iconState2 = IconState.SMARTSWITCH_RESTORED;
            iconState = restored == iconState2.getState() ? iconState2 : IconState.NONE;
        } else {
            iconState = IconState.DISABLED;
        }
        pairAppsItem.setIconState(new MutableLiveData<>(iconState));
        if (pairAppsItem.isValid()) {
            if (!ModelFeature.Companion.isTabletModel() && !Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                z3 = false;
            }
            if (!z3 && pairAppsItem.getChildren().size() > 2) {
                if (cVar != null) {
                    cVar.invoke("triple items are not supported");
                }
                return null;
            }
            List<ComponentKey> activityList = packageSource.getActivityList();
            for (PairAppsItem.PairAppChildren pairAppChildren : pairAppsItem.getChildren()) {
                if (!k.d(pairAppChildren.getComponentKey().getUser(), Process.myUserHandle()) && ((UserManager) context.getSystemService(UserManager.class)).isQuietModeEnabled(pairAppChildren.getComponentKey().getUser())) {
                    pairAppsItem.getIconState().postValue(IconState.APP_SUSPENDED);
                }
                if (activityList.contains(pairAppChildren.getComponentKey()) || packageSource.isComponentExist(pairAppChildren.getComponentKey())) {
                    Iterator<T> it = activityList.iterator();
                    do {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                    } while (!k.d((ComponentKey) next, pairAppChildren.getComponentKey()));
                    ComponentKey componentKey = (ComponentKey) next;
                    if (componentKey != null && componentKey.isSuspended()) {
                        pairAppsItem.getIconState().postValue(appTimerDataSource.getIconState(componentKey));
                    }
                } else {
                    Iterator<T> it2 = activityList.iterator();
                    do {
                        if (!it2.hasNext()) {
                            next2 = null;
                            break;
                        }
                        next2 = it2.next();
                    } while (!((ComponentKey) next2).equalsTo(pairAppChildren.getComponentKey().getPackageName(), pairAppChildren.getComponentKey().getUser()));
                    ComponentKey componentKey2 = (ComponentKey) next2;
                    if (componentKey2 != null) {
                        pairAppChildren.setComponentKey(componentKey2);
                        Log.i("ItemDataExtension", "Change pairApp's child componentKey to " + componentKey2);
                    } else if (pairAppsItem.getIconState().getValue() != IconState.SMARTSWITCH_RESTORED) {
                        if (cVar != null) {
                            cVar.invoke("invalid pair apps component - " + pairAppChildren.getComponentKey());
                        }
                        return null;
                    }
                }
            }
        }
        if (pairAppsItem.isValid()) {
            return pairAppsItem;
        }
        if (cVar == null) {
            return null;
        }
        cVar.invoke("invalid pair apps shortcut intent");
        return null;
    }

    public static /* synthetic */ PairAppsItem toPairAppsShortcut$default(ItemData itemData, Context context, PackageSource packageSource, AppTimerDataSource appTimerDataSource, boolean z2, c cVar, int i6, Object obj) {
        if ((i6 & 8) != 0) {
            z2 = false;
        }
        boolean z3 = z2;
        if ((i6 & 16) != 0) {
            cVar = null;
        }
        return toPairAppsShortcut(itemData, context, packageSource, appTimerDataSource, z3, cVar);
    }

    public static final ShortcutItem toShortcut(ItemData itemData, Context context, c cVar) {
        k.m(itemData, "<this>");
        k.m(context, "context");
        if (!(itemData.getType() == ItemType.SHORTCUT)) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        if (itemData.getIntent() == null) {
            if (cVar != null) {
                cVar.invoke("intent is null");
            }
            return null;
        }
        if (!BnrUtils.INSTANCE.isFirstRestore(context) && itemData.getRestored() == IconState.SMARTSWITCH_RESTORED.getState()) {
            if (cVar != null) {
                cVar.invoke("bind Shortcut failed by firstRestore fail");
            }
            return null;
        }
        int id2 = itemData.getId();
        MutableLiveData mutableLiveData = new MutableLiveData(new BitmapDrawable(context.getResources(), itemData.getIcon()));
        MutableLiveData mutableLiveData2 = new MutableLiveData(itemData.getTitle());
        MutableLiveData mutableLiveData3 = null;
        MutableLiveData mutableLiveData4 = null;
        MutableLiveData mutableLiveData5 = null;
        MutableLiveData mutableLiveData6 = null;
        MutableLiveData mutableLiveData7 = null;
        MutableLiveData mutableLiveData8 = null;
        MutableLiveData mutableLiveData9 = null;
        MutableLiveData mutableLiveData10 = null;
        MutableLiveData mutableLiveData11 = null;
        Bitmap bitmap = null;
        String intent = itemData.getIntent();
        if (intent == null) {
            intent = "";
        }
        ShortcutItem shortcutItem = new ShortcutItem(id2, mutableLiveData, mutableLiveData2, mutableLiveData3, mutableLiveData4, mutableLiveData5, mutableLiveData6, mutableLiveData7, mutableLiveData8, mutableLiveData9, mutableLiveData10, mutableLiveData11, bitmap, intent, UserHandleWrapper.INSTANCE.getUserHandle(itemData.getProfileId()), null, 40952, null);
        if (shortcutItem.isValid()) {
            return shortcutItem;
        }
        if (cVar == null) {
            return null;
        }
        cVar.invoke("invalid shortcut intent");
        return null;
    }

    public static /* synthetic */ ShortcutItem toShortcut$default(ItemData itemData, Context context, c cVar, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            cVar = null;
        }
        return toShortcut(itemData, context, cVar);
    }

    public static final Object toApp(ItemData itemData, AppItemCreator appItemCreator, String str, List<ComponentKey> list, List<ComponentKey> list2, c cVar, boolean z2, boolean z3, boolean z9, boolean z10, Continuation<? super AppItem> continuation) {
        if (itemData.getType() == ItemType.APP) {
            if (itemData.getComponent() == null) {
                if (cVar != null) {
                    cVar.invoke("component is null");
                }
                return null;
            }
            ComponentKey validComponentKey = appItemCreator.getValidComponentKey(itemData, str, list, list2, z2, z3);
            if (validComponentKey == null) {
                return null;
            }
            return appItemCreator.create(itemData.getId(), itemData, validComponentKey, z9, z10, continuation);
        }
        throw new IllegalArgumentException("Failed requirement.".toString());
    }
}
