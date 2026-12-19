package com.honeyspace.ui.common.model;

import android.app.admin.DevicePolicyManager;
import android.content.Context;
import android.content.Intent;
import com.android.systemui.shared.launcher.DevicePolicyManagerCompat;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.ui.common.R;
import com.samsung.android.knox.EnterpriseDeviceManager;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.function.Supplier;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@Singleton
public final class WorkProfileStringCache {
    private static final String ALL_APPS_PERSONAL_TAB = "Launcher.ALL_APPS_PERSONAL_TAB";
    private static final String ALL_APPS_PERSONAL_TAB_ACCESSIBILITY = "Launcher.ALL_APPS_PERSONAL_TAB_ACCESSIBILITY";
    private static final String ALL_APPS_WORK_TAB = "Launcher.ALL_APPS_WORK_TAB";
    private static final String ALL_APPS_WORK_TAB_ACCESSIBILITY = "Launcher.ALL_APPS_WORK_TAB_ACCESSIBILITY";
    public static final Companion Companion = new Companion(null);
    private static final String DISABLED_BY_ADMIN_MESSAGE = "Launcher.DISABLED_BY_ADMIN_MESSAGE";
    private static final String PREFIX = "Launcher.";
    private static final String WIDGETS_PERSONAL_TAB = "Launcher.WIDGETS_PERSONAL_TAB";
    private static final String WIDGETS_WORK_TAB = "Launcher.WIDGETS_WORK_TAB";
    public static final String WORK_FOLDER_NAME = "Launcher.WORK_FOLDER_NAME";
    private static final String WORK_PROFILE_EDU = "Launcher.WORK_PROFILE_EDU";
    private static final String WORK_PROFILE_EDU_ACCEPT = "Launcher.WORK_PROFILE_EDU_ACCEPT";
    private static final String WORK_PROFILE_ENABLE_BUTTON = "Launcher.WORK_PROFILE_ENABLE_BUTTON";
    private static final String WORK_PROFILE_FOLDER_EDU = "Launcher.WORK_PROFILE_FOLDER_EDU";
    private static final String WORK_PROFILE_PAUSED_DESCRIPTION = "Launcher.WORK_PROFILE_PAUSED_DESCRIPTION";
    private static final String WORK_PROFILE_PAUSED_TITLE = "Launcher.WORK_PROFILE_PAUSED_TITLE";
    private static final String WORK_PROFILE_PAUSE_BUTTON = "Launcher.WORK_PROFILE_PAUSE_BUTTON";
    private String allAppsPersonalTab;
    private String allAppsPersonalTabAccessibility;
    private String allAppsWorkTab;
    private String allAppsWorkTabAccessibility;
    private final CoroutineScope applicationScope;
    private final Context context;
    private String disabledByAdminMessage;
    private String widgetsPersonalTab;
    private String widgetsWorkTab;
    private String workFolderName;
    private String workProfileEdu;
    private String workProfileEduAccept;
    private String workProfileEnableButton;
    private String workProfileFolderEdu;
    private String workProfilePauseButton;
    private String workProfilePausedDescription;
    private String workProfilePausedTitle;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.model.WorkProfileStringCache$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.model.WorkProfileStringCache$1", f = "WorkProfileStringCache.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return WorkProfileStringCache.this.new AnonymousClass1(continuation);
        }

        @Override // um.e
        public final Object invoke(Intent intent, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(intent, continuation)).invokeSuspend(n.f17980a);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            WorkProfileStringCache.this.loadString();
            return n.f17980a;
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.model.WorkProfileStringCache$loadString$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.model.WorkProfileStringCache$loadString$1", f = "WorkProfileStringCache.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02821 extends SuspendLambda implements e {
        int label;

        public C02821(Continuation<? super C02821> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return WorkProfileStringCache.this.new C02821(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            WorkProfileStringCache workProfileStringCache = WorkProfileStringCache.this;
            workProfileStringCache.setWorkProfileEdu(workProfileStringCache.getEnterpriseString(workProfileStringCache.context, WorkProfileStringCache.WORK_PROFILE_EDU, R.string.work_profile_edu_work_apps));
            WorkProfileStringCache workProfileStringCache2 = WorkProfileStringCache.this;
            workProfileStringCache2.setWorkProfileFolderEdu(workProfileStringCache2.getEnterpriseString(workProfileStringCache2.context, WorkProfileStringCache.WORK_PROFILE_FOLDER_EDU, R.string.work_apps_are_marked_with_a_eclipsis));
            WorkProfileStringCache workProfileStringCache3 = WorkProfileStringCache.this;
            workProfileStringCache3.setWorkProfileEduAccept(workProfileStringCache3.getEnterpriseString(workProfileStringCache3.context, WorkProfileStringCache.WORK_PROFILE_EDU_ACCEPT, R.string.work_profile_edu_accept));
            WorkProfileStringCache workProfileStringCache4 = WorkProfileStringCache.this;
            workProfileStringCache4.setWorkProfilePausedTitle(workProfileStringCache4.getEnterpriseString(workProfileStringCache4.context, WorkProfileStringCache.WORK_PROFILE_PAUSED_TITLE, R.string.work_apps_paused_title));
            WorkProfileStringCache workProfileStringCache5 = WorkProfileStringCache.this;
            workProfileStringCache5.setWorkProfilePausedDescription(workProfileStringCache5.getEnterpriseString(workProfileStringCache5.context, WorkProfileStringCache.WORK_PROFILE_PAUSED_DESCRIPTION, R.string.work_apps_paused_body));
            WorkProfileStringCache workProfileStringCache6 = WorkProfileStringCache.this;
            workProfileStringCache6.setWorkProfilePauseButton(workProfileStringCache6.getEnterpriseString(workProfileStringCache6.context, WorkProfileStringCache.WORK_PROFILE_PAUSE_BUTTON, R.string.work_apps_pause_btn_text));
            WorkProfileStringCache workProfileStringCache7 = WorkProfileStringCache.this;
            workProfileStringCache7.setWorkProfileEnableButton(workProfileStringCache7.getEnterpriseString(workProfileStringCache7.context, WorkProfileStringCache.WORK_PROFILE_ENABLE_BUTTON, R.string.work_apps_enable_btn_text));
            WorkProfileStringCache workProfileStringCache8 = WorkProfileStringCache.this;
            Context context = workProfileStringCache8.context;
            int i6 = R.string.knox_work;
            workProfileStringCache8.setAllAppsWorkTab(workProfileStringCache8.getEnterpriseString(context, WorkProfileStringCache.ALL_APPS_WORK_TAB, i6));
            WorkProfileStringCache workProfileStringCache9 = WorkProfileStringCache.this;
            workProfileStringCache9.setAllAppsPersonalTab(workProfileStringCache9.getEnterpriseString(workProfileStringCache9.context, WorkProfileStringCache.ALL_APPS_PERSONAL_TAB, R.string.knox_personal));
            WorkProfileStringCache workProfileStringCache10 = WorkProfileStringCache.this;
            workProfileStringCache10.setAllAppsWorkTabAccessibility(workProfileStringCache10.getEnterpriseString(workProfileStringCache10.context, WorkProfileStringCache.ALL_APPS_WORK_TAB_ACCESSIBILITY, R.string.all_apps_button_work_label));
            WorkProfileStringCache workProfileStringCache11 = WorkProfileStringCache.this;
            workProfileStringCache11.setAllAppsPersonalTabAccessibility(workProfileStringCache11.getEnterpriseString(workProfileStringCache11.context, WorkProfileStringCache.ALL_APPS_PERSONAL_TAB_ACCESSIBILITY, R.string.all_apps_button_personal_label));
            WorkProfileStringCache workProfileStringCache12 = WorkProfileStringCache.this;
            workProfileStringCache12.setWorkFolderName(workProfileStringCache12.getEnterpriseString(workProfileStringCache12.context, WorkProfileStringCache.WORK_FOLDER_NAME, i6));
            WorkProfileStringCache workProfileStringCache13 = WorkProfileStringCache.this;
            workProfileStringCache13.setWidgetsWorkTab(workProfileStringCache13.getEnterpriseString(workProfileStringCache13.context, WorkProfileStringCache.WIDGETS_WORK_TAB, R.string.widgets_full_sheet_work_tab));
            WorkProfileStringCache workProfileStringCache14 = WorkProfileStringCache.this;
            workProfileStringCache14.setWidgetsPersonalTab(workProfileStringCache14.getEnterpriseString(workProfileStringCache14.context, WorkProfileStringCache.WIDGETS_PERSONAL_TAB, R.string.widgets_full_sheet_personal_tab));
            WorkProfileStringCache workProfileStringCache15 = WorkProfileStringCache.this;
            workProfileStringCache15.setDisabledByAdminMessage(workProfileStringCache15.getEnterpriseString(workProfileStringCache15.context, WorkProfileStringCache.DISABLED_BY_ADMIN_MESSAGE, R.string.msg_disabled_by_admin));
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02821) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public WorkProfileStringCache(@ApplicationContext Context context, CoroutineScope coroutineScope, BroadcastDispatcher broadcastDispatcher) {
        k.m(context, "context");
        k.m(coroutineScope, "applicationScope");
        k.m(broadcastDispatcher, "broadcastDispatcher");
        this.context = context;
        this.applicationScope = coroutineScope;
        loadString();
        FlowKt.launchIn(FlowKt.onEach(broadcastDispatcher.invoke("android.app.action.DEVICE_POLICY_RESOURCE_UPDATED", "android.intent.action.LOCALE_CHANGED"), new AnonymousClass1(null)), coroutineScope);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String getEnterpriseString(final Context context, String str, final int i6) {
        return DevicePolicyManagerCompat.getString((DevicePolicyManager) context.getSystemService(DevicePolicyManager.class), str, new Supplier() { // from class: com.honeyspace.ui.common.model.a
            @Override // java.util.function.Supplier
            public final Object get() {
                return WorkProfileStringCache.getEnterpriseString$lambda$0(context, i6);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String getEnterpriseString$lambda$0(Context context, int i6) {
        k.m(context, "$context");
        return context.getString(i6);
    }

    public final String getAllAppsPersonalTab() {
        return this.allAppsPersonalTab;
    }

    public final String getAllAppsPersonalTabAccessibility() {
        return this.allAppsPersonalTabAccessibility;
    }

    public final String getAllAppsWorkTab() {
        return this.allAppsWorkTab;
    }

    public final String getAllAppsWorkTabAccessibility() {
        return this.allAppsWorkTabAccessibility;
    }

    public final String getDisabledByAdminMessage() {
        return this.disabledByAdminMessage;
    }

    public final boolean getSupportKnox() {
        return EnterpriseDeviceManager.getAPILevel() >= 6;
    }

    public final String getWidgetsPersonalTab() {
        return this.widgetsPersonalTab;
    }

    public final String getWidgetsWorkTab() {
        return this.widgetsWorkTab;
    }

    public final String getWorkFolderName() {
        return this.workFolderName;
    }

    public final String getWorkProfileEdu() {
        return this.workProfileEdu;
    }

    public final String getWorkProfileEduAccept() {
        return this.workProfileEduAccept;
    }

    public final String getWorkProfileEnableButton() {
        return this.workProfileEnableButton;
    }

    public final String getWorkProfileFolderEdu() {
        return this.workProfileFolderEdu;
    }

    public final String getWorkProfilePauseButton() {
        return this.workProfilePauseButton;
    }

    public final String getWorkProfilePausedDescription() {
        return this.workProfilePausedDescription;
    }

    public final String getWorkProfilePausedTitle() {
        return this.workProfilePausedTitle;
    }

    public final void loadString() {
        BuildersKt__Builders_commonKt.launch$default(this.applicationScope, null, null, new C02821(null), 3, null);
    }

    public final void setAllAppsPersonalTab(String str) {
        this.allAppsPersonalTab = str;
    }

    public final void setAllAppsPersonalTabAccessibility(String str) {
        this.allAppsPersonalTabAccessibility = str;
    }

    public final void setAllAppsWorkTab(String str) {
        this.allAppsWorkTab = str;
    }

    public final void setAllAppsWorkTabAccessibility(String str) {
        this.allAppsWorkTabAccessibility = str;
    }

    public final void setDisabledByAdminMessage(String str) {
        this.disabledByAdminMessage = str;
    }

    public final void setWidgetsPersonalTab(String str) {
        this.widgetsPersonalTab = str;
    }

    public final void setWidgetsWorkTab(String str) {
        this.widgetsWorkTab = str;
    }

    public final void setWorkFolderName(String str) {
        this.workFolderName = str;
    }

    public final void setWorkProfileEdu(String str) {
        this.workProfileEdu = str;
    }

    public final void setWorkProfileEduAccept(String str) {
        this.workProfileEduAccept = str;
    }

    public final void setWorkProfileEnableButton(String str) {
        this.workProfileEnableButton = str;
    }

    public final void setWorkProfileFolderEdu(String str) {
        this.workProfileFolderEdu = str;
    }

    public final void setWorkProfilePauseButton(String str) {
        this.workProfilePauseButton = str;
    }

    public final void setWorkProfilePausedDescription(String str) {
        this.workProfilePausedDescription = str;
    }

    public final void setWorkProfilePausedTitle(String str) {
        this.workProfilePausedTitle = str;
    }
}
