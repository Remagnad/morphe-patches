package com.honeyspace.ui.common.util;

import android.app.admin.DevicePolicyManager;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.pm.Signature;
import android.content.res.XmlResourceParser;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.IBinder;
import android.os.UserHandle;
import android.os.UserManager;
import com.google.api.client.http.HttpStatusCodes;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.source.entity.PackageKey;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.R;
import com.samsung.android.feature.SemCscFeature;
import com.samsung.android.knox.SemPersonaManager;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.io.IOException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.ListIterator;
import java.util.Map;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import mm.n;
import nm.m;
import nm.o;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes2.dex */
@Singleton
public final class DisableCandidateAppCache implements LogTag {
    private static final Uri APP_POLICY_URI;
    private static final String BLOCK_DISABLE_METADATA_NAME = "com.sec.android.app.blockdisabling";
    private static final String CLASS_INTERFACE_METHOD = "android.content.pm.IPackageManager$Stub";
    private static final String CLASS_SERVICE_MANAGER = "android.os.ServiceManager";
    private static final String COLUMN_INSTALL_UNINSTALL_LIST = "getApplicationInstallUninstallListAsUser";
    public static final Companion Companion = new Companion(null);
    private static final String KEY_GET_SERVICE = "getService";
    private static final String KEY_GET_UNINSTALL_BLOCKED = "getBlockUninstallForUser";
    private static final String KEY_INTERFACE = "asInterface";
    private static final String KEY_PACKAGE = "package";
    private static final String KNOX_RCP = "com.samsung.knox.rcp.components";
    private static final String RIGHT_BRAIN = "Kr.co.rightbrain.RetailMode";
    private static final String TAG_NON_DISABLE_APPS = "nondisableapps";
    private static final String UNBLOCK_DISABLE_METADATA_NAME = "com.sec.android.app.unblockdisabling";
    private static final String UNINSTALL_ALLOWLIST = "UninstallationWhitelist";
    private static final String UNINSTALL_DENYLIST = "UninstallationBlacklist";
    private final Context context;
    private final CoroutineDispatcher defaultDispatcher;
    private final Map<PackageKey, Boolean> disableAppCache;
    private final List<String> disableBlockedItems;
    private final List<String> disableCandidateItems;
    private boolean edmBlockDisableAllList;
    private final List<String> edmBlockDisableContainList;
    private final List<String> edmBlockDisablePackageList;
    private final List<String> edmBlockUninstallAllowlist;
    private final CoroutineDispatcher ioDispatcher;
    private Job loadingJob;
    private final CoroutineScope scope;
    private Signature systemSignature;
    private final String tag;
    private final Map<PackageKey, Boolean> uninstallAppCache;
    private final List<String> uninstallBlockedItems;
    private int userId;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.util.DisableCandidateAppCache$addDisableAndUninstallBlockedAppToListFromCSC$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.util.DisableCandidateAppCache$addDisableAndUninstallBlockedAppToListFromCSC$1", f = "DisableCandidateAppCache.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements um.e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return DisableCandidateAppCache.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Collection collectionS0;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            SemCscFeature semCscFeature = SemCscFeature.getInstance();
            k.l(semCscFeature, "getInstance()");
            String string = semCscFeature.getString("CscFeature_Setting_ConfigForbidAppDisableButton");
            k.l(string, "appList");
            boolean z2 = string.length() == 0;
            n nVar = n.f17980a;
            if (z2) {
                return nVar;
            }
            List listA = new dn.f(",").a(string);
            if (listA.isEmpty()) {
                collectionS0 = o.f18313e;
                break;
            }
            ListIterator listIterator = listA.listIterator(listA.size());
            while (true) {
                if (!listIterator.hasPrevious()) {
                    collectionS0 = o.f18313e;
                    break;
                }
                if (!(((String) listIterator.previous()).length() == 0)) {
                    collectionS0 = m.S0(listA, listIterator.nextIndex() + 1);
                    break;
                }
            }
            for (String str : (String[]) collectionS0.toArray(new String[0])) {
                if (!DisableCandidateAppCache.this.disableBlockedItems.contains(str)) {
                    DisableCandidateAppCache.this.disableBlockedItems.add(str);
                }
                if (!DisableCandidateAppCache.this.uninstallBlockedItems.contains(str)) {
                    DisableCandidateAppCache.this.uninstallBlockedItems.add(str);
                }
            }
            return nVar;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.util.DisableCandidateAppCache$addNonDisableAppToListFromXML$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.util.DisableCandidateAppCache$addNonDisableAppToListFromXML$1", f = "DisableCandidateAppCache.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C03211 extends SuspendLambda implements um.e {
        int label;

        public C03211(Continuation<? super C03211> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return DisableCandidateAppCache.this.new C03211(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            int next;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            XmlResourceParser xml = DisableCandidateAppCache.this.context.getResources().getXml(R.xml.default_disableapp_skiplist);
            k.l(xml, "context.resources.getXml…ault_disableapp_skiplist)");
            do {
                try {
                    next = xml.next();
                    if (next == 2) {
                        break;
                    }
                } catch (IOException e3) {
                    LogTagBuildersKt.errorInfo(DisableCandidateAppCache.this, "IOException occurs in addNonDisableAppToListFromXML. " + e3);
                } catch (XmlPullParserException e10) {
                    LogTagBuildersKt.errorInfo(DisableCandidateAppCache.this, "XmlPullParserException occurs in addNonDisableAppToListFromXML. " + e10);
                }
            } while (next != 1);
            if (next != 2) {
                LogTagBuildersKt.info(DisableCandidateAppCache.this, "No start tag found");
            }
            if (!k.d(xml.getName(), DisableCandidateAppCache.TAG_NON_DISABLE_APPS)) {
                LogTagBuildersKt.info(DisableCandidateAppCache.this, "Unexpected start tag: found " + xml.getName() + ", expected nondisableapps");
            }
            try {
                for (int eventType = xml.getEventType(); eventType != 1; eventType = xml.next()) {
                    if (eventType == 4) {
                        String text = xml.getText();
                        k.l(text, "parser.text");
                        if (!DisableCandidateAppCache.this.disableBlockedItems.contains(text)) {
                            DisableCandidateAppCache.this.disableBlockedItems.add(text);
                        }
                    }
                }
            } catch (IOException e11) {
                LogTagBuildersKt.errorInfo(DisableCandidateAppCache.this, "IOException occurs in addNonDisableAppToListFromXML. " + e11);
            } catch (XmlPullParserException e12) {
                LogTagBuildersKt.errorInfo(DisableCandidateAppCache.this, "XmlPullParserException occurs in addNonDisableAppToListFromXML. " + e12);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C03211) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.util.DisableCandidateAppCache$getHomePackageList$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.util.DisableCandidateAppCache$getHomePackageList$1", f = "DisableCandidateAppCache.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C03221 extends SuspendLambda implements um.e {
        int label;

        public C03221(Continuation<? super C03221> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return DisableCandidateAppCache.this.new C03221(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            String string;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            Intent intent = new Intent("android.intent.action.MAIN");
            intent.addCategory("android.intent.category.HOME");
            List<ResolveInfo> listQueryIntentActivities = DisableCandidateAppCache.this.context.getPackageManager().queryIntentActivities(intent, 65600);
            k.l(listQueryIntentActivities, "context.packageManager.q…RESOLVED_FILTER\n        )");
            Iterator<ResolveInfo> it = listQueryIntentActivities.iterator();
            while (it.hasNext()) {
                ActivityInfo activityInfo = it.next().activityInfo;
                k.l(activityInfo, "resolveInfo.activityInfo");
                ApplicationInfo applicationInfo = activityInfo.applicationInfo;
                if (applicationInfo.enabled && (applicationInfo.flags & 1) != 0) {
                    String str = activityInfo.packageName;
                    k.l(str, "activityInfo.packageName");
                    DisableCandidateAppCache.this.disableBlockedItems.add(str);
                    Bundle bundle = activityInfo.metaData;
                    if (bundle != null && (string = bundle.getString("android.app.home.alternate")) != null && DisableCandidateAppCache.this.signaturesMatch(string, str)) {
                        DisableCandidateAppCache.this.disableBlockedItems.add(string);
                        LogTagBuildersKt.info(DisableCandidateAppCache.this, "DisableCandidateAppCache.getHomePackageList : metaPkg = ".concat(string));
                    }
                }
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C03221) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.util.DisableCandidateAppCache$isSecureFolderExist$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.util.DisableCandidateAppCache$isSecureFolderExist$2", f = "DisableCandidateAppCache.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements um.e {
        int label;

        public AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return DisableCandidateAppCache.this.new AnonymousClass2(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            Context context = DisableCandidateAppCache.this.context;
            Object systemService = context != null ? context.getSystemService("user") : null;
            k.k(systemService, "null cannot be cast to non-null type android.os.UserManager");
            for (UserHandle userHandle : ((UserManager) systemService).getUserProfiles()) {
                UserHandleWrapper userHandleWrapper = UserHandleWrapper.INSTANCE;
                k.l(userHandle, "userHandle");
                if (SemPersonaManager.isSecureFolderId(userHandleWrapper.getIdentifier(userHandle))) {
                    return Boxing.boxBoolean(true);
                }
            }
            return Boxing.boxBoolean(false);
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.util.DisableCandidateAppCache$loadDisableCandidateAppListFromMetaData$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.util.DisableCandidateAppCache$loadDisableCandidateAppListFromMetaData$1", f = "DisableCandidateAppCache.kt", i = {0, 0}, l = {HttpStatusCodes.STATUS_CODE_ACCEPTED}, m = "invokeSuspend", n = {"applicationFlag", "info"}, s = {"L$0", "L$3"})
    public static final class C03231 extends SuspendLambda implements um.e {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;

        public C03231(Continuation<? super C03231> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return DisableCandidateAppCache.this.new C03231(continuation);
        }

        /* JADX WARN: Code duplicated, block: B:15:0x006c  */
        /* JADX WARN: Code duplicated, block: B:18:0x0086 A[Catch: Exception -> 0x0022, TryCatch #0 {Exception -> 0x0022, blocks: (B:6:0x001d, B:32:0x00e7, B:34:0x00ef, B:16:0x0072, B:18:0x0086, B:20:0x008a, B:22:0x0099, B:25:0x00a7, B:27:0x00cc, B:29:0x00d6, B:36:0x00fa, B:38:0x0106), top: B:43:0x001d }] */
        /* JADX WARN: Code duplicated, block: B:21:0x0097  */
        /* JADX WARN: Code duplicated, block: B:36:0x00fa A[Catch: Exception -> 0x0022, PHI: r1 r4 r5 r6
          0x00fa: PHI (r1v7 android.content.pm.ApplicationInfo) = 
          (r1v11 android.content.pm.ApplicationInfo)
          (r1v13 android.content.pm.ApplicationInfo)
          (r1v14 android.content.pm.ApplicationInfo)
         binds: [B:26:0x00ca, B:35:0x00f8, B:33:0x00ed] A[DONT_GENERATE, DONT_INLINE]
          0x00fa: PHI (r4v6 java.util.Iterator) = (r4v7 java.util.Iterator), (r4v8 java.util.Iterator), (r4v9 java.util.Iterator) binds: [B:26:0x00ca, B:35:0x00f8, B:33:0x00ed] A[DONT_GENERATE, DONT_INLINE]
          0x00fa: PHI (r5v5 com.honeyspace.ui.common.util.DisableCandidateAppCache) = 
          (r5v6 com.honeyspace.ui.common.util.DisableCandidateAppCache)
          (r5v7 com.honeyspace.ui.common.util.DisableCandidateAppCache)
          (r5v8 com.honeyspace.ui.common.util.DisableCandidateAppCache)
         binds: [B:26:0x00ca, B:35:0x00f8, B:33:0x00ed] A[DONT_GENERATE, DONT_INLINE]
          0x00fa: PHI (r6v2 android.content.pm.PackageManager$ApplicationInfoFlags) = 
          (r6v3 android.content.pm.PackageManager$ApplicationInfoFlags)
          (r6v4 android.content.pm.PackageManager$ApplicationInfoFlags)
          (r6v5 android.content.pm.PackageManager$ApplicationInfoFlags)
         binds: [B:26:0x00ca, B:35:0x00f8, B:33:0x00ed] A[DONT_GENERATE, DONT_INLINE], TryCatch #0 {Exception -> 0x0022, blocks: (B:6:0x001d, B:32:0x00e7, B:34:0x00ef, B:16:0x0072, B:18:0x0086, B:20:0x008a, B:22:0x0099, B:25:0x00a7, B:27:0x00cc, B:29:0x00d6, B:36:0x00fa, B:38:0x0106), top: B:43:0x001d }] */
        /* JADX WARN: Code duplicated, block: B:38:0x0106 A[Catch: Exception -> 0x0022, TRY_LEAVE, TryCatch #0 {Exception -> 0x0022, blocks: (B:6:0x001d, B:32:0x00e7, B:34:0x00ef, B:16:0x0072, B:18:0x0086, B:20:0x008a, B:22:0x0099, B:25:0x00a7, B:27:0x00cc, B:29:0x00d6, B:36:0x00fa, B:38:0x0106), top: B:43:0x001d }] */
        /* JADX WARN: Code duplicated, block: B:45:0x00a5 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:47:0x00ca A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:49:0x0066 A[SYNTHETIC] */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:28:0x00d4 -> B:34:0x00ef). Please report as a decompilation issue!!! */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:30:0x00e4 -> B:32:0x00e7). Please report as a decompilation issue!!! */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:37:0x0104 -> B:13:0x0066). Please report as a decompilation issue!!! */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:38:0x0106 -> B:13:0x0066). Please report as a decompilation issue!!! */
        /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
            jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
            	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
            	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
            	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
            */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final java.lang.Object invokeSuspend(java.lang.Object r11) {
            /*
                Method dump skipped, instruction units count: 320
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.honeyspace.ui.common.util.DisableCandidateAppCache.C03231.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C03231) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.util.DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallAllowlist$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.util.DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallAllowlist$1", f = "DisableCandidateAppCache.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C03241 extends SuspendLambda implements um.e {
        int label;

        public C03241(Continuation<? super C03241> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return DisableCandidateAppCache.this.new C03241(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            DisableCandidateAppCache.this.edmBlockUninstallAllowlist.clear();
            try {
                Cursor cursorQuery = DisableCandidateAppCache.this.context.getContentResolver().query(DisableCandidateAppCache.APP_POLICY_URI, null, DisableCandidateAppCache.COLUMN_INSTALL_UNINSTALL_LIST, new String[]{DisableCandidateAppCache.UNINSTALL_ALLOWLIST}, null);
                DisableCandidateAppCache disableCandidateAppCache = DisableCandidateAppCache.this;
                try {
                    if (cursorQuery != null) {
                        LogTagBuildersKt.info(disableCandidateAppCache, "getEnterprisePolicyBlockUninstallAllowlist : " + cursorQuery.getCount());
                        StringBuffer stringBuffer = new StringBuffer();
                        while (cursorQuery.moveToNext()) {
                            String string = cursorQuery.getString(cursorQuery.getColumnIndexOrThrow(DisableCandidateAppCache.COLUMN_INSTALL_UNINSTALL_LIST));
                            k.l(string, "it.getString(it.getColum…_INSTALL_UNINSTALL_LIST))");
                            disableCandidateAppCache.edmBlockUninstallAllowlist.add(string);
                            stringBuffer.append(string + ", ");
                        }
                        LogTagBuildersKt.info(disableCandidateAppCache, "getEnterprisePolicyBlockUninstallAllowlist : " + ((Object) stringBuffer));
                    } else {
                        LogTagBuildersKt.warn(disableCandidateAppCache, "getEnterprisePolicyBlockUninstallAllowlist() : Cursor is null!");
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
            } catch (Exception e3) {
                LogTagBuildersKt.errorInfo(DisableCandidateAppCache.this, "Error occurs in getEnterprisePolicyBlockUninstallAllowlist. " + e3);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C03241) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.util.DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.util.DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1", f = "DisableCandidateAppCache.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C03251 extends SuspendLambda implements um.e {
        int label;

        public C03251(Continuation<? super C03251> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return DisableCandidateAppCache.this.new C03251(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            DisableCandidateAppCache.this.edmBlockDisableAllList = false;
            DisableCandidateAppCache.this.edmBlockDisableContainList.clear();
            DisableCandidateAppCache.this.edmBlockDisablePackageList.clear();
            try {
                Cursor cursorQuery = DisableCandidateAppCache.this.context.getContentResolver().query(DisableCandidateAppCache.APP_POLICY_URI, null, DisableCandidateAppCache.COLUMN_INSTALL_UNINSTALL_LIST, new String[]{String.valueOf(DisableCandidateAppCache.this.userId), DisableCandidateAppCache.UNINSTALL_DENYLIST}, null);
                DisableCandidateAppCache disableCandidateAppCache = DisableCandidateAppCache.this;
                try {
                    if (cursorQuery != null) {
                        LogTagBuildersKt.info(disableCandidateAppCache, "getEnterprisePolicyEnabled : " + cursorQuery.getCount());
                        StringBuffer stringBuffer = new StringBuffer();
                        StringBuffer stringBuffer2 = new StringBuffer();
                        while (cursorQuery.moveToNext()) {
                            String string = cursorQuery.getString(cursorQuery.getColumnIndexOrThrow(DisableCandidateAppCache.COLUMN_INSTALL_UNINSTALL_LIST));
                            k.l(string, "it.getString(it.getColum…_INSTALL_UNINSTALL_LIST))");
                            int iQ0 = dn.n.q0(string, ".*", 0, false, 6);
                            if (iQ0 > -1) {
                                while (iQ0 > 0) {
                                    string = string.substring(0, iQ0);
                                    k.l(string, "this as java.lang.String…ing(startIndex, endIndex)");
                                    iQ0 = dn.n.q0(string, ".*", 0, false, 6);
                                }
                                if (iQ0 == 0) {
                                    disableCandidateAppCache.edmBlockDisableAllList = true;
                                    LogTagBuildersKt.info(disableCandidateAppCache, "edmDisableContainList. all list");
                                } else {
                                    disableCandidateAppCache.edmBlockDisableContainList.add(string);
                                }
                                stringBuffer.append(string + ", ");
                            } else {
                                disableCandidateAppCache.edmBlockDisableAllList = false;
                                disableCandidateAppCache.edmBlockDisablePackageList.add(string);
                                stringBuffer2.append(string + ", ");
                            }
                        }
                        LogTagBuildersKt.info(disableCandidateAppCache, "edmDisableContainList.add : " + ((Object) stringBuffer));
                        LogTagBuildersKt.info(disableCandidateAppCache, "edmDisablePackageList.add : " + ((Object) stringBuffer2));
                    } else {
                        LogTagBuildersKt.warn(disableCandidateAppCache, "getEnterprisePolicyBlockUninstallList() : Cursor is null!");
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
            } catch (Exception e3) {
                LogTagBuildersKt.errorInfo(DisableCandidateAppCache.this, "Error occurs in getEnterprisePolicyBlockUninstallList. " + e3);
            }
            DisableCandidateAppCache.this.edmBlockDisableContainList.add(DisableCandidateAppCache.RIGHT_BRAIN);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C03251) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.util.DisableCandidateAppCache$waitLoading$2, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.util.DisableCandidateAppCache$waitLoading$2", f = "DisableCandidateAppCache.kt", i = {}, l = {82}, m = "invokeSuspend", n = {}, s = {})
    public static final class C03262 extends SuspendLambda implements um.e {
        int label;

        public C03262(Continuation<? super C03262> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return DisableCandidateAppCache.this.new C03262(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                if (!DisableCandidateAppCache.this.loadingJob.isCompleted()) {
                    Job job = DisableCandidateAppCache.this.loadingJob;
                    this.label = 1;
                    if (job.join(this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C03262) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    static {
        Uri uri = Uri.parse("content://com.sec.knox.provider2/ApplicationPolicy");
        k.l(uri, "parse(\"content://com.sec…ider2/ApplicationPolicy\")");
        APP_POLICY_URI = uri;
    }

    @Inject
    public DisableCandidateAppCache(@ApplicationContext Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2) {
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher, "ioDispatcher");
        k.m(coroutineDispatcher2, "defaultDispatcher");
        this.context = context;
        this.scope = coroutineScope;
        this.ioDispatcher = coroutineDispatcher;
        this.defaultDispatcher = coroutineDispatcher2;
        this.tag = "DisableCandidateAppCache";
        this.disableCandidateItems = new ArrayList();
        this.disableBlockedItems = new ArrayList();
        this.uninstallBlockedItems = new ArrayList();
        this.edmBlockDisableContainList = new ArrayList();
        this.edmBlockDisablePackageList = new ArrayList();
        this.edmBlockUninstallAllowlist = new ArrayList();
        this.disableAppCache = new LinkedHashMap();
        this.uninstallAppCache = new LinkedHashMap();
        this.loadingJob = BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new DisableCandidateAppCache$loadingJob$1(this, null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Job addDisableAndUninstallBlockedAppToListFromCSC() {
        return BuildersKt__Builders_commonKt.launch$default(this.scope, this.ioDispatcher, null, new AnonymousClass1(null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Job addNonDisableAppToListFromXML() {
        return BuildersKt__Builders_commonKt.launch$default(this.scope, this.ioDispatcher, null, new C03211(null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Job getHomePackageList() {
        return BuildersKt__Builders_commonKt.launch$default(this.scope, this.ioDispatcher, null, new C03221(null), 2, null);
    }

    private final boolean isBlockUninstallAndDisable(String str, UserHandle userHandle) {
        try {
            Class<?> cls = Class.forName(CLASS_INTERFACE_METHOD);
            Class<?> cls2 = Class.forName(CLASS_SERVICE_MANAGER);
            Method method = cls.getMethod(KEY_INTERFACE, IBinder.class);
            k.l(method, "iPackageManagerStubClass…class.java)\n            )");
            method.setAccessible(true);
            Method method2 = cls2.getMethod(KEY_GET_SERVICE, String.class);
            if (method2 != null) {
                method2.setAccessible(true);
            }
            if (method2 == null) {
                LogTagBuildersKt.info(this, "InterfaceMethod or ServiceMethod Reflection error");
                return false;
            }
            Object objInvoke = method.invoke(null, method2.invoke(null, "package"));
            if (objInvoke == null) {
                LogTagBuildersKt.info(this, "PackageManager Reflection error");
                return false;
            }
            Method declaredMethod = objInvoke.getClass().getDeclaredMethod(KEY_GET_UNINSTALL_BLOCKED, (Class[]) Arrays.copyOf(new Class[]{String.class, Integer.TYPE}, 2));
            if (declaredMethod != null) {
                declaredMethod.setAccessible(true);
            }
            Object objInvoke2 = declaredMethod != null ? declaredMethod.invoke(objInvoke, str, Integer.valueOf(userHandle.semGetIdentifier())) : null;
            k.k(objInvoke2, "null cannot be cast to non-null type kotlin.Boolean");
            return ((Boolean) objInvoke2).booleanValue();
        } catch (Exception unused) {
            LogTagBuildersKt.info(this, "Reflection error");
            return false;
        }
    }

    private final boolean isDisallowAppsControl(Context context, UserHandle userHandle) {
        Object systemService = context.getSystemService("user");
        k.k(systemService, "null cannot be cast to non-null type android.os.UserManager");
        Bundle userRestrictions = ((UserManager) systemService).getUserRestrictions(userHandle);
        if (userRestrictions != null) {
            return userRestrictions.getBoolean("no_control_apps", false) || userRestrictions.getBoolean("no_uninstall_apps", false);
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object isSecureFolderExist(Continuation<? super Boolean> continuation) {
        return BuildersKt.withContext(this.ioDispatcher, new AnonymousClass2(null), continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isSignedBySystemSignature(String str) {
        try {
            if (this.systemSignature == null) {
                PackageInfo packageInfo = this.context.getPackageManager().getPackageInfo("android", 64);
                k.l(packageInfo, "context.packageManager.g…geManager.GET_SIGNATURES)");
                this.systemSignature = packageInfo.signatures[0];
            }
            PackageInfo packageInfo2 = this.context.getPackageManager().getPackageInfo(str, 64);
            k.l(packageInfo2, "context.packageManager.g…geManager.GET_SIGNATURES)");
            return packageInfo2.signatures[0].equals(this.systemSignature);
        } catch (Exception e3) {
            LogTagBuildersKt.errorInfo(this, "Exception occurs in isSignedBySystemSignature. " + e3);
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Job loadDisableCandidateAppListFromMetaData() {
        return BuildersKt__Builders_commonKt.launch$default(this.scope, this.ioDispatcher, null, new C03231(null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Job loadEnterprisePolicyBlockUninstallAllowlist() {
        return BuildersKt__Builders_commonKt.launch$default(this.scope, this.ioDispatcher, null, new C03241(null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Job loadEnterprisePolicyBlockUninstallList() {
        return BuildersKt__Builders_commonKt.launch$default(this.scope, this.ioDispatcher, null, new C03251(null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean signaturesMatch(String str, String str2) {
        if (str != null && str2 != null) {
            try {
                return this.context.getPackageManager().checkSignatures(str, str2) >= 0;
            } catch (Exception e3) {
                LogTagBuildersKt.errorInfo(this, "signaturesMatch:" + e3);
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object waitLoading(Continuation<? super n> continuation) {
        Object objWithContext = BuildersKt.withContext(this.defaultDispatcher, new C03262(null), continuation);
        return objWithContext == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objWithContext : n.f17980a;
    }

    public final boolean canDisable(Context context, String str, UserHandle userHandle) {
        k.m(context, "context");
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        k.m(userHandle, "user");
        Object systemService = context.getSystemService("device_policy");
        DevicePolicyManager devicePolicyManager = systemService instanceof DevicePolicyManager ? (DevicePolicyManager) systemService : null;
        if (devicePolicyManager != null && devicePolicyManager.semHasActiveAdminForPackage(str)) {
            return false;
        }
        Boolean boolValueOf = Boolean.valueOf(isBlockUninstallAndDisable(str, userHandle));
        Boolean bool = boolValueOf.booleanValue() ? boolValueOf : null;
        if (bool == null) {
            return (canUninstall(context, str, userHandle) || !this.disableCandidateItems.contains(str) || this.disableBlockedItems.contains(str)) ? false : true;
        }
        bool.booleanValue();
        return false;
    }

    public final boolean canUninstall(Context context, String str, UserHandle userHandle) {
        k.m(context, "context");
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        k.m(userHandle, "user");
        PackageManager packageManager = context.getPackageManager();
        if (packageManager == null || this.uninstallBlockedItems.contains(str)) {
            return false;
        }
        try {
            return (isBlockUninstallAndDisable(str, userHandle) || isDisallowAppsControl(context, userHandle) || (packageManager.getApplicationInfo(str, AppTransitionParams.TransitionParams.FLAG_CROP).flags & 1) != 0) ? false : true;
        } catch (PackageManager.NameNotFoundException e3) {
            LogTagBuildersKt.errorInfo(this, "canUninstall:" + e3);
            return false;
        }
    }

    public final Map<PackageKey, Boolean> getDisableAppCache() {
        return this.disableAppCache;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final Map<PackageKey, Boolean> getUninstallAppCache() {
        return this.uninstallAppCache;
    }
}
