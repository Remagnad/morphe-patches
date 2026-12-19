package com.honeyspace.ui.common.folderlock;

import android.app.Activity;
import android.app.ActivityManager;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.widget.Toast;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.EncryptionUtils;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.samsung.android.app.SemAppLockManager;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import k9.c;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import nm.j;
import nm.m;
import nm.t;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class LockOperator implements LogTag {
    private static final String APP_LOCKED_INTENT_ACTION_METHOD = "getAppLockedCheckAction";
    private static final String APP_LOCK_ALLOW_LIST_PACKAGE = "app_lock_allow_list_pkg";
    private static final String APP_LOCK_PACKAGE = "com.samsung.android.applock";
    public static final Companion Companion = new Companion(null);
    private static final String LAST_LOCKED_PACKAGES = "last_locked_package";
    private static final String LAUNCHER_REQUEST = "LAUNCHER_REQUEST";
    private static final String LOCKED_PACKAGE_ICON = "LOCKED_PACKAGE_ICON";
    private static final String LOCKED_PACKAGE_LABEL = "LOCKED_PACKAGE_LABEL";
    private static final String LOCKED_PACKAGE_NAME = "LOCKED_PACKAGE_NAME";
    private static final String NOTIFY_APP_LOCK_UPDATE_ACTION = "com.samsung.applock.intent.action.NOTIFYUPDATE";
    public static final String REQUEST_LOCK = "request_lock";
    private static final String REQUEST_LOCK_OR_UNLOCK = "lock_or_unlock";
    public static final String REQUEST_OPEN = "request_open";
    public static final String REQUEST_UNLOCK = "request_unlock";
    private static final String REQUEST_VERIFY_FROM = "REQUEST_VERIFY_FROM";
    private static final String SEPARATOR_STRING = ",";
    private final Context context;
    private final CoroutineScope honeySpaceScope;
    private final ArrayList<String> invalidLockPackage;
    private final SemAppLockManager lockManager;
    private final String tag;
    private final List<Integer> temporaryUnlockedList;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.folderlock.LockOperator$initInvalidLockPackage$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.folderlock.LockOperator$initInvalidLockPackage$1", f = "LockOperator.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return LockOperator.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            List invalidLockPackageFromResource = LockOperator.this.getInvalidLockPackageFromResource();
            if (invalidLockPackageFromResource != null) {
                LockOperator.this.invalidLockPackage.addAll(invalidLockPackageFromResource);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public LockOperator(@ApplicationContext Context context, CoroutineScope coroutineScope) {
        k.m(context, "context");
        k.m(coroutineScope, "honeySpaceScope");
        this.context = context;
        this.honeySpaceScope = coroutineScope;
        this.tag = "LockOperator";
        this.lockManager = new SemAppLockManager(context);
        this.invalidLockPackage = new ArrayList<>();
        this.temporaryUnlockedList = new ArrayList();
        initInvalidLockPackage();
    }

    private final void clear(String str) {
        dn.n.y0(str, "[", "");
        dn.n.y0(str, "]", "");
        dn.n.K0(str).toString();
    }

    private final String getAppLockedIntentAction() {
        try {
            Class<?> cls = Class.forName("android.app.ActivityManager");
            Object systemService = this.context.getSystemService("activity");
            Object objInvoke = cls.getMethod(APP_LOCKED_INTENT_ACTION_METHOD, new Class[0]).invoke(systemService instanceof ActivityManager ? (ActivityManager) systemService : null, new Object[0]);
            k.k(objInvoke, "null cannot be cast to non-null type kotlin.String");
            return (String) objInvoke;
        } catch (Exception e3) {
            LogTagBuildersKt.errorInfo(this, "fail getVerifyIntentAction " + e3);
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<String> getInvalidLockPackageFromResource() {
        try {
            Resources resourcesForApplication = this.context.getPackageManager().getResourcesForApplication(APP_LOCK_PACKAGE);
            int identifier = resourcesForApplication.getIdentifier(APP_LOCK_ALLOW_LIST_PACKAGE, "array", APP_LOCK_PACKAGE);
            if (identifier > 0) {
                String[] stringArray = resourcesForApplication.getStringArray(identifier);
                k.l(stringArray, "res.getStringArray(resId)");
                return j.a1(stringArray);
            }
            String[] stringArray2 = this.context.getResources().getStringArray(R.array.invalid_lock_package_list);
            k.l(stringArray2, "context.resources.getStr…nvalid_lock_package_list)");
            return j.m1(stringArray2);
        } catch (PackageManager.NameNotFoundException unused) {
            LogTagBuildersKt.errorInfo(this, "exception getAllowedListFromPackageManager");
            return null;
        }
    }

    private final String getLockPackages() {
        List packageList = this.lockManager.getPackageList();
        k.l(packageList, "lockManager.packageList");
        ArrayList arrayList = new ArrayList();
        for (Object obj : packageList) {
            String str = (String) obj;
            k.l(str, "it");
            if (str.length() > 0) {
                arrayList.add(obj);
            }
        }
        return m.M0(arrayList, SEPARATOR_STRING, null, null, null, 62);
    }

    private final String getPackageString(List<String> list) {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(list.get(0));
        Iterator it = c.X0(1, list.size()).iterator();
        while (it.hasNext()) {
            int iA = ((t) it).a();
            sb2.append(SEPARATOR_STRING);
            sb2.append(list.get(iA));
        }
        String string = sb2.toString();
        k.l(string, "StringBuilder().apply {\n…       }\n    }.toString()");
        return string;
    }

    private final void initInvalidLockPackage() {
        if (Rune.Companion.getSUPPORT_FOLDER_LOCK()) {
            BuildersKt__Builders_commonKt.launch$default(this.honeySpaceScope, null, null, new AnonymousClass1(null), 3, null);
        }
    }

    private final Intent makeAppLockedActivityIntent(String str, Bitmap bitmap, List<String> list, String str2) {
        Intent intent = new Intent();
        intent.setAction(getAppLockedIntentAction());
        intent.putExtra(REQUEST_VERIFY_FROM, LAUNCHER_REQUEST);
        intent.putExtra(REQUEST_LOCK_OR_UNLOCK, str2);
        intent.putExtra(LOCKED_PACKAGE_LABEL, str);
        intent.putExtra(LOCKED_PACKAGE_ICON, bitmap);
        intent.putExtra(LOCKED_PACKAGE_NAME, getPackageString(list));
        return intent;
    }

    private final Intent makeAppLockedBroadcastIntent(String str) {
        Intent intent = new Intent();
        intent.setAction(NOTIFY_APP_LOCK_UPDATE_ACTION);
        intent.setPackage(APP_LOCK_PACKAGE);
        intent.putExtra(LAST_LOCKED_PACKAGES, str);
        return intent;
    }

    private final void sendLockedPackages(String str) {
        clear(str);
        this.context.sendBroadcast(makeAppLockedBroadcastIntent(str));
    }

    public final void addTemporaryUnlocked(int i6) {
        if (this.temporaryUnlockedList.contains(Integer.valueOf(i6))) {
            return;
        }
        this.temporaryUnlockedList.add(Integer.valueOf(i6));
    }

    public final boolean canLock(String str) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        return !this.invalidLockPackage.contains(EncryptionUtils.stringToHex(str));
    }

    public final void clearTemporaryUnlocked() {
        this.temporaryUnlockedList.clear();
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final boolean isLocked(String str) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        return dn.n.h0(getLockPackages(), str, false);
    }

    public final boolean isTemporaryUnlocked(int i6) {
        return this.temporaryUnlockedList.contains(Integer.valueOf(i6));
    }

    public final void lockFolderChildren(List<String> list) {
        k.m(list, "childrenPackageList");
        StringBuilder sb2 = new StringBuilder(getLockPackages());
        List listD0 = dn.n.D0(sb2, new String[]{SEPARATOR_STRING});
        ArrayList<String> arrayList = new ArrayList();
        Iterator<T> it = list.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            String str = (String) next;
            if (canLock(str) && !listD0.contains(str)) {
                arrayList.add(next);
            }
        }
        for (String str2 : arrayList) {
            if (sb2.length() > 0) {
                sb2.append(SEPARATOR_STRING);
                sb2.append(str2);
            } else {
                sb2.append(str2);
            }
        }
        LogTagBuildersKt.info(this, "lockFolderChildren " + ((Object) sb2));
        String string = sb2.toString();
        k.l(string, "lockPackages.toString()");
        sendLockedPackages(string);
    }

    public final boolean removeTemporaryUnlocked(int i6) {
        return this.temporaryUnlockedList.remove(Integer.valueOf(i6));
    }

    public final void showConfirmDialog(Activity activity, um.c cVar) {
        k.m(activity, "activity");
        k.m(cVar, "doOnClicked");
        LockConfirmDialog.Companion.createAndShow(activity, cVar);
    }

    public final void startAppLockedActivity(Context context, String str, Bitmap bitmap, List<String> list, int i6, String str2, um.a aVar) {
        k.m(context, "context");
        k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        k.m(list, "childrenPackageList");
        k.m(str2, "lockExtra");
        k.m(aVar, "setReqUnlockFolderId");
        try {
            Intent intentMakeAppLockedActivityIntent = makeAppLockedActivityIntent(str, bitmap, list, str2);
            LogTagBuildersKt.info(this, "startAppLockedActivity " + intentMakeAppLockedActivityIntent + " " + i6);
            if (context instanceof Activity) {
                ((Activity) context).startActivityForResult(intentMakeAppLockedActivityIntent, i6);
                aVar.mo181invoke();
            } else {
                intentMakeAppLockedActivityIntent.setFlags(268435456);
                context.startActivity(intentMakeAppLockedActivityIntent);
            }
        } catch (ActivityNotFoundException unused) {
            Toast.makeText(context, R.string.app_disabled, 0).show();
        }
    }

    public final void unLockFolderChildren(List<String> list) {
        k.m(list, "childrenPackageList");
        StringBuilder sb2 = new StringBuilder(getLockPackages());
        ArrayList arrayListX0 = m.X0(dn.n.D0(sb2, new String[]{SEPARATOR_STRING}));
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            if (canLock((String) obj)) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            arrayListX0.remove((String) it.next());
        }
        int i6 = 0;
        sb2.setLength(0);
        for (Object obj2 : arrayListX0) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            String str = (String) obj2;
            if (i6 == 0) {
                sb2.append(str);
            } else {
                sb2.append(SEPARATOR_STRING);
                sb2.append(str);
            }
            i6 = i10;
        }
        LogTagBuildersKt.info(this, "unLockFolderChildren " + ((Object) sb2));
        String string = sb2.toString();
        k.l(string, "lockPackages.toString()");
        sendLockedPackages(string);
    }
}
