package li;

import android.app.ActivityOptions;
import android.app.PendingIntent;
import android.content.ClipData;
import android.content.ClipDescription;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.IBinder;
import android.os.PersistableBundle;
import android.os.UserHandle;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.LoggingConstants;
import com.honeyspace.common.reflection.ActivityOptionsReflection;
import com.honeyspace.common.utils.IntentExtensionKt;
import com.honeyspace.common.utils.MultiWindowUtils;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.ui.common.drag.ClipDataHelper;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.lang.reflect.InvocationTargetException;
import java.util.Arrays;
import javax.inject.Inject;
import mi.e;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f17100e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final e f17101h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final gi.a f17102i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f17103j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f17104k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f17105l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Object f17106m;

    @Inject
    public a(@ApplicationContext Context context, e eVar, gi.a aVar) {
        k.m(context, "context");
        k.m(eVar, "reflectionContainer");
        k.m(aVar, "appLauncher");
        this.f17100e = context;
        this.f17101h = eVar;
        this.f17102i = aVar;
        this.f17103j = "AppsEdge.Multi";
    }

    public final ClipData a(ComponentKey componentKey, boolean z2) {
        boolean z3;
        Class<?> cls;
        Object objInvoke;
        this.f17104k = false;
        this.f17105l = z2;
        if (componentKey == null) {
            ClipData clipData = new ClipData("from_apps_edge", new String[]{"application/octet-stream"}, new ClipData.Item("from_apps_edge"));
            PersistableBundle persistableBundle = new PersistableBundle();
            persistableBundle.putBoolean("com.samsung.android.content.clipdescription.extra.IGNORE_LEFT_EDGE", true);
            persistableBundle.putBoolean("com.samsung.android.content.clipdescription.extra.IGNORE_RIGHT_EDGE", true);
            persistableBundle.putBoolean(ClipDataHelper.CHECK_MAIN_ACTIVITY, true);
            clipData.getDescription().setExtras(persistableBundle);
            return clipData;
        }
        Intent intent = new Intent();
        ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
        activityOptionsMakeBasic.setLaunchDisplayId(0);
        MultiWindowUtils multiWindowUtils = MultiWindowUtils.INSTANCE;
        ComponentName componentName = componentKey.getComponentName();
        Context context = this.f17100e;
        if (multiWindowUtils.isMultiInstanceComponent(context, componentName)) {
            new ActivityOptionsReflection().setStartedFromWindowTypeLauncher(activityOptionsMakeBasic, true);
        }
        e eVar = this.f17101h;
        if (eVar.f17887e == null) {
            eVar.f17887e = new mi.b(4);
        }
        mi.b bVar = eVar.f17887e;
        k.j(bVar);
        ComponentName componentName2 = componentKey.getComponentName();
        this.f17102i.getClass();
        k.m(componentName2, "cn");
        Intent intentA = gi.a.a(componentName2, true);
        UserHandle user = componentKey.getUser();
        k.m(context, "context");
        k.m(user, "userHandle");
        Class<?> cls2 = Integer.TYPE;
        intent.putExtra("android.intent.extra.PENDING_INTENT", (PendingIntent) bVar.invokeStaticMethod("getActivityAsUser", new Class[]{Context.class, cls2, Intent.class, cls2, Bundle.class, UserHandle.class}, context, 0, intentA, 167772160, null, user));
        intent.putExtra("android.intent.extra.USER", componentKey.getUser());
        intent.putExtra("android.intent.extra.ACTIVITY_OPTIONS", activityOptionsMakeBasic.toBundle());
        IntentExtensionKt.putExtraForDnDSaLogging(intent, LoggingConstants.DND_REQUEST_FROM_APPS_EDGE);
        if (z2) {
            if (eVar.f17888f == null) {
                eVar.f17888f = new mi.b(1);
            }
            mi.b bVar2 = eVar.f17888f;
            k.j(bVar2);
            try {
                cls = Class.forName(bVar2.getBaseClassName().concat("$Builder"));
            } catch (ClassNotFoundException e3) {
                LogTagBuildersKt.warn(bVar2, "getDragAndDropHelper() " + e3.getMessage());
                cls = null;
            }
            if (cls == null) {
                objInvoke = null;
            } else {
                try {
                    objInvoke = cls.getDeclaredMethod("build", new Class[0]).invoke(cls.getDeclaredMethod("setInitialDropTargetVisible", (Class[]) Arrays.copyOf(new Class[]{Boolean.TYPE}, 1)).invoke(cls.getDeclaredConstructor(new Class[0]).newInstance(new Object[0]), Boolean.FALSE), new Object[0]);
                } catch (IllegalAccessException e10) {
                    LogTagBuildersKt.warn(bVar2, "getDragAndDropHelper() " + e10.getMessage());
                    objInvoke = null;
                } catch (InstantiationException e11) {
                    LogTagBuildersKt.warn(bVar2, "getDragAndDropHelper() " + e11.getMessage());
                    objInvoke = null;
                } catch (NoSuchMethodException e12) {
                    LogTagBuildersKt.warn(bVar2, "getDragAndDropHelper() " + e12.getMessage());
                    objInvoke = null;
                } catch (InvocationTargetException e13) {
                    LogTagBuildersKt.warn(bVar2, "getDragAndDropHelper() " + e13.getMessage());
                    objInvoke = null;
                }
            }
            this.f17106m = objInvoke;
            Object objInvokeNormalMethod = bVar2.invokeNormalMethod(objInvoke, "getBinder", null, new Object[0]);
            IBinder iBinder = objInvokeNormalMethod != null ? (IBinder) objInvokeNormalMethod : null;
            if (eVar.f17886d == null) {
                eVar.f17886d = new mi.b(2);
            }
            mi.b bVar3 = eVar.f17886d;
            k.j(bVar3);
            z3 = true;
            bVar3.invokeNormalMethod(intent, "putExtra", new Class[]{String.class, IBinder.class}, "com.samsung.android.intent.extra.DRAG_AND_DROP_CLIENT", iBinder);
        } else {
            z3 = true;
        }
        ClipDescription clipDescription = new ClipDescription("application/octet-stream", new String[]{"application/vnd.android.activity"});
        PersistableBundle persistableBundle2 = new PersistableBundle();
        persistableBundle2.putBoolean("from_apps_edge", z3);
        persistableBundle2.putBoolean(ClipDataHelper.CHECK_MAIN_ACTIVITY, z3);
        clipDescription.setExtras(persistableBundle2);
        return new ClipData(clipDescription, new ClipData.Item(intent));
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f17103j;
    }
}
