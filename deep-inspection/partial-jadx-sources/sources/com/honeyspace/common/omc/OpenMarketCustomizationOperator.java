package com.honeyspace.common.omc;

import android.app.admin.DevicePolicyManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.BitmapDrawable;
import android.net.Uri;
import android.text.TextUtils;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.sdk.ComponentConstants;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.OMCRefreshEventData;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;
import nm.m;
import uh.a;
import um.c;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@HoneySpaceScoped
public final class OpenMarketCustomizationOperator implements LogTag {
    public static final Companion Companion = new Companion(null);
    public static final String OMC_COLS_ICON = "icon_drawable";
    public static final String OMC_COLS_PACKAGE = "package";
    public static final String OMC_COLS_STATE = "state";
    public static final String OMC_COLS_TITLE = "title";
    private final Context context;
    private HoneyDataSource honeyDataSource;
    private final HoneySharedData honeySharedData;
    private final HoneySystemSource honeySystemSource;
    private final HashMap<String, IconTitleValue> omcAutoInstallApp;
    private OpenMarketCustomization openMarketCustomization;
    private final CoroutineScope scope;
    private final String tag;

    /* JADX INFO: renamed from: com.honeyspace.common.omc.OpenMarketCustomizationOperator$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.common.omc.OpenMarketCustomizationOperator$1", f = "OpenMarketCustomizationOperator.kt", i = {}, l = {87}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        /* JADX INFO: renamed from: com.honeyspace.common.omc.OpenMarketCustomizationOperator$1$1, reason: invalid class name and collision with other inner class name */
        public static final class C00101 extends k implements c {
            final /* synthetic */ List<ItemData> $removed;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C00101(List<ItemData> list) {
                super(1);
                this.$removed = list;
            }

            @Override // um.c
            public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                invoke((ItemData) obj);
                return n.f17980a;
            }

