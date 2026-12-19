package ld;

import android.content.ComponentName;
import android.content.Context;
import android.os.Process;
import android.os.UserHandle;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.source.entity.ComponentKey;
import gi.k;
import java.util.concurrent.CopyOnWriteArraySet;

/* JADX INFO: loaded from: classes2.dex */
public abstract class f implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f16855e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f16856h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f16857i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f16858j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final CopyOnWriteArraySet f16859k;

    public f(Context context) {
        k.m(context, "context");
        this.f16855e = context;
        this.f16858j = true;
        this.f16859k = new CopyOnWriteArraySet();
    }

    public static ComponentKey c(ItemData itemData) {
        k.m(itemData, "itemData");
        if (itemData.getComponent() == null) {
            return null;
        }
        String component = itemData.getComponent();
        k.j(component);
        return new ComponentKey(component, itemData.getProfileId());
    }

    public CopyOnWriteArraySet a() {
        return this.f16859k;
    }

    public final ComponentKey b(ComponentName componentName) {
        if (componentName == null) {
            return null;
        }
        UserHandle userHandleMyUserHandle = Process.myUserHandle();
        k.l(userHandleMyUserHandle, "myUserHandle()");
        return new ComponentKey(componentName, userHandleMyUserHandle);
    }

    public void d(boolean z2, boolean z3) {
        this.f16856h = z2;
        this.f16857i = z3;
    }
}
