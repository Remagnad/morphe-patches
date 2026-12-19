package com.samsung.android.gtscell;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.content.pm.ProviderInfo;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.CancellationSignal;
import android.os.Handler;
import android.os.Looper;
import com.samsung.android.gtscell.data.GtsCellProviderInfo;
import com.samsung.android.gtscell.data.GtsConfiguration;
import com.samsung.android.gtscell.data.GtsConfigurationFactory;
import com.samsung.android.gtscell.data.GtsExpressionBuilder;
import com.samsung.android.gtscell.data.GtsExpressionGroupKt;
import com.samsung.android.gtscell.data.GtsExpressionRaw;
import com.samsung.android.gtscell.data.GtsItem;
import com.samsung.android.gtscell.data.GtsItemBuilder;
import com.samsung.android.gtscell.data.GtsItemFormat;
import com.samsung.android.gtscell.data.GtsItemSupplier;
import com.samsung.android.gtscell.data.GtsItemSupplierGroup;
import com.samsung.android.gtscell.data.cell.GtsExpressionCell;
import com.samsung.android.gtscell.data.cell.GtsItemCell;
import com.samsung.android.gtscell.data.result.GtsItemResult;
import com.samsung.android.gtscell.data.result.GtsResult;
import com.samsung.android.gtscell.log.GLogger;
import com.samsung.android.gtscell.utils.GtsJsonHelper;
import com.samsung.android.gtscell.utils.GtsProcessController;
import com.samsung.android.gtscell.utils.GtsTimer;
import gi.k;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;
import kotlin.jvm.internal.f;
import mm.d;
import mm.n;
import nm.o;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public abstract class GtsCellProvider extends ContentProvider implements GtsCellItemProvider {
    public static final String ACTION_GTS_CELL = "com.samsung.android.gts.action.GTS_CELL";
    public static final String ACTION_GTS_SETTINGS = "com.samsung.android.gts.action.GTS_SETTINGS";
    public static final String CATEGORY_AOD = "com.samsung.android.gts.category.AOD";
    public static final String CATEGORY_COVER_SCREEN = "com.samsung.android.gts.category.COVER_SCREEN";
    public static final String CATEGORY_DEFAULT = "com.samsung.android.gts.category.DEFAULT";
    public static final String CATEGORY_HOME_SCREEN = "com.samsung.android.gts.category.HOME_SCREEN";
    public static final String CATEGORY_LOCK_SCREEN = "com.samsung.android.gts.category.LOCK_SCREEN";
    public static final String CATEGORY_SETTINGS = "com.samsung.android.gts.category.SETTINGS";
    public static final Companion Companion = new Companion(null);
    public static final String EXTRA_ENLARGEABLE_THUMBNAIL_SIZE = "enlargeable_thumbnail_size";
    public static final String EXTRA_FINISH_CALLBACK = "finish_callback";
    public static final String EXTRA_GTS_ACTION = "gts_action";
    public static final String EXTRA_GTS_CELL_CONFIG = "gts_cell_config";
    public static final String EXTRA_GTS_CELL_RESULT = "gts_cell_result";
    public static final String EXTRA_GTS_CELL_URIS = "gts_cell_uris";
    public static final String EXTRA_GTS_CELL_VERSION = "gts_cell_version";
    public static final String EXTRA_GTS_EXPRESSION_CELL = "gts_expression_cell";
    public static final String EXTRA_GTS_ITEM_CELL = "gts_item_cell";
    public static final String EXTRA_GTS_ITEM_KEYS = "gts_item_keys";
    public static final String EXTRA_TARGET_CATEGORY = "target_category";
    public static final String EXTRA_THUMBNAIL_SIZE = "thumbnail_size";
    public static final String EXTRA_TIMEOUT = "timeout";
    private static final String GTS_CLIENT_PACKAGE = "com.samsung.android.gts";
    public static final String METADATA_GTS_CELL_VERSION = "com.samsung.android.gtscell.VERSION";
    public static final String METADATA_GTS_ITEM_MAX_VERSION = "com.samsung.android.gts.ITEM_MAX_VERSION";
    public static final String METHOD_GET_DONE = "get_done";
    public static final String METHOD_GET_EXPRESSION = "get_expression";
    public static final String METHOD_GET_ITEM = "get_item";
    public static final String METHOD_SET_ITEM = "set_item";
    public static final int VAL_ACTION_BACKUP = 2;
    public static final int VAL_ACTION_SHARE = 1;
    private static final long VAL_TIMEOUT = 10000;
    private final d config$delegate = k.G(new GtsCellProvider$config$2(this));
    private final d gtsCellVersion$delegate = k.G(new GtsCellProvider$gtsCellVersion$2(this));
    private ProviderInfo providerInfo;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public static final class GtsItemSender {
        private final GtsResult.Builder builder;
        private final GtsItemCell cell;
        private final GtsConfiguration configuration;
        private final RemoteCallback finishCallback;
        private final int gtsCellVersion;
        private final Set<String> itemSet;
        private final AtomicBoolean respond;
        private final GtsCellProvider$GtsItemSender$resultCallback$1 resultCallback;
        private final GtsTimer timer;

        /* JADX WARN: Type inference failed for: r2v5, types: [com.samsung.android.gtscell.GtsCellProvider$GtsItemSender$resultCallback$1] */
        public GtsItemSender(GtsItemCell gtsItemCell, GtsConfiguration gtsConfiguration, RemoteCallback remoteCallback, int i6, long j10) {
            k.n(gtsItemCell, "cell");
            k.n(gtsConfiguration, "configuration");
            k.n(remoteCallback, "finishCallback");
            this.cell = gtsItemCell;
            this.configuration = gtsConfiguration;
            this.finishCallback = remoteCallback;
            this.gtsCellVersion = i6;
            LinkedHashSet linkedHashSet = new LinkedHashSet();
            Iterator<T> it = gtsItemCell.getItems().iterator();
            while (it.hasNext()) {
                linkedHashSet.add(((GtsItem) it.next()).getKey());
            }
            this.itemSet = linkedHashSet;
            this.builder = new GtsResult.Builder();
            this.respond = new AtomicBoolean(false);
            this.resultCallback = new ResultCallback() { // from class: com.samsung.android.gtscell.GtsCellProvider$GtsItemSender$resultCallback$1
                @Override // com.samsung.android.gtscell.ResultCallback
                public synchronized void onResult(GtsItemResult gtsItemResult) {
                    k.n(gtsItemResult, "result");
                    synchronized (this.this$0) {
                        GLogger.Companion companion = GLogger.Companion;
                        companion.getGlobal().debug("setData(GtsItemResult):", gtsItemResult);
                        if (this.this$0.itemSet.contains(gtsItemResult.getItemKey())) {
                            this.this$0.builder.getItemResults().add(gtsItemResult);
                            this.this$0.itemSet.remove(gtsItemResult.getItemKey());
                        }
                        if (this.this$0.itemSet.isEmpty()) {
                            this.this$0.timer.stop();
                            if (!this.this$0.respond.getAndSet(true)) {
                                this.this$0.builder.setState(GtsResult.State.COMPLETE);
                                companion.getGlobal().debug("setData(GtsResult):", this.this$0.builder.getState());
                                RemoteCallback remoteCallback2 = this.this$0.finishCallback;
                                Bundle bundle = new Bundle();
                                bundle.putParcelable(GtsCellProvider.EXTRA_GTS_CELL_CONFIG, this.this$0.configuration);
                                bundle.putParcelable(GtsCellProvider.EXTRA_GTS_CELL_RESULT, this.this$0.builder.build());
                                bundle.putInt(GtsCellProvider.EXTRA_GTS_CELL_VERSION, this.this$0.gtsCellVersion);
                                remoteCallback2.sendResult(bundle);
                            }
                        }
                    }
                }
            };
            this.timer = new GtsTimer(new Handler(Looper.getMainLooper()), j10, new Runnable() { // from class: com.samsung.android.gtscell.GtsCellProvider$GtsItemSender$timer$1
                @Override // java.lang.Runnable
                public void run() {
                    synchronized (this.this$0) {
                        if (!this.this$0.respond.getAndSet(true)) {
                            this.this$0.builder.setState(GtsResult.State.TIMEOUT);
                            GLogger.Companion.getGlobal().info("TIMEOUT !!!", new Object[0]);
                            Iterator it2 = this.this$0.itemSet.iterator();
                            while (it2.hasNext()) {
                                this.this$0.builder.getItemResults().add(new GtsItemResult.Error((String) it2.next(), GtsItemResult.ErrorReason.TIMEOUT, GtsCellProvider.EXTRA_TIMEOUT, null, 8, null));
                            }
                            RemoteCallback remoteCallback2 = this.this$0.finishCallback;
                            Bundle bundle = new Bundle();
                            bundle.putParcelable(GtsCellProvider.EXTRA_GTS_CELL_RESULT, this.this$0.builder.build());
                            bundle.putParcelable(GtsCellProvider.EXTRA_GTS_CELL_CONFIG, this.this$0.configuration);
                            bundle.putInt(GtsCellProvider.EXTRA_GTS_CELL_VERSION, this.this$0.gtsCellVersion);
                            remoteCallback2.sendResult(bundle);
                        }
                    }
                }
            });
        }

        public final boolean isRespond() {
            return this.respond.get();
        }

        public final void send(e eVar) {
            k.n(eVar, "action");
            this.timer.start();
            Iterator<T> it = this.cell.getItems().iterator();
            while (it.hasNext()) {
                eVar.invoke((GtsItem) it.next(), this.resultCallback);
            }
        }
    }

    /* JADX INFO: renamed from: com.samsung.android.gtscell.GtsCellProvider$grantUriPermissions$1, reason: invalid class name */
    public static final class AnonymousClass1 extends kotlin.jvm.internal.k implements e {
        public AnonymousClass1() {
            super(2);
        }

        @Override // um.e
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            invoke((GtsItem) obj, (String) obj2);
            return n.f17980a;
        }

        public final void invoke(GtsItem gtsItem, String str) {
            k.n(gtsItem, "$this$grantUriPermissions");
            k.n(str, "callingPkg");
            if (gtsItem.getFormat() == GtsItemFormat.FORMAT_URI) {
                Uri uri = (Uri) gtsItem.getTypedValue();
                GLogger.Companion.getGlobal().debug("grantUriPermissions: uri=", uri);
                Context context = GtsCellProvider.this.getContext();
                if (context != null) {
                    context.grantUriPermission(str, uri, 1);
                } else {
                    k.X();
                    throw null;
                }
            }
        }
    }

    private final boolean checkAction(GtsItemSupplier gtsItemSupplier, int i6) {
        return i6 == 2 ? gtsItemSupplier.getCanBackup() : gtsItemSupplier.getCanShare();
    }

    private final GtsConfiguration getConfig() {
        return (GtsConfiguration) this.config$delegate.getValue();
    }

    private final GtsCellProviderInfo getGtsCellProviderInfo() {
        ProviderInfo providerInfo = this.providerInfo;
        if (providerInfo == null) {
            k.Z("providerInfo");
            throw null;
        }
        int iconResource = providerInfo.getIconResource();
        ProviderInfo providerInfo2 = this.providerInfo;
        if (providerInfo2 == null) {
            k.Z("providerInfo");
            throw null;
        }
        Context context = getContext();
        if (context == null) {
            k.X();
            throw null;
        }
        k.i(context, "context!!");
        String string = providerInfo2.loadLabel(context.getPackageManager()).toString();
        ProviderInfo providerInfo3 = this.providerInfo;
        if (providerInfo3 == null) {
            k.Z("providerInfo");
            throw null;
        }
        String str = providerInfo3.packageName;
        k.i(str, "providerInfo.packageName");
        ProviderInfo providerInfo4 = this.providerInfo;
        if (providerInfo4 != null) {
            return new GtsCellProviderInfo(iconResource, string, str, providerInfo4.authority);
        }
        k.Z("providerInfo");
        throw null;
    }

    private final int getGtsCellVersion() {
        return ((Number) this.gtsCellVersion$delegate.getValue()).intValue();
    }

    private final void grantUriPermissions(List<GtsItem> list) {
        Collection<GtsItem> collectionValues;
        AnonymousClass1 anonymousClass1 = new AnonymousClass1();
        String callingPackage = getCallingPackage();
        if (callingPackage == null) {
            callingPackage = GTS_CLIENT_PACKAGE;
        }
        for (GtsItem gtsItem : list) {
            anonymousClass1.invoke(gtsItem, callingPackage);
            Map<String, GtsItem> embeddedItems = gtsItem.getEmbeddedItems();
            if (embeddedItems != null && (collectionValues = embeddedItems.values()) != null) {
                Iterator<T> it = collectionValues.iterator();
                while (it.hasNext()) {
                    anonymousClass1.invoke((GtsItem) it.next(), callingPackage);
                }
            }
        }
    }

    private final void revokeUriPermissions(List<? extends Uri> list) {
        String callingPackage = getCallingPackage();
        if (callingPackage == null) {
            callingPackage = GTS_CLIENT_PACKAGE;
        }
        for (Uri uri : list) {
            GLogger.Companion.getGlobal().debug("revokeUriPermissions called. uri=", uri);
            Context context = getContext();
            if (context == null) {
                k.X();
                throw null;
            }
            context.revokeUriPermission(callingPackage, uri, 1);
        }
    }

    @Override // android.content.ContentProvider
    public void attachInfo(Context context, ProviderInfo providerInfo) {
        k.n(providerInfo, "info");
        if (!k.d(providerInfo.readPermission, "android.permission.WRITE_SECURE_SETTINGS")) {
            throw new SecurityException("Provider must have android.permission.WRITE_SECURE_SETTINGS permission");
        }
        this.providerInfo = providerInfo;
        super.attachInfo(context, providerInfo);
    }

    /* JADX WARN: Code duplicated, block: B:51:0x0167  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // android.content.ContentProvider
    public Bundle call(String str, String str2, Bundle bundle) {
        GtsExpressionRaw gtsExpressionRaw;
        ArrayList parcelableArrayList;
        GtsExpressionRaw gtsExpressionRaw2;
        GtsItem gtsItem;
        k.n(str, "method");
        GLogger.Companion companion = GLogger.Companion;
        boolean z2 = false;
        companion.getGlobal().debug("call: ".concat(str), new Object[0]);
        boolean z3 = true;
        switch (str.hashCode()) {
            case 1279690529:
                if (str.equals(METHOD_GET_EXPRESSION) && bundle != null) {
                    String string = bundle.getString(EXTRA_TARGET_CATEGORY, CATEGORY_DEFAULT);
                    k.i(string, "ex.getString(EXTRA_TARGE…TEGORY, CATEGORY_DEFAULT)");
                    int i6 = bundle.getInt(EXTRA_GTS_ACTION, 1);
                    GtsExpressionBuilder.Companion companion2 = GtsExpressionBuilder.Companion;
                    companion2.setThumbnailSize(bundle.getInt(EXTRA_THUMBNAIL_SIZE));
                    companion2.setEnlargeableThumbnailSize(bundle.getInt(EXTRA_ENLARGEABLE_THUMBNAIL_SIZE));
                    companion.getGlobal().debug("getExpression: category=" + string + ", action=" + i6, new Object[0]);
                    onGetGtsExpressionStarted(string);
                    ArrayList arrayList = new ArrayList();
                    for (GtsItemSupplierGroup gtsItemSupplierGroup : getGtsItemGroups(string)) {
                        String name = gtsItemSupplierGroup.getName();
                        List<GtsItemSupplier> suppliers = gtsItemSupplierGroup.getSuppliers();
                        ArrayList arrayList2 = new ArrayList();
                        for (GtsItemSupplier gtsItemSupplier : suppliers) {
                            if (!checkAction(gtsItemSupplier, i6) || (gtsExpressionRaw = gtsItemSupplier.getExpression().get(new GtsExpressionBuilder(gtsItemSupplier.getItemKey()).setActionType(i6))) == null) {
                                gtsExpressionRaw = null;
                            } else {
                                gtsItemSupplierGroup.verify(gtsItemSupplier, gtsExpressionRaw.getItemKey());
                            }
                            if (gtsExpressionRaw != null) {
                                arrayList2.add(gtsExpressionRaw);
                            }
                        }
                        arrayList.add(GtsExpressionGroupKt.of(name, arrayList2));
                    }
                    onGetGtsExpressionFinished(string);
                    String json = GtsJsonHelper.INSTANCE.toJson(new GtsExpressionCell(string, getConfig(), getGtsCellProviderInfo(), arrayList, getPrivateCategory(string), 0, 32, null));
                    GLogger.Companion.getGlobal().debug("getExpression(json):", json);
                    Bundle bundle2 = new Bundle();
                    bundle2.putString(EXTRA_GTS_EXPRESSION_CELL, json);
                    bundle2.putInt(EXTRA_GTS_CELL_VERSION, getGtsCellVersion());
                    return bundle2;
                }
                break;
            case 1415242960:
                if (str.equals(METHOD_SET_ITEM)) {
                    GtsResult.Builder builder = new GtsResult.Builder();
                    if (bundle != null) {
                        bundle.setClassLoader(RemoteCallback.class.getClassLoader());
                        RemoteCallback remoteCallback = (RemoteCallback) bundle.getParcelable(EXTRA_FINISH_CALLBACK);
                        String string2 = bundle.getString(EXTRA_GTS_ITEM_CELL);
                        if (string2 == null || remoteCallback == null) {
                            builder.setState(GtsResult.State.URI_ERROR);
                        } else {
                            companion.getGlobal().debug("setItem(json):", string2);
                            GtsItemCell gtsItemCell = (GtsItemCell) GtsJsonHelper.INSTANCE.fromJson(string2, GtsItemCell.class);
                            if (gtsItemCell != null) {
                                String category = gtsItemCell.getCategory();
                                GtsItemSender gtsItemSender = new GtsItemSender(gtsItemCell, getConfig(), remoteCallback, getGtsCellVersion(), bundle.getLong(EXTRA_TIMEOUT, VAL_TIMEOUT));
                                onSetGtsItemStarted(category, gtsItemCell.getItemCount());
                                gtsItemSender.timer.start();
                                for (GtsItem gtsItem2 : gtsItemSender.cell.getItems()) {
                                    GtsCellProvider$GtsItemSender$resultCallback$1 gtsCellProvider$GtsItemSender$resultCallback$1 = gtsItemSender.resultCallback;
                                    if (gtsItem2.getFormat().getFromGts()) {
                                        gtsCellProvider$GtsItemSender$resultCallback$1.onResult(new GtsItemResult.Error(gtsItem2.getKey(), GtsItemResult.ErrorReason.ITEM_MADE_BY_GTS, gtsItem2.getFormat() + " was made by gts", null, 8, null));
                                    } else {
                                        try {
                                            setGtsItem(category, gtsItem2, gtsItemCell.getConfiguration(), gtsCellProvider$GtsItemSender$resultCallback$1);
                                        } catch (Exception e3) {
                                            GLogger.Companion.getGlobal().error(e3, "setGtsItem", new Object[0]);
                                            gtsCellProvider$GtsItemSender$resultCallback$1.onResult(new GtsItemResult.Error(gtsItem2.getKey(), GtsItemResult.ErrorReason.FATAL, e3.getMessage(), null, 8, null));
                                        }
                                    }
                                }
                                onSetGtsItemFinished(category);
                                if (gtsItemSender.isRespond()) {
                                    builder.setState(GtsResult.State.COMPLETE);
                                }
                            } else {
                                builder.setState(GtsResult.State.JSON_ERROR);
                            }
                        }
                    } else {
                        builder.setState(GtsResult.State.EXTRA_ERROR);
                    }
                    GLogger.Companion.getGlobal().debug("setData(GtsResult):", builder.getState());
                    Bundle bundle3 = new Bundle();
                    bundle3.putParcelable(EXTRA_GTS_CELL_CONFIG, getConfig());
                    bundle3.putParcelable(EXTRA_GTS_CELL_RESULT, builder.build());
                    bundle3.putInt(EXTRA_GTS_CELL_VERSION, getGtsCellVersion());
                    return bundle3;
                }
                break;
            case 1976201931:
                if (str.equals(METHOD_GET_DONE)) {
                    if (bundle != null && (parcelableArrayList = bundle.getParcelableArrayList(EXTRA_GTS_CELL_URIS)) != null) {
                        revokeUriPermissions(parcelableArrayList);
                    }
                    GtsProcessController gtsProcessController = GtsProcessController.INSTANCE;
                    Context context = getContext();
                    if (context == null) {
                        k.X();
                        throw null;
                    }
                    k.i(context, "context!!");
                    gtsProcessController.setProcessImportant(context, false);
                    onReleaseProvider();
                }
                break;
            case 1976355420:
                if (str.equals(METHOD_GET_ITEM) && bundle != null) {
                    GtsProcessController gtsProcessController2 = GtsProcessController.INSTANCE;
                    Context context2 = getContext();
                    if (context2 == null) {
                        k.X();
                        throw null;
                    }
                    k.i(context2, "context!!");
                    gtsProcessController2.setProcessImportant(context2, true);
                    String string3 = bundle.getString(EXTRA_TARGET_CATEGORY, CATEGORY_DEFAULT);
                    k.i(string3, "ex.getString(EXTRA_TARGE…TEGORY, CATEGORY_DEFAULT)");
                    int i10 = bundle.getInt(EXTRA_GTS_ACTION, 1);
                    List<String> stringArrayList = bundle.getStringArrayList(EXTRA_GTS_ITEM_KEYS);
                    if (stringArrayList == null) {
                        stringArrayList = o.f18313e;
                    }
                    companion.getGlobal().debug("getItem: category=" + string3 + ", action=" + i10, new Object[0]);
                    companion.getGlobal().debug("getItem: itemKeys=", stringArrayList);
                    onGetGtsItemStarted(string3, stringArrayList);
                    ArrayList arrayList3 = new ArrayList();
                    ArrayList arrayList4 = new ArrayList();
                    if (!stringArrayList.isEmpty()) {
                        for (GtsItemSupplierGroup gtsItemSupplierGroup2 : getGtsItemGroups(string3)) {
                            List<GtsItemSupplier> suppliers2 = gtsItemSupplierGroup2.getSuppliers();
                            ArrayList arrayList5 = new ArrayList();
                            for (GtsItemSupplier gtsItemSupplier2 : suppliers2) {
                                if (!((stringArrayList.contains(gtsItemSupplier2.getItemKey()) && checkAction(gtsItemSupplier2, i10)) ? z3 : z2) || (gtsItem = gtsItemSupplier2.getItem().get(new GtsItemBuilder(gtsItemSupplier2.getItemKey()).setActionType(i10))) == null) {
                                    gtsItem = null;
                                } else {
                                    gtsItemSupplierGroup2.verify(gtsItemSupplier2, gtsItem.getKey());
                                }
                                if (gtsItem != null) {
                                    arrayList5.add(gtsItem);
                                }
                                z2 = false;
                                z3 = true;
                            }
                            arrayList3.addAll(arrayList5);
                            List<GtsItemSupplier> suppliers3 = gtsItemSupplierGroup2.getSuppliers();
                            ArrayList arrayList6 = new ArrayList();
                            for (GtsItemSupplier gtsItemSupplier3 : suppliers3) {
                                if (gtsItemSupplier3.getOverrideExpression() == null) {
                                    gtsExpressionRaw2 = null;
                                } else if (!(stringArrayList.contains(gtsItemSupplier3.getItemKey()) && checkAction(gtsItemSupplier3, i10)) || (gtsExpressionRaw2 = gtsItemSupplier3.getOverrideExpression().get(new GtsExpressionBuilder(gtsItemSupplier3.getItemKey()).setActionType(i10))) == null) {
                                    gtsExpressionRaw2 = null;
                                } else {
                                    gtsItemSupplierGroup2.verify(gtsItemSupplier3, gtsExpressionRaw2.getItemKey());
                                }
                                if (gtsExpressionRaw2 != null) {
                                    arrayList6.add(gtsExpressionRaw2);
                                }
                            }
                            arrayList4.addAll(arrayList6);
                            z2 = false;
                            z3 = true;
                        }
                    }
                    onGetGtsItemFinished(string3);
                    grantUriPermissions(arrayList3);
                    String json2 = GtsJsonHelper.INSTANCE.toJson(new GtsItemCell(string3, getConfig(), getGtsCellProviderInfo(), arrayList3, arrayList4, getPrivateCategory(string3), 0, 64, null));
                    GLogger.Companion.getGlobal().debug("getItem(json):", json2);
                    Bundle bundle4 = new Bundle();
                    bundle4.putString(EXTRA_GTS_ITEM_CELL, json2);
                    bundle4.putInt(EXTRA_GTS_CELL_VERSION, getGtsCellVersion());
                    return bundle4;
                }
                break;
        }
        return super.call(str, str2, bundle);
    }

    @Override // android.content.ContentProvider
    public final int delete(Uri uri, Bundle bundle) {
        k.n(uri, "uri");
        return 0;
    }

    public GtsConfiguration getConfiguration() {
        GtsConfigurationFactory gtsConfigurationFactory = GtsConfigurationFactory.INSTANCE;
        Context context = getContext();
        if (context != null) {
            k.i(context, "context!!");
            return gtsConfigurationFactory.make(context);
        }
        k.X();
        throw null;
    }

    @Override // com.samsung.android.gtscell.GtsCellItemProvider
    public String getPrivateCategory(String str) {
        k.n(str, "category");
        return GtsCellItemProvider.DefaultImpls.getPrivateCategory(this, str);
    }

    @Override // android.content.ContentProvider
    public final String getType(Uri uri) {
        k.n(uri, "uri");
        return "application/octet-stream";
    }

    @Override // android.content.ContentProvider
    public final Uri insert(Uri uri, ContentValues contentValues) {
        k.n(uri, "uri");
        return null;
    }

    public boolean isActive() {
        return true;
    }

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        GLogger.Companion.getGlobal().info("version", BuildConfig.VERSION_NAME);
        return true;
    }

    public void onGetGtsExpressionFinished(String str) {
        k.n(str, "category");
    }

    public void onGetGtsExpressionStarted(String str) {
        k.n(str, "category");
    }

    public void onGetGtsItemFinished(String str) {
        k.n(str, "category");
    }

    public void onGetGtsItemStarted(String str, List<String> list) {
        k.n(str, "category");
        k.n(list, "itemKeys");
    }

    public void onReleaseProvider() {
    }

    public void onSetGtsItemFinished(String str) {
        k.n(str, "category");
    }

    public void onSetGtsItemStarted(String str, int i6) {
        k.n(str, "category");
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, Bundle bundle, CancellationSignal cancellationSignal) {
        k.n(uri, "uri");
        return null;
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, Bundle bundle) {
        k.n(uri, "uri");
        return 0;
    }

    @Override // android.content.ContentProvider
    public final int delete(Uri uri, String str, String[] strArr) {
        k.n(uri, "uri");
        return 0;
    }

    @Override // android.content.ContentProvider
    public final Uri insert(Uri uri, ContentValues contentValues, Bundle bundle) {
        k.n(uri, "uri");
        return null;
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        k.n(uri, "uri");
        return null;
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        k.n(uri, "uri");
        return 0;
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2, CancellationSignal cancellationSignal) {
        k.n(uri, "uri");
        return null;
    }
}
