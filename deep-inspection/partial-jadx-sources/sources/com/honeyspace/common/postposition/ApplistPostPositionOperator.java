package com.honeyspace.common.postposition;

import android.content.Context;
import android.os.Process;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.PostPositionDataSource;
import com.honeyspace.sdk.database.entity.PostPositionAppsData;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.FolderItem;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class ApplistPostPositionOperator implements LogTag {
    private ApplistPostPositioner applistPositioner;

    @Inject
    @ApplicationContext
    public Context context;
    private HoneyDataSource honeyDataSource;

    @Inject
    public HoneySystemSource honeySystemSource;

    @Inject
    public CoroutineDispatcher ioDispatcher;
    private PostPositionDataSource postPositionDataSource;
    private HoneySpaceInfo spaceInfo;
    private final String tag = "ApplistPostPositionOperator";

    /* JADX INFO: renamed from: com.honeyspace.common.postposition.ApplistPostPositionOperator$addItem$3, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.common.postposition.ApplistPostPositionOperator$addItem$3", f = "ApplistPostPositionOperator.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass3 extends SuspendLambda implements e {
        final /* synthetic */ e $extraOperation;
        final /* synthetic */ AppItem $item;
        final /* synthetic */ String $packageName;
        int label;
        final /* synthetic */ ApplistPostPositionOperator this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass3(String str, ApplistPostPositionOperator applistPostPositionOperator, AppItem appItem, e eVar, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$packageName = str;
            this.this$0 = applistPostPositionOperator;
            this.$item = appItem;
            this.$extraOperation = eVar;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass3(this.$packageName, this.this$0, this.$item, this.$extraOperation, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            String str = this.$packageName;
            ApplistPostPositionOperator applistPostPositionOperator = this.this$0;
            AppItem appItem = this.$item;
            e eVar = this.$extraOperation;
            PostPositionDataSource postPositionDataSource = applistPostPositionOperator.postPositionDataSource;
            if (postPositionDataSource == null) {
                k.Z("postPositionDataSource");
                throw null;
            }
            if (postPositionDataSource.isExistOnApps(str)) {
                LogTagBuildersKt.info(applistPostPositionOperator, "addItem : " + str);
                List<ComponentKey> activityList = applistPostPositionOperator.getHoneySystemSource().getPackageSource().getActivityList();
                ArrayList<ComponentKey> arrayList = new ArrayList();
                for (Object obj2 : activityList) {
                    ComponentKey componentKey = (ComponentKey) obj2;
                    if (k.d(componentKey.getComponentName().getPackageName(), str) && k.d(componentKey.getUser(), Process.myUserHandle())) {
                        arrayList.add(obj2);
                    }
                }
                for (ComponentKey componentKey2 : arrayList) {
                    PostPositionDataSource postPositionDataSource2 = applistPostPositionOperator.postPositionDataSource;
                    if (postPositionDataSource2 == null) {
                        k.Z("postPositionDataSource");
                        throw null;
                    }
                    PostPositionAppsData appsItem = postPositionDataSource2.getAppsItem(componentKey2.getPackageName());
                    if (appsItem != null) {
                        PostPositionActionResult postPositionActionResultAddAppItem = applistPostPositionOperator.addAppItem(componentKey2, appsItem, appItem);
                        eVar.invoke(postPositionActionResultAddAppItem.getType(), Boxing.boxInt(postPositionActionResultAddAppItem.getTargetFolderId()));
                    }
                }
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public ApplistPostPositionOperator() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final PostPositionActionResult addAppItem(ComponentKey componentKey, PostPositionAppsData postPositionAppsData, AppItem appItem) {
        ApplistPostPositioner applistPostPositioner = this.applistPositioner;
        if (applistPostPositioner != null) {
            return applistPostPositioner.addAppItem(componentKey, postPositionAppsData, appItem);
        }
        k.Z("applistPositioner");
        throw null;
    }

    private final PostPositionSharedPref getSharedPref() {
        ApplistPostPositioner applistPostPositioner = this.applistPositioner;
        if (applistPostPositioner != null) {
            return applistPostPositioner.getSharedPref();
        }
        k.Z("applistPositioner");
        throw null;
    }

    public final Object addItem(String str, AppItem appItem, e eVar, Continuation<? super n> continuation) {
        Object objWithContext;
        PostPositionDataSource postPositionDataSource = this.postPositionDataSource;
        n nVar = n.f17980a;
        return (postPositionDataSource != null && (objWithContext = BuildersKt.withContext(getIoDispatcher(), new AnonymousClass3(str, this, appItem, eVar, null), continuation)) == IntrinsicsKt.getCOROUTINE_SUSPENDED()) ? objWithContext : nVar;
    }

    public final Context getContext() {
        Context context = this.context;
        if (context != null) {
            return context;
        }
        k.Z("context");
        throw null;
    }

    public final HoneySystemSource getHoneySystemSource() {
        HoneySystemSource honeySystemSource = this.honeySystemSource;
        if (honeySystemSource != null) {
            return honeySystemSource;
        }
        k.Z("honeySystemSource");
        throw null;
    }

    public final CoroutineDispatcher getIoDispatcher() {
        CoroutineDispatcher coroutineDispatcher = this.ioDispatcher;
        if (coroutineDispatcher != null) {
            return coroutineDispatcher;
        }
        k.Z("ioDispatcher");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void init(PostPositionSharedPref postPositionSharedPref, HoneyDataSource honeyDataSource, PostPositionDataSource postPositionDataSource, CoverSyncHelper coverSyncHelper, HoneySpaceInfo honeySpaceInfo) {
        k.m(postPositionSharedPref, "sharedPref");
        k.m(honeyDataSource, "_honeyDataSource");
        k.m(postPositionDataSource, "_postPositionDataSource");
        k.m(coverSyncHelper, "coverSyncHelper");
        k.m(honeySpaceInfo, "_spaceInfo");
        this.honeyDataSource = honeyDataSource;
        this.postPositionDataSource = postPositionDataSource;
        this.spaceInfo = honeySpaceInfo;
        ApplistPostPositioner applistPostPositioner = new ApplistPostPositioner(honeyDataSource, postPositionDataSource, postPositionSharedPref, coverSyncHelper);
        this.applistPositioner = applistPostPositioner;
        applistPostPositioner.setUp();
        LogTagBuildersKt.info(this, "init");
    }

    public final void setContext(Context context) {
        k.m(context, "<set-?>");
        this.context = context;
    }

    public final void setHoneySystemSource(HoneySystemSource honeySystemSource) {
        k.m(honeySystemSource, "<set-?>");
        this.honeySystemSource = honeySystemSource;
    }

    public final void setIoDispatcher(CoroutineDispatcher coroutineDispatcher) {
        k.m(coroutineDispatcher, "<set-?>");
        this.ioDispatcher = coroutineDispatcher;
    }

    public final void writeFolderIdToPreference(String str, int i6) {
        k.m(str, "title");
        HoneySpaceInfo honeySpaceInfo = this.spaceInfo;
        if (honeySpaceInfo == null) {
            k.Z("spaceInfo");
            throw null;
        }
        if (honeySpaceInfo.isOneUiSpace()) {
            getSharedPref().writeFolderId(str, i6, true, DeviceStatusSource.Companion.getDISPLAY_MAIN().getValue());
        }
    }

    public final void writePreloadedFolderIdToPreference(String str, int i6) {
        k.m(str, "title");
        HoneySpaceInfo honeySpaceInfo = this.spaceInfo;
        if (honeySpaceInfo == null) {
            k.Z("spaceInfo");
            throw null;
        }
        if (honeySpaceInfo.isOneUiSpace()) {
            getSharedPref().writePreloadedFolderId(str, i6, DeviceStatusSource.Companion.getDISPLAY_MAIN().getValue());
        }
    }

    public final void writeRemoveFolderIdToPostPositionPref(FolderItem folderItem) {
        k.m(folderItem, "folderItem");
        HoneySpaceInfo honeySpaceInfo = this.spaceInfo;
        if (honeySpaceInfo == null) {
            k.Z("spaceInfo");
            throw null;
        }
        if (honeySpaceInfo.isOneUiSpace()) {
            PostPositionSharedPref sharedPref = getSharedPref();
            int id2 = folderItem.getId();
            DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
            String preloadedFolderName = sharedPref.getPreloadedFolderName(id2, companion.getDISPLAY_MAIN().getValue());
            boolean z2 = true;
            if (!(preloadedFolderName == null || preloadedFolderName.length() == 0)) {
                getSharedPref().writePreloadedFolderId(preloadedFolderName, PostPositionSharedPref.REMOVED, companion.getDISPLAY_MAIN().getValue());
                return;
            }
            String folderName = getSharedPref().getFolderName(folderItem.getId(), companion.getDISPLAY_MAIN().getValue());
            if (folderName == null) {
                folderName = getSharedPref().getFolderNameById(folderItem.getId(), companion.getDISPLAY_MAIN().getValue());
            }
            if (folderName != null && folderName.length() != 0) {
                z2 = false;
            }
            if (z2) {
                return;
            }
            getSharedPref().writeFolderId(folderName, PostPositionSharedPref.REMOVED, false, companion.getDISPLAY_MAIN().getValue());
        }
    }
}
