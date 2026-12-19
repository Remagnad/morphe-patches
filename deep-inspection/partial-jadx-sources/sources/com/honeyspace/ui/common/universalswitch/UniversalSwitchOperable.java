package com.honeyspace.ui.common.universalswitch;

import android.content.Context;
import android.os.Bundle;
import android.os.IBinder;
import android.os.Message;
import android.os.Messenger;
import android.os.RemoteException;
import android.view.View;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public interface UniversalSwitchOperable extends LogTag {

    public static final class DefaultImpls {
        public static String getTag(UniversalSwitchOperable universalSwitchOperable) {
            return "UniversalSwitchOperable";
        }

        private static void moveThis(UniversalSwitchOperable universalSwitchOperable, UniversalSwitchInfo universalSwitchInfo, View view, Bundle bundle) {
            IBinder binder;
            if (bundle == null || (binder = bundle.getBinder("interfaceForMove")) == null) {
                return;
            }
            universalSwitchOperable.setMoveToOther(false);
            String strMoveThis = universalSwitchInfo.getAction().moveThis(view, bundle.getInt("X"), bundle.getInt("Y"), universalSwitchOperable.getMoveToOther());
            if (strMoveThis.length() == 0) {
                return;
            }
            if (!k.d(strMoveThis, UniversalSwitchEvent.ACTION_MOVE_TO_OTHER)) {
                sendMoveAppMessage(universalSwitchOperable, new Messenger(binder), strMoveThis);
            } else {
                universalSwitchInfo.getAction().sendMoveToOther(true, view, bundle);
                universalSwitchOperable.setMoveToOther(true);
            }
        }

        /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
        public static n operateUniversalSwitchAction(UniversalSwitchOperable universalSwitchOperable, Context context, View view, String str, Bundle bundle) {
            k.m(context, "context");
            k.m(view, "view");
            k.m(str, "menu");
            UniversalSwitchInfo universalSwitchInfo = universalSwitchOperable.getUniversalSwitchInfo();
            if (universalSwitchInfo == null) {
                return null;
            }
            LogTagBuildersKt.info(universalSwitchOperable, "operateUniversalSwitchAction " + str + ", view:" + view + ", bundle:" + bundle);
            switch (str.hashCode()) {
                case -2133968702:
                    if (str.equals(UniversalSwitchEvent.ACTION_UNINSTALL) && universalSwitchInfo.getComponentName() != null) {
                        universalSwitchInfo.getAction().uninstall(context, universalSwitchInfo.getAnchorInfo().getItemInfo(), universalSwitchInfo.getComponentName());
                    }
                    break;
                case -2073941176:
                    if (str.equals(UniversalSwitchEvent.ACTION_MOVE_TO_RIGHT_PAGE)) {
                        universalSwitchInfo.getAction().moveNextPage(context);
                    }
                    break;
                case -2012773787:
                    if (str.equals(UniversalSwitchEvent.ACTION_ADD_TO_HOME)) {
                        universalSwitchInfo.getAction().addToHome(universalSwitchInfo.getAnchorInfo().getItemInfo());
                    }
                    break;
                case -1905676600:
                    if (str.equals(UniversalSwitchEvent.ACTION_DISABLE) && universalSwitchInfo.getComponentName() != null) {
                        universalSwitchInfo.getAction().disable(context, universalSwitchInfo.getAnchorInfo().getItemInfo(), universalSwitchInfo.getComponentName());
                    }
                    break;
                case -1597612940:
                    if (str.equals(UniversalSwitchEvent.ACTION_ADD_TO_FOLDER) && bundle != null) {
                        if (!universalSwitchOperable.getMoveToOther()) {
                            UniversalSwitchAction.DefaultImpls.addToFolder$default(universalSwitchInfo.getAction(), view, bundle.getInt("X"), bundle.getInt("Y"), false, 8, null);
                        } else {
                            universalSwitchInfo.getAction().sendMoveToOther(true, view, bundle);
                            universalSwitchOperable.setMoveToOther(false);
                        }
                    }
                    break;
                case -1576828751:
                    if (str.equals(UniversalSwitchEvent.ACTION_MOVE_TO_LEFT_PAGE)) {
                        universalSwitchInfo.getAction().movePreviousPage(context);
                    }
                    break;
                case -822008559:
                    if (str.equals(UniversalSwitchEvent.ACTION_CREATE_FOLDER) && bundle != null) {
                        if (!universalSwitchOperable.getMoveToOther()) {
                            UniversalSwitchAction.DefaultImpls.createFolder$default(universalSwitchInfo.getAction(), view, bundle.getInt("X"), bundle.getInt("Y"), false, 8, null);
                        } else {
                            universalSwitchInfo.getAction().sendMoveToOther(true, view, bundle);
                            universalSwitchOperable.setMoveToOther(false);
                        }
                    }
                    break;
                case -410352052:
                    if (str.equals(UniversalSwitchEvent.ACTION_MOVE_THIS)) {
                        moveThis(universalSwitchOperable, universalSwitchInfo, view, bundle);
                    }
                    break;
                case -101427426:
                    if (str.equals(UniversalSwitchEvent.ACTION_HOME_OPTIONS)) {
                        universalSwitchInfo.getAction().openHomeOptions(context);
                    }
                    break;
                case 2104194:
                    if (str.equals(UniversalSwitchEvent.ACTION_MOVE_DONE) && bundle != null) {
                        if (!universalSwitchOperable.getMoveToOther()) {
                            UniversalSwitchAction.DefaultImpls.moveItem$default(universalSwitchInfo.getAction(), view, bundle.getInt("X"), bundle.getInt("Y"), false, 8, null);
                        } else {
                            universalSwitchInfo.getAction().sendMoveToOther(true, view, bundle);
                            universalSwitchOperable.setMoveToOther(false);
                        }
                    }
                    break;
                case 238608985:
                    if (str.equals(UniversalSwitchEvent.ACTION_REMOVE_FROM_HOME)) {
                        universalSwitchInfo.getAction().removeFromHome(universalSwitchInfo.getAnchorInfo().getItemInfo());
                    }
                    break;
                case 1021668738:
                    if (str.equals(UniversalSwitchEvent.ACTION_DELETE_FOLDER)) {
                        universalSwitchInfo.getAction().deleteFolder(universalSwitchInfo.getAnchorInfo().getItemInfo());
                    }
                    break;
                case 1187957260:
                    if (str.equals(UniversalSwitchEvent.ACTION_QUICK_OPTIONS)) {
                        universalSwitchInfo.getAction().openQuickOptions(view, universalSwitchInfo.getAnchorInfo());
                    }
                    break;
            }
            return n.f17980a;
        }

        public static /* synthetic */ n operateUniversalSwitchAction$default(UniversalSwitchOperable universalSwitchOperable, Context context, View view, String str, Bundle bundle, int i6, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: operateUniversalSwitchAction");
            }
            if ((i6 & 8) != 0) {
                bundle = null;
            }
            return universalSwitchOperable.operateUniversalSwitchAction(context, view, str, bundle);
        }

        private static void sendMoveAppMessage(UniversalSwitchOperable universalSwitchOperable, Messenger messenger, String str) {
            Message messageObtain = Message.obtain();
            Bundle bundle = new Bundle();
            bundle.putString(UniversalSwitchEvent.MESSAGE_MOVE_APP, str);
            messageObtain.setData(bundle);
            try {
                messenger.send(messageObtain);
            } catch (RemoteException e3) {
                String message = e3.getMessage();
                if (message == null) {
                    message = "sendMoveAppMessage : RemoteException";
                }
                LogTagBuildersKt.errorInfo(universalSwitchOperable, message);
            }
        }
    }

    boolean getMoveToOther();

    @Override // com.honeyspace.common.log.LogTag
    String getTag();

    UniversalSwitchInfo getUniversalSwitchInfo();

    n operateUniversalSwitchAction(Context context, View view, String str, Bundle bundle);

    void setMoveToOther(boolean z2);

    void setUniversalSwitchInfo(UniversalSwitchInfo universalSwitchInfo);
}
