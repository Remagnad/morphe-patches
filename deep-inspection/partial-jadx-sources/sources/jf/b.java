package jf;

import android.content.ComponentName;
import android.content.pm.PackageInstaller;
import android.os.Process;
import android.os.UserHandle;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.PackageKey;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ q f15510e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ String f15511h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(q qVar, String str, Continuation continuation) {
        super(2, continuation);
        this.f15510e = qVar;
        this.f15511h = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b(this.f15510e, this.f15511h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        b bVar = (b) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        bVar.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:30:0x00b5  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean z2;
        ComponentName componentNameUnflattenFromString;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        q qVar = this.f15510e;
        List<ComponentKey> activityList = qVar.f15620h.getPackageSource().getActivityList();
        HashMap<PackageKey, PackageInstaller.SessionInfo> activeSessions = qVar.C.getActiveSessions();
        List<ItemData> hiddenAppList = qVar.f15621i.getHiddenAppList();
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = hiddenAppList.iterator();
        while (true) {
            boolean z3 = true;
            z2 = false;
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            ItemData itemData = (ItemData) next;
            ComponentKey componentKey = new ComponentKey(String.valueOf(itemData.getComponent()), itemData.getProfileId());
            String str = this.f15511h;
            if (!(str == null ? !activityList.contains(componentKey) : !(!gi.k.d(componentKey.getPackageName(), str) || activityList.contains(componentKey)))) {
                z3 = false;
            } else if (itemData.getRestored() == IconState.SMARTSWITCH_RESTORED.getState()) {
                String component = itemData.getComponent();
                qVar.getClass();
                PackageInstaller.SessionInfo sessionInfo = null;
                String packageName = (component == null || (componentNameUnflattenFromString = ComponentName.unflattenFromString(component)) == null) ? null : componentNameUnflattenFromString.getPackageName();
                if (packageName == null) {
                    LogTagBuildersKt.warn(qVar, "fail to get sessionInfo with " + component);
                } else {
                    UserHandle userHandleMyUserHandle = Process.myUserHandle();
                    gi.k.l(userHandleMyUserHandle, "myUserHandle()");
                    sessionInfo = activeSessions.get(new PackageKey(packageName, userHandleMyUserHandle));
                }
                if (sessionInfo != null) {
                    z3 = false;
                }
            }
            if (z3) {
                arrayList.add(next);
            }
        }
        Iterator it2 = arrayList.iterator();
        while (it2.hasNext()) {
            qVar.f15621i.deleteItem((ItemData) it2.next(), "remove invalid hidden item ");
            z2 = true;
        }
        if (z2) {
            qVar.f15623k.reloadHiddenItems();
        }
        return mm.n.f17980a;
    }
}
