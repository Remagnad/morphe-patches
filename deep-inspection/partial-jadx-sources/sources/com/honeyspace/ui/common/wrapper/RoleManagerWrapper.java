package com.honeyspace.ui.common.wrapper;

import android.content.Context;
import com.honeyspace.sdk.ComponentConstants;
import com.samsung.android.app.SemRoleManager;
import gi.k;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class RoleManagerWrapper {
    public static final RoleManagerWrapper INSTANCE = new RoleManagerWrapper();
    private static Boolean isDefaultAM;

    private RoleManagerWrapper() {
    }

    public final Boolean isDefaultAM() {
        return isDefaultAM;
    }

    public final boolean isDefaultHome(Context context) {
        k.m(context, "context");
        List roleHolders = new SemRoleManager(context).getRoleHolders("android.app.role.HOME");
        return roleHolders.isEmpty() || context.getPackageName().equals(roleHolders.get(0));
    }

    public final void setDefaultAM(Boolean bool) {
        isDefaultAM = bool;
    }

    /* JADX WARN: Code duplicated, block: B:9:0x0038  */
    public final boolean isDefaultAM(Context context) {
        boolean z2;
        k.m(context, "context");
        if (isDefaultAM == null) {
            List roleHolders = new SemRoleManager(context).getRoleHolders("android.app.role.SMS");
            k.l(roleHolders, "it");
            if (!roleHolders.isEmpty()) {
                ComponentConstants componentConstants = ComponentConstants.INSTANCE;
                Object obj = roleHolders.get(0);
                k.l(obj, "it[0]");
                z2 = componentConstants.isEquals(ComponentConstants.ANDROID_MESSAGE_PACKAGE, (String) obj);
            }
            isDefaultAM = Boolean.valueOf(z2);
        }
        Boolean bool = isDefaultAM;
        if (bool != null) {
            return bool.booleanValue();
        }
        return false;
    }
}