            public final void invoke(ItemData itemData) {
                gi.k.m(itemData, "it");
                this.$removed.add(itemData);
            }
        }

        /* JADX INFO: renamed from: com.honeyspace.common.omc.OpenMarketCustomizationOperator$1$2, reason: invalid class name */
        public static final class AnonymousClass2 extends k implements c {
            final /* synthetic */ List<ItemData> $updated;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass2(List<ItemData> list) {
                super(1);
                this.$updated = list;
            }

            @Override // um.c
            public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                invoke((ItemData) obj);
                return n.f17980a;
            }

            public final void invoke(ItemData itemData) {
                gi.k.m(itemData, "it");
                this.$updated.add(itemData);
            }
        }

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return OpenMarketCustomizationOperator.this.new AnonymousClass1(continuation);
        }

        @Override // um.e
        public final Object invoke(Intent intent, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(intent, continuation)).invokeSuspend(n.f17980a);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            MutableSharedFlow event;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            n nVar = n.f17980a;
            if (i6 == 0) {
                a.l0(obj);
                List allAppsItems = OpenMarketCustomizationOperator.this.getAllAppsItems();
                List allHomeItems = OpenMarketCustomizationOperator.this.getAllHomeItems();
                if (allAppsItems != null && allHomeItems != null) {
                    ArrayList arrayListP0 = m.P0(allHomeItems, allAppsItems);
                    if (arrayListP0.isEmpty()) {
                        return nVar;
                    }
                    ArrayList arrayList = new ArrayList();
                    OpenMarketCustomization openMarketCustomization = OpenMarketCustomizationOperator.this.openMarketCustomization;
                    Uri uri = openMarketCustomization != null ? openMarketCustomization.getUri() : null;
                    OpenMarketCustomizationOperator.this.addOmcItems(arrayListP0, arrayList);
                    LogTagBuildersKt.info(OpenMarketCustomizationOperator.this, "refresh - found omc items : " + arrayList.size());
                    ArrayList arrayList2 = new ArrayList();
                    ArrayList arrayList3 = new ArrayList();
                    if (!arrayList.isEmpty()) {
                        OpenMarketCustomizationOperator openMarketCustomizationOperator = OpenMarketCustomizationOperator.this;
                        openMarketCustomizationOperator.updateItemInfo(openMarketCustomizationOperator.getContext(), uri, arrayList, new C00101(arrayList2), new AnonymousClass2(arrayList3));
                    } else {
                        LogTagBuildersKt.warn(OpenMarketCustomizationOperator.this, "refresh is fail");
                    }
                    if (((!arrayList2.isEmpty()) || (!arrayList3.isEmpty())) && (event = HoneySharedDataKt.getEvent(OpenMarketCustomizationOperator.this.honeySharedData, "UpdateOMCItems")) != null) {
                        OMCRefreshEventData oMCRefreshEventData = new OMCRefreshEventData(m.W0(arrayList2), m.W0(arrayList3));
                        this.label = 1;
                        if (event.emit(oMCRefreshEventData, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return nVar;
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public static final class IconTitleValue {
        private Bitmap icon;
        private String iconPackage;
        private String title;

        public final Bitmap getIcon() {
            return this.icon;
        }

        public final String getIconPackage() {
            return this.iconPackage;
        }

        public final String getTitle() {
            return this.title;
        }

        public final boolean isValid() {
            return (TextUtils.isEmpty(this.iconPackage) || TextUtils.isEmpty(this.title)) ? false : true;
        }

        public final void setIcon(Bitmap bitmap) {
            this.icon = bitmap;
        }

        public final void setIconPackage(String str) {
            this.iconPackage = str;
        }

        public final void setTitle(String str) {
            this.title = str;
        }
    }

    @Inject
    public OpenMarketCustomizationOperator(@ApplicationContext Context context, CoroutineScope coroutineScope, HoneySharedData honeySharedData, HoneySystemSource honeySystemSource, BroadcastDispatcher broadcastDispatcher) {
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(broadcastDispatcher, "broadcastDispatcher");
        this.context = context;
        this.scope = coroutineScope;
        this.honeySharedData = honeySharedData;
        this.honeySystemSource = honeySystemSource;
        this.tag = "OpenMarketCustomizationOperator";
        this.omcAutoInstallApp = new HashMap<>();
        FlowKt.launchIn(FlowKt.onEach(broadcastDispatcher.invoke(OpenOMC.OMC_INTENT_ACTION), new AnonymousClass1(null)), coroutineScope);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void addOmcItems(List<ItemData> list, List<ItemData> list2) {
        for (ItemData itemData : list) {
            if (itemData.getRestored() == IconState.OMC_RESTORED.getState() && itemData.getComponent() != null) {
                LogTagBuildersKt.info(this, "refresh() apps item : " + itemData.getComponent());
                list2.add(itemData);
            }
        }
    }

    private final String getAMXPackageName() {
        return ComponentConstants.INSTANCE.getComponent(ComponentConstants.AMX_DO_ID);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<ItemData> getAllAppsItems() {
        boolean z2;
        boolean z3;
        ArrayList arrayList = new ArrayList();
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        if (honeyDataSource == null) {
            gi.k.Z("honeyDataSource");
            throw null;
        }
        String type = HoneyType.APPLIST.getType();
        DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
        ItemGroupData itemGroupData = (ItemGroupData) m.I0(honeyDataSource.getHoneyGroupData(type, companion.getDISPLAY_MAIN()));
        if (itemGroupData == null) {
            return null;
        }
        int id2 = itemGroupData.getId();
        HoneyDataSource honeyDataSource2 = this.honeyDataSource;
        if (honeyDataSource2 == null) {
            gi.k.Z("honeyDataSource");
            throw null;
        }
        List<ItemGroupData> honeyGroupData = honeyDataSource2.getHoneyGroupData(HoneyType.PAGE.getType(), companion.getDISPLAY_MAIN());
        ArrayList arrayList2 = new ArrayList();
        Iterator<T> it = honeyGroupData.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            if (((ItemGroupData) next).getContainerId() == id2) {
                arrayList2.add(next);
            }
        }
        HoneyDataSource honeyDataSource3 = this.honeyDataSource;
        if (honeyDataSource3 == null) {
            gi.k.Z("honeyDataSource");
            throw null;
        }
        for (ItemData itemData : honeyDataSource3.getHoneyData(ItemType.APP)) {
            if (itemData.getContainerType() == ContainerType.FOLDER) {
                HoneyDataSource honeyDataSource4 = this.honeyDataSource;
                if (honeyDataSource4 == null) {
                    gi.k.Z("honeyDataSource");
                    throw null;
                }
                ItemData honeyData = honeyDataSource4.getHoneyData(itemData.getContainerId());
                if (honeyData != null && honeyData.getType() == ItemType.FOLDER) {
                    if (arrayList2.isEmpty()) {
                        z3 = false;
                        break;
                    }
                    Iterator it2 = arrayList2.iterator();
                    while (true) {
                        if (!it2.hasNext()) {
                            z3 = false;
                            break;
                        }
                        if (((ItemGroupData) it2.next()).getId() == honeyData.getContainerId()) {
                            z3 = true;
                            break;
                        }
                    }
                    if (z3) {
                        arrayList.add(itemData);
                    }
                }
            }
            if (arrayList2.isEmpty()) {
                z2 = false;
                break;
            }
            Iterator it3 = arrayList2.iterator();
            while (true) {
                if (!it3.hasNext()) {
                    z2 = false;
                    break;
                }
                if (((ItemGroupData) it3.next()).getId() == itemData.getContainerId()) {
                    z2 = true;
                    break;
                }
            }
            if (z2) {
                arrayList.add(itemData);
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<ItemData> getAllHomeItems() {
        boolean z2;
        boolean z3;
        ArrayList arrayList = new ArrayList();
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        if (honeyDataSource == null) {
            gi.k.Z("honeyDataSource");
            throw null;
        }
        String type = HoneyType.WORKSPACE.getType();
        DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
        ItemGroupData itemGroupData = (ItemGroupData) m.I0(honeyDataSource.getHoneyGroupData(type, companion.getDISPLAY_MAIN()));
        if (itemGroupData == null) {
            return null;
        }
        int id2 = itemGroupData.getId();
        HoneyDataSource honeyDataSource2 = this.honeyDataSource;
        if (honeyDataSource2 == null) {
            gi.k.Z("honeyDataSource");
            throw null;
        }
        List<ItemGroupData> honeyGroupData = honeyDataSource2.getHoneyGroupData(HoneyType.PAGE.getType(), companion.getDISPLAY_MAIN());
        ArrayList arrayList2 = new ArrayList();
        Iterator<T> it = honeyGroupData.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            if (((ItemGroupData) next).getContainerId() == id2) {
                arrayList2.add(next);
            }
        }
        HoneyDataSource honeyDataSource3 = this.honeyDataSource;
        if (honeyDataSource3 == null) {
            gi.k.Z("honeyDataSource");
            throw null;
        }
        for (ItemData itemData : honeyDataSource3.getHoneyData(ItemType.APP)) {
            if (itemData.getContainerType() == ContainerType.FOLDER) {
                HoneyDataSource honeyDataSource4 = this.honeyDataSource;
                if (honeyDataSource4 == null) {
                    gi.k.Z("honeyDataSource");
                    throw null;
                }
                ItemData honeyData = honeyDataSource4.getHoneyData(itemData.getContainerId());
                if (honeyData != null && honeyData.getType() == ItemType.FOLDER) {
                    if (arrayList2.isEmpty()) {
                        z3 = false;
                        break;
                    }
                    Iterator it2 = arrayList2.iterator();
                    while (true) {
                        if (!it2.hasNext()) {
                            z3 = false;
                            break;
                        }
                        if (((ItemGroupData) it2.next()).getId() == honeyData.getContainerId()) {
                            z3 = true;
                            break;
                        }
                    }
                    if (z3) {
                        arrayList.add(itemData);
                    }
                }
            }
            if (arrayList2.isEmpty()) {
                z2 = false;
                break;
            }
            Iterator it3 = arrayList2.iterator();
            while (true) {
                if (!it3.hasNext()) {
                    z2 = false;
                    break;
                }
                if (((ItemGroupData) it3.next()).getId() == itemData.getContainerId()) {
                    z2 = true;
                    break;
                }
            }
            if (z2) {
                arrayList.add(itemData);
            }
            HoneyDataSource honeyDataSource5 = this.honeyDataSource;
            if (honeyDataSource5 == null) {
                gi.k.Z("honeyDataSource");
                throw null;
            }
            if (((ItemGroupData) m.H0(honeyDataSource5.getHoneyGroupData(HoneyType.HOTSEAT.getType(), DeviceStatusSource.Companion.getDISPLAY_MAIN()))).getId() == itemData.getContainerId()) {
                arrayList.add(itemData);
            }
        }
        return arrayList;
    }

    public final Context getContext() {
        return this.context;
    }

    public final IconTitleValue getIconInfo(String str) {
        return this.omcAutoInstallApp.get(str);
    }

    public final Intent getOMCIntent(AppItem appItem) {
        if (appItem == null) {
            LogTagBuildersKt.info(this, "startOMCActivity - info is null");
            return null;
        }
        ComponentName componentName = appItem.getComponent().getComponentName();
        OpenMarketCustomization openMarketCustomization = this.openMarketCustomization;
        if (openMarketCustomization != null) {
            return openMarketCustomization.getOMCIntent(componentName.getPackageName());
        }
        return null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final boolean hasPackage(String str) {
        return (this.omcAutoInstallApp.isEmpty() ^ true) && this.omcAutoInstallApp.containsKey(str);
    }

    public final void loadOmcIfNecessary(Context context) {
        gi.k.m(context, "context");
        LogTagBuildersKt.info(this, "loadOmcIfNecessary");
        if (context.getContentResolver() == null) {
            LogTagBuildersKt.info(this, "contentResolver is null");
            return;
        }
        if (this.openMarketCustomization == null) {
            LogTagBuildersKt.info(this, "sOpenMarketCustomization is null");
            return;
        }
        Object systemService = context.getSystemService("device_policy");
        gi.k.k(systemService, "null cannot be cast to non-null type android.app.admin.DevicePolicyManager");
        String strSemGetDeviceOwner = ((DevicePolicyManager) systemService).semGetDeviceOwner();
        LogTagBuildersKt.warn(this, "deviceOwner : " + strSemGetDeviceOwner);
        if (strSemGetDeviceOwner != null && !gi.k.d(getAMXPackageName(), strSemGetDeviceOwner)) {
            LogTagBuildersKt.warn(this, "DeviceOwnerMode now.");
            return;
        }
        OpenMarketCustomization openMarketCustomization = this.openMarketCustomization;
        Uri uri = openMarketCustomization != null ? openMarketCustomization.getUri() : null;
        OpenMarketCustomization openMarketCustomization2 = this.openMarketCustomization;
        LogTagBuildersKt.info(this, "omcUri : " + (openMarketCustomization2 != null ? openMarketCustomization2.getUri() : null));
        if (uri == null) {
            LogTagBuildersKt.info(this, "loadOmcIfNecessary uri is null");
        } else {
            setIconTitleValue(context, uri);
        }
    }

    public final void setIconTitleValue(Context context, Uri uri) {
        gi.k.m(context, "context");
        OpenMarketCustomization openMarketCustomization = this.openMarketCustomization;
        Integer numValueOf = openMarketCustomization != null ? Integer.valueOf(openMarketCustomization.getState()) : null;
        if (uri != null) {
            try {
                Cursor cursorQuery = context.getContentResolver().query(uri, null, null, null, null);
                if (cursorQuery != null) {
                    try {
                        LogTagBuildersKt.info(this, "setIconTitleValue() cursor : " + cursorQuery);
                        while (cursorQuery.moveToNext()) {
                            int i6 = cursorQuery.getColumnIndex("state") > 0 ? cursorQuery.getInt(cursorQuery.getColumnIndex("state")) : 0;
                            if (numValueOf == null || i6 != numValueOf.intValue()) {
                                LogTagBuildersKt.info(this, "setIconTitleValue() state : " + i6);
                                IconTitleValue iconTitleValue = new IconTitleValue();
                                iconTitleValue.setIconPackage(cursorQuery.getString(cursorQuery.getColumnIndex(OMC_COLS_PACKAGE)));
                                iconTitleValue.setTitle(cursorQuery.getString(cursorQuery.getColumnIndex("title")));
                                byte[] blob = cursorQuery.getBlob(cursorQuery.getColumnIndex(OMC_COLS_ICON));
                                if (blob != null) {
                                    iconTitleValue.setIcon(BitmapFactory.decodeByteArray(blob, 0, blob.length));
                                }
                                if (iconTitleValue.isValid()) {
                                    if (iconTitleValue.getTitle() == null) {
                                        LogTagBuildersKt.info(this, "loadOmcIfNecessary insert title = null");
                                        iconTitleValue.setTitle("");
                                    }
                                    if (iconTitleValue.getIcon() == null) {
                                        LogTagBuildersKt.info(this, "loadOmcIfNecessary insert icon = null");
                                        iconTitleValue.setIcon(this.honeySystemSource.getIconSource().getDefaultIcon());
                                    }
                                    String iconPackage = iconTitleValue.getIconPackage();
                                    HashMap<String, IconTitleValue> map = this.omcAutoInstallApp;
                                    gi.k.j(iconPackage);
                                    map.put(iconPackage, iconTitleValue);
                                    LogTagBuildersKt.info(this, "loadOmcIfNecessary insert package = " + iconTitleValue.getIconPackage() + " / title = " + iconTitleValue.getTitle());
                                } else {
                                    LogTagBuildersKt.info(this, "loadOmcIfNecessary insert fail package = " + iconTitleValue.getIconPackage() + " / title = " + iconTitleValue.getTitle());
                                }
                            }
                        }
                        k9.c.l(cursorQuery, null);
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            k9.c.l(cursorQuery, th2);
                            throw th3;
                        }
                    }
                }
            } catch (IllegalArgumentException e3) {
                LogTagBuildersKt.info(this, "Exception loading omc title and icon : " + e3);
            }
        }
    }

    public final void setOMCIconInfo(AppItem appItem, ItemData itemData) {
        gi.k.m(appItem, "appItem");
        gi.k.m(itemData, "itemData");
        appItem.setIconState(new MutableLiveData<>(IconState.OMC_RESTORED));
        appItem.setLabel(new MutableLiveData<>(itemData.getTitle()));
        appItem.setIcon(new MutableLiveData<>(this.context.getPackageManager().semGetDrawableForIconTray(new BitmapDrawable(this.context.getResources(), itemData.getIcon()), 16)));
    }

    public final void setsOpenMarketCustomization(Context context, HoneyDataSource honeyDataSource) {
        gi.k.m(context, "context");
        gi.k.m(honeyDataSource, "dataSource");
        OpenMarketCustomization chinaOMC = Rune.Companion.getSUPPORT_CHINA_MODEL() ? new ChinaOMC(context) : new OpenOMC(context);
        this.openMarketCustomization = chinaOMC;
        this.honeyDataSource = honeyDataSource;
        LogTagBuildersKt.info(this, "setup : " + chinaOMC);
    }

    public final void updateItemInfo(Context context, Uri uri, List<ItemData> list, c cVar, c cVar2) {
        gi.k.m(context, "context");
        gi.k.m(list, "omcItems");
        gi.k.m(cVar, "removeChangedItem");
        gi.k.m(cVar2, "updateChangedItem");
        if (uri != null) {
            try {
                Cursor cursorQuery = context.getContentResolver().query(uri, null, null, null, null);
                if (cursorQuery != null) {
                    while (cursorQuery.moveToNext()) {
                        try {
                            String string = cursorQuery.getString(cursorQuery.getColumnIndex(OMC_COLS_PACKAGE));
                            gi.k.l(string, "cursor.getString(\n      …                        )");
                            if (!TextUtils.isEmpty(string)) {
                                for (ItemData itemData : list) {
                                    String component = itemData.getComponent();
                                    String str = component != null ? (String) dn.n.D0(component, new String[]{"/"}).get(0) : null;
                                    if (str != null && gi.k.d(str, string)) {
                                        LogTagBuildersKt.info(this, "updateItemInfo : " + itemData);
                                        updateItemInfo(cursorQuery, itemData, cVar, cVar2);
                                    }
                                }
                            }
                        } catch (Throwable th2) {
                            try {
                                throw th2;
                            } catch (Throwable th3) {
                                k9.c.l(cursorQuery, th2);
                                throw th3;
                            }
                        }
                    }
                    k9.c.l(cursorQuery, null);
                }
            } catch (Exception e3) {
                LogTagBuildersKt.info(this, "Exception refresh omc title and icon : " + e3);
            }
        }
    }

    private final void updateItemInfo(Cursor cursor, ItemData itemData, c cVar, c cVar2) {
        OpenMarketCustomization openMarketCustomization = this.openMarketCustomization;
        Integer numValueOf = openMarketCustomization != null ? Integer.valueOf(openMarketCustomization.getState()) : null;
        int i6 = cursor.getInt(cursor.getColumnIndex("state"));
        if (numValueOf != null && i6 == numValueOf.intValue()) {
            cVar.invoke(itemData);
            return;
        }
        String string = cursor.getString(cursor.getColumnIndex("title"));
        byte[] blob = cursor.getBlob(cursor.getColumnIndex(OMC_COLS_ICON));
        LogTagBuildersKt.info(this, "omc title : " + string + ", icon : " + (blob == null ? "null" : "blob"));
        boolean z2 = true;
        boolean z3 = false;
        if (blob != null) {
            try {
                itemData.setIcon(BitmapFactory.decodeByteArray(blob, 0, blob.length));
                try {
                    LogTagBuildersKt.info(this, "omc title : " + string + " set icon");
                    z3 = true;
                } catch (Exception unused) {
                    z3 = true;
                    LogTagBuildersKt.errorInfo(this, "omc icon data error : " + blob.length);
                }
            } catch (Exception unused2) {
            }
        }
        if (TextUtils.isEmpty(string) || gi.k.d(string, itemData.getTitle())) {
            z2 = z3;
        } else {
            itemData.setTitle(string);
            LogTagBuildersKt.info(this, "omc title : " + string + " set title");
        }
        if (z2) {
            cVar2.invoke(itemData);
        }
    }
}
