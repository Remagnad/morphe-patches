package com.honeyspace.common.postposition;

import android.content.ComponentName;
import android.content.Context;
import android.graphics.Point;
import android.net.Uri;
import android.os.Bundle;
import android.os.Process;
import android.os.SemSystemProperties;
import android.os.UserHandle;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.omc.OMCConfigOperator;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.PostPositionDataSource;
import com.honeyspace.sdk.database.entity.PostPositionFrontHomeData;
import com.honeyspace.sdk.database.entity.PostPositionHomeData;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.FolderItem;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.io.File;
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
public final class WorkspacePostPositionOperator implements LogTag {

    @Inject
    @ApplicationContext
    public Context context;
    private FrontWorkspacePostPositioner frontWorkspacePositioner;
    public HoneyDataSource honeyDataSource;

    @Inject
    public HoneySystemSource honeySystemSource;

    @Inject
    public CoroutineDispatcher ioDispatcher;
    private boolean isNoFDRState;
    private final OMCConfigOperator omcConfigOperator;
    public PostPositionDataSource postPositionDataSource;
    private PostPositionSharedPref sharedPref;
    private HoneySpaceInfo spaceInfo;
    private final String tag;
    private WorkspacePostPositioner workspacePositioner;

    /* JADX INFO: renamed from: com.honeyspace.common.postposition.WorkspacePostPositionOperator$addItem$3, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.common.postposition.WorkspacePostPositionOperator$addItem$3", f = "WorkspacePostPositionOperator.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass3 extends SuspendLambda implements e {
        final /* synthetic */ DisplayType $displayType;
        final /* synthetic */ e $extraOperation;
        final /* synthetic */ AppItem $item;
        final /* synthetic */ String $packageName;
        int label;
        final /* synthetic */ WorkspacePostPositionOperator this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass3(DisplayType displayType, String str, WorkspacePostPositionOperator workspacePostPositionOperator, AppItem appItem, e eVar, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$displayType = displayType;
            this.$packageName = str;
            this.this$0 = workspacePostPositionOperator;
            this.$item = appItem;
            this.$extraOperation = eVar;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass3(this.$displayType, this.$packageName, this.this$0, this.$item, this.$extraOperation, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            if (this.$displayType == DisplayType.MAIN) {
                String str = this.$packageName;
                WorkspacePostPositionOperator workspacePostPositionOperator = this.this$0;
                AppItem appItem = this.$item;
                e eVar = this.$extraOperation;
                if (workspacePostPositionOperator.getPostPositionDataSource().isExistOnHome(str)) {
                    LogTagBuildersKt.info(workspacePostPositionOperator, "addItem : " + str);
                    List<ComponentKey> activityList = workspacePostPositionOperator.getHoneySystemSource().getPackageSource().getActivityList();
                    ArrayList<ComponentKey> arrayList = new ArrayList();
                    for (Object obj2 : activityList) {
                        ComponentKey componentKey = (ComponentKey) obj2;
                        if (k.d(componentKey.getComponentName().getPackageName(), str) && k.d(componentKey.getUser(), Process.myUserHandle())) {
                            arrayList.add(obj2);
                        }
                    }
                    for (ComponentKey componentKey2 : arrayList) {
                        List<PostPositionHomeData> homeItems = workspacePostPositionOperator.getPostPositionDataSource().getHomeItems(componentKey2.getPackageName());
                        if (homeItems != null) {
                            for (PostPositionHomeData postPositionHomeData : homeItems) {
                                if (postPositionHomeData.getItemType() == 0) {
                                    UserHandle userHandleMyUserHandle = Process.myUserHandle();
                                    k.l(userHandleMyUserHandle, "myUserHandle()");
                                    PostPositionActionResult postPositionActionResultAddHomeItem = workspacePostPositionOperator.addHomeItem(componentKey2, userHandleMyUserHandle, postPositionHomeData, appItem);
                                    eVar.invoke(postPositionActionResultAddHomeItem.getType(), Boxing.boxInt(postPositionActionResultAddHomeItem.getTargetFolderId()));
                                }
                            }
                        }
                    }
                }
            } else if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                String str2 = this.$packageName;
                WorkspacePostPositionOperator workspacePostPositionOperator2 = this.this$0;
                AppItem appItem2 = this.$item;
                e eVar2 = this.$extraOperation;
                if (workspacePostPositionOperator2.getPostPositionDataSource().isExistOnFrontHome(str2)) {
                    LogTagBuildersKt.info(workspacePostPositionOperator2, "addItem(front) : " + str2);
                    List<ComponentKey> activityList2 = workspacePostPositionOperator2.getHoneySystemSource().getPackageSource().getActivityList();
                    ArrayList<ComponentKey> arrayList2 = new ArrayList();
                    for (Object obj3 : activityList2) {
                        ComponentKey componentKey3 = (ComponentKey) obj3;
                        if (k.d(componentKey3.getComponentName().getPackageName(), str2) && k.d(componentKey3.getUser(), Process.myUserHandle())) {
                            arrayList2.add(obj3);
                        }
                    }
                    for (ComponentKey componentKey4 : arrayList2) {
                        List<PostPositionFrontHomeData> frontHomeItems = workspacePostPositionOperator2.getPostPositionDataSource().getFrontHomeItems(componentKey4.getPackageName());
                        if (frontHomeItems != null) {
                            for (PostPositionFrontHomeData postPositionFrontHomeData : frontHomeItems) {
                                if (postPositionFrontHomeData.getItemType() == 0) {
                                    UserHandle userHandleMyUserHandle2 = Process.myUserHandle();
                                    k.l(userHandleMyUserHandle2, "myUserHandle()");
                                    PostPositionActionResult postPositionActionResultAddFrontHomeItem = workspacePostPositionOperator2.addFrontHomeItem(componentKey4, userHandleMyUserHandle2, postPositionFrontHomeData, appItem2);
                                    eVar2.invoke(postPositionActionResultAddFrontHomeItem.getType(), Boxing.boxInt(postPositionActionResultAddFrontHomeItem.getTargetFolderId()));
                                }
                            }
                        }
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
    public WorkspacePostPositionOperator(OMCConfigOperator oMCConfigOperator) {
        k.m(oMCConfigOperator, "omcConfigOperator");
        this.omcConfigOperator = oMCConfigOperator;
        this.tag = "WorkspacePostPositionOperator";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final PostPositionActionResult addFrontHomeItem(ComponentKey componentKey, UserHandle userHandle, PostPositionFrontHomeData postPositionFrontHomeData, AppItem appItem) {
        FrontWorkspacePostPositioner frontWorkspacePostPositioner = this.frontWorkspacePositioner;
        if (frontWorkspacePostPositioner != null) {
            return frontWorkspacePostPositioner.addHomeItem(componentKey, userHandle, postPositionFrontHomeData, appItem);
        }
        k.Z("frontWorkspacePositioner");
        throw null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final PostPositionActionResult addHomeItem(ComponentKey componentKey, UserHandle userHandle, PostPositionHomeData postPositionHomeData, AppItem appItem) {
        WorkspacePostPositioner workspacePostPositioner = this.workspacePositioner;
        if (workspacePostPositioner != null) {
            return workspacePostPositioner.addHomeItem(componentKey, userHandle, postPositionHomeData, appItem);
        }
        k.Z("workspacePositioner");
        throw null;
    }

    private final void clearPostPositionDB(PostPositionSharedPref postPositionSharedPref) {
        this.isNoFDRState = true;
        getPostPositionDataSource().deleteAllOnHome();
        getPostPositionDataSource().deleteAllOnApps();
        getPostPositionDataSource().deleteAllOnFrontHome();
        postPositionSharedPref.clearAll();
        postPositionSharedPref.putOMCPath(getOmcPath());
    }

    private final String getOmcPath() {
        String str = SemSystemProperties.get(ParserConstants.PERSIST_SYS_OMS_SUPPORT);
        k.l(str, "get(ParserConstants.PERSIST_SYS_OMS_SUPPORT)");
        String str2 = SemSystemProperties.get(ParserConstants.PERSIST_SYS_OMC_PATH);
        k.l(str2, "get(ParserConstants.PERSIST_SYS_OMC_PATH)");
        if (!k.d(ParserConstants.VALUE_TRUE, str)) {
            return str2;
        }
        if (str2.length() == 0) {
            LogTagBuildersKt.info(this, "path is null new omc path");
            String str3 = SemSystemProperties.get(ParserConstants.PERSIST_SYS_OMC_ETC_PATH);
            k.l(str3, "get(ParserConstants.PERSIST_SYS_OMC_ETC_PATH)");
            return str3;
        }
        if (new File(com.honeyspace.ui.common.parser.a.j(str2, "/default_application_order.xml")).exists()) {
            LogTagBuildersKt.info(this, "xml exist");
            return str2;
        }
        LogTagBuildersKt.info(this, "xml don't exist :  new omc path");
        String str4 = SemSystemProperties.get(ParserConstants.PERSIST_SYS_OMC_ETC_PATH);
        k.l(str4, "get(ParserConstants.PERSIST_SYS_OMC_ETC_PATH)");
        return str4;
    }

    private final boolean isOmcConfigChanged(boolean z2) {
        boolean z3 = ParserConstants.Companion.isSupportLayoutForOMC() && !z2 && this.omcConfigOperator.isOMCConfigChanged(getContext());
        LogTagBuildersKt.info(this, "isOmcConfigChanged: " + z3);
        return z3;
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0041  */
    private final boolean isSalesCodeChanged(PostPositionSharedPref postPositionSharedPref) {
        boolean z2;
        String omcPath = getOmcPath();
        if (postPositionSharedPref != null) {
            if (!(omcPath.length() == 0) && !k.d("", postPositionSharedPref.getOMCPath()) && !dn.n.k0(postPositionSharedPref.getOMCPath(), omcPath, false)) {
                String oMCPath = postPositionSharedPref.getOMCPath();
                if (oMCPath != null) {
                    String salesCode = SemSystemProperties.getSalesCode();
                    k.l(salesCode, "getSalesCode()");
                    if (dn.n.h0(oMCPath, salesCode, false)) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                } else {
                    z2 = false;
                }
                if (!z2) {
                    LogTagBuildersKt.info(this, "isSalesCodeChanged() - true");
                    return true;
                }
                LogTagBuildersKt.info(this, "omcPath is changed but salesCode is not changed.");
                postPositionSharedPref.putOMCPath(omcPath);
                return false;
            }
        }
        LogTagBuildersKt.info(this, "isSalesCodeChanged() - false");
        LogTagBuildersKt.info(this, "ppPref : " + postPositionSharedPref + " /systemOmcPath : " + omcPath + " /ppPref.getOMCPath() : " + (postPositionSharedPref != null ? postPositionSharedPref.getOMCPath() : ""));
        return false;
    }

    public final Object addItem(String str, AppItem appItem, DisplayType displayType, e eVar, Continuation<? super n> continuation) {
        Object objWithContext;
        PostPositionDataSource postPositionDataSource = this.postPositionDataSource;
        n nVar = n.f17980a;
        return (postPositionDataSource != null && (objWithContext = BuildersKt.withContext(getIoDispatcher(), new AnonymousClass3(displayType, str, this, appItem, eVar, null), continuation)) == IntrinsicsKt.getCOROUTINE_SUSPENDED()) ? objWithContext : nVar;
    }

    public final void addWidgetItem(PostPositionHomeData postPositionHomeData) {
        k.m(postPositionHomeData, "homeData");
        if (postPositionHomeData.getResultState()) {
            return;
        }
        LogTagBuildersKt.info(this, "addWidgetItem : " + postPositionHomeData.getComponentName());
        Bundle bundle = new Bundle();
        bundle.putParcelable("component", ComponentName.unflattenFromString(postPositionHomeData.getComponentName()));
        bundle.putInt("page", postPositionHomeData.getPageIndex());
        bundle.putParcelable("coordination_position", new Point(postPositionHomeData.getCellX(), postPositionHomeData.getCellY()));
        bundle.putParcelable("coordination_size", new Point(postPositionHomeData.getSpanX(), postPositionHomeData.getSpanY()));
        bundle.putBoolean(ExternalMethodEvent.ADD_BY_POSTPOSITION, true);
        Uri uri = Uri.parse("content://com.sec.android.app.launcher.settings");
        k.l(uri, "parse(\"content://com.sec…d.app.launcher.settings\")");
        Bundle bundleCall = getContext().getContentResolver().call(uri, "add_widget", (String) null, bundle);
        boolean z2 = false;
        if (bundleCall != null && bundleCall.getInt("invocation_result") == 0) {
            z2 = true;
        }
        if (z2) {
            postPositionHomeData.setResultState(true);
            getPostPositionDataSource().update(postPositionHomeData);
        }
    }

    public final Context getContext() {
        Context context = this.context;
        if (context != null) {
            return context;
        }
        k.Z("context");
        throw null;
    }

    public final HoneyDataSource getHoneyDataSource() {
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        if (honeyDataSource != null) {
            return honeyDataSource;
        }
        k.Z("honeyDataSource");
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

    public final PostPositionDataSource getPostPositionDataSource() {
        PostPositionDataSource postPositionDataSource = this.postPositionDataSource;
        if (postPositionDataSource != null) {
            return postPositionDataSource;
        }
        k.Z("postPositionDataSource");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void init(PostPositionSharedPref postPositionSharedPref, HoneyDataSource honeyDataSource, PostPositionDataSource postPositionDataSource, PreferenceDataSource preferenceDataSource, HoneySpaceInfo honeySpaceInfo) {
        k.m(postPositionSharedPref, "_sharedPref");
        k.m(honeyDataSource, "_honeyDataSource");
        k.m(postPositionDataSource, "_postPositionDataSource");
        k.m(preferenceDataSource, "preferenceDataSource");
        k.m(honeySpaceInfo, "_spaceInfo");
        setHoneyDataSource(honeyDataSource);
        setPostPositionDataSource(postPositionDataSource);
        this.sharedPref = postPositionSharedPref;
        postPositionSharedPref.setContainer(HoneyType.WORKSPACE.getType());
        this.spaceInfo = honeySpaceInfo;
        HoneyDataSource honeyDataSource2 = getHoneyDataSource();
        PostPositionDataSource postPositionDataSource2 = getPostPositionDataSource();
        PostPositionSharedPref postPositionSharedPref2 = this.sharedPref;
        if (postPositionSharedPref2 == null) {
            k.Z("sharedPref");
            throw null;
        }
        this.workspacePositioner = new WorkspacePostPositioner(honeyDataSource2, postPositionDataSource2, postPositionSharedPref2, getHoneySystemSource(), preferenceDataSource);
        HoneyDataSource honeyDataSource3 = getHoneyDataSource();
        PostPositionDataSource postPositionDataSource3 = getPostPositionDataSource();
        PostPositionSharedPref postPositionSharedPref3 = this.sharedPref;
        if (postPositionSharedPref3 == null) {
            k.Z("sharedPref");
            throw null;
        }
        this.frontWorkspacePositioner = new FrontWorkspacePostPositioner(honeyDataSource3, postPositionDataSource3, postPositionSharedPref3, getHoneySystemSource(), preferenceDataSource);
        LogTagBuildersKt.info(this, "init");
    }

    public final boolean isReloadNeeded(boolean z2) {
        if (!isOmcConfigChanged(z2)) {
            PostPositionSharedPref postPositionSharedPref = this.sharedPref;
            if (postPositionSharedPref == null) {
                k.Z("sharedPref");
                throw null;
            }
            if (!isSalesCodeChanged(postPositionSharedPref)) {
                LogTagBuildersKt.info(this, "isReloadNeeded() - false");
                if (ParserConstants.Companion.isSupportLayoutForOMC()) {
                    this.omcConfigOperator.saveOMCConfigChanged(getContext(), false);
                }
                return false;
            }
        }
        LogTagBuildersKt.info(this, "isReloadNeeded() - true");
        PostPositionSharedPref postPositionSharedPref2 = this.sharedPref;
        if (postPositionSharedPref2 == null) {
            k.Z("sharedPref");
            throw null;
        }
        clearPostPositionDB(postPositionSharedPref2);
        if (!ParserConstants.Companion.isSupportLayoutForOMC()) {
            return true;
        }
        this.omcConfigOperator.saveOMCConfigChanged(getContext(), false);
        return true;
    }

    public final void setContext(Context context) {
        k.m(context, "<set-?>");
        this.context = context;
    }

    public final void setHoneyDataSource(HoneyDataSource honeyDataSource) {
        k.m(honeyDataSource, "<set-?>");
        this.honeyDataSource = honeyDataSource;
    }

    public final void setHoneySystemSource(HoneySystemSource honeySystemSource) {
        k.m(honeySystemSource, "<set-?>");
        this.honeySystemSource = honeySystemSource;
    }

    public final void setIoDispatcher(CoroutineDispatcher coroutineDispatcher) {
        k.m(coroutineDispatcher, "<set-?>");
        this.ioDispatcher = coroutineDispatcher;
    }

    public final void setPostPositionDataSource(PostPositionDataSource postPositionDataSource) {
        k.m(postPositionDataSource, "<set-?>");
        this.postPositionDataSource = postPositionDataSource;
    }

    public final void writeFolderIdToPreference(String str, int i6, int i10) {
        k.m(str, "title");
        HoneySpaceInfo honeySpaceInfo = this.spaceInfo;
        if (honeySpaceInfo == null) {
            k.Z("spaceInfo");
            throw null;
        }
        if (honeySpaceInfo.isOneUiSpace()) {
            PostPositionSharedPref postPositionSharedPref = this.sharedPref;
            if (postPositionSharedPref != null) {
                postPositionSharedPref.writeFolderId(str, i6, true, i10);
            } else {
                k.Z("sharedPref");
                throw null;
            }
        }
    }

    public final void writePreloadedFolderIdToPreference(String str, int i6, int i10) {
        k.m(str, "title");
        HoneySpaceInfo honeySpaceInfo = this.spaceInfo;
        if (honeySpaceInfo == null) {
            k.Z("spaceInfo");
            throw null;
        }
        if (honeySpaceInfo.isOneUiSpace()) {
            PostPositionSharedPref postPositionSharedPref = this.sharedPref;
            if (postPositionSharedPref != null) {
                postPositionSharedPref.writePreloadedFolderId(str, i6, i10);
            } else {
                k.Z("sharedPref");
                throw null;
            }
        }
    }

    public final void writeRemoveFolderIdToPostPositionPref(FolderItem folderItem, int i6) {
        k.m(folderItem, "folderItem");
        HoneySpaceInfo honeySpaceInfo = this.spaceInfo;
        if (honeySpaceInfo == null) {
            k.Z("spaceInfo");
            throw null;
        }
        if (honeySpaceInfo.isOneUiSpace()) {
            PostPositionSharedPref postPositionSharedPref = this.sharedPref;
            if (postPositionSharedPref == null) {
                k.Z("sharedPref");
                throw null;
            }
            String preloadedFolderName = postPositionSharedPref.getPreloadedFolderName(folderItem.getId(), i6);
            boolean z2 = true;
            if (!(preloadedFolderName == null || preloadedFolderName.length() == 0)) {
                PostPositionSharedPref postPositionSharedPref2 = this.sharedPref;
                if (postPositionSharedPref2 != null) {
                    postPositionSharedPref2.writePreloadedFolderId(preloadedFolderName, PostPositionSharedPref.REMOVED, i6);
                    return;
                } else {
                    k.Z("sharedPref");
                    throw null;
                }
            }
            PostPositionSharedPref postPositionSharedPref3 = this.sharedPref;
            if (postPositionSharedPref3 == null) {
                k.Z("sharedPref");
                throw null;
            }
            String folderName = postPositionSharedPref3.getFolderName(folderItem.getId(), i6);
            if (folderName == null) {
                PostPositionSharedPref postPositionSharedPref4 = this.sharedPref;
                if (postPositionSharedPref4 == null) {
                    k.Z("sharedPref");
                    throw null;
                }
                folderName = postPositionSharedPref4.getFolderNameById(folderItem.getId(), i6);
            }
            if (folderName != null && folderName.length() != 0) {
                z2 = false;
            }
            if (z2) {
                return;
            }
            PostPositionSharedPref postPositionSharedPref5 = this.sharedPref;
            if (postPositionSharedPref5 != null) {
                postPositionSharedPref5.writeFolderId(folderName, PostPositionSharedPref.REMOVED, false, i6);
            } else {
                k.Z("sharedPref");
                throw null;
            }
        }
    }

    public final void addWidgetItem(PostPositionFrontHomeData postPositionFrontHomeData) {
        k.m(postPositionFrontHomeData, "homeData");
        if (postPositionFrontHomeData.getResultState()) {
            return;
        }
        LogTagBuildersKt.info(this, "addWidgetItem(front) : " + postPositionFrontHomeData.getComponentName());
        Bundle bundle = new Bundle();
        bundle.putParcelable("component", ComponentName.unflattenFromString(postPositionFrontHomeData.getComponentName()));
        bundle.putInt("page", postPositionFrontHomeData.getPageIndex());
        bundle.putParcelable("coordination_position", new Point(postPositionFrontHomeData.getCellX(), postPositionFrontHomeData.getCellY()));
        bundle.putParcelable("coordination_size", new Point(postPositionFrontHomeData.getSpanX(), postPositionFrontHomeData.getSpanY()));
        bundle.putInt("screenType", DisplayType.COVER.getValue());
        Uri uri = Uri.parse("content://com.sec.android.app.launcher.settings");
        k.l(uri, "parse(\"content://com.sec…d.app.launcher.settings\")");
        Bundle bundleCall = getContext().getContentResolver().call(uri, "add_widget", (String) null, bundle);
        boolean z2 = false;
        if (bundleCall != null && bundleCall.getInt("invocation_result") == 0) {
            z2 = true;
        }
        if (z2) {
            postPositionFrontHomeData.setResultState(true);
            getPostPositionDataSource().update(postPositionFrontHomeData);
        }
    }
}
