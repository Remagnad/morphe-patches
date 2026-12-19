package com.honeyspace.ui.common.universalswitch;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.IBinder;
import android.os.Message;
import android.os.Messenger;
import android.os.RemoteException;
import android.os.UserHandle;
import android.support.v4.media.e;
import android.view.View;
import android.widget.Toast;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.ComponentConstants;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.sdk.source.entity.WidgetItem;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.DualAppUtils;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.util.DisableAppConfirmationDialog;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import com.honeyspace.ui.common.util.PackageUtils;
import gi.k;
import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public interface UniversalSwitchAction extends LogTag {

    public static final class DefaultImpls {
        public static void addToFolder(UniversalSwitchAction universalSwitchAction, View view, int i6, int i10, boolean z2) {
            k.m(view, "sourceView");
        }

        public static /* synthetic */ void addToFolder$default(UniversalSwitchAction universalSwitchAction, View view, int i6, int i10, boolean z2, int i11, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: addToFolder");
            }
            if ((i11 & 8) != 0) {
                z2 = false;
            }
            universalSwitchAction.addToFolder(view, i6, i10, z2);
        }

        public static void addToHome(UniversalSwitchAction universalSwitchAction, BaseItem baseItem) {
            k.m(baseItem, ParserConstants.TAG_ITEM);
        }

        public static void checkPosition(UniversalSwitchAction universalSwitchAction, View view, Bundle bundle) {
            k.m(bundle, "bundle");
            if (view != null) {
                String strMoveThis = universalSwitchAction.moveThis(view, bundle.getInt("X"), bundle.getInt("Y"), true);
                IBinder binder = bundle.getBinder("interfaceForMove");
                if (binder == null) {
                    return;
                }
                Message messageObtain = Message.obtain();
                Bundle bundle2 = new Bundle();
                bundle2.putString(UniversalSwitchEvent.MESSAGE_MOVE_APP, strMoveThis);
                messageObtain.setData(bundle2);
                try {
                    new Messenger(binder).send(messageObtain);
                } catch (RemoteException e3) {
                    String message = e3.getMessage();
                    if (message == null) {
                        message = "sendMoveAppMessage : RemoteException";
                    }
                    LogTagBuildersKt.errorInfo(universalSwitchAction, message);
                }
            }
        }

        public static void createFolder(UniversalSwitchAction universalSwitchAction, View view, int i6, int i10, boolean z2) {
            k.m(view, "sourceView");
        }

        public static /* synthetic */ void createFolder$default(UniversalSwitchAction universalSwitchAction, View view, int i6, int i10, boolean z2, int i11, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: createFolder");
            }
            if ((i11 & 8) != 0) {
                z2 = false;
            }
            universalSwitchAction.createFolder(view, i6, i10, z2);
        }

        public static void deleteFolder(UniversalSwitchAction universalSwitchAction, BaseItem baseItem) {
            k.m(baseItem, ParserConstants.TAG_ITEM);
        }

        public static void disable(UniversalSwitchAction universalSwitchAction, Context context, BaseItem baseItem, ComponentName componentName) {
            k.m(context, "context");
            k.m(baseItem, ParserConstants.TAG_ITEM);
            k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
            DisableCandidateAppCache disableCandidateAppCache = universalSwitchAction.getDisableCandidateAppCache();
            String packageName = componentName.getPackageName();
            k.l(packageName, "componentName.packageName");
            if (disableCandidateAppCache.canDisable(context, packageName, getUserHandle(universalSwitchAction, baseItem))) {
                Activity activity = (Activity) context;
                DisableAppConfirmationDialog.Companion.createAndShow(activity, getUserHandle(universalSwitchAction, baseItem), componentName.getPackageName(), String.valueOf(((IconItem) baseItem).getLabel().getValue()), activity.getFragmentManager(), null);
                return;
            }
            String string = context.getString(R.string.multi_select_disable_app_notice_one);
            k.l(string, "context.getString(R.stri…t_disable_app_notice_one)");
            String str = String.format(string, Arrays.copyOf(new Object[]{((IconItem) baseItem).getLabel().getValue()}, 1));
            k.l(str, "format(format, *args)");
            Toast.makeText(context, str, 0).show();
        }

        public static String getTag(UniversalSwitchAction universalSwitchAction) {
            return "UniversalSwitchAction";
        }

        private static UserHandle getUserHandle(UniversalSwitchAction universalSwitchAction, BaseItem baseItem) {
            if (baseItem instanceof AppItem) {
                return ((AppItem) baseItem).getComponent().getUser();
            }
            if (baseItem instanceof WidgetItem) {
                return ((WidgetItem) baseItem).getUser();
            }
            return baseItem instanceof ShortcutItem ? ((ShortcutItem) baseItem).getUser() : UserHandleWrapper.INSTANCE.getUserHandle(UserHandle.semGetMyUserId());
        }

        private static boolean isRtl(UniversalSwitchAction universalSwitchAction, Context context) {
            return e.i(context) == 1;
        }

        public static void moveItem(UniversalSwitchAction universalSwitchAction, View view, int i6, int i10, boolean z2) {
            k.m(view, "sourceView");
        }

        public static /* synthetic */ void moveItem$default(UniversalSwitchAction universalSwitchAction, View view, int i6, int i10, boolean z2, int i11, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: moveItem");
            }
            if ((i11 & 8) != 0) {
                z2 = false;
            }
            universalSwitchAction.moveItem(view, i6, i10, z2);
        }

        public static void moveNextPage(UniversalSwitchAction universalSwitchAction, Context context) {
            k.m(context, "context");
            FastRecyclerView fastRecyclerView = universalSwitchAction.getFastRecyclerView();
            if (fastRecyclerView == null) {
                return;
            }
            fastRecyclerView.snapToPage(fastRecyclerView.getCurrentPage() + (isRtl(universalSwitchAction, context) ? -1 : 1));
        }

        public static void movePreviousPage(UniversalSwitchAction universalSwitchAction, Context context) {
            k.m(context, "context");
            FastRecyclerView fastRecyclerView = universalSwitchAction.getFastRecyclerView();
            if (fastRecyclerView == null) {
                return;
            }
            fastRecyclerView.snapToPage(fastRecyclerView.getCurrentPage() + (isRtl(universalSwitchAction, context) ? 1 : -1));
        }

        public static String moveThis(UniversalSwitchAction universalSwitchAction, View view, int i6, int i10, boolean z2) {
            k.m(view, "sourceView");
            return "";
        }

        public static void openHomeOptions(UniversalSwitchAction universalSwitchAction, Context context) {
            k.m(context, "context");
            Intent intent = new Intent();
            intent.setClassName(context, ComponentConstants.HOMESCREEN_SETTING_CLASS);
            intent.addFlags(AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);
            context.startActivity(intent);
        }

        public static void openQuickOptions(UniversalSwitchAction universalSwitchAction, View view, PopupAnchorInfo popupAnchorInfo) {
            k.m(view, "view");
            k.m(popupAnchorInfo, "anchorInfo");
        }

        public static void removeFromHome(UniversalSwitchAction universalSwitchAction, BaseItem baseItem) {
            k.m(baseItem, ParserConstants.TAG_ITEM);
        }

        public static void removeItem(UniversalSwitchAction universalSwitchAction, View view) {
        }

        public static void sendMoveToOther(UniversalSwitchAction universalSwitchAction, boolean z2, View view, Bundle bundle) {
            k.m(view, "sourceView");
            k.m(bundle, "bundle");
        }

        /* JADX WARN: Code restructure failed: missing block: B:7:0x0039, code lost:
        
            if (r0.hasDualApp(r1, r2) != false) goto L8;
         */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public static void uninstall(UniversalSwitchAction universalSwitchAction, Context context, BaseItem baseItem, ComponentName componentName) {
            k.m(context, "context");
            k.m(baseItem, ParserConstants.TAG_ITEM);
            k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
            DualAppUtils dualAppUtils = DualAppUtils.INSTANCE;
            if (dualAppUtils.supportDualApp(context)) {
                UserHandle userHandle = getUserHandle(universalSwitchAction, baseItem);
                String packageName = componentName.getPackageName();
                k.l(packageName, "componentName.packageName");
                if (!dualAppUtils.isDualApp(userHandle, packageName)) {
                    UserHandle userHandle2 = getUserHandle(universalSwitchAction, baseItem);
                    String packageName2 = componentName.getPackageName();
                    k.l(packageName2, "componentName.packageName");
                }
                String packageName3 = componentName.getPackageName();
                k.l(packageName3, "componentName.packageName");
                dualAppUtils.uninstallOrDisableDualApp(context, packageName3, getUserHandle(universalSwitchAction, baseItem));
                return;
            }
            PackageUtils.INSTANCE.startUninstallActivity(context, componentName, getUserHandle(universalSwitchAction, baseItem));
        }
    }

    void addToFolder(View view, int i6, int i10, boolean z2);

    void addToHome(BaseItem baseItem);

    void checkPosition(View view, Bundle bundle);

    void createFolder(View view, int i6, int i10, boolean z2);

    void deleteFolder(BaseItem baseItem);

    void disable(Context context, BaseItem baseItem, ComponentName componentName);

    DisableCandidateAppCache getDisableCandidateAppCache();

    FastRecyclerView getFastRecyclerView();

    @Override // com.honeyspace.common.log.LogTag
    String getTag();

    void moveItem(View view, int i6, int i10, boolean z2);

    void moveNextPage(Context context);

    void movePreviousPage(Context context);

    String moveThis(View view, int i6, int i10, boolean z2);

    void openHomeOptions(Context context);

    void openQuickOptions(View view, PopupAnchorInfo popupAnchorInfo);

    void removeFromHome(BaseItem baseItem);

    void removeItem(View view);

    void sendMoveToOther(boolean z2, View view, Bundle bundle);

    void uninstall(Context context, BaseItem baseItem, ComponentName componentName);
}
