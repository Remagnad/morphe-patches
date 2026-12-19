package com.honeyspace.ui.common.util;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.app.DialogFragment;
import android.app.Fragment;
import android.app.FragmentManager;
import android.app.FragmentTransaction;
import android.content.Context;
import android.content.DialogInterface;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Process;
import android.os.UserHandle;
import android.util.Log;
import android.view.ContextThemeWrapper;
import android.widget.Button;
import android.widget.Toast;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.ConfigChecker;
import com.honeyspace.ui.common.R;
import com.samsung.android.knox.SemPersonaManager;
import gi.k;
import java.lang.reflect.Method;
import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class DisableAppConfirmationDialog extends DialogFragment implements DialogInterface.OnClickListener {
    private static final String CLASS_INTERFACE_METHOD = "android.content.pm.IPackageManager$Stub";
    private static final String CLASS_SERVICE_MANAGER = "android.os.ServiceManager";
    private static final String FRAGMENT_TAG = "DisableAppConfirm";
    private static final String KEY_APPLICATION_ENABLED_SETTING = "setApplicationEnabledSetting";
    private static final String KEY_GET_SERVICE = "getService";
    private static final String KEY_INTERFACE = "asInterface";
    private static final String KEY_LABEL = "label";
    private static final String KEY_PACKAGE = "package";
    private static Runnable taskOnDismissed;
    private ConfigChecker configChecker;
    private String label;
    private String packageName;
    private int userId;
    public static final Companion Companion = new Companion(null);
    private static String screenId = "";
    private final String TAG = "DisableAppConfirmationDialog";
    private final mm.d saLogging$delegate = k.G(new DisableAppConfirmationDialog$saLogging$2(this));

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }

        private final boolean isActive(FragmentManager fragmentManager) {
            return (fragmentManager != null ? fragmentManager.findFragmentByTag(DisableAppConfirmationDialog.FRAGMENT_TAG) : null) != null;
        }

        public final void createAndShow(Activity activity, UserHandle userHandle, String str, String str2, FragmentManager fragmentManager, Runnable runnable) {
            k.m(activity, "activity");
            k.m(userHandle, "user");
            if (isActive(fragmentManager) || str2 == null) {
                return;
            }
            Bundle bundle = new Bundle();
            bundle.putString("package", str);
            bundle.putString("label", str2);
            bundle.putInt("android.intent.extra.USER", userHandle.hashCode());
            DisableAppConfirmationDialog disableAppConfirmationDialog = new DisableAppConfirmationDialog();
            disableAppConfirmationDialog.setArguments(bundle);
            FragmentTransaction fragmentTransactionBeginTransaction = activity.getFragmentManager().beginTransaction();
            if (fragmentTransactionBeginTransaction != null) {
                fragmentTransactionBeginTransaction.add(disableAppConfirmationDialog, DisableAppConfirmationDialog.FRAGMENT_TAG);
                fragmentTransactionBeginTransaction.commitAllowingStateLoss();
            }
            DisableAppConfirmationDialog.taskOnDismissed = runnable;
        }

        public final void dismiss(Activity activity) {
            k.m(activity, "activity");
            FragmentManager fragmentManager = activity.getFragmentManager();
            k.l(fragmentManager, "activity.fragmentManager");
            FragmentTransaction fragmentTransactionBeginTransaction = fragmentManager.beginTransaction();
            k.l(fragmentTransactionBeginTransaction, "manager.beginTransaction()");
            Fragment fragmentFindFragmentByTag = fragmentManager.findFragmentByTag(DisableAppConfirmationDialog.FRAGMENT_TAG);
            DialogFragment dialogFragment = fragmentFindFragmentByTag != null ? (DialogFragment) fragmentFindFragmentByTag : null;
            if (dialogFragment != null) {
                dialogFragment.dismissAllowingStateLoss();
                fragmentTransactionBeginTransaction.remove(dialogFragment);
            }
        }

        public final void setScreenId(String str) {
            k.m(str, "screenIdForQuickOption");
            DisableAppConfirmationDialog.screenId = str;
        }
    }

    private final void disableKnoxApp() {
        try {
            Class cls = Integer.TYPE;
            Method declaredMethod = Class.forName(CLASS_INTERFACE_METHOD).getDeclaredMethod(KEY_INTERFACE, (Class[]) Arrays.copyOf(new Class[]{IBinder.class}, 1));
            declaredMethod.setAccessible(true);
            Method declaredMethod2 = Class.forName(CLASS_SERVICE_MANAGER).getDeclaredMethod(KEY_GET_SERVICE, (Class[]) Arrays.copyOf(new Class[]{String.class}, 1));
            declaredMethod2.setAccessible(true);
            Object objInvoke = declaredMethod.invoke(null, declaredMethod2.invoke(null, "package"));
            Method declaredMethod3 = objInvoke.getClass().getDeclaredMethod(KEY_APPLICATION_ENABLED_SETTING, (Class[]) Arrays.copyOf(new Class[]{String.class, cls, cls, cls, String.class}, 5));
            if (declaredMethod3 != null) {
                declaredMethod3.setAccessible(true);
            }
            if (declaredMethod3 != null) {
                declaredMethod3.invoke(objInvoke, this.packageName, 3, 0, Integer.valueOf(this.userId), "");
            }
        } catch (Exception unused) {
            Log.e(this.TAG, "PackageManager Reflection error");
        }
    }

    private final String getDisableMessage() {
        int i6 = R.string.disable_message;
        String str = this.label;
        String string = getString(i6, str, str);
        k.l(string, "getString(R.string.disable_message, label, label)");
        return string;
    }

    private final SALogging getSaLogging() {
        return (SALogging) this.saLogging$delegate.getValue();
    }

    private final boolean isKnoxMode() {
        return SemPersonaManager.isKnoxId(UserHandle.semGetMyUserId());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreateDialog$lambda$1(Activity activity, DialogInterface dialogInterface) {
        k.k(dialogInterface, "null cannot be cast to non-null type android.app.AlertDialog");
        Button button = ((AlertDialog) dialogInterface).getButton(-1);
        k.l(button, "dialogInterface as Alert…nterface.BUTTON_POSITIVE)");
        button.setTextColor(activity.getResources().getColor(R.color.dialog_functional_confirm_text_color));
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i6) {
        Activity activity;
        PackageManager packageManager;
        k.m(dialogInterface, "dialog");
        if (i6 != -1) {
            SALogging saLogging = getSaLogging();
            Context context = getContext();
            k.l(context, "context");
            SALogging.insertEventLog$default(saLogging, context, screenId, SALogging.Constants.Event.CANCEL_DISABLE_POPUP, 0L, null, null, 56, null);
            return;
        }
        try {
            if (isKnoxMode() || this.userId == Process.myUserHandle().hashCode()) {
                String str = this.packageName;
                if (str != null && (activity = getActivity()) != null && (packageManager = activity.getPackageManager()) != null) {
                    packageManager.setApplicationEnabledSetting(str, 3, 0);
                }
            } else {
                disableKnoxApp();
            }
        } catch (IllegalArgumentException unused) {
            Activity activity2 = getActivity();
            if (activity2 != null) {
                Toast.makeText(activity2, "Disabling has been failed", 1).show();
            }
        } catch (SecurityException unused2) {
            Activity activity3 = getActivity();
            if (activity3 != null) {
                Toast.makeText(activity3, "Disabling has been failed", 1).show();
            }
        }
        SALogging saLogging2 = getSaLogging();
        Context context2 = getContext();
        k.l(context2, "context");
        SALogging.insertEventLog$default(saLogging2, context2, screenId, SALogging.Constants.Event.DISABLE_DISABLE_POPUP, 0L, null, null, 56, null);
    }

    @Override // android.app.Fragment, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        k.m(configuration, "newConfig");
        super.onConfigurationChanged(configuration);
        ConfigChecker configChecker = this.configChecker;
        if (configChecker == null) {
            k.Z("configChecker");
            throw null;
        }
        if (!configChecker.isDarkModeChanged(configuration)) {
            ConfigChecker configChecker2 = this.configChecker;
            if (configChecker2 == null) {
                k.Z("configChecker");
                throw null;
            }
            if (!configChecker2.isNewDexModeChanged(configuration)) {
                return;
            }
        }
        Activity activity = getActivity();
        if (activity != null) {
            Companion.dismiss(activity);
        }
    }

    @Override // android.app.DialogFragment, android.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        Configuration configuration = getResources().getConfiguration();
        k.l(configuration, "resources.configuration");
        this.configChecker = new ConfigChecker(configuration);
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.packageName = arguments.getString("package");
            this.label = arguments.getString("label");
            this.userId = arguments.getInt("android.intent.extra.USER");
        }
    }

    @Override // android.app.DialogFragment
    public Dialog onCreateDialog(Bundle bundle) {
        final Activity activity = getActivity();
        AlertDialog alertDialogCreate = new AlertDialog.Builder(new ContextThemeWrapper(activity, R.style.Theme_AppCompat_DayNight_Dialog_Alert)).setTitle(this.label).setPositiveButton(R.string.multi_select_disable, this).setNegativeButton(R.string.cancel, this).setMessage(getDisableMessage()).create();
        k.l(alertDialogCreate, "Builder(\n            Con…ge)\n            .create()");
        alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.honeyspace.ui.common.util.a
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(DialogInterface dialogInterface) {
                DisableAppConfirmationDialog.onCreateDialog$lambda$1(activity, dialogInterface);
            }
        });
        return alertDialogCreate;
    }

    @Override // android.app.DialogFragment, android.content.DialogInterface.OnDismissListener
    public void onDismiss(DialogInterface dialogInterface) {
        if (dialogInterface != null) {
            super.onDismiss(dialogInterface);
        }
        Runnable runnable = taskOnDismissed;
        if (runnable != null) {
            new Handler().post(runnable);
        }
        taskOnDismissed = null;
    }
}
